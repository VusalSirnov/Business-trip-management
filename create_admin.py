"""Şirkət və onun admin hesabı: python create_admin.py

E-poçt artıq varsa, yeni şirkət yaranmır: həmin hesabın parolu dəyişir (parolu unudanlar üçün).
"""
from getpass import getpass

import oracledb
from werkzeug.security import generate_password_hash

import models


def main():
    email = input("Admin e-poçtu: ").strip().lower()
    if "@" not in email:
        raise SystemExit("E-poçt düzgün deyil.")

    password = getpass("Parol (ekranda görünmür, ən azı 8 simvol): ")
    if len(password) < 8:
        raise SystemExit("Parol ən azı 8 simvol olmalıdır.")
    if password != getpass("Parolu təkrar yazın: "):
        raise SystemExit("Parollar eyni deyil.")
    password_hash = generate_password_hash(password)

    employee_id = models.find_employee_by_email(email)
    if employee_id is None:
        ok, result = models.create_company(
            input("Şirkətin adı: ").strip(), input("Adınız və soyadınız: ").strip(), email, password_hash
        )
    else:
        ok, result = models.update_password(employee_id, password_hash)
    if not ok:
        raise SystemExit(result)
    print("Hesab hazırdır.")


if __name__ == "__main__":
    try:
        main()
    except oracledb.Error as e:
        raise SystemExit(f"Oracle xətası: {e}")
