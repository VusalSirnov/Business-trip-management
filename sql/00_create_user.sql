-- Yeni sistem üçün ayrıca Oracle istifadəçisi. Köhnə TRIPFLOW istifadəçisinə toxunmur.
-- SQL Developer-də SYSTEM kimi ORCLPDB servisinə qoşulub bir dəfə F5 ilə icra edin.
-- Əvvəl SIZIN_PAROLUNUZ sözünü öz parolunuzla əvəz edin. Eyni parolu setup.py soruşacaq.

CREATE USER ezamiyyet IDENTIFIED BY "SIZIN_PAROLUNUZ"
  DEFAULT TABLESPACE users
  QUOTA 100M ON users;

GRANT CREATE SESSION, CREATE TABLE, CREATE SEQUENCE TO ezamiyyet;
