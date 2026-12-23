"""Bir şirkətli köhnə bazanı çox şirkətli edir. setup.py özü çağırır.

Heç nə silinmir: köhnə işçilər və ezamiyyətlər birinci şirkətə bağlanır.
Yarıda kəsilsə, yenidən işə salmaq olar: edilmiş addım ikinci dəfə edilmir.
"""
import re
from pathlib import Path

import oracledb

from database import TABLES, fetch_all, get_connection
from models import new_invite_code

# cədvəl və ya indeks var, sütun var, NOT NULL-dur, açar var, köhnə indeks yoxdur
ALREADY_DONE = {955, 1430, 1442, 2275, 1418}


def is_old():
    """Köhnə indeks yalnız bir şirkətli bazada var. Yeniləmə onu ən sonda silir."""
    return fetch_all("SELECT COUNT(*) FROM user_indexes WHERE index_name = 'PLACES_NAME_UX'")[0][0] > 0


def sample_names():
    """Ümumi nümunə məkanların adları. Qalan məkanları istifadəçi özü əlavə edib."""
    text = (Path(__file__).parent / "sql" / "02_places.sql").read_text(encoding="utf-8")
    lines = [line for line in text.splitlines() if re.match(r"\s*SELECT \d+", line)]
    return {name.replace("''", "'") for line in lines for name in re.findall(r"'((?:[^']|'')*)'", line)}


def upgrade(company_name):
    conn = get_connection()
    cursor = conn.cursor()

    def step(ddl):
        try:
            cursor.execute(ddl)
        except oracledb.DatabaseError as e:
            if e.args[0].code not in ALREADY_DONE:
                raise

    try:
        step(TABLES[0])  # companies
        for table in ("places", "employees", "trips"):
            step(f"ALTER TABLE {table} ADD (company_id NUMBER)")
        cursor.execute("SELECT MIN(id) FROM companies")
        company_id = cursor.fetchone()[0]
        if company_id is None:
            new_id = cursor.var(int)
            cursor.execute(
                "INSERT INTO companies (name, invite_code) VALUES (:name, :code) RETURNING id INTO :new_id",
                {"name": company_name, "code": new_invite_code(), "new_id": new_id},
            )
            company_id = new_id.getvalue()[0]
            samples = sample_names()
            cursor.execute("SELECT id, name FROM places")
            for place_id, name in cursor.fetchall():
                if name not in samples:
                    cursor.execute("UPDATE places SET company_id = :c WHERE id = :id", {"c": company_id, "id": place_id})
        for table in ("employees", "trips"):
            cursor.execute(f"UPDATE {table} SET company_id = :c WHERE company_id IS NULL", {"c": company_id})
        conn.commit()
        for table in ("employees", "trips"):
            step(f"ALTER TABLE {table} MODIFY (company_id NOT NULL)")
        for table in ("employees", "trips", "places"):
            step(f"ALTER TABLE {table} ADD CONSTRAINT fk_{table}_company FOREIGN KEY (company_id) REFERENCES companies (id)")
        step("DROP INDEX places_name_ux")  # yenisini create_tables() yaradır: şirkəti də nəzərə alır
    finally:
        conn.rollback()
        conn.close()
    return company_id
