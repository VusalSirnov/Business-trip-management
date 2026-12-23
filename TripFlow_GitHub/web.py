"""Veb interfeys. İşə salmaq: python web.py, sonra http://localhost:5000

Burada SQL yoxdur: sayt terminal menyusu kimi models.py funksiyalarını çağırır.
3D xəritənin səhifələri ayrıca map3d.py faylındadır.

İki növ istifadəçi var:
  işçi  - yalnız öz ezamiyyətlərini görür, öz xərclərini yazır
  admin - öz şirkətində hər şeyi görür və dəyişir

Saytda bir neçə şirkət ola bilər. Şirkət başqa şirkətin məlumatını görmür: g.user["company_id"]
models.py funksiyalarına ötürülür və hər sorğu onunla məhdudlaşır.
"""
import hashlib
import os
import secrets
import socket
import time
from datetime import datetime
from functools import wraps
from urllib.parse import urlsplit

import oracledb
from flask import (
    Flask, abort, flash, g, jsonify, redirect, render_template, request, session, url_for,
)
from werkzeug.security import check_password_hash, generate_password_hash

import bookings
import map3d
import models
from az_map import AZ_MAP
from database import create_tables

app = Flask(__name__)
app.register_blueprint(map3d.pages)
app.config["SESSION_COOKIE_SAMESITE"] = "Lax"
app.config["MAX_CONTENT_LENGTH"] = 64 * 1024

# Hər açılışda yenilənir: sayt yenidən açılanda hamı yenidən daxil olur.
app.secret_key = secrets.token_hex(32)

MAX_FAILED_LOGINS = 5
LOCK_SECONDS = 300
MAX_NEW_COMPANIES = 10  # bir saatda: sayt internetdə açıq olanda baza doldurulmasın
new_companies = []  # son yaradılan şirkətlərin vaxtı
failed_logins = {}  # e-poçt və ya işçi ID -> (səhv cəhdlərin sayı, sonuncunun vaxtı)


# ---------------------------------------------------------------------------
# Böyük kitabxana faylları brauzerin yaddaşında qalır. Fayl dəyişəndə ünvandakı ?v= də
# dəyişir, ona görə köhnə nüsxə göstərilmir.
# ---------------------------------------------------------------------------
@app.url_defaults
def add_version(endpoint, values):
    if endpoint == "static" and values.get("filename", "").startswith("vendor/"):
        path = os.path.join(app.static_folder, values["filename"])
        if os.path.isfile(path):
            values["v"] = int(os.path.getmtime(path))


@app.after_request
def keep_vendor_files(response):
    if request.endpoint == "static" and "v" in request.args and response.status_code == 200:
        response.headers["Cache-Control"] = "public, max-age=31536000, immutable"
    return response


# ---------------------------------------------------------------------------
# Köməkçilər
# ---------------------------------------------------------------------------
@app.template_filter("money")
def money(value):
    return f"{float(value):,.2f}".replace(",", " ")


@app.template_filter("dmy")
def dmy(value):
    return value.strftime("%d.%m.%Y")


MONTHS = ("yanvar", "fevral", "mart", "aprel", "may", "iyun", "iyul",
          "avqust", "sentyabr", "oktyabr", "noyabr", "dekabr")


@app.template_filter("period")
def period(start, end):
    """İki tarixi oxunaqlı yazır: 8–12 dekabr 2026."""
    first, last = str(start.day), f"{end.day} {MONTHS[end.month - 1]} {end.year}"
    if start.date() == end.date():
        return last
    if (start.year, start.month) != (end.year, end.month):
        first += f" {MONTHS[start.month - 1]}"
        if start.year != end.year:
            first += f" {start.year}"
        return f"{first} – {last}"
    return f"{first}–{last}"


@app.context_processor
def labels():
    """Bu dəyərlər bütün səhifələrdə əlçatandır."""
    return {
        "STATUSES": models.STATUSES,
        "CATEGORIES": models.CATEGORIES,
        "BOOKING_STATUSES": bookings.STATUSES,
        "user": g.get("user"),
    }


def form_text(name):
    return request.form.get(name, "").strip()


def form_date(name):
    try:
        return datetime.strptime(form_text(name), "%Y-%m-%d").date()
    except ValueError:
        return None


def form_amount(name):
    """Düzgün məbləği, səhvdirsə None qaytarır."""
    try:
        value = float(form_text(name).replace(",", "."))
    except ValueError:
        return None
    return value if 0 <= value < 100_000_000 else None


def report(ok, result, success_text):
    """Nəticəni növbəti səhifədə göstərmək üçün saxlayır."""
    flash(success_text if ok else result, "ok" if ok else "error")


# ---------------------------------------------------------------------------
# Giriş və hüquqlar
# ---------------------------------------------------------------------------
PUBLIC_PAGES = {"login", "register", "company_new", "static"}


@app.before_request
def check_access():
    """Hər sorğudan əvvəl işləyir."""
    # Başqa saytdan göndərilən formaları qəbul etmirik
    origin = request.headers.get("Origin")
    if request.method == "POST" and origin and urlsplit(origin).netloc != request.host:
        abort(403)

    g.user = None
    g.az_map = AZ_MAP  # giriş səhifəsindəki xəritə
    if request.endpoint == "static":
        return None
    if "employee_id" in session:
        account = models.get_account(session["employee_id"])
        if account and session.get("key") == session_key(account[3]):
            g.user = {
                "id": account[0], "name": account[1], "admin": bool(account[2]),
                "company_id": account[4], "company": account[5],
            }
    if g.user is None and request.endpoint not in PUBLIC_PAGES:
        return redirect(url_for("login"))
    return None


def admin_only(view):
    @wraps(view)
    def wrapper(*args, **kwargs):
        if not g.user["admin"]:
            abort(403)
        return view(*args, **kwargs)
    return wrapper


def get_trip_or_404(trip_id):
    """Başqa şirkətin ezamiyyəti heç kimə, başqasınınkı işçiyə açılmır: onlar üçün belə səhifə yoxdur."""
    trip_row = models.get_trip(g.user["company_id"], trip_id)
    if trip_row is None:
        abort(404)
    if not g.user["admin"] and trip_id not in models.get_employee_trip_ids(g.user["id"]):
        abort(404)
    return trip_row


def session_key(password_hash):
    """Parol dəyişəndə bu açar da dəyişir, köhnə girişlər bağlanır."""
    return hashlib.sha256(password_hash.encode()).hexdigest()


def start_session(employee_id, password_hash):
    session.clear()
    session["employee_id"] = employee_id
    session["key"] = session_key(password_hash)


@app.route("/login", methods=["GET", "POST"])
def login():
    if request.method == "POST":
        email = form_text("email").lower()
        count, last = failed_logins.get(email, (0, 0))
        if time.time() - last > LOCK_SECONDS:
            count = 0
        if count >= MAX_FAILED_LOGINS:
            flash("Çox səhv cəhd oldu. 5 dəqiqə sonra yenidən yoxlayın.", "error")
        else:
            account = models.get_login(email)
            if account and check_password_hash(account[1], request.form.get("password", "")):
                failed_logins.pop(email, None)
                start_session(account[0], account[1])
                return redirect(url_for("trips"))
            failed_logins[email] = (count + 1, time.time())
            flash("E-poçt və ya parol səhvdir.", "error")
    return render_template("login.html")


@app.post("/logout")
def logout():
    session.clear()
    return redirect(url_for("login"))


@app.route("/password", methods=["GET", "POST"])
def password_change():
    if request.method == "POST":
        user_id = g.user["id"]
        current = request.form.get("current", "")
        new = request.form.get("new", "")
        count, last = failed_logins.get(user_id, (0, 0))
        if time.time() - last > LOCK_SECONDS:
            count = 0
        if count >= MAX_FAILED_LOGINS:
            flash("Çox səhv cəhd oldu. 5 dəqiqə sonra yenidən yoxlayın.", "error")
        elif not check_password_hash(models.get_account(user_id)[3], current):
            failed_logins[user_id] = (count + 1, time.time())
            flash("İndiki parol səhvdir.", "error")
        elif len(new) < 8:
            flash("Yeni parol ən azı 8 simvol olmalıdır.", "error")
        elif new != request.form.get("repeat", ""):
            flash("Yeni parol ilə təkrarı eyni deyil.", "error")
        elif new == current:
            flash("Yeni parol indiki paroldan fərqli olmalıdır.", "error")
        else:
            password_hash = generate_password_hash(new)
            ok, result = models.update_password(user_id, password_hash)
            if ok:
                failed_logins.pop(user_id, None)
                start_session(user_id, password_hash)
                flash("Parol dəyişdirildi.", "ok")
                return redirect(url_for("trips"))
            flash(result, "error")
    return render_template("password.html")


def read_account_form():
    """Qeydiyyatın ortaq sahələri: (ad, e-poçt, parol), səhvdirsə None."""
    full_name, email = form_text("full_name"), form_text("email").lower()
    password = request.form.get("password", "")
    if not full_name:
        flash("Ad və soyadı yazın.", "error")
    elif "@" not in email:
        flash("E-poçtu düzgün yazın.", "error")
    elif len(password) < 8:
        flash("Parol ən azı 8 simvol olmalıdır.", "error")
    elif models.find_employee_by_email(email):
        flash("Bu e-poçt artıq istifadə olunur. Hesabınız varsa, daxil olun.", "error")
    else:
        return full_name, email, password
    return None


@app.route("/company/new", methods=["GET", "POST"])
def company_new():
    """Şirkət sahibi özü qeydiyyatdan keçir və öz şirkətinin admini olur."""
    if request.method == "POST":
        new_companies[:] = [t for t in new_companies if time.time() - t < 3600]
        name = form_text("company")
        values = None
        if len(new_companies) >= MAX_NEW_COMPANIES:
            flash("Son bir saatda çox şirkət yaradılıb. Bir az sonra yenidən yoxlayın.", "error")
        elif not name:
            flash("Şirkətin adını yazın.", "error")
        else:
            values = read_account_form()
        if values:
            full_name, email, password = values
            password_hash = generate_password_hash(password)
            ok, result = models.create_company(name, full_name, email, password_hash)
            if ok:
                new_companies.append(time.time())
                start_session(result, password_hash)
                flash("Şirkət yaradıldı. İndi dəvət linkini işçilərinizə göndərin.", "ok")
                return redirect(url_for("employees"))
            flash(result, "error")
    return render_template("company_new.html")


@app.route("/register/<code>", methods=["GET", "POST"])
def register(code):
    """Yalnız adminin göndərdiyi dəvət linki ilə açılır. Kod işçinin şirkətini müəyyən edir."""
    company = models.get_company_by_code(code)
    if company is None:
        abort(404)
    if request.method == "POST":
        values = read_account_form()
        if values:
            full_name, email, password = values
            # Vəzifəni işçi özü seçə bilməz: linklə gələn hər kəs "İşçi" olur
            ok, result = models.add_employee(
                company[0], full_name, "İşçi", form_text("department"), email
            )
            if ok:
                employee_id = result
                password_hash = generate_password_hash(password)
                ok, result = models.add_account(employee_id, password_hash)
                if ok:
                    start_session(employee_id, password_hash)
                    flash("Qeydiyyat tamamlandı. İndi ezamiyyət yarada bilərsiniz.", "ok")
                    return redirect(url_for("trips"))
                models.delete_employee(company[0], employee_id)  # yarımçıq qeyd qalmasın
            flash(result, "error")
    return render_template("register.html", company=company[1])


# ---------------------------------------------------------------------------
# Ezamiyyətlər
# ---------------------------------------------------------------------------
def visible_trips():
    """Admin şirkətin hamısını, işçi yalnız özününküləri görür."""
    rows = models.get_trips(g.user["company_id"])
    if not g.user["admin"]:
        own = models.get_employee_trip_ids(g.user["id"])
        rows = [row for row in rows if row[0] in own]
    return rows


@app.get("/")
def trips():
    rows = visible_trips()
    spent = {row[0]: row[3] for row in models.budget_report(g.user["company_id"])}
    return render_template(
        "trips.html", trips=rows, spent_by=spent, spent=sum(spent[row[0]] for row in rows)
    )


@app.get("/api/trips")
def api_trips():
    """Qlobus üçün JSON. Şəhəri xəritədə tapılmayan ezamiyyət yalnız siyahıda qalır."""
    ids = map3d.city_ids()
    spent = {row[0]: row[3] for row in models.budget_report(g.user["company_id"])}
    return jsonify(trips=[
        {
            "id": trip_id, "city_id": ids[map3d.same_name(destination)], "purpose": purpose or destination,
            "start": start.strftime("%Y-%m-%d"), "end": end.strftime("%Y-%m-%d"),
            "dates": f"{dmy(start)} – {dmy(end)}", "people": people,
            "budget": f"{money(budget)} AZN", "spent": f"{money(spent[trip_id])} AZN",
            "status": status, "status_label": models.STATUSES[status],
        }
        for trip_id, destination, purpose, start, end, budget, status, people in visible_trips()
        if map3d.same_name(destination) in ids
    ])


def read_trip_form():
    """Formanı yoxlayır. Düzgündürsə (haradan, hara, başlanğıc, bitmə, büdcə), səhvdirsə None qaytarır."""
    origin, destination = form_text("origin") or models.DEFAULT_ORIGIN, form_text("destination")
    start, end = form_date("start_date"), form_date("end_date")
    budget = form_amount("budget")
    if not destination:
        flash("Təyinat yerini yazın.", "error")
    elif map3d.same_name(origin) == map3d.same_name(destination):
        flash("Gediş və təyinat şəhəri eyni ola bilməz.", "error")
    elif not start or not end:
        flash("Başlanğıc və bitmə tarixini seçin.", "error")
    elif end < start:
        flash("Bitmə tarixi başlanğıcdan əvvəl ola bilməz.", "error")
    elif budget is None:
        flash("Büdcəni düzgün yazın, məsələn 1500.", "error")
    else:
        return origin, destination, start, end, budget
    return None


@app.route("/trips/new", methods=["GET", "POST"])
def trip_new():
    if request.method == "POST":
        values = read_trip_form()
        trip_id = values and create_trip(*values)
        if trip_id:
            return redirect(url_for("trip", trip_id=trip_id))

    return render_template(
        "trip_new.html",
        trip=None,
        form=request.form or {"origin": models.DEFAULT_ORIGIN, "destination": request.args.get("destination", "")},
        employees=models.get_employees(g.user["company_id"]) if g.user["admin"] else [],
        chosen=request.form.getlist("employees", type=int),
    )


def create_trip(origin, destination, start, end, budget):
    """Ezamiyyəti yaradır və işçiləri təyin edir. Alınmasa None qaytarır."""
    ok, result = models.add_trip(
        g.user["company_id"], destination, form_text("purpose"), start, end, budget, origin
    )
    if not ok:
        flash(result, "error")
        return None
    trip_id = result

    if g.user["admin"]:
        for employee_id in request.form.getlist("employees", type=int):
            assigned, message = models.assign_employee(trip_id, employee_id)
            if not assigned:
                flash(message, "error")
    else:
        # İşçi ezamiyyəti yalnız özü üçün yaradır
        assigned, message = models.assign_employee(trip_id, g.user["id"])
        if not assigned:
            models.delete_trip(trip_id)
            flash(message, "error")
            return None

    flash("Ezamiyyət yaradıldı.", "ok")
    return trip_id


def can_edit(details, members):
    """Admin həmişə, işçi isə yalnız təkbaşına getdiyi və hələ başlamamış ezamiyyəti dəyişir."""
    return g.user["admin"] or (len(members) == 1 and details[6] == "PLANNED")


@app.route("/trips/<int:trip_id>/edit", methods=["GET", "POST"])
def trip_edit(trip_id):
    details = get_trip_or_404(trip_id)
    booking = bookings.get_trip_booking(g.user["company_id"], trip_id)
    if booking:  # tarix və otel bir yerdə dəyişməlidir, yoxsa bronun qiyməti səhv qalar
        return redirect(url_for("booking_edit", reference=booking["reference"]))
    if not can_edit(details, models.get_trip_employees(trip_id)):
        abort(403)
    if request.method == "POST":
        values = read_trip_form()
        if values:
            origin, destination, start, end, budget = values
            ok, result = models.update_trip(
                trip_id, destination, form_text("purpose"), start, end, budget, origin
            )
            report(ok, result, "Dəyişiklik saxlanıldı.")
            if ok:
                return redirect(url_for("trip", trip_id=trip_id))
    _, destination, purpose, start, end, budget, _, origin = details
    saved = {
        "origin": origin,
        "destination": destination, "purpose": purpose or "", "budget": budget,
        "start_date": start.strftime("%Y-%m-%d"), "end_date": end.strftime("%Y-%m-%d"),
    }
    return render_template(
        "trip_new.html", trip=details, form=request.form or saved, employees=[], chosen=[]
    )


@app.get("/trips/<int:trip_id>")
def trip(trip_id):
    return trip_page(trip_id)


def trip_page(trip_id):
    details = get_trip_or_404(trip_id)
    members = models.get_trip_employees(trip_id)
    member_ids = {m[0] for m in members}
    expenses = models.get_trip_expenses(trip_id)
    plan = models.get_plan(trip_id)
    booking = bookings.get_trip_booking(g.user["company_id"], trip_id)
    hotel_total = booking["total_price"] if booking and booking["status"] in bookings.OPEN else 0
    admin = g.user["admin"]
    return render_template(
        "trip.html",
        trip=details,
        members=members,
        editable=can_edit(details, members),
        payers=members if admin else [m for m in members if m[0] == g.user["id"]],
        others=[e for e in models.get_employees(g.user["company_id"]) if e[0] not in member_ids] if admin else [],
        expenses=expenses,
        spent=sum(x[3] for x in expenses),
        plan=plan,
        plan_total=sum(item[7] for item in plan) + hotel_total,
        hotel_total=hotel_total,
        booking=booking,
        plan_units=PLAN_UNITS,
        plan_open=details[6] in ("PLANNED", "ONGOING"),
        places=map3d.trip_places(details[1]),
        city_id=map3d.city_ids().get(map3d.same_name(details[1])),
        PLACE_TYPES=map3d.PLACE_TYPES,
    )


@app.post("/trips/<int:trip_id>/employees")
@admin_only
def trip_assign(trip_id):
    get_trip_or_404(trip_id)
    employee_id = request.form.get("employee_id", type=int)
    if employee_id is None:
        flash("İşçi seçin.", "error")
    else:
        ok, result = models.assign_employee(trip_id, employee_id)
        report(ok, result, "İşçi ezamiyyətə təyin edildi.")
    return redirect(url_for("trip", trip_id=trip_id))


@app.post("/trips/<int:trip_id>/status")
@admin_only
def trip_status(trip_id):
    get_trip_or_404(trip_id)
    ok, result = models.update_trip_status(g.user["company_id"], trip_id, form_text("status"))
    report(ok, result, "Status dəyişdirildi.")
    return redirect(url_for("trip", trip_id=trip_id))


@app.post("/trips/<int:trip_id>/delete")
@admin_only
def trip_delete(trip_id):
    get_trip_or_404(trip_id)
    ok, result = models.delete_trip(trip_id)
    report(ok, result, "Ezamiyyət silindi.")
    return redirect(url_for("trips"))


# ---------------------------------------------------------------------------
# Bron: şəhər və tarix seç → otel seç → təfərrüatı yaz → bron et
# ---------------------------------------------------------------------------
MAX_NIGHTS = 90


def read_visits(city_id, start, end):
    """Bron formasında seçilmiş yerlər. Səhv olanda ValueError mətni istifadəçiyə göstərilir."""
    places = {place["id"]: place for place in map3d.city_places(city_id) if place["place_type"] != "hotel"}
    visits = []
    for place_id in dict.fromkeys(request.form.getlist("visit", type=int)):
        place = places.get(place_id)
        if place is None:
            raise ValueError("Seçdiyiniz yerlərdən biri artıq yoxdur. Siyahını yenidən yoxlayın.")
        date = form_date(f"visit_date_{place_id}") or start
        times = request.form.get(f"visit_times_{place_id}", type=int) or 0
        if not start <= date <= end:
            raise ValueError(f"{place['name']}: gün səfərin tarixləri arasında olmalıdır.")
        if not 1 <= times <= 99:
            raise ValueError(f"{place['name']}: neçə dəfə gedəcəyinizi 1 ilə 99 arasında yazın.")
        visits.append({"place_id": place_id, "date": date, "times": times, "price": place["price"]})
    return visits


def read_booking_form(booking=None):
    """Bron formasını yoxlayır. Səhv olanda səbəbini göstərib None qaytarır.

    Otelin qiyməti brauzerdən yox, bazadan götürülür: formadakı rəqəmi istifadəçi dəyişə bilər.
    """
    origin = None
    if form_text("origin"):  # siyahıda olmayan şəhər də yazmaq olar, onda id boş qalır
        origin = map3d.find_city(request.form.get("origin_id", type=int), form_text("origin"))
        origin = origin or {"id": None, "city": form_text("origin")[:100]}
    if booking:  # dəyişəndə təyinat eyni qalır
        destination = {"id": booking["destination_city_id"], "city": booking["destination"]}
    else:
        destination = map3d.find_city(request.form.get("destination_id", type=int), form_text("destination"))
    start, end = form_date("start_date"), form_date("end_date")
    travelers = request.form.get("travelers", type=int) or 0
    rooms = request.form.get("rooms", type=int) or 0
    extra_budget = form_amount("extra_budget") if form_text("extra_budget") else 0

    hotel_id = request.form.get("hotel_id", type=int)
    hotel = None
    if destination:
        hotel = next((h for h in map3d.city_hotels(destination["id"]) if h["id"] == hotel_id), None)
    if booking and hotel_id == (booking["hotel_id"] or 0):  # otel eynidirsə, bron anındakı qiymət qalır
        hotel = {"id": booking["hotel_id"], "name": booking["hotel_name"], "price": float(booking["room_price"])}

    if not origin:
        error = "Haradan getdiyinizi yazın."
    elif not destination:
        error = "Hara getdiyinizi siyahıdan seçin."
    elif map3d.same_name(origin["city"]) == map3d.same_name(destination["city"]):
        error = "Gediş və təyinat şəhəri eyni ola bilməz."
    elif not start or not end:
        error = "Gediş və qayıdış tarixini seçin."
    elif start < datetime.now().date():
        error = "Gediş tarixi keçmişdə ola bilməz."
    elif end <= start:
        error = "Qayıdış gedişdən ən azı bir gün sonra olmalıdır."
    elif (end - start).days > MAX_NIGHTS:
        error = f"Bir bron ən çox {MAX_NIGHTS} gecə ola bilər."
    elif not hotel:
        error = "Otel seçin."
    elif not hotel["price"]:
        error = "Bu otelin qiyməti yazılmayıb, ona görə bron etmək olmur. Başqa otel seçin."
    elif not booking and form_amount("room_price") != hotel["price"]:
        error = f"{hotel['name']} otelinin qiyməti dəyişib: indi {money(hotel['price'])} AZN. Yenidən yoxlayıb bron edin."
    elif not 1 <= travelers <= 100:
        error = "Səyahətçilərin sayını 1 ilə 100 arasında yazın."
    elif not 1 <= rooms <= travelers:
        error = "Otaqların sayı 1-dən az, səyahətçilərin sayından çox ola bilməz."
    elif not form_text("purpose"):
        error = "Səfərin məqsədini yazın."
    elif extra_budget is None:
        error = "Əlavə büdcəni düzgün yazın, məsələn 300."
    else:
        try:
            return {
                "origin": origin, "destination": destination, "hotel": hotel, "start_date": start, "end_date": end,
                "travelers": travelers, "rooms": rooms, "purpose": form_text("purpose"), "extra_budget": extra_budget,
                "visits": [] if booking else read_visits(destination["id"], start, end),
            }
        except ValueError as e:
            error = str(e)
    flash(error, "error")
    return None


@app.route("/book", methods=["GET", "POST"])
def book():
    chosen = request.form.getlist("employees", type=int)
    if request.method == "POST":
        details = read_booking_form()
        # İşçi yalnız özü üçün bron edir, admin isə kimin getdiyini seçir
        people = chosen if g.user["admin"] else [g.user["id"]]
        if details and not people:
            flash("Kimin getdiyini seçin.", "error")
        elif details and len(set(people)) > details["travelers"]:
            flash("Seçilmiş işçilər səyahətçilərin sayından çoxdur.", "error")
        elif details:
            ok, result = bookings.create_booking(
                g.user["company_id"], g.user["id"], people, details, confirmed=g.user["admin"]
            )
            if ok:
                return redirect(url_for("booking_done", reference=result))
            flash(result, "error")
        form = request.form
    else:
        # Qlobusdan və ya 3D səhnədən gələndə şəhər və otel artıq seçilmişdir
        chosen = [g.user["id"]]
        office = map3d.find_city(None, map3d.OFFICE[0])
        city = map3d.find_city(request.args.get("city", type=int), "")
        if city and office and city["id"] == office["id"]:
            office = None
        form = {
            "origin": office["city"] if office else "", "origin_id": office["id"] if office else "",
            "destination": city["city"] if city else "", "destination_id": city["id"] if city else "",
            "hotel_id": request.args.get("hotel", ""), "travelers": 1, "rooms": 1,
        }
    return render_template(
        "book.html", form=form, booking=None, chosen=chosen,
        visits=[{"id": place_id, "date": form_text(f"visit_date_{place_id}"), "times": form_text(f"visit_times_{place_id}")}
                for place_id in request.form.getlist("visit", type=int)], today=datetime.now().strftime("%Y-%m-%d"),
        employees=models.get_employees(g.user["company_id"]) if g.user["admin"] else [],
    )


def get_booking_or_404(reference):
    """Bronu admin, onu edən və səfərə gedən işçi görür."""
    booking = bookings.get_booking(g.user["company_id"], reference)
    if booking is None:
        abort(404)
    if not g.user["admin"] and booking["booked_by"] != g.user["id"] \
            and booking["trip_id"] not in models.get_employee_trip_ids(g.user["id"]):
        abort(404)
    return booking


def can_change(booking):
    """Bronu edən və admin dəyişə bilər, səfər başlayana qədər."""
    return (
        (g.user["admin"] or booking["booked_by"] == g.user["id"])
        and booking["status"] in bookings.OPEN and booking["trip_status"] == "PLANNED"
    )


def booking_page(reference, done):
    booking = get_booking_or_404(reference)
    return render_template(
        "booking.html", booking=booking, done=done, changeable=can_change(booking),
        members=models.get_trip_employees(booking["trip_id"]), plan=models.get_plan(booking["trip_id"]),
        plan_units=PLAN_UNITS, PLACE_TYPES=map3d.PLACE_TYPES,
    )


@app.get("/bookings/<reference>/done")
def booking_done(reference):
    """Bron edildikdən sonra açılan təsdiq səhifəsi."""
    return booking_page(reference, done=True)


@app.get("/bookings/<reference>")
def booking_view(reference):
    return booking_page(reference, done=False)


@app.get("/my-trips")
def my_trips():
    rows = bookings.my_bookings(g.user["company_id"], g.user["id"])
    today = datetime.now()
    active = [b for b in rows if b["status"] in bookings.OPEN and b["trip_status"] in ("PLANNED", "ONGOING")
              and b["end_date"].date() >= today.date()]
    return render_template(
        "my_trips.html", active=active, past=[b for b in rows if b not in active][::-1],
        pending=bookings.pending_bookings(g.user["company_id"]) if g.user["admin"] else [],
    )


@app.route("/bookings/<reference>/edit", methods=["GET", "POST"])
def booking_edit(reference):
    booking = get_booking_or_404(reference)
    if not can_change(booking):
        flash("Bu bron artıq dəyişmir.", "error")
        return redirect(url_for("booking_view", reference=reference))
    if request.method == "POST":
        details = read_booking_form(booking)
        if details and details["travelers"] < len(models.get_trip_employees(booking["trip_id"])):
            flash("Səyahətçilərin sayı səfərə təyin olunmuş işçilərdən az ola bilməz.", "error")
        elif details:
            ok, result = bookings.update_booking(booking, details, confirmed=g.user["admin"])
            report(ok, result, "Bron dəyişdirildi." if g.user["admin"]
                   else "Bron dəyişdirildi və yenidən admin təsdiqinə göndərildi.")
            if ok:
                return redirect(url_for("booking_view", reference=reference))
    saved = {
        "origin": booking["origin"], "origin_id": booking["origin_city_id"] or "", "destination": booking["destination"],
        "destination_id": booking["destination_city_id"] or "", "hotel_id": booking["hotel_id"] or 0,
        "start_date": booking["start_date"].strftime("%Y-%m-%d"), "end_date": booking["end_date"].strftime("%Y-%m-%d"),
        "travelers": booking["travelers"], "rooms": booking["rooms"], "purpose": booking["purpose"] or "",
        "extra_budget": f"{max(booking['budget'] - booking['total_price'], 0):g}",
    }
    return render_template(
        "book.html", form={**saved, **request.form.to_dict()}, booking=booking, chosen=[], employees=[],
        today=datetime.now().strftime("%Y-%m-%d"),
    )


@app.post("/bookings/<reference>/cancel")
def booking_cancel(reference):
    booking = get_booking_or_404(reference)
    if not g.user["admin"] and booking["booked_by"] != g.user["id"]:
        abort(403)
    ok, result = bookings.close_booking(booking, "CANCELLED")
    report(ok, result, "Bron ləğv edildi.")
    return redirect(url_for("booking_view", reference=reference))


@app.post("/bookings/<reference>/decision")
@admin_only
def booking_decision(reference):
    booking = get_booking_or_404(reference)
    if form_text("decision") == "approve":
        ok, result = bookings.confirm_booking(booking)
        report(ok, result, f"{booking['reference']} təsdiqləndi.")
    else:
        ok, result = bookings.close_booking(booking, "REJECTED")
        report(ok, result, f"{booking['reference']} rədd edildi.")
    return redirect(url_for("my_trips"))


# ---------------------------------------------------------------------------
# Səfər planı: harada qalırıq, harada neçə dəfə yeyirik, haranı gəzirik
# ---------------------------------------------------------------------------
PLAN_UNITS = {"hotel": ("gecə", "otaq")}  # qalan yerlər üçün: dəfə, nəfər


def add_plan_from_form(trip_id):
    """Formanı yoxlayıb plana yazır: (alındı?, səhvin mətni). Ezamiyyəti görən hər kəs planı qura bilər."""
    details = get_trip_or_404(trip_id)
    place_id = request.form.get("place_id", type=int)
    visit_date = form_date("visit_date")
    quantity = request.form.get("quantity", type=int)
    people = request.form.get("people", type=int)
    unit_price = form_amount("unit_price")
    if place_id not in {place["id"] for place in map3d.trip_places(details[1])}:
        return False, "Ezamiyyətin şəhərindən yer seçin."
    if not visit_date:
        return False, "Tarixi seçin."
    if not (quantity and people and 0 < quantity < 1000 and 0 < people < 1000):
        return False, "Sayları 1 və daha böyük rəqəmlə yazın."
    if unit_price is None:
        return False, "Qiyməti düzgün yazın, məsələn 45. Pulsuzdursa, 0."
    return models.add_plan_item(trip_id, place_id, visit_date, quantity, people, unit_price)


@app.post("/trips/<int:trip_id>/plan")
def plan_add(trip_id):
    ok, result = add_plan_from_form(trip_id)
    report(ok, result, "Plana əlavə olundu.")
    return redirect(url_for("trip", trip_id=trip_id, _anchor="plan"))


@app.post("/api/trips/<int:trip_id>/plan")
def api_plan_add(trip_id):
    """3D səhnədəki forma: səhifə dəyişmədən plana əlavə edir."""
    ok, result = add_plan_from_form(trip_id)
    if not ok:
        abort(400, result)
    return jsonify(id=result, trip=url_for("trip", trip_id=trip_id, _anchor="plan"))


@app.post("/trips/<int:trip_id>/plan/<int:item_id>/delete")
def plan_delete(trip_id, item_id):
    details = get_trip_or_404(trip_id)
    if details[6] in ("COMPLETED", "CANCELLED"):
        flash("Tamamlanmış və ya ləğv edilmiş ezamiyyətin planı dəyişmir.", "error")
    else:
        ok, result = models.delete_plan_item(trip_id, item_id)
        report(ok, result, "Plandan silindi.")
    return redirect(url_for("trip", trip_id=trip_id, _anchor="plan"))


# ---------------------------------------------------------------------------
# Xərclər
# ---------------------------------------------------------------------------
@app.post("/trips/<int:trip_id>/expenses")
def expense_add(trip_id):
    get_trip_or_404(trip_id)
    # İşçi xərci yalnız öz adına yazır, formada nə göndərilməsindən asılı olmayaraq
    employee_id = (
        request.form.get("employee_id", type=int) if g.user["admin"] else g.user["id"]
    )
    amount = form_amount("amount")
    expense_date = form_date("expense_date")

    if employee_id is None:
        flash("Xərci kimin etdiyini seçin.", "error")
    elif not amount:
        flash("Məbləğ 0-dan böyük olmalıdır.", "error")
    elif not expense_date:
        flash("Xərcin tarixini seçin.", "error")
    else:
        ok, result = models.add_expense(
            trip_id, employee_id, form_text("category"),
            amount, expense_date, form_text("note"),
        )
        report(ok, result, "Xərc əlavə olundu.")
        if ok:
            return redirect(url_for("trip", trip_id=trip_id))
    return trip_page(trip_id)  # səhv olanda yazılanlar formada qalır


@app.post("/trips/<int:trip_id>/expenses/<int:expense_id>/delete")
def expense_delete(trip_id, expense_id):
    get_trip_or_404(trip_id)
    owners = {x[0]: x[6] for x in models.get_trip_expenses(trip_id)}
    if not g.user["admin"] and owners.get(expense_id) != g.user["id"]:
        abort(403)
    ok, result = models.delete_expense(trip_id, expense_id)
    report(ok, result, "Xərc silindi.")
    return redirect(url_for("trip", trip_id=trip_id))


# ---------------------------------------------------------------------------
# İşçilər və hesabat (yalnız admin)
# ---------------------------------------------------------------------------
@app.route("/employees", methods=["GET", "POST"])
@admin_only
def employees():
    if request.method == "POST":
        full_name = form_text("full_name")
        if not full_name:
            flash("Ad və soyadı yazın.", "error")
        else:
            ok, result = models.add_employee(
                g.user["company_id"], full_name, form_text("job_title"),
                form_text("department"), form_text("email").lower(),
            )
            report(ok, result, f"{full_name} əlavə olundu.")
            if ok:
                return redirect(url_for("employees"))
    return render_template(
        "employees.html",
        employees=models.get_employees(g.user["company_id"]),
        invite=url_for("register", code=models.get_invite_code(g.user["company_id"]), _external=True),
        local=request.host.split(":")[0] in ("localhost", "127.0.0.1"),
    )


@app.post("/invite/renew")
@admin_only
def invite_renew():
    ok, result = models.renew_invite_code(g.user["company_id"])
    report(ok, result, "Dəvət linki yeniləndi. Köhnə link daha işləmir.")
    return redirect(url_for("employees"))


@app.post("/employees/<int:employee_id>/delete")
@admin_only
def employee_delete(employee_id):
    if employee_id == g.user["id"]:
        flash("Öz hesabınızı silə bilməzsiniz.", "error")
    else:
        ok, result = models.delete_employee(g.user["company_id"], employee_id)
        report(ok, result, "İşçi silindi.")
    return redirect(url_for("employees"))


@app.get("/report")
@admin_only
def report_page():
    return render_template(
        "report.html",
        budgets=models.budget_report(g.user["company_id"]),
        categories=models.expenses_by_category(g.user["company_id"]),
        people=models.employee_summary(g.user["company_id"]),
        statuses=models.trips_by_status(g.user["company_id"]),
    )


# ---------------------------------------------------------------------------
# Xətalar
# ---------------------------------------------------------------------------
CONNECTION_HELP = {
    1017: "Oracle istifadəçi adını və ya parolu qəbul etmir. .env faylını yoxlayın.",
    1109: "ORCLPDB bazası bağlıdır. Onu açmaq qaydası README.md faylındadır.",
    904: "Baza köhnə versiyadadır. Saytı 1_sayti_ac.bat ilə açın: o, bazanı yeniləyir.",
    942: "Cədvəllər tapılmadı. Proqramı python web.py ilə yenidən açın.",
}


def connection_help(e):
    (error,) = e.args
    return CONNECTION_HELP.get(getattr(error, "code", None), f"Oracle xətası: {e}")


@app.errorhandler(oracledb.Error)
def database_error(e):
    print(connection_help(e))  # texniki səbəb yalnız sizin terminalda görünür
    return render_template(
        "error.html", title="Sayt müvəqqəti işləmir",
        text="Məlumat bazası ilə əlaqə yoxdur. Bir az sonra yenidən yoxlayın.",
    ), 500


def api_error(message, code):
    """3D səhifənin JavaScript kodu xətanı JSON kimi gözləyir."""
    return jsonify(error=message), code


@app.errorhandler(400)
@app.errorhandler(409)
def bad_request(e):
    return api_error(e.description, e.code)


@app.errorhandler(403)
def forbidden(_):
    if request.path.startswith("/api/"):
        return api_error("Bunu yalnız admin edə bilər.", 403)
    return render_template(
        "error.html", title="Bu əməliyyata icazəniz yoxdur",
        text="Bunu yalnız admin edə bilər.",
    ), 403


@app.errorhandler(404)
def not_found(_):
    if request.path.startswith("/api/"):
        return api_error("Tapılmadı.", 404)
    return render_template(
        "error.html", title="Səhifə tapılmadı",
        text="Link köhnəlmiş ola bilər. Dəvət linkidirsə, admindən yenisini istəyin.",
    ), 404


def run(port=5000):
    from waitress import serve

    # Sayt yalnız bu kompüterə baxır. Kənardan giriş tunel (cloudflared) ilə olur.
    serve(
        app, host="127.0.0.1", port=port,
        trusted_proxy="127.0.0.1", trusted_proxy_headers="x-forwarded-proto",
    )


if __name__ == "__main__":
    try:
        create_tables()
        if not models.has_admin():
            raise SystemExit("Hələ admin yoxdur. Əvvəl bunu işlədin: python setup.py")
    except oracledb.Error as e:
        raise SystemExit(connection_help(e))
    # Windows-da iki proqram eyni porta səssizcə qoşula bilir, ona görə əvvəl yoxlayırıq
    with socket.socket() as probe:
        if probe.connect_ex(("127.0.0.1", 5000)) == 0:
            raise SystemExit("5000 portu tutulub: başqa sayt pəncərəsi açıqdır. Onu bağlayıb yenidən cəhd edin.")
    print("Sayt hazırdır: http://localhost:5000  (dayandırmaq üçün Ctrl+C)")
    run()
