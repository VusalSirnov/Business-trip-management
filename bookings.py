"""Səfər bronları: bazaya yazmaq və oxumaq. Səhifələri web.py-dədir.

Bron demo-dur: real otelə sorğu getmir, ödəniş alınmır.

Bir bron üç cədvələ yazılır: trips (ezamiyyətin özü), trip_employees (kim gedir) və bookings.
Ona görə hər əməliyyat bir tranzaksiyadır: ya hamısı yazılır, ya heç biri.

Status: işçinin bronu admin təsdiqini gözləyir (PENDING), adminin öz bronu dərhal təsdiqlənir.
"""
import secrets

import oracledb

from database import _error_text, fetch_dicts, get_connection
from models import check_trip_change

STATUSES = {
    "PENDING": "Təsdiq gözləyir",
    "CONFIRMED": "Təsdiqlənib",
    "REJECTED": "Rədd edilib",
    "CANCELLED": "Ləğv edilib",
}
OPEN = ("PENDING", "CONFIRMED")

LETTERS = "ABCDEFGHJKLMNPQRSTUVWXYZ23456789"  # oxşar olan I və 1, O və 0 yoxdur

SELECT_BOOKING = """
    SELECT b.*, t.destination, t.purpose, t.start_date, t.end_date, t.budget,
           t.status AS trip_status, e.full_name AS booker,
           o.country AS origin_country, d.country AS destination_country
    FROM bookings b
    JOIN trips t ON t.id = b.trip_id
    LEFT JOIN employees e ON e.id = b.booked_by
    LEFT JOIN cities o ON o.id = b.origin_city_id
    LEFT JOIN cities d ON d.id = b.destination_city_id
    WHERE t.company_id = :company_id
"""


class Refused(Exception):
    """Qayda pozulub: heç nə yazılmır, mətni istifadəçi görür."""


def transaction(work):
    """work(cursor) alınsa COMMIT, alınmasa ROLLBACK. (True, nəticə) və ya (False, səhvin mətni) qaytarır."""
    conn = get_connection()
    try:
        result = work(conn.cursor())
        conn.commit()
        return True, result
    except Refused as e:
        conn.rollback()
        return False, str(e)
    except oracledb.DatabaseError as e:
        conn.rollback()
        return False, _error_text(e)
    finally:
        conn.close()


def read(sql, **params):
    conn = get_connection()
    try:
        return fetch_dicts(conn.cursor(), sql, params)
    finally:
        conn.close()


# ---------------------------------------------------------------------------
# Oxumaq
# ---------------------------------------------------------------------------
def get_booking(company_id, reference):
    rows = read(SELECT_BOOKING + " AND b.reference = :reference",
                company_id=company_id, reference=reference.upper())
    return rows[0] if rows else None


def get_trip_booking(company_id, trip_id):
    rows = read(SELECT_BOOKING + " AND b.trip_id = :trip_id", company_id=company_id, trip_id=trip_id)
    return rows[0] if rows else None


def my_bookings(company_id, employee_id):
    """İşçinin özünün etdiyi və ya getdiyi səfərlərin bronları."""
    return read(
        SELECT_BOOKING + """
        AND (b.booked_by = :employee_id
             OR EXISTS (SELECT 1 FROM trip_employees te WHERE te.trip_id = t.id AND te.employee_id = :employee_id))
        ORDER BY t.start_date, b.id
        """,
        company_id=company_id, employee_id=employee_id,
    )


def pending_bookings(company_id):
    return read(SELECT_BOOKING + " AND b.status = 'PENDING' ORDER BY t.start_date, b.id", company_id=company_id)


# ---------------------------------------------------------------------------
# Yazmaq
# ---------------------------------------------------------------------------
def check_people_free(cursor, company_id, employee_ids, start_date, end_date):
    """İşçiləri kilidləyir və həmin tarixlərdə boş olduqlarını yoxlayır.

    Kilid ona görədir ki, iki bron eyni anda göndərilsə, ikincisi birincinin nəticəsini görsün.
    """
    for employee_id in sorted(set(employee_ids)):
        found = fetch_dicts(
            cursor, "SELECT full_name FROM employees WHERE id = :id AND company_id = :company_id FOR UPDATE",
            {"id": employee_id, "company_id": company_id},
        )
        if not found:
            raise Refused("Seçilmiş işçi tapılmadı.")
        busy = fetch_dicts(
            cursor,
            """
            SELECT t.id, t.destination FROM trip_employees te JOIN trips t ON t.id = te.trip_id
            WHERE te.employee_id = :id AND t.status <> 'CANCELLED'
              AND t.start_date <= :end_date AND t.end_date >= :start_date
            """,
            {"id": employee_id, "start_date": start_date, "end_date": end_date},
        )
        if busy:
            raise Refused(f"{found[0]['full_name']} həmin tarixlərdə artıq başqa ezamiyyətdədir "
                          f"(#{busy[0]['id']} - {busy[0]['destination']}).")


def create_booking(company_id, booked_by, employee_ids, details, confirmed):
    """details: web.read_booking_form() nəticəsi. Uğurlu olsa bronun nömrəsini qaytarır."""
    origin, destination, hotel = details["origin"], details["destination"], details["hotel"]
    nights = (details["end_date"] - details["start_date"]).days
    total = nights * details["rooms"] * hotel["price"]
    visits_total = sum(visit["times"] * details["travelers"] * visit["price"] for visit in details["visits"])
    reference = "TF-" + "".join(secrets.choice(LETTERS) for _ in range(6))

    def work(cursor):
        check_people_free(cursor, company_id, employee_ids, details["start_date"], details["end_date"])
        trip_id = cursor.var(int)
        cursor.execute(
            "INSERT INTO trips (company_id, destination, purpose, start_date, end_date, budget) "
            "VALUES (:company_id, :destination, :purpose, :start_date, :end_date, :budget) RETURNING id INTO :new_id",
            {
                "company_id": company_id, "destination": destination["city"], "purpose": details["purpose"],
                "start_date": details["start_date"], "end_date": details["end_date"],
                "budget": total + visits_total + details["extra_budget"], "new_id": trip_id,
            },
        )
        trip_id = trip_id.getvalue()[0]
        for employee_id in set(employee_ids):
            cursor.execute("INSERT INTO trip_employees (trip_id, employee_id) VALUES (:trip_id, :employee_id)",
                           {"trip_id": trip_id, "employee_id": employee_id})
        cursor.execute(
            """
            INSERT INTO bookings (reference, trip_id, booked_by, origin, origin_city_id, destination_city_id,
                                  hotel_id, hotel_name, room_price, nights, rooms, travelers, status)
            VALUES (:reference, :trip_id, :booked_by, :origin, :origin_id, :destination_id,
                    :hotel_id, :hotel_name, :room_price, :nights, :rooms, :travelers, :status)
            """,
            {
                "reference": reference, "trip_id": trip_id, "booked_by": booked_by,
                "origin": origin["city"], "origin_id": origin["id"], "destination_id": destination["id"],
                "hotel_id": hotel["id"], "hotel_name": hotel["name"], "room_price": hotel["price"],
                "nights": nights, "rooms": details["rooms"], "travelers": details["travelers"],
                "status": "CONFIRMED" if confirmed else "PENDING",
            },
        )
        for visit in details["visits"]:  # gediləcək yerlər səfər planına düşür
            cursor.execute(
                "INSERT INTO trip_plans (trip_id, place_id, visit_date, quantity, people, unit_price) "
                "VALUES (:trip_id, :place_id, :visit_date, :quantity, :people, :unit_price)",
                {
                    "trip_id": trip_id, "place_id": visit["place_id"], "visit_date": visit["date"],
                    "quantity": visit["times"], "people": details["travelers"], "unit_price": visit["price"],
                },
            )
        return reference

    return transaction(work)


def lock_open(cursor, booking):
    """Bronu kilidləyir: bu arada başqası onu ləğv edibsə və ya səfər başlayıbsa, dəyişmək olmaz."""
    rows = fetch_dicts(
        cursor,
        "SELECT b.status, t.status AS trip_status FROM bookings b JOIN trips t ON t.id = b.trip_id "
        "WHERE b.id = :id FOR UPDATE",
        {"id": booking["id"]},
    )
    if not rows or rows[0]["status"] not in OPEN or rows[0]["trip_status"] != "PLANNED":
        raise Refused("Bu bron artıq dəyişmir: ləğv edilib, rədd edilib və ya səfər başlayıb.")
    return rows[0]["status"]


def update_booking(booking, details, confirmed):
    """Gediş yeri, tarix, otel, otaq, nəfər və məqsəd dəyişir. Təyinat dəyişmir: başqa şəhər yeni brondur."""
    problem = check_trip_change(
        booking["trip_id"], booking["destination"], details["start_date"], details["end_date"]
    )
    if problem:
        return False, problem
    nights = (details["end_date"] - details["start_date"]).days
    hotel = details["hotel"]

    def work(cursor):
        lock_open(cursor, booking)
        cursor.execute(
            "UPDATE trips SET purpose = :purpose, start_date = :start_date, end_date = :end_date, "
            "budget = :budget WHERE id = :id",
            {
                "purpose": details["purpose"], "start_date": details["start_date"], "end_date": details["end_date"],
                "budget": nights * details["rooms"] * hotel["price"] + details["extra_budget"],
                "id": booking["trip_id"],
            },
        )
        cursor.execute(
            """
            UPDATE bookings SET origin = :origin, origin_city_id = :origin_id, hotel_id = :hotel_id, hotel_name = :hotel_name, room_price = :room_price,
                   nights = :nights, rooms = :rooms, travelers = :travelers, status = :status
            WHERE id = :id
            """,
            {
                "origin": details["origin"]["city"], "origin_id": details["origin"]["id"],
                "hotel_id": hotel["id"], "hotel_name": hotel["name"], "room_price": hotel["price"],
                "nights": nights, "rooms": details["rooms"], "travelers": details["travelers"],
                "status": "CONFIRMED" if confirmed else "PENDING", "id": booking["id"],
            },
        )

    return transaction(work)


def close_booking(booking, status):
    """Ləğv (CANCELLED) və ya rədd (REJECTED): ezamiyyət də ləğv olunur, tarixlər boşalır."""
    def work(cursor):
        if lock_open(cursor, booking) != "PENDING" and status == "REJECTED":
            raise Refused("Bu bron artıq təsdiqlənib.")
        cursor.execute("UPDATE bookings SET status = :status WHERE id = :id", {"status": status, "id": booking["id"]})
        cursor.execute("UPDATE trips SET status = 'CANCELLED' WHERE id = :id", {"id": booking["trip_id"]})

    return transaction(work)


def confirm_booking(booking):
    def work(cursor):
        lock_open(cursor, booking)
        cursor.execute("UPDATE bookings SET status = 'CONFIRMED' WHERE id = :id", {"id": booking["id"]})

    return transaction(work)
