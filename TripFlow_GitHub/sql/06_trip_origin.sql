-- MİQRASİYA: ezamiyyətin gediş yeri. Mövcud sətirlərə toxunmur: orada boş qalır və saytda Bakı göstərilir.
-- Sayt açılanda bu faylı özü icra edir. Bronlu səfərin gediş yeri bookings.origin sütunundadır.
-- "ORA-01430: column being added already exists" yazılırsa, sütun artıq var, heç nə etmək lazım deyil.
ALTER TABLE trips ADD (origin VARCHAR2(100 CHAR));
