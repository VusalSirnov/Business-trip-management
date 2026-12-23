"""Şəhər səhnəsində bina üçün boş yer tapır.

Hər places sətri bir binadır: id əlaqəni, latitude/longitude yeri, rotation
istiqaməti, model isə 3D şablonu saxlayır. Ona görə bina həmişə bazadan
bərpa olunur və eyni məkan üçün ikinci bina yarana bilmir.

model boşdursa, bina hələ yerləşdirilməyib. SQL Developer-dən əlavə edilən
məkanlar belə gəlir: şəhər səhifəsi bazanı oxuyanda onlara yer verilir.
"""
from math import hypot
from zlib import crc32

from database import fetch_dicts

SCALE = 3000      # 0.001 dərəcə = səhnədə 3 vahid (scene.js ilə eyni)
CITY_EDGE = 36    # şəhər mərkəzdən hər tərəfə 36 vahiddir
ROAD_EDGE = 5.5   # mərkəzi yollar və kənarındakı ağaclar üçün boş zolaq
GAP = 1.5         # binalar arasında ən az məsafə
STEP = 3          # yoxlanan nöqtələrin addımı

# Hər modelin yerdə tutduğu sahə (x0, z0, x1, z1): hovuz və açıq masalar da daxildir.
# Açar həm places.model dəyəridir, həm də models.js-dəki şablonun adı.
FOOTPRINTS = {
    "hotel": (-3.2, -2.7, 6.2, 5.8),
    "restaurant": (-3.2, -3.0, 3.2, 7.6),
    "market": (-4.2, -3.0, 4.2, 5.6),
}
LANDMARK_AREA = (-4.5, -4.5, 4.5, 4.5)  # bütün tanınmış yerlər eyni ölçülü meydançadadır

# places.variant dəyərləri: models.js-dəki 3D şablonun adı və istifadəçiyə görünən izahı
LANDMARKS = {
    "qiz_qalasi": "Qız qalası", "shirvanshah": "Şirvanşahlar sarayı", "khan_palace": "Xan sarayı",
    "flame_towers": "Alov qüllələri", "mosque": "Məscid", "madrasa": "Mədrəsə", "tomb_tower": "Türbə, qüllə",
    "mausoleum": "Günbəzli məqbərə", "fortress": "Qala divarları", "castle": "Qəsr", "palace": "Saray",
    "church": "Kilsə", "cathedral": "Qotik kafedral", "orthodox": "Pravoslav kafedralı", "dome": "Günbəzli bina",
    "greek_temple": "Antik məbəd", "colosseum": "Amfiteatr, stadion", "arch": "Tağ", "gate": "Sütunlu darvaza",
    "clock_tower": "Saat qülləsi", "leaning_tower": "Əyri qüllə", "lighthouse": "Mayak", "tv_tower": "Teleqüllə",
    "eiffel": "Dəmir qüllə", "skyscraper": "Göydələn", "twin_towers": "Qoşa göydələn", "marina_bay": "Üç qülləli otel",
    "modern_museum": "Müasir muzey", "opera_sails": "Yelkənli opera", "atomium": "Atom abidəsi",
    "wheel": "Şeytan çarxı", "windmill": "Yel dəyirmanı", "bridge": "Körpü", "monument": "Abidə sütunu",
    "statue": "Heykəl", "christ": "Əlləri açıq heykəl", "pagoda": "Paqoda", "asian_temple": "Asiya sarayı, məbədi",
    "stupa": "Stupa", "gopuram": "Hind məbədi", "pyramid": "Ehram", "step_pyramid": "Pilləli ehram",
}
# variant yazılmayıbsa, 3D görünüş addan tapılır. Sıra vacibdir: birinci uyğun gələn götürülür.
NAME_HINTS = [
    ("qız qalası", "qiz_qalasi"), ("şirvanşah", "shirvanshah"), ("xan sarayı", "khan_palace"),
    ("alov qüllə", "flame_towers"), ("məscid", "mosque"), ("mədrəsə", "madrasa"), ("türbə", "tomb_tower"),
    ("ehram", "pyramid"), ("mayak", "lighthouse"), ("teleqüllə", "tv_tower"), ("saat", "clock_tower"),
    ("körpü", "bridge"), ("paqoda", "pagoda"), ("kafedral", "cathedral"), ("kilsə", "church"),
    ("muzey", "modern_museum"), ("mərkəz", "modern_museum"), ("saray", "palace"), ("qala", "fortress"),
    ("tağ", "arch"), ("heykəl", "statue"), ("stadion", "colosseum"), ("teatr", "dome"), ("məbəd", "greek_temple"),
    ("qüllə", "skyscraper"),
]


def template(place):
    """Məkanın 3D şablonu: otel, restoran və market üçün növü, tanınmış yer üçün variantı."""
    if place["place_type"] != "landmark":
        return place["place_type"]
    if place["variant"] in LANDMARKS:
        return place["variant"]
    name = place["name"].replace("İ", "i").replace("I", "ı").lower()
    return next((model for hint, model in NAME_HINTS if hint in name), "monument")


def footprint(model, x, z, rotation):
    """Modelin sahəsini 90 dərəcəlik addımlarla fırladıb verilən nöqtəyə qoyur."""
    x0, z0, x1, z1 = FOOTPRINTS.get(model, LANDMARK_AREA)
    for _ in range(int(rotation) // 90 % 4):
        x0, z0, x1, z1 = z0, -x1, z1, -x0
    return (x + x0, z + z0, x + x1, z + z1)


def overlaps(a, b, gap=0):
    return a[0] < b[2] + gap and b[0] < a[2] + gap and a[1] < b[3] + gap and b[1] < a[3] + gap


def inside_city(area):
    """Sahə şəhərin içindədir və mərkəzi yolların heç birini kəsmir."""
    x0, z0, x1, z1 = area
    return (min(x0, z0) >= -CITY_EDGE and max(x1, z1) <= CITY_EDGE
            and (x0 >= ROAD_EDGE or x1 <= -ROAD_EDGE)
            and (z0 >= ROAD_EDGE or z1 <= -ROAD_EDGE))


def facing_road(model, x, z):
    """Binanın üzünü ən yaxın yola çevirən bucaq. Tanınmış yerin üzü həmişə kameraya da baxır."""
    if model not in FOOTPRINTS:
        return 90 if x < 0 and abs(x) < abs(z) else 0
    if abs(x) < abs(z):
        return 270 if x > 0 else 90
    return 180 if z > 0 else 0


def find_spot(model, occupied, seed=""):
    """Mərkəzə yaxın boş yeri (x, z, rotation) qaytarır, yer yoxdursa None.

    seed (şəhərin adı) eyni məsafədəki yerlərin sırasını dəyişir: hər şəhərin planı fərqli olur.
    """
    points = range(-CITY_EDGE, CITY_EDGE + 1, STEP)
    for x, z in sorted(((x, z) for x in points for z in points),
                       key=lambda point: (hypot(*point) // 6, crc32(f"{seed}{point}".encode()))):
        rotation = facing_road(model, x, z)
        area = footprint(model, x, z, rotation)
        if inside_city(area) and not any(overlaps(area, other, GAP) for other in occupied):
            return x, z, rotation
    return None


def position(place, city):
    """Bazadakı koordinatı səhnədəki (x, z) nöqtəsinə çevirir."""
    return (float((place["longitude"] - city["longitude"]) * SCALE),
            float((city["latitude"] - place["latitude"]) * SCALE))


def place_footprint(place, city):
    """Bazadakı məkanın səhnədə tutduğu sahə, bina yoxdursa None."""
    if place["model"] is None:
        return None
    return footprint(place["model"], *position(place, city), place["rotation"])


def is_built(place, city):
    """Binanın modeli növünə uyğundur və özü bu şəhərin içindədir.

    SQL ilə növü dəyişən və ya başqa şəhərə keçirilən məkan yenidən yer almalıdır.
    """
    return (place["model"] == template(place)
            and max(map(abs, position(place, city))) <= CITY_EDGE)


def own_spot(place, city, occupied):
    """Sətirdə yazılmış yer, əgər şəhərin içində və boşdursa."""
    if place["latitude"] is None or place["longitude"] is None:
        return None
    x, z = position(place, city)
    area = footprint(template(place), x, z, place["rotation"])
    if inside_city(area) and not any(overlaps(area, other, GAP) for other in occupied):
        return x, z, place["rotation"]
    return None


CITY_SQL = "SELECT city, latitude, longitude FROM cities WHERE id = :city_id"
PLACES_SQL = """SELECT id, company_id, name, place_type, variant, latitude, longitude, rotation, model
                FROM places
                WHERE city_id = :city_id ORDER BY id"""


def seen_together(a, b):
    """İki məkan eyni səhnədə görünə bilər: şirkəti eynidir və ya biri hamı üçündür."""
    return None in (a["company_id"], b["company_id"]) or a["company_id"] == b["company_id"]


def place_buildings(cursor, city_id, wait=True):
    """Binası olmayan məkanlara yer verir. Nəsə dəyişibsə True qaytarır (commit çağırandadır).

    wait=False: sətir başqa sessiyada (məsələn, SQL Developer-də COMMIT gözləyən
    dəyişiklikdə) kilidlidirsə, gözləmir. Növbəti oxunuşda yenidən cəhd olunur.
    """
    city = fetch_dicts(cursor, CITY_SQL, {"city_id": city_id})[0]
    if all(is_built(place, city) for place in fetch_dicts(cursor, PLACES_SQL, {"city_id": city_id})):
        return False
    # FOR UPDATE: iki sorğu eyni anda yer axtarsa, eyni boş yeri almasınlar.
    lock = " FOR UPDATE" + ("" if wait else " SKIP LOCKED")
    if not fetch_dicts(cursor, CITY_SQL + lock, {"city_id": city_id}):
        return False
    places = fetch_dicts(cursor, PLACES_SQL, {"city_id": city_id})
    built = [(place, place_footprint(place, city)) for place in places if is_built(place, city)]

    changed = False
    full = set()  # bu şirkət və model üçün yer qalmayıb, təkrar axtarmırıq
    for place in places:
        if is_built(place, city):
            continue
        if not fetch_dicts(cursor, "SELECT id FROM places WHERE id = :id" + lock, {"id": place["id"]}):
            continue
        model = template(place)
        occupied = [area for other, area in built if seen_together(place, other)]
        spot = own_spot(place, city, occupied)
        if spot is None and (place["company_id"], model) not in full:
            spot = find_spot(model, occupied, city["city"])
        if spot is None:
            full.add((place["company_id"], model))
            if place["model"] is not None:  # köhnə bina bu şəhərə və ya növə uyğun deyil
                cursor.execute("UPDATE places SET model = NULL WHERE id = :id", {"id": place["id"]})
                changed = True
            continue  # şəhər doludur: məkan siyahıda qalır, binası olmur
        x, z, rotation = spot
        built.append((place, footprint(model, x, z, rotation)))
        cursor.execute(
            """UPDATE places SET latitude = :latitude, longitude = :longitude,
                                 rotation = :rotation, model = :model
               WHERE id = :id""",
            {
                "latitude": round(city["latitude"] - z / SCALE, 6),
                "longitude": round(city["longitude"] + x / SCALE, 6),
                "rotation": rotation, "model": model, "id": place["id"],
            },
        )
        changed = True
    return changed
