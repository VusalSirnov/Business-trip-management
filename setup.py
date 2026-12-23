"""İlk quraşdırma. Bir neçə dəfə işə salmaq olar: hazır olanı ikinci dəfə etmir.

    python setup.py

1. .env faylını yaradır (Oracle parolunu soruşur)
2. Cədvəlləri yaradır
3. Köhnə (bir şirkətli) baza varsa, soruşub onu yeniləyir
4. 425 şəhəri yazır, ilk şirkəti və onun adminini yaradır
"""
from getpass import getpass
from pathlib import Path

import oracledb

BASE = Path(__file__).parent


def write_env():
    path = BASE / ".env"
    if path.exists():
        return
    print("Oracle-a qoşulmaq üçün parol lazımdır (00_create_user.sql faylında yazdığınız).")
    password = getpass("Parol (yazanda ekranda görünmür): ")
    if not password or "'" in password:
        raise SystemExit("Parol boş ola bilməz və içində ' işarəsi olmamalıdır.")
    try:
        oracledb.connect(user="ezamiyyet", password=password, dsn="localhost:1521/orclpdb").close()
    except oracledb.Error as e:
        raise SystemExit(f"Qoşulmaq alınmadı, heç nə yazılmadı: {e}")
    path.write_text(
        f"ORACLE_USER=ezamiyyet\nORACLE_PASSWORD='{password}'\nORACLE_DSN=localhost:1521/orclpdb\n",
        encoding="utf-8",
    )


def run_sql(cursor, file_name):
    """SQL faylındakı əmrləri bir-bir icra edir. Əmr sətrin sonundakı ; ilə bitir."""
    command = []
    for line in (BASE / "sql" / file_name).read_text(encoding="utf-8").splitlines():
        if not line.strip() or line.startswith("--"):
            continue
        command.append(line)
        if line.endswith(";"):
            cursor.execute("\n".join(command)[:-1])
            command = []


def load_map(*files):
    from database import get_connection

    conn = get_connection()
    try:
        for name in files:
            run_sql(conn.cursor(), name)
        conn.commit()
    finally:
        conn.close()


def yes(question):
    return input(question + " (b/x): ").strip().lower() in ("b", "bəli", "beli")


def main():
    write_env()
    import create_admin
    import models
    import seed
    import upgrade
    from database import create_tables, fetch_all

    if upgrade.is_old():
        print("\nBu bazada bir şirkətli köhnə versiya var. Məlumat silinmir, amma yenilənəndən sonra")
        print("köhnə qovluqdakı (C:\\ezamiyyet) sayt bu baza ilə işləməyəcək.")
        if not yes("Baza yenilənsin?"):
            raise SystemExit("Heç nə dəyişmədi.")
        upgrade.upgrade(input("Şirkətinizin adı: ").strip() or "Şirkətim")
        print("Baza yeniləndi.")

    # Səfər planı ilk dəfə qurulur: oteli və restoranı olmayan şəhərlərə nümunə məkanlar da lazımdır.
    first_plan = fetch_all("SELECT COUNT(*) FROM user_tables WHERE table_name = 'TRIP_PLANS'")[0][0] == 0
    create_tables()
    if fetch_all("SELECT COUNT(*) FROM cities")[0][0] == 0:
        load_map("01_cities.sql", "02_places.sql")
        print("Şəhərlər və binalar əlavə olundu.")
    if first_plan:
        load_map("04_plan_places.sql")
        print("Səfər planı hazırdır.")
    if not models.has_admin():
        print("\nİlk şirkət və onun admini. E-poçtu və parolu özünüz seçin.")
        create_admin.main()
        if yes("Nümunə işçilər və ezamiyyətlər əlavə olunsun?"):
            seed.main(models.get_companies()[0][0])


if __name__ == "__main__":
    try:
        main()
    except oracledb.Error as e:
        raise SystemExit(f"Oracle xətası: {e}")
