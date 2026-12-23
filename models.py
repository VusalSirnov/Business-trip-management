import secrets
from datetime import timedelta

import oracledb

from database import _error_text, fetch_all, execute_write, get_connection, insert_returning_id

# Bazada ingiliscə saxlanılır, istifadəçiyə Azərbaycanca göstərilir.
STATUSES = {
    "PLANNED": "Planlaşdırılıb",
    "ONGOING": "Davam edir",
    "COMPLETED": "Tamamlanıb",
    "CANCELLED": "Ləğv edilib",
}

DEFAULT_ORIGIN = "Bakı"  # gediş yeri seçilməyibsə

CATEGORIES = {
    "TRANSPORT": "Nəqliyyat",
    "HOTEL": "Otel",
    "FOOD": "Yemək",
    "OTHER": "Digər",
}


# ---------------------------------------------------------------------------
# Şirkətlər
# ---------------------------------------------------------------------------
# Hər şirkət yalnız öz məlumatını görür: aşağıdakı sorğular company_id ilə məhdudlaşır.
def new_invite_code():
    return secrets.token_urlsafe(12)


def create_company(name, full_name, email, password_hash):
    """Şirkəti, sahibini və onun admin hesabını birlikdə yaradır: ya üçü də yazılır, ya heç biri."""
    conn = get_connection()
    cursor = conn.cursor()
    try:
        company_id, employee_id = cursor.var(int), cursor.var(int)
        cursor.execute(
            "INSERT INTO companies (name, invite_code) VALUES (:name, :code) RETURNING id INTO :new_id",
            {"name": name, "code": new_invite_code(), "new_id": company_id},
        )
        cursor.execute(
            "INSERT INTO employees (company_id, full_name, job_title, email) "
            "VALUES (:company_id, :full_name, 'Admin', :email) RETURNING id INTO :new_id",
            {"company_id": company_id.getvalue()[0], "full_name": full_name,
             "email": email, "new_id": employee_id},
        )
        cursor.execute(
            "INSERT INTO accounts (employee_id, password_hash, is_admin) VALUES (:id, :hash, 1)",
            {"id": employee_id.getvalue()[0], "hash": password_hash},
        )
        conn.commit()
        return True, employee_id.getvalue()[0]
    except oracledb.DatabaseError as e:
        conn.rollback()
        return False, _error_text(e)
    finally:
        cursor.close()
        conn.close()


def get_companies():
    return fetch_all("SELECT id, name FROM companies ORDER BY id")


def get_company_by_code(code):
    """Dəvət linkindəki koda görə (id, ad) qaytarır, kod səhvdirsə None."""
    rows = fetch_all("SELECT id, name FROM companies WHERE invite_code = :code", {"code": code})
    return rows[0] if rows else None


def get_invite_code(company_id):
    return fetch_all("SELECT invite_code FROM companies WHERE id = :id", {"id": company_id})[0][0]


def renew_invite_code(company_id):
    return execute_write(
        "UPDATE companies SET invite_code = :code WHERE id = :id",
        {"code": new_invite_code(), "id": company_id},
    )


# ---------------------------------------------------------------------------
# İşçilər
# ---------------------------------------------------------------------------
def add_employee(company_id, full_name, job_title, department, email):
    return insert_returning_id(
        "INSERT INTO employees (company_id, full_name, job_title, department, email) "
        "VALUES (:company_id, :full_name, :job_title, :department, :email)",
        {
            "company_id": company_id,
            "full_name": full_name,
            "job_title": job_title or None,
            "department": department or None,
            "email": email or None,
        },
    )


def get_employees(company_id):
    return fetch_all(
        "SELECT id, full_name, job_title, department, email "
        "FROM employees WHERE company_id = :company_id ORDER BY id",
        {"company_id": company_id},
    )


def delete_employee(company_id, employee_id):
    ok, result = execute_write(
        "DELETE FROM employees WHERE id = :id AND company_id = :company_id",
        {"id": employee_id, "company_id": company_id},
    )
    if ok and result == 0:
        return False, "Bu ID ilə işçi tapılmadı."
    return ok, result


# ---------------------------------------------------------------------------
# Saytın giriş hesabları
# ---------------------------------------------------------------------------
def add_account(employee_id, password_hash, is_admin=False):
    return execute_write(
        "INSERT INTO accounts (employee_id, password_hash, is_admin) "
        "VALUES (:employee_id, :password_hash, :is_admin)",
        {
            "employee_id": employee_id,
            "password_hash": password_hash,
            "is_admin": 1 if is_admin else 0,
        },
    )


def update_password(employee_id, password_hash):
    ok, result = execute_write(
        "UPDATE accounts SET password_hash = :password_hash WHERE employee_id = :id",
        {"password_hash": password_hash, "id": employee_id},
    )
    if ok and result == 0:
        return False, "Hesab tapılmadı."
    return ok, result


def delete_account(employee_id):
    return execute_write(
        "DELETE FROM accounts WHERE employee_id = :id", {"id": employee_id}
    )


def get_account(employee_id):
    """(işçi ID, ad, admin?, parolun hash-i, şirkət ID, şirkətin adı) qaytarır, hesab yoxdursa None."""
    rows = fetch_all(
        """
        SELECT e.id, e.full_name, a.is_admin, a.password_hash, c.id, c.name
        FROM accounts a
        JOIN employees e ON e.id = a.employee_id
        JOIN companies c ON c.id = e.company_id
        WHERE e.id = :id
        """,
        {"id": employee_id},
    )
    return rows[0] if rows else None


def get_login(email):
    """(işçi ID, parolun hash-i) qaytarır, hesab yoxdursa None."""
    rows = fetch_all(
        """
        SELECT e.id, a.password_hash
        FROM accounts a
        JOIN employees e ON e.id = a.employee_id
        WHERE LOWER(e.email) = :email
        """,
        {"email": email.lower()},
    )
    return rows[0] if rows else None


def find_employee_by_email(email):
    rows = fetch_all(
        "SELECT id FROM employees WHERE LOWER(email) = :email",
        {"email": email.lower()},
    )
    return rows[0][0] if rows else None


def has_admin():
    return fetch_all("SELECT COUNT(*) FROM accounts WHERE is_admin = 1")[0][0] > 0


# ---------------------------------------------------------------------------
# Ezamiyyətlər
# ---------------------------------------------------------------------------
def add_trip(company_id, destination, purpose, start_date, end_date, budget, origin=DEFAULT_ORIGIN):
    return insert_returning_id(
        "INSERT INTO trips (company_id, origin, destination, purpose, start_date, end_date, budget) "
        "VALUES (:company_id, :origin, :destination, :purpose, :start_date, :end_date, :budget)",
        {
            "origin": origin,
            "company_id": company_id,
            "destination": destination,
            "purpose": purpose or None,
            "start_date": start_date,
            "end_date": end_date,
            "budget": budget,
        },
    )


def get_trips(company_id):
    return fetch_all(
        """
        SELECT t.id, t.destination, t.purpose, t.start_date, t.end_date,
               t.budget, t.status,
               (SELECT COUNT(*) FROM trip_employees te WHERE te.trip_id = t.id)
        FROM trips t
        WHERE t.company_id = :company_id
        ORDER BY t.start_date, t.id
        """,
        {"company_id": company_id},
    )


def get_trip(company_id, trip_id):
    """Bir ezamiyyəti qaytarır, tapılmasa (və ya başqa şirkətindirsə) None."""
    rows = fetch_all(
        "SELECT id, destination, purpose, start_date, end_date, budget, status, NVL(origin, :default_origin) "
        "FROM trips WHERE id = :id AND company_id = :company_id",
        {"id": trip_id, "company_id": company_id, "default_origin": DEFAULT_ORIGIN},
    )
    return rows[0] if rows else None


def get_employee_trip_ids(employee_id):
    rows = fetch_all(
        "SELECT trip_id FROM trip_employees WHERE employee_id = :id",
        {"id": employee_id},
    )
    return {row[0] for row in rows}


def find_date_conflict(trip_id, start_date, end_date):
    """Bu tarixlərdə ezamiyyətin hansı işçisi başqa ezamiyyətdədir? Yoxdursa None."""
    rows = fetch_all(
        """
        SELECT e.full_name, t2.id, t2.destination
        FROM trip_employees mine
        JOIN trip_employees other ON other.employee_id = mine.employee_id
        JOIN trips t2 ON t2.id = other.trip_id
        JOIN employees e ON e.id = mine.employee_id
        WHERE mine.trip_id = :trip_id
          AND t2.id <> mine.trip_id
          AND t2.status <> 'CANCELLED'
          AND t2.start_date <= :end_date
          AND t2.end_date >= :start_date
        """,
        {"trip_id": trip_id, "start_date": start_date, "end_date": end_date},
    )
    if not rows:
        return None
    return f"{rows[0][0]} həmin tarixlərdə artıq başqa ezamiyyətdədir (#{rows[0][1]} - {rows[0][2]})."


def check_trip_change(trip_id, destination, start_date, end_date):
    """Yeni yer və tarixlər qaydaları pozursa, səbəbini qaytarır, pozmursa None."""
    conflict = find_date_conflict(trip_id, start_date, end_date)
    if conflict:
        return conflict
    outside = fetch_all(
        "SELECT COUNT(*) FROM expenses WHERE trip_id = :id "
        "AND (expense_date < :start_date OR expense_date > :end_date)",
        {"id": trip_id, "start_date": start_date, "end_date": end_date},
    )
    if outside[0][0]:
        return "Yazılmış xərclər yeni tarixlərdən kənarda qalır."
    return check_plan_after_edit(trip_id, destination, start_date, end_date)


def update_trip(trip_id, destination, purpose, start_date, end_date, budget, origin=DEFAULT_ORIGIN):
    """Ezamiyyəti dəyişir. Tarix qaydaları yeni tarixlər üçün də yoxlanılır."""
    problem = check_trip_change(trip_id, destination, start_date, end_date)
    if problem:
        return False, problem
    return execute_write(
        "UPDATE trips SET origin = :origin, destination = :destination, purpose = :purpose, "
        "start_date = :start_date, end_date = :end_date, budget = :budget "
        "WHERE id = :id",
        {
            "destination": destination,
            "purpose": purpose or None,
            "start_date": start_date,
            "end_date": end_date,
            "budget": budget,
            "origin": origin,
            "id": trip_id,
        },
    )


def update_trip_status(company_id, trip_id, status):
    trip = get_trip(company_id, trip_id)
    if trip is None:
        return False, "Bu ID ilə ezamiyyət tapılmadı."
    booking = booking_status(trip_id)
    if booking in ("CANCELLED", "REJECTED") and status != "CANCELLED":
        return False, "Bronu ləğv və ya rədd edilmiş səfər geri qaytarılmır. Yeni bron edin."
    if booking == "PENDING" and status in ("ONGOING", "COMPLETED"):
        return False, "Bron hələ təsdiqlənməyib. Əvvəl onu təsdiqləyin."
    if trip[6] == "CANCELLED" and status != "CANCELLED":
        # Ləğv edilmiş ezamiyyət geri qaytarılır: işçilər bu arada başqa yerə təyin oluna bilərdi
        conflict = find_date_conflict(trip_id, trip[3], trip[4])
        if conflict:
            return False, conflict
    if booking and status == "CANCELLED":
        ok, result = execute_write(
            "UPDATE bookings SET status = 'CANCELLED' WHERE trip_id = :id AND status IN ('PENDING', 'CONFIRMED')",
            {"id": trip_id},
        )
        if not ok:
            return ok, result
    return execute_write(
        "UPDATE trips SET status = :status WHERE id = :id",
        {"status": status, "id": trip_id},
    )


def booking_status(trip_id):
    """Ezamiyyət bronla yaranıbsa, bronun statusu, yoxsa None."""
    rows = fetch_all("SELECT status FROM bookings WHERE trip_id = :id", {"id": trip_id})
    return rows[0][0] if rows else None


def delete_trip(trip_id):
    ok, result = execute_write("DELETE FROM trips WHERE id = :id", {"id": trip_id})
    if ok and result == 0:
        return False, "Bu ID ilə ezamiyyət tapılmadı."
    return ok, result


# ---------------------------------------------------------------------------
# İşçilərin ezamiyyətə təyin edilməsi
# ---------------------------------------------------------------------------
def assign_employee(trip_id, employee_id):
    # Şirkəti eyni olmayan işçi və ezamiyyət burada tapılmır
    trip = fetch_all(
        """
        SELECT t.status
        FROM trips t
        JOIN employees e ON e.company_id = t.company_id
        WHERE t.id = :trip_id AND e.id = :employee_id
        """,
        {"trip_id": trip_id, "employee_id": employee_id},
    )
    if not trip:
        return False, "Bu ID ilə ezamiyyət və ya işçi tapılmadı."
    if trip[0][0] in ("COMPLETED", "CANCELLED"):
        return False, "Tamamlanmış və ya ləğv edilmiş ezamiyyətə işçi əlavə etmək olmaz."

    # Biznes qaydası: işçi eyni vaxta düşən iki ezamiyyətdə ola bilməz.
    conflict = fetch_all(
        """
        SELECT t2.id, t2.destination
        FROM trip_employees te
        JOIN trips t2 ON t2.id = te.trip_id
        JOIN trips t1 ON t1.id = :trip_id
        WHERE te.employee_id = :employee_id
          AND t2.id <> t1.id
          AND t2.status <> 'CANCELLED'
          AND t2.start_date <= t1.end_date
          AND t2.end_date >= t1.start_date
        """,
        {"trip_id": trip_id, "employee_id": employee_id},
    )
    if conflict:
        return False, (
            f"İşçi həmin tarixlərdə artıq başqa ezamiyyətdədir "
            f"(#{conflict[0][0]} - {conflict[0][1]})."
        )

    return execute_write(
        "INSERT INTO trip_employees (trip_id, employee_id) "
        "VALUES (:trip_id, :employee_id)",
        {"trip_id": trip_id, "employee_id": employee_id},
    )


def get_trip_employees(trip_id):
    return fetch_all(
        """
        SELECT e.id, e.full_name, e.job_title, e.department
        FROM trip_employees te
        JOIN employees e ON e.id = te.employee_id
        WHERE te.trip_id = :trip_id
        ORDER BY e.full_name
        """,
        {"trip_id": trip_id},
    )


# ---------------------------------------------------------------------------
# Xərclər
# ---------------------------------------------------------------------------
def add_expense(trip_id, employee_id, category, amount, expense_date, note):
    trip = fetch_all(
        "SELECT start_date, end_date, status FROM trips WHERE id = :id",
        {"id": trip_id},
    )
    if not trip:
        return False, "Bu ID ilə ezamiyyət tapılmadı."
    start_date, end_date, status = trip[0]
    if status == "CANCELLED":
        return False, "Ləğv edilmiş ezamiyyətə xərc əlavə etmək olmaz."
    if booking_status(trip_id) == "PENDING":
        return False, "Bron hələ təsdiqlənməyib. Xərc təsdiqdən sonra yazılır."
    if not (start_date.date() <= expense_date <= end_date.date()):
        return False, "Xərcin tarixi ezamiyyətin tarixləri arasında olmalıdır."

    return insert_returning_id(
        "INSERT INTO expenses (trip_id, employee_id, category, amount, expense_date, note) "
        "VALUES (:trip_id, :employee_id, :category, :amount, :expense_date, :note)",
        {
            "trip_id": trip_id,
            "employee_id": employee_id,
            "category": category,
            "amount": amount,
            "expense_date": expense_date,
            "note": note or None,
        },
    )


def delete_expense(trip_id, expense_id):
    return execute_write(
        "DELETE FROM expenses WHERE id = :id AND trip_id = :trip_id",
        {"id": expense_id, "trip_id": trip_id},
    )


def get_trip_expenses(trip_id):
    return fetch_all(
        """
        SELECT x.id, e.full_name, x.category, x.amount, x.expense_date, x.note,
               x.employee_id
        FROM expenses x
        JOIN employees e ON e.id = x.employee_id
        WHERE x.trip_id = :trip_id
        ORDER BY x.expense_date, x.id
        """,
        {"trip_id": trip_id},
    )


# ---------------------------------------------------------------------------
# Səfər planı
# ---------------------------------------------------------------------------
def get_plan(trip_id):
    return fetch_all(
        """
        SELECT tp.id, p.name, p.place_type, tp.visit_date, tp.quantity, tp.people, tp.unit_price,
               tp.quantity * tp.people * tp.unit_price AS total
        FROM trip_plans tp
        JOIN places p ON p.id = tp.place_id
        WHERE tp.trip_id = :trip_id
        ORDER BY tp.visit_date, tp.id
        """,
        {"trip_id": trip_id},
    )


def add_plan_item(trip_id, place_id, visit_date, quantity, people, unit_price):
    trip = fetch_all(
        "SELECT start_date, end_date, status FROM trips WHERE id = :id", {"id": trip_id}
    )
    place = fetch_all("SELECT place_type FROM places WHERE id = :id", {"id": place_id})
    if not trip or not place:
        return False, "Ezamiyyət və ya məkan tapılmadı."
    start_date, end_date, status = trip[0]
    if status in ("COMPLETED", "CANCELLED"):
        return False, "Tamamlanmış və ya ləğv edilmiş ezamiyyətin planı dəyişmir."
    # Oteldə sonuncu gecə də ezamiyyətin içində olmalıdır
    last_date = visit_date + timedelta(days=quantity - 1) if place[0][0] == "hotel" else visit_date
    if visit_date < start_date.date() or last_date > end_date.date():
        return False, "Plandakı günlər ezamiyyətin tarixləri arasında olmalıdır."
    return insert_returning_id(
        "INSERT INTO trip_plans (trip_id, place_id, visit_date, quantity, people, unit_price) "
        "VALUES (:trip_id, :place_id, :visit_date, :quantity, :people, :unit_price)",
        {
            "trip_id": trip_id, "place_id": place_id, "visit_date": visit_date,
            "quantity": quantity, "people": people, "unit_price": unit_price,
        },
    )


def delete_plan_item(trip_id, item_id):
    return execute_write(
        "DELETE FROM trip_plans WHERE id = :id AND trip_id = :trip_id",
        {"id": item_id, "trip_id": trip_id},
    )


def check_plan_after_edit(trip_id, destination, start_date, end_date):
    """Ezamiyyətin yeri və ya tarixi dəyişəndə plan yararsız qalırsa, səbəbini qaytarır."""
    rows = fetch_all(
        """
        SELECT t.destination,
               COUNT(CASE WHEN tp.visit_date < :start_date
                            OR tp.visit_date + DECODE(p.place_type, 'hotel', tp.quantity - 1, 0) > :end_date
                          THEN 1 END)
        FROM trip_plans tp
        JOIN trips t ON t.id = tp.trip_id
        JOIN places p ON p.id = tp.place_id
        WHERE tp.trip_id = :id
        GROUP BY t.destination
        """,
        {"id": trip_id, "start_date": start_date, "end_date": end_date},
    )
    if rows and rows[0][0] != destination:
        return "Səfər planında əvvəlki şəhərin yerləri var. Əvvəl onları plandan silin."
    if rows and rows[0][1]:
        return "Səfər planı yeni tarixlərdən kənarda qalır. Əvvəl onu düzəldin."
    return None


# ---------------------------------------------------------------------------
# Hesabatlar (JOIN, GROUP BY, SUM, COUNT)
# ---------------------------------------------------------------------------
def budget_report(company_id):
    """Hər ezamiyyət üçün: büdcə, faktiki xərc, qalıq."""
    return fetch_all(
        """
        SELECT t.id, t.destination, t.budget, NVL(SUM(x.amount), 0) AS spent
        FROM trips t
        LEFT JOIN expenses x ON x.trip_id = t.id
        WHERE t.company_id = :company_id
        GROUP BY t.id, t.destination, t.budget
        ORDER BY t.id
        """,
        {"company_id": company_id},
    )


def expenses_by_category(company_id):
    return fetch_all(
        """
        SELECT x.category, SUM(x.amount)
        FROM expenses x
        JOIN trips t ON t.id = x.trip_id
        WHERE t.company_id = :company_id
        GROUP BY x.category
        ORDER BY SUM(x.amount) DESC
        """,
        {"company_id": company_id},
    )


def trips_by_status(company_id):
    return fetch_all(
        "SELECT status, COUNT(*) FROM trips WHERE company_id = :company_id "
        "GROUP BY status ORDER BY COUNT(*) DESC",
        {"company_id": company_id},
    )


def employee_summary(company_id):
    """Hər işçi üçün: ezamiyyət sayı və ümumi xərc."""
    return fetch_all(
        """
        SELECT e.id, e.full_name,
               (SELECT COUNT(*) FROM trip_employees te
                 WHERE te.employee_id = e.id) AS trip_count,
               (SELECT NVL(SUM(x.amount), 0) FROM expenses x
                 WHERE x.employee_id = e.id) AS total_spent
        FROM employees e
        WHERE e.company_id = :company_id
        ORDER BY e.id
        """,
        {"company_id": company_id},
    )
