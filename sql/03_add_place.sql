-- Otel, market, restoran və tanınmış yerləri SQL Developer-dən idarə etmək. EZAMIYYET istifadəçisi ilə qoşulun.
-- Hər əmrin üstünə kursoru qoyub Ctrl+Enter basın, sonda COMMIT edin.
-- COMMIT-dən sonra açıq şəhər səhifəsi binanı təxminən 5 saniyəyə özü göstərir.

-- 1. Şəhərlərin adları və id-ləri
SELECT id, city, country FROM cities ORDER BY country, city;

-- 2. Yeni otel. Koordinat yazmağa ehtiyac yoxdur: sayt boş yer tapıb bazaya yazır.
-- place_type yalnız kiçik hərflə: 'hotel', 'market', 'restaurant' və ya 'landmark' (tanınmış yer).
-- "1 row inserted" yazılmalıdır. 0 yazılırsa, şəhərin adı bazadakı kimi deyil.
INSERT INTO places (city_id, name, place_type, address, price_info)
SELECT id, 'Boğaz Otel', 'hotel', 'Sahil küçəsi 5', '150 AZN / gecə'
FROM cities
WHERE city = 'İstanbul';

COMMIT;

-- 2a. Market: eyni qayda, yalnız place_type dəyişir.
INSERT INTO places (city_id, name, place_type, address, price_info)
SELECT id, 'Boğaz Market', 'market', 'Sahil küçəsi 7', 'Hər gün 08:00–22:00'
FROM cities
WHERE city = 'İstanbul';

-- 2b. Tanınmış yer: variant 3D görünüşü seçir. Boş qalsa, sayt onu addan tapır
-- ("... məscidi" → mosque, "... körpüsü" → bridge), tapmasa abidə sütunu qoyur.
-- Mümkün variantlar:
--   qiz_qalasi (Qız qalası), shirvanshah (Şirvanşahlar sarayı), khan_palace (Xan sarayı),
--   flame_towers (Alov qüllələri), mosque (Məscid), madrasa (Mədrəsə), tomb_tower (Türbə, qüllə),
--   mausoleum (Günbəzli məqbərə), fortress (Qala divarları), castle (Qəsr), palace (Saray), church (Kilsə),
--   cathedral (Qotik kafedral), orthodox (Pravoslav kafedralı), dome (Günbəzli bina),
--   greek_temple (Antik məbəd), colosseum (Amfiteatr, stadion), arch (Tağ), gate (Sütunlu darvaza),
--   clock_tower (Saat qülləsi), leaning_tower (Əyri qüllə), lighthouse (Mayak), tv_tower (Teleqüllə),
--   eiffel (Dəmir qüllə), skyscraper (Göydələn), twin_towers (Qoşa göydələn), marina_bay (Üç qülləli otel),
--   modern_museum (Müasir muzey), opera_sails (Yelkənli opera), atomium (Atom abidəsi), wheel (Şeytan çarxı),
--   windmill (Yel dəyirmanı), bridge (Körpü), monument (Abidə sütunu), statue (Heykəl),
--   christ (Əlləri açıq heykəl), pagoda (Paqoda), asian_temple (Asiya sarayı, məbədi), stupa (Stupa),
--   gopuram (Hind məbədi), pyramid (Ehram), step_pyramid (Pilləli ehram)
INSERT INTO places (city_id, name, place_type, variant, address)
SELECT id, 'Boğaz mayakı', 'landmark', 'lighthouse', 'Sahil küçəsi 9'
FROM cities
WHERE city = 'İstanbul';

COMMIT;

-- 3. Otel və binası: model doludursa, bina qurulub.
SELECT p.id, d.city, p.name, p.latitude, p.longitude, p.rotation, p.model
FROM places p
JOIN cities d ON d.id = p.city_id
WHERE p.name = 'Boğaz Otel';

-- 4. Dəyişmək: bina öz yerində qalır, adı və qiyməti yenilənir.
UPDATE places
SET name = 'Boğaz Palas', price_info = '180 AZN / gecə'
WHERE name = 'Boğaz Otel';

COMMIT;

-- 5. Başqa şəhərə keçirmək: bina köhnə şəhərdən çıxır, yenisində boş yer alır.
UPDATE places
SET city_id = (SELECT id FROM cities WHERE city = 'Dubay')
WHERE name = 'Boğaz Palas';

COMMIT;

-- 6. Yerini özünüz seçmək (istəyə bağlı): 0.001 dərəcə səhnədə 3 addımdır.
-- model = NULL sayta "yeri yoxla" deməkdir: yer tutulubsa və ya şəhərdən kənardırsa, sayt başqasını seçir.
UPDATE places p
SET (latitude, longitude) = (SELECT d.latitude + 0.008, d.longitude + 0.008
                             FROM cities d WHERE d.id = p.city_id),
    rotation = 0,
    model = NULL
WHERE name = 'Boğaz Palas';

COMMIT;

-- 7. Silmək: binası da səhnədən çıxır.
DELETE FROM places WHERE name IN ('Boğaz Palas', 'Boğaz Market', 'Boğaz mayakı');

COMMIT;
