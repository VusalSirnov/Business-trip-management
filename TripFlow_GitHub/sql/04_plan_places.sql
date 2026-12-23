-- Oteli və ya restoranı olmayan şəhərlərə NÜMUNƏ (uydurma) məkanlar əlavə edir ki, hər şəhərə səfər planı qurulsun.
-- setup.py onu bir dəfə, trip_plans cədvəli yaranarkən icra edir. Mövcud sətirlər dəyişmir.

INSERT INTO places (city_id, name, place_type, address, price_info)
SELECT c.id, n.name, 'restaurant', 'Bazar küçəsi ' || (MOD(c.id * 7, 50) + n.house) || ', ' || c.city,
       (20 + MOD(c.id * 3, 6) * 5 + n.extra) || ' AZN / nəfər'
FROM cities c
CROSS JOIN (
  SELECT 'Dad Restoranı' AS name, 1 AS house, 10 AS extra FROM dual UNION ALL
  SELECT 'Ləzzət Bistro', 9, 0 FROM dual
) n
WHERE NOT EXISTS (SELECT 1 FROM places p WHERE p.city_id = c.id AND p.company_id IS NULL AND p.place_type = 'restaurant')
  AND NOT EXISTS (SELECT 1 FROM places p WHERE p.city_id = c.id AND p.company_id IS NULL AND LOWER(p.name) = LOWER(n.name));

INSERT INTO places (city_id, name, place_type, address, price_info)
SELECT c.id, n.name, 'hotel', 'Mərkəzi küçə ' || (MOD(c.id * 7, 50) + n.house) || ', ' || c.city,
       (120 + MOD(c.id * 3, 8) * 10 + n.extra) || ' AZN / gecə'
FROM cities c
CROSS JOIN (
  SELECT 'Mavi Körfəz Otel' AS name, 1 AS house, 90 AS extra FROM dual UNION ALL
  SELECT 'Forum Otel', 9, 0 FROM dual
) n
WHERE NOT EXISTS (SELECT 1 FROM places p WHERE p.city_id = c.id AND p.company_id IS NULL AND p.place_type = 'hotel')
  AND NOT EXISTS (SELECT 1 FROM places p WHERE p.city_id = c.id AND p.company_id IS NULL AND LOWER(p.name) = LOWER(n.name));
