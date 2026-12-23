"""3D xəritə: qlobus, şəhərlər və şəhər səhnəsi. Sistemin özü bu fayldan asılı deyil.

Cədvəlləri: cities (şəhərlər) və places (binalar). JSON cavablarını static/ qovluğundakı
globe.js, city.js və planner.js oxuyur.
"""
import re

import oracledb
from flask import Blueprint, abort, g, jsonify, render_template, request

import models
from buildings import LANDMARKS, place_buildings, place_footprint
from database import fetch_dicts, get_connection

pages = Blueprint("map3d", __name__)

OFFICE = ("Bakı", "Azərbaycan")
PLACE_TYPES = {"hotel": "Otel", "restaurant": "Restoran", "market": "Market", "landmark": "Tanınmış yer"}


def read(sql, **params):
    """Bir SELECT icra edir, sətirləri lüğət kimi qaytarır."""
    conn = get_connection()
    try:
        return fetch_dicts(conn.cursor(), sql, params)
    finally:
        conn.close()


def load_cities():
    """Bütün şəhərlər və hər birindəki məkanların sayı."""
    # COUNT yalnız NULL olmayanları sayır, CASE isə digər növlər üçün NULL verir.
    return read(
        """
        SELECT c.*, n.hotels, n.restaurants, n.markets, n.landmarks
        FROM cities c
        JOIN (SELECT c2.id,
                     COUNT(CASE WHEN p.place_type = 'hotel' THEN 1 END) AS hotels,
                     COUNT(CASE WHEN p.place_type = 'restaurant' THEN 1 END) AS restaurants,
                     COUNT(CASE WHEN p.place_type = 'market' THEN 1 END) AS markets,
                     COUNT(CASE WHEN p.place_type = 'landmark' THEN 1 END) AS landmarks
              FROM cities c2
              LEFT JOIN places p ON p.city_id = c2.id
                                AND (p.company_id IS NULL OR p.company_id = :company_id)
              GROUP BY c2.id) n ON n.id = c.id
        ORDER BY NLSSORT(c.city, 'NLS_SORT = XAZERBAIJANI'), c.country
        """,
        company_id=g.user["company_id"],
    )


def same_name(text):
    """Bakı, BAKI və " bakı " eyni sayılsın."""
    return text.strip().replace("İ", "i").replace("I", "ı").lower()


def city_ids():
    """{şəhərin adı: id}. trips.destination mətndir, xəritədəki yeri adına görə tapılır."""
    rows = read("SELECT id, city FROM cities ORDER BY population NULLS FIRST")
    return {same_name(row["city"]): row["id"] for row in rows}


def find_city(city_id, name):
    """Şəhəri id-yə görə, id yoxdursa və ya ada uyğun deyilsə, adına görə tapır. Tapılmasa None."""
    rows = read("SELECT id, city, country FROM cities WHERE id = :id", id=city_id) if city_id else []
    if not rows or (name and same_name(rows[0]["city"]) != same_name(name)):
        rows = read("SELECT id, city, country FROM cities WHERE id = :id", id=city_ids().get(same_name(name)))
    return rows[0] if rows else None


def trip_places(destination):
    """Ezamiyyətin şəhərində planlaşdırıla bilən məkanlar. Şəhər xəritədə yoxdursa, siyahı boşdur."""
    return city_places(city_ids().get(same_name(destination)))


def city_hotels(city_id):
    return [place for place in city_places(city_id) if place["place_type"] == "hotel"]


def city_places(city_id):
    """Şəhərin ümumi və bu şirkətə aid məkanları, qiyməti rəqəmlə."""
    places = read(
        "SELECT id, city_id, name, address, place_type, price_info FROM places WHERE city_id = :city_id "
        "AND (company_id IS NULL OR company_id = :company_id) ORDER BY place_type, name",
        city_id=city_id, company_id=g.user["company_id"],
    )
    for place in places:
        place["price"] = price_of(place["price_info"])
    return places


def price_of(text):
    """'380 AZN / gecə' -> 380. İş saatı yazılıbsa ('Hər gün 08:00–22:00'), 0."""
    found = re.match(r"\s*(\d+(?:[.,]\d+)?)\s*(AZN.*)?$", text or "")
    return float(found[1].replace(",", ".")) if found else 0


def get_city_or_404(city_id):
    rows = read("SELECT * FROM cities WHERE id = :id", id=city_id)
    if not rows:
        abort(404)
    return rows[0]


@pages.get("/cities")
def cities():
    rows = load_cities()
    continents = sorted({row["continent"] for row in rows if row["continent"]})
    return render_template("cities.html", cities=rows, continents=continents)


@pages.get("/cities/<int:city_id>")
def city(city_id):
    return render_template(
        "city.html", city=get_city_or_404(city_id), PLACE_TYPES=PLACE_TYPES, LANDMARKS=LANDMARKS
    )


# ---------------------------------------------------------------------------
# JSON: Oracle -> Flask -> brauzer
# ---------------------------------------------------------------------------
@pages.get("/api/cities")
def api_cities():
    keys = ("id", "city", "country", "continent", "latitude", "longitude",
            "hotels", "restaurants", "markets", "landmarks")
    return jsonify(cities=[
        {
            **{key: row[key] for key in keys},
            "population": row["population"] or 0,
            "office": (row["city"], row["country"]) == OFFICE,
        }
        for row in load_cities()
    ])


@pages.get("/api/cities/<int:city_id>/hotels")
def api_hotels(city_id):
    """Bron səhifəsi üçün: otellər və gediləcək yerlər, SQL Developer-dən əlavə olunanlar da."""
    get_city_or_404(city_id)
    keys = ("id", "name", "address", "place_type", "price", "price_info")
    rows = [{key: place[key] for key in keys} for place in city_places(city_id)]
    return jsonify(
        hotels=[row for row in rows if row["place_type"] == "hotel"],
        places=[row for row in rows if row["place_type"] != "hotel"],
    )


@pages.get("/api/cities/<int:city_id>/places")
def api_places(city_id):
    found = get_city_or_404(city_id)
    conn = get_connection()
    try:
        cursor = conn.cursor()
        if place_buildings(cursor, city_id, wait=False):  # SQL Developer-dən gələn məkanlar
            conn.commit()
        places = fetch_dicts(cursor, "SELECT * FROM places WHERE city_id = :id "
                             "AND (company_id IS NULL OR company_id = :company_id) ORDER BY id",
                             {"id": city_id, "company_id": g.user["company_id"]})
    finally:
        conn.close()
    return jsonify(
        center={"latitude": found["latitude"], "longitude": found["longitude"]},
        look={"city": found["city"], "style": found["scene_style"], "terrain": found["terrain"],
              "population": found["population"] or 0},
        places=[
            # footprint boşdursa, şəhərdə yer qalmayıb: məkan siyahıdadır, binası yoxdur.
            {**place, "price": price_of(place["price_info"]), "can_edit": can_edit(place), "footprint": place_footprint(place, found)}
            for place in places
        ],
    )


# ---------------------------------------------------------------------------
# Məkanı saytdan əlavə etmək, dəyişmək, silmək (yalnız admin)
# ---------------------------------------------------------------------------
def can_edit(place):
    """Admin yalnız öz şirkətinin məkanını dəyişir. Ümumi nümunələr hamınındır, dəyişmir."""
    return g.user["admin"] and place["company_id"] == g.user["company_id"]


def read_place():
    values = {key: request.form.get(key, "").strip() or None
              for key in ("name", "address", "price_info", "place_type", "variant")}
    if not values["name"] or not values["address"]:
        abort(400, "Ad və ünvanı yazın.")
    if len(values["name"]) > 150 or len(values["address"]) > 250 or len(values["price_info"] or "") > 100:
        abort(400, "Mətn həddindən uzundur.")
    if values["place_type"] not in PLACE_TYPES:
        abort(400, "Növü siyahıdan seçin.")
    if values["place_type"] != "landmark" or values["variant"] not in LANDMARKS:
        values["variant"] = None  # boş qalsa, buildings.py ada görə seçir
    return values


def save_place(sql, params, city_id, place_id=None):
    """Məkanı yazır və binaya yer tapır. İkisi birlikdə saxlanılır (bir COMMIT)."""
    conn = get_connection()
    try:
        cursor = conn.cursor()
        if place_id is None:
            new_id = cursor.var(int)
            cursor.execute(sql + " RETURNING id INTO :new_id", {**params, "new_id": new_id})
            place_id = new_id.getvalue()[0]
        else:
            cursor.execute(sql, params)
        place_buildings(cursor, city_id)
        if not fetch_dicts(cursor, "SELECT id FROM places WHERE id = :id AND model IS NOT NULL", {"id": place_id}):
            abort(409, "Bu şəhərdə bina üçün boş yer qalmayıb.")
        conn.commit()
    except oracledb.IntegrityError:
        abort(409, "Bu şəhərdə eyni adlı məkan artıq var.")
    finally:
        conn.rollback()  # saxlanmamış dəyişiklik qalmasın
        conn.close()
    return jsonify(id=place_id)


def admin_place(place_id):
    rows = read(
        "SELECT city_id, company_id FROM places WHERE id = :id "
        "AND (company_id IS NULL OR company_id = :company_id)",
        id=place_id, company_id=g.user["company_id"],
    )
    if not rows:
        abort(404)
    if not can_edit(rows[0]):
        abort(403)
    return rows[0]["city_id"]


@pages.post("/api/cities/<int:city_id>/places")
def create_place(city_id):
    if not g.user["admin"]:
        abort(403)
    get_city_or_404(city_id)
    return save_place(
        "INSERT INTO places (city_id, company_id, name, address, price_info, place_type, variant) "
        "VALUES (:city_id, :company_id, :name, :address, :price_info, :place_type, :variant)",
        {"city_id": city_id, "company_id": g.user["company_id"], **read_place()}, city_id,
    )


@pages.put("/api/places/<int:place_id>")
def update_place(place_id):
    city_id = admin_place(place_id)
    return save_place(
        "UPDATE places SET name = :name, address = :address, price_info = :price_info, "
        "place_type = :place_type, variant = :variant WHERE id = :id",
        {"id": place_id, **read_place()}, city_id, place_id,
    )


@pages.delete("/api/places/<int:place_id>")
def delete_place(place_id):
    admin_place(place_id)
    ok, _ = models.execute_write("DELETE FROM places WHERE id = :id", {"id": place_id})
    if not ok:
        abort(409, "Bu məkan səfər planındadır. Əvvəl onu plandan silin.")
    return jsonify(id=place_id)
