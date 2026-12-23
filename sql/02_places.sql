-- Şəhərlərin məkanları: 1677 sətir (470 tanınmış yer, 665 otel, 425 market, 117 restoran).
-- 01_cities.sql-dən sonra bir dəfə F5 ilə icra edin.
-- Tanınmış yerlərin adı realdır, 3D görünüşü sadələşdirilib. Otel, market və restoranlar NÜMUNƏDİR (uydurma).
-- Koordinat yazılmır: şəhər açılanda sayt hər bina üçün yoldan kənar boş yer tapıb bazaya yazır.
-- Eyni adlı məkan varsa, ikinci dəfə əlavə olunmur. Sildiyiniz məkan isə faylı təkrar icra etsəniz, qayıdar.

INSERT INTO places (city_id, name, place_type, variant, address, price_info)
SELECT d.id, n.name, n.place_type, n.variant, n.address, n.price_info
FROM (
  SELECT 1 AS seq, 'Bakı' AS city, 'Azərbaycan' AS country, 'Qız qalası' AS name, 'landmark' AS place_type, 'qiz_qalasi' AS variant, 'Bakı, Azərbaycan' AS address, NULL AS price_info FROM dual UNION ALL
  SELECT 2, 'Bakı', 'Azərbaycan', 'Şirvanşahlar sarayı', 'landmark', 'shirvanshah', 'Bakı, Azərbaycan', NULL FROM dual UNION ALL
  SELECT 3, 'Bakı', 'Azərbaycan', 'Alov qüllələri', 'landmark', 'flame_towers', 'Bakı, Azərbaycan', NULL FROM dual UNION ALL
  SELECT 4, 'Bakı', 'Azərbaycan', 'Heydər Əliyev Mərkəzi', 'landmark', 'modern_museum', 'Bakı, Azərbaycan', NULL FROM dual UNION ALL
  SELECT 5, 'Bakı', 'Azərbaycan', 'Dalğa Otel', 'hotel', NULL, 'Mərkəzi küçə 39, Bakı', '160 AZN / gecə' FROM dual UNION ALL
  SELECT 6, 'Bakı', 'Azərbaycan', 'Kompas Otel', 'hotel', NULL, 'Vağzal küçəsi 9, Bakı', '80 AZN / gecə' FROM dual UNION ALL
  SELECT 7, 'Bakı', 'Azərbaycan', 'Gündəlik Market', 'market', NULL, 'Bazar küçəsi 12, Bakı', 'Hər gün 08:00–22:00' FROM dual UNION ALL
  SELECT 8, 'Sumqayıt', 'Azərbaycan', 'Sülh göyərçini abidəsi', 'landmark', 'monument', 'Sumqayıt, Azərbaycan', NULL FROM dual UNION ALL
  SELECT 9, 'Sumqayıt', 'Azərbaycan', 'Mavi Körfəz Otel', 'hotel', NULL, 'Mərkəzi küçə 34, Sumqayıt', '130 AZN / gecə' FROM dual UNION ALL
  SELECT 10, 'Sumqayıt', 'Azərbaycan', 'Məhəllə Marketi', 'market', NULL, 'Bazar küçəsi 23, Sumqayıt', 'Hər gün 08:00–22:00' FROM dual UNION ALL
  SELECT 11, 'Gəncə', 'Azərbaycan', 'Cavad xan türbəsi', 'landmark', 'tomb_tower', 'Gəncə, Azərbaycan', NULL FROM dual UNION ALL
  SELECT 12, 'Gəncə', 'Azərbaycan', 'Şah Abbas məscidi', 'landmark', 'mosque', 'Gəncə, Azərbaycan', NULL FROM dual UNION ALL
  SELECT 13, 'Gəncə', 'Azərbaycan', 'Çayqırağı Otel', 'hotel', NULL, 'Mərkəzi küçə 14, Gəncə', '145 AZN / gecə' FROM dual UNION ALL
  SELECT 14, 'Gəncə', 'Azərbaycan', 'Ulduz Otel', 'hotel', NULL, 'Vağzal küçəsi 25, Gəncə', '105 AZN / gecə' FROM dual UNION ALL
  SELECT 15, 'Gəncə', 'Azərbaycan', 'Məhəllə Marketi', 'market', NULL, 'Bazar küçəsi 13, Gəncə', 'Hər gün 08:00–22:00' FROM dual UNION ALL
  SELECT 16, 'Şəki', 'Azərbaycan', 'Şəki xan sarayı', 'landmark', 'khan_palace', 'Şəki, Azərbaycan', NULL FROM dual UNION ALL
  SELECT 17, 'Şəki', 'Azərbaycan', 'Şəki karvansarası', 'landmark', 'madrasa', 'Şəki, Azərbaycan', NULL FROM dual UNION ALL
  SELECT 18, 'Şəki', 'Azərbaycan', 'Zirvə Otel', 'hotel', NULL, 'Mərkəzi küçə 11, Şəki', '155 AZN / gecə' FROM dual UNION ALL
  SELECT 19, 'Şəki', 'Azərbaycan', 'Ləzzət Bistro', 'restaurant', NULL, 'Bazar küçəsi 27, Şəki', '20 AZN / nəfər' FROM dual UNION ALL
  SELECT 20, 'Şəki', 'Azərbaycan', 'Səbət Market', 'market', NULL, 'Bazar küçəsi 53, Şəki', 'Hər gün 08:00–22:00' FROM dual UNION ALL
  SELECT 21, 'Lənkəran', 'Azərbaycan', 'Lənkəran mayakı', 'landmark', 'lighthouse', 'Lənkəran, Azərbaycan', NULL FROM dual UNION ALL
  SELECT 22, 'Lənkəran', 'Azərbaycan', 'Mir Əhməd xanın evi', 'landmark', 'palace', 'Lənkəran, Azərbaycan', NULL FROM dual UNION ALL
  SELECT 23, 'Lənkəran', 'Azərbaycan', 'Dalğa Otel', 'hotel', NULL, 'Mərkəzi küçə 54, Lənkəran', '165 AZN / gecə' FROM dual UNION ALL
  SELECT 24, 'Lənkəran', 'Azərbaycan', 'Məhəllə Marketi', 'market', NULL, 'Bazar küçəsi 74, Lənkəran', 'Hər gün 08:00–22:00' FROM dual UNION ALL
  SELECT 25, 'Quba', 'Azərbaycan', 'Cümə məscidi', 'landmark', 'mosque', 'Quba, Azərbaycan', NULL FROM dual UNION ALL
  SELECT 26, 'Quba', 'Azərbaycan', 'Qırmızı Qəsəbə körpüsü', 'landmark', 'bridge', 'Quba, Azərbaycan', NULL FROM dual UNION ALL
  SELECT 27, 'Quba', 'Azərbaycan', 'Dağ Mənzərəsi Otel', 'hotel', NULL, 'Mərkəzi küçə 61, Quba', '155 AZN / gecə' FROM dual UNION ALL
  SELECT 28, 'Quba', 'Azərbaycan', 'Bərəkət Market', 'market', NULL, 'Bazar küçəsi 8, Quba', 'Hər gün 08:00–22:00' FROM dual UNION ALL
  SELECT 29, 'Mingəçevir', 'Azərbaycan', 'Kür körpüsü', 'landmark', 'bridge', 'Mingəçevir, Azərbaycan', NULL FROM dual UNION ALL
  SELECT 30, 'Mingəçevir', 'Azərbaycan', 'Panorama Otel', 'hotel', NULL, 'Mərkəzi küçə 34, Mingəçevir', '165 AZN / gecə' FROM dual UNION ALL
  SELECT 31, 'Mingəçevir', 'Azərbaycan', 'Ləzzət Bistro', 'restaurant', NULL, 'Bazar küçəsi 51, Mingəçevir', '25 AZN / nəfər' FROM dual UNION ALL
  SELECT 32, 'Mingəçevir', 'Azərbaycan', 'Məhəllə Marketi', 'market', NULL, 'Bazar küçəsi 41, Mingəçevir', 'Hər gün 08:00–22:00' FROM dual UNION ALL
  SELECT 33, 'Şuşa', 'Azərbaycan', 'Şuşa qalası', 'landmark', 'fortress', 'Şuşa, Azərbaycan', NULL FROM dual UNION ALL
  SELECT 34, 'Şuşa', 'Azərbaycan', 'Yuxarı Gövhər ağa məscidi', 'landmark', 'mosque', 'Şuşa, Azərbaycan', NULL FROM dual UNION ALL
  SELECT 35, 'Şuşa', 'Azərbaycan', 'Dağ Mənzərəsi Otel', 'hotel', NULL, 'Mərkəzi küçə 5, Şuşa', '120 AZN / gecə' FROM dual UNION ALL
  SELECT 36, 'Şuşa', 'Azərbaycan', 'Ulduz Otel', 'hotel', NULL, 'Vağzal küçəsi 9, Şuşa', '105 AZN / gecə' FROM dual UNION ALL
  SELECT 37, 'Şuşa', 'Azərbaycan', 'Dad Restoranı', 'restaurant', NULL, 'Bazar küçəsi 39, Şuşa', '25 AZN / nəfər' FROM dual UNION ALL
  SELECT 38, 'Şuşa', 'Azərbaycan', 'Məhəllə Marketi', 'market', NULL, 'Bazar küçəsi 66, Şuşa', 'Hər gün 08:00–22:00' FROM dual UNION ALL
  SELECT 39, 'Naxçıvan', 'Azərbaycan', 'Möminə xatun türbəsi', 'landmark', 'tomb_tower', 'Naxçıvan, Azərbaycan', NULL FROM dual UNION ALL
  SELECT 40, 'Naxçıvan', 'Azərbaycan', 'Naxçıvanqala', 'landmark', 'fortress', 'Naxçıvan, Azərbaycan', NULL FROM dual UNION ALL
  SELECT 41, 'Naxçıvan', 'Azərbaycan', 'Bulud Otel', 'hotel', NULL, 'Mərkəzi küçə 34, Naxçıvan', '140 AZN / gecə' FROM dual UNION ALL
  SELECT 42, 'Naxçıvan', 'Azərbaycan', 'Səbət Market', 'market', NULL, 'Bazar küçəsi 15, Naxçıvan', 'Hər gün 08:00–22:00' FROM dual UNION ALL
  SELECT 43, 'Şirvan', 'Azərbaycan', 'Şirvan Zəfər tağı', 'landmark', 'arch', 'Şirvan, Azərbaycan', NULL FROM dual UNION ALL
  SELECT 44, 'Şirvan', 'Azərbaycan', 'Çayqırağı Otel', 'hotel', NULL, 'Mərkəzi küçə 14, Şirvan', '150 AZN / gecə' FROM dual UNION ALL
  SELECT 45, 'Şirvan', 'Azərbaycan', 'Kompas Otel', 'hotel', NULL, 'Vağzal küçəsi 17, Şirvan', '105 AZN / gecə' FROM dual UNION ALL
  SELECT 46, 'Şirvan', 'Azərbaycan', 'Məhəllə Marketi', 'market', NULL, 'Bazar küçəsi 8, Şirvan', 'Hər gün 08:00–22:00' FROM dual UNION ALL
  SELECT 47, 'Xankəndi', 'Azərbaycan', 'Qarabağ Universiteti', 'landmark', 'palace', 'Xankəndi, Azərbaycan', NULL FROM dual UNION ALL
  SELECT 48, 'Xankəndi', 'Azərbaycan', 'Bulud Otel', 'hotel', NULL, 'Mərkəzi küçə 46, Xankəndi', '115 AZN / gecə' FROM dual UNION ALL
  SELECT 49, 'Xankəndi', 'Azərbaycan', 'Gündəlik Market', 'market', NULL, 'Bazar küçəsi 20, Xankəndi', 'Hər gün 08:00–22:00' FROM dual UNION ALL
  SELECT 50, 'Yevlax', 'Azərbaycan', 'Yevlax vağzalı', 'landmark', 'palace', 'Yevlax, Azərbaycan', NULL FROM dual UNION ALL
  SELECT 51, 'Yevlax', 'Azərbaycan', 'Körpü Otel', 'hotel', NULL, 'Mərkəzi küçə 10, Yevlax', '130 AZN / gecə' FROM dual UNION ALL
  SELECT 52, 'Yevlax', 'Azərbaycan', 'Məhəllə Marketi', 'market', NULL, 'Bazar küçəsi 46, Yevlax', 'Hər gün 08:00–22:00' FROM dual UNION ALL
  SELECT 53, 'Şamaxı', 'Azərbaycan', 'Cümə məscidi', 'landmark', 'mosque', 'Şamaxı, Azərbaycan', NULL FROM dual UNION ALL
  SELECT 54, 'Şamaxı', 'Azərbaycan', 'Yeddi Günbəz', 'landmark', 'mausoleum', 'Şamaxı, Azərbaycan', NULL FROM dual UNION ALL
  SELECT 55, 'Şamaxı', 'Azərbaycan', 'Dağ Mənzərəsi Otel', 'hotel', NULL, 'Mərkəzi küçə 54, Şamaxı', '150 AZN / gecə' FROM dual UNION ALL
  SELECT 56, 'Şamaxı', 'Azərbaycan', 'Gündəlik Market', 'market', NULL, 'Bazar küçəsi 21, Şamaxı', 'Hər gün 08:00–22:00' FROM dual UNION ALL
  SELECT 57, 'Qəbələ', 'Azərbaycan', 'Çuxur Qəbələ qalası', 'landmark', 'fortress', 'Qəbələ, Azərbaycan', NULL FROM dual UNION ALL
  SELECT 58, 'Qəbələ', 'Azərbaycan', 'Bulud Otel', 'hotel', NULL, 'Mərkəzi küçə 10, Qəbələ', '125 AZN / gecə' FROM dual UNION ALL
  SELECT 59, 'Qəbələ', 'Azərbaycan', 'Məhəllə Marketi', 'market', NULL, 'Bazar küçəsi 22, Qəbələ', 'Hər gün 08:00–22:00' FROM dual UNION ALL
  SELECT 60, 'Zaqatala', 'Azərbaycan', 'Zaqatala qalası', 'landmark', 'fortress', 'Zaqatala, Azərbaycan', NULL FROM dual UNION ALL
  SELECT 61, 'Zaqatala', 'Azərbaycan', 'Dağ Mənzərəsi Otel', 'hotel', NULL, 'Mərkəzi küçə 6, Zaqatala', '140 AZN / gecə' FROM dual UNION ALL
  SELECT 62, 'Zaqatala', 'Azərbaycan', 'Dad Restoranı', 'restaurant', NULL, 'Bazar küçəsi 9, Zaqatala', '20 AZN / nəfər' FROM dual UNION ALL
  SELECT 63, 'Zaqatala', 'Azərbaycan', 'Gündəlik Market', 'market', NULL, 'Bazar küçəsi 37, Zaqatala', 'Hər gün 08:00–22:00' FROM dual UNION ALL
  SELECT 64, 'Qusar', 'Azərbaycan', 'Şahdağ zirvəsi abidəsi', 'landmark', 'monument', 'Qusar, Azərbaycan', NULL FROM dual UNION ALL
  SELECT 65, 'Qusar', 'Azərbaycan', 'Dağ Mənzərəsi Otel', 'hotel', NULL, 'Mərkəzi küçə 18, Qusar', '130 AZN / gecə' FROM dual UNION ALL
  SELECT 66, 'Qusar', 'Azərbaycan', 'Ləzzət Bistro', 'restaurant', NULL, 'Bazar küçəsi 37, Qusar', '30 AZN / nəfər' FROM dual UNION ALL
  SELECT 67, 'Qusar', 'Azərbaycan', 'Məhəllə Marketi', 'market', NULL, 'Bazar küçəsi 74, Qusar', 'Hər gün 08:00–22:00' FROM dual UNION ALL
  SELECT 68, 'Qazax', 'Azərbaycan', 'Qırmızı körpü', 'landmark', 'bridge', 'Qazax, Azərbaycan', NULL FROM dual UNION ALL
  SELECT 69, 'Qazax', 'Azərbaycan', 'Körpü Otel', 'hotel', NULL, 'Mərkəzi küçə 26, Qazax', '140 AZN / gecə' FROM dual UNION ALL
  SELECT 70, 'Qazax', 'Azərbaycan', 'Kompas Otel', 'hotel', NULL, 'Vağzal küçəsi 1, Qazax', '90 AZN / gecə' FROM dual UNION ALL
  SELECT 71, 'Qazax', 'Azərbaycan', 'Gündəlik Market', 'market', NULL, 'Bazar küçəsi 16, Qazax', 'Hər gün 08:00–22:00' FROM dual UNION ALL
  SELECT 72, 'Ağdam', 'Azərbaycan', 'Ağdam Cümə məscidi', 'landmark', 'mosque', 'Ağdam, Azərbaycan', NULL FROM dual UNION ALL
  SELECT 73, 'Ağdam', 'Azərbaycan', 'Pənahəli xanın imarəti', 'landmark', 'fortress', 'Ağdam, Azərbaycan', NULL FROM dual UNION ALL
  SELECT 74, 'Ağdam', 'Azərbaycan', 'Meydan Otel', 'hotel', NULL, 'Mərkəzi küçə 34, Ağdam', '130 AZN / gecə' FROM dual UNION ALL
  SELECT 75, 'Ağdam', 'Azərbaycan', 'Qala Restoranı', 'restaurant', NULL, 'Bazar küçəsi 51, Ağdam', '20 AZN / nəfər' FROM dual UNION ALL
  SELECT 76, 'Ağdam', 'Azərbaycan', 'Səbət Market', 'market', NULL, 'Bazar küçəsi 11, Ağdam', 'Hər gün 08:00–22:00' FROM dual UNION ALL
  SELECT 77, 'Füzuli', 'Azərbaycan', 'Mirəli türbəsi', 'landmark', 'tomb_tower', 'Füzuli, Azərbaycan', NULL FROM dual UNION ALL
  SELECT 78, 'Füzuli', 'Azərbaycan', 'Səyahət Otel', 'hotel', NULL, 'Mərkəzi küçə 22, Füzuli', '120 AZN / gecə' FROM dual UNION ALL
  SELECT 79, 'Füzuli', 'Azərbaycan', 'Səbət Market', 'market', NULL, 'Bazar küçəsi 71, Füzuli', 'Hər gün 08:00–22:00' FROM dual UNION ALL
  SELECT 80, 'Astara', 'Azərbaycan', 'Astara mayakı', 'landmark', 'lighthouse', 'Astara, Azərbaycan', NULL FROM dual UNION ALL
  SELECT 81, 'Astara', 'Azərbaycan', 'Mavi Körfəz Otel', 'hotel', NULL, 'Mərkəzi küçə 22, Astara', '130 AZN / gecə' FROM dual UNION ALL
  SELECT 82, 'Astara', 'Azərbaycan', 'Gündəlik Market', 'market', NULL, 'Bazar küçəsi 54, Astara', 'Hər gün 08:00–22:00' FROM dual UNION ALL
  SELECT 83, 'Bərdə', 'Azərbaycan', 'Bərdə türbəsi', 'landmark', 'tomb_tower', 'Bərdə, Azərbaycan', NULL FROM dual UNION ALL
  SELECT 84, 'Bərdə', 'Azərbaycan', 'Panorama Otel', 'hotel', NULL, 'Mərkəzi küçə 34, Bərdə', '140 AZN / gecə' FROM dual UNION ALL
  SELECT 85, 'Bərdə', 'Azərbaycan', 'Dad Restoranı', 'restaurant', NULL, 'Bazar küçəsi 9, Bərdə', '20 AZN / nəfər' FROM dual UNION ALL
  SELECT 86, 'Bərdə', 'Azərbaycan', 'Məhəllə Marketi', 'market', NULL, 'Bazar küçəsi 5, Bərdə', 'Hər gün 08:00–22:00' FROM dual UNION ALL
  SELECT 87, 'Göyçay', 'Azərbaycan', 'Nar abidəsi', 'landmark', 'monument', 'Göyçay, Azərbaycan', NULL FROM dual UNION ALL
  SELECT 88, 'Göyçay', 'Azərbaycan', 'Panorama Otel', 'hotel', NULL, 'Mərkəzi küçə 34, Göyçay', '140 AZN / gecə' FROM dual UNION ALL
  SELECT 89, 'Göyçay', 'Azərbaycan', 'Məhəllə Marketi', 'market', NULL, 'Bazar küçəsi 23, Göyçay', 'Hər gün 08:00–22:00' FROM dual UNION ALL
  SELECT 90, 'Ordubad', 'Azərbaycan', 'Ordubad Cümə məscidi', 'landmark', 'mosque', 'Ordubad, Azərbaycan', NULL FROM dual UNION ALL
  SELECT 91, 'Ordubad', 'Azərbaycan', 'Bulud Otel', 'hotel', NULL, 'Mərkəzi küçə 46, Ordubad', '130 AZN / gecə' FROM dual UNION ALL
  SELECT 92, 'Ordubad', 'Azərbaycan', 'Məhəllə Marketi', 'market', NULL, 'Bazar küçəsi 42, Ordubad', 'Hər gün 08:00–22:00' FROM dual UNION ALL
  SELECT 93, 'Xaçmaz', 'Azərbaycan', 'Xaçmaz qalaçası', 'landmark', 'castle', 'Xaçmaz, Azərbaycan', NULL FROM dual UNION ALL
  SELECT 94, 'Xaçmaz', 'Azərbaycan', 'Meydan Otel', 'hotel', NULL, 'Mərkəzi küçə 34, Xaçmaz', '130 AZN / gecə' FROM dual UNION ALL
  SELECT 95, 'Xaçmaz', 'Azərbaycan', 'Süfrə Restoranı', 'restaurant', NULL, 'Bazar küçəsi 3, Xaçmaz', '20 AZN / nəfər' FROM dual UNION ALL
  SELECT 96, 'Xaçmaz', 'Azərbaycan', 'Gündəlik Market', 'market', NULL, 'Bazar küçəsi 35, Xaçmaz', 'Hər gün 08:00–22:00' FROM dual UNION ALL
  SELECT 97, 'Masallı', 'Azərbaycan', 'Masallı məscidi', 'landmark', 'mosque', 'Masallı, Azərbaycan', NULL FROM dual UNION ALL
  SELECT 98, 'Masallı', 'Azərbaycan', 'Zirvə Otel', 'hotel', NULL, 'Mərkəzi küçə 2, Masallı', '110 AZN / gecə' FROM dual UNION ALL
  SELECT 99, 'Masallı', 'Azərbaycan', 'Forum Otel', 'hotel', NULL, 'Vağzal küçəsi 33, Masallı', '100 AZN / gecə' FROM dual UNION ALL
  SELECT 100, 'Masallı', 'Azərbaycan', 'Dad Restoranı', 'restaurant', NULL, 'Bazar küçəsi 9, Masallı', '20 AZN / nəfər' FROM dual UNION ALL
  SELECT 101, 'Masallı', 'Azərbaycan', 'Gündəlik Market', 'market', NULL, 'Bazar küçəsi 37, Masallı', 'Hər gün 08:00–22:00' FROM dual UNION ALL
  SELECT 102, 'Salyan', 'Azərbaycan', 'Salyan Kür körpüsü', 'landmark', 'bridge', 'Salyan, Azərbaycan', NULL FROM dual UNION ALL
  SELECT 103, 'Salyan', 'Azərbaycan', 'Çayqırağı Otel', 'hotel', NULL, 'Mərkəzi küçə 38, Salyan', '165 AZN / gecə' FROM dual UNION ALL
  SELECT 104, 'Salyan', 'Azərbaycan', 'Kompas Otel', 'hotel', NULL, 'Vağzal küçəsi 33, Salyan', '105 AZN / gecə' FROM dual UNION ALL
  SELECT 105, 'Salyan', 'Azərbaycan', 'Məhəllə Marketi', 'market', NULL, 'Bazar küçəsi 57, Salyan', 'Hər gün 08:00–22:00' FROM dual UNION ALL
  SELECT 106, 'İstanbul', 'Türkiyə', 'Ayasofya', 'landmark', 'mosque', 'İstanbul, Türkiyə', NULL FROM dual UNION ALL
  SELECT 107, 'İstanbul', 'Türkiyə', 'Qalata qülləsi', 'landmark', 'tomb_tower', 'İstanbul, Türkiyə', NULL FROM dual UNION ALL
  SELECT 108, 'İstanbul', 'Türkiyə', 'Məhəllə Marketi', 'market', NULL, 'Bazar küçəsi 33, İstanbul', 'Hər gün 08:00–22:00' FROM dual UNION ALL
  SELECT 109, 'Ankara', 'Türkiyə', 'Anıtqəbir', 'landmark', 'greek_temple', 'Ankara, Türkiyə', NULL FROM dual UNION ALL
  SELECT 110, 'Ankara', 'Türkiyə', 'Səyahət Otel', 'hotel', NULL, 'Mərkəzi küçə 10, Ankara', '145 AZN / gecə' FROM dual UNION ALL
  SELECT 111, 'Ankara', 'Türkiyə', 'Kompas Otel', 'hotel', NULL, 'Vağzal küçəsi 9, Ankara', '105 AZN / gecə' FROM dual UNION ALL
  SELECT 112, 'Ankara', 'Türkiyə', 'Məhəllə Marketi', 'market', NULL, 'Bazar küçəsi 40, Ankara', 'Hər gün 08:00–22:00' FROM dual UNION ALL
  SELECT 113, 'İzmir', 'Türkiyə', 'Saat qülləsi', 'landmark', 'clock_tower', 'İzmir, Türkiyə', NULL FROM dual UNION ALL
  SELECT 114, 'İzmir', 'Türkiyə', 'Mavi Körfəz Otel', 'hotel', NULL, 'Mərkəzi küçə 22, İzmir', '140 AZN / gecə' FROM dual UNION ALL
  SELECT 115, 'İzmir', 'Türkiyə', 'Ulduz Otel', 'hotel', NULL, 'Vağzal küçəsi 17, İzmir', '125 AZN / gecə' FROM dual UNION ALL
  SELECT 116, 'İzmir', 'Türkiyə', 'Səbət Market', 'market', NULL, 'Bazar küçəsi 45, İzmir', 'Hər gün 08:00–22:00' FROM dual UNION ALL
  SELECT 117, 'Antalya', 'Türkiyə', 'Hadrian qapısı', 'landmark', 'arch', 'Antalya, Türkiyə', NULL FROM dual UNION ALL
  SELECT 118, 'Antalya', 'Türkiyə', 'Dalğa Otel', 'hotel', NULL, 'Mərkəzi küçə 56, Antalya', '195 AZN / gecə' FROM dual UNION ALL
  SELECT 119, 'Antalya', 'Türkiyə', 'Bərəkət Market', 'market', NULL, 'Bazar küçəsi 55, Antalya', 'Hər gün 08:00–22:00' FROM dual UNION ALL
  SELECT 120, 'Bursa', 'Türkiyə', 'Yaşıl türbə', 'landmark', 'tomb_tower', 'Bursa, Türkiyə', NULL FROM dual UNION ALL
  SELECT 121, 'Bursa', 'Türkiyə', 'Bulud Otel', 'hotel', NULL, 'Mərkəzi küçə 46, Bursa', '175 AZN / gecə' FROM dual UNION ALL
  SELECT 122, 'Bursa', 'Türkiyə', 'Ulduz Otel', 'hotel', NULL, 'Vağzal küçəsi 1, Bursa', '105 AZN / gecə' FROM dual UNION ALL
  SELECT 123, 'Bursa', 'Türkiyə', 'Məhəllə Marketi', 'market', NULL, 'Bazar küçəsi 51, Bursa', 'Hər gün 08:00–22:00' FROM dual UNION ALL
  SELECT 124, 'Adana', 'Türkiyə', 'Sabancı Mərkəzi məscidi', 'landmark', 'mosque', 'Adana, Türkiyə', NULL FROM dual UNION ALL
  SELECT 125, 'Adana', 'Türkiyə', 'Panorama Otel', 'hotel', NULL, 'Mərkəzi küçə 30, Adana', '170 AZN / gecə' FROM dual UNION ALL
  SELECT 126, 'Adana', 'Türkiyə', 'Kompas Otel', 'hotel', NULL, 'Vağzal küçəsi 9, Adana', '100 AZN / gecə' FROM dual UNION ALL
  SELECT 127, 'Adana', 'Türkiyə', 'Gündəlik Market', 'market', NULL, 'Bazar küçəsi 68, Adana', 'Hər gün 08:00–22:00' FROM dual UNION ALL
  SELECT 128, 'Konya', 'Türkiyə', 'Mövlana türbəsi', 'landmark', 'tomb_tower', 'Konya, Türkiyə', NULL FROM dual UNION ALL
  SELECT 129, 'Konya', 'Türkiyə', 'Səyahət Otel', 'hotel', NULL, 'Mərkəzi küçə 2, Konya', '145 AZN / gecə' FROM dual UNION ALL
  SELECT 130, 'Konya', 'Türkiyə', 'Forum Otel', 'hotel', NULL, 'Vağzal küçəsi 9, Konya', '125 AZN / gecə' FROM dual UNION ALL
  SELECT 131, 'Konya', 'Türkiyə', 'Dad Restoranı', 'restaurant', NULL, 'Bazar küçəsi 19, Konya', '25 AZN / nəfər' FROM dual UNION ALL
  SELECT 132, 'Konya', 'Türkiyə', 'Yaşıl Market', 'market', NULL, 'Bazar küçəsi 21, Konya', 'Hər gün 08:00–22:00' FROM dual UNION ALL
  SELECT 133, 'Trabzon', 'Türkiyə', 'Sumela monastırı', 'landmark', 'fortress', 'Trabzon, Türkiyə', NULL FROM dual UNION ALL
  SELECT 134, 'Trabzon', 'Türkiyə', 'Sahil Otel', 'hotel', NULL, 'Mərkəzi küçə 38, Trabzon', '190 AZN / gecə' FROM dual UNION ALL
  SELECT 135, 'Trabzon', 'Türkiyə', 'Ulduz Otel', 'hotel', NULL, 'Vağzal küçəsi 13, Trabzon', '115 AZN / gecə' FROM dual UNION ALL
  SELECT 136, 'Trabzon', 'Türkiyə', 'Səbət Market', 'market', NULL, 'Bazar küçəsi 67, Trabzon', 'Hər gün 08:00–22:00' FROM dual UNION ALL
  SELECT 137, 'Qars', 'Türkiyə', 'Qars qalası', 'landmark', 'fortress', 'Qars, Türkiyə', NULL FROM dual UNION ALL
  SELECT 138, 'Qars', 'Türkiyə', 'Bulud Otel', 'hotel', NULL, 'Mərkəzi küçə 47, Qars', '170 AZN / gecə' FROM dual UNION ALL
  SELECT 139, 'Qars', 'Türkiyə', 'Süfrə Restoranı', 'restaurant', NULL, 'Bazar küçəsi 3, Qars', '25 AZN / nəfər' FROM dual UNION ALL
  SELECT 140, 'Qars', 'Türkiyə', 'Səbət Market', 'market', NULL, 'Bazar küçəsi 20, Qars', 'Hər gün 08:00–22:00' FROM dual UNION ALL
  SELECT 141, 'Ərzurum', 'Türkiyə', 'Qoşa Minarəli mədrəsə', 'landmark', 'madrasa', 'Ərzurum, Türkiyə', NULL FROM dual UNION ALL
  SELECT 142, 'Ərzurum', 'Türkiyə', 'Zirvə Otel', 'hotel', NULL, 'Mərkəzi küçə 46, Ərzurum', '190 AZN / gecə' FROM dual UNION ALL
  SELECT 143, 'Ərzurum', 'Türkiyə', 'Dad Restoranı', 'restaurant', NULL, 'Bazar küçəsi 9, Ərzurum', '25 AZN / nəfər' FROM dual UNION ALL
  SELECT 144, 'Ərzurum', 'Türkiyə', 'Səbət Market', 'market', NULL, 'Bazar küçəsi 22, Ərzurum', 'Hər gün 08:00–22:00' FROM dual UNION ALL
  SELECT 145, 'Qaziantep', 'Türkiyə', 'Qaziantep qalası', 'landmark', 'fortress', 'Qaziantep, Türkiyə', NULL FROM dual UNION ALL
  SELECT 146, 'Qaziantep', 'Türkiyə', 'Meydan Otel', 'hotel', NULL, 'Mərkəzi küçə 14, Qaziantep', '195 AZN / gecə' FROM dual UNION ALL
  SELECT 147, 'Qaziantep', 'Türkiyə', 'Ulduz Otel', 'hotel', NULL, 'Vağzal küçəsi 33, Qaziantep', '130 AZN / gecə' FROM dual UNION ALL
  SELECT 148, 'Qaziantep', 'Türkiyə', 'Səbət Market', 'market', NULL, 'Bazar küçəsi 69, Qaziantep', 'Hər gün 08:00–22:00' FROM dual UNION ALL
  SELECT 149, 'Tbilisi', 'Gürcüstan', 'Narınqala', 'landmark', 'fortress', 'Tbilisi, Gürcüstan', NULL FROM dual UNION ALL
  SELECT 150, 'Tbilisi', 'Gürcüstan', 'Müqəddəs Üçlük kafedralı', 'landmark', 'church', 'Tbilisi, Gürcüstan', NULL FROM dual UNION ALL
  SELECT 151, 'Tbilisi', 'Gürcüstan', 'Gündəlik Market', 'market', NULL, 'Bazar küçəsi 24, Tbilisi', 'Hər gün 08:00–22:00' FROM dual UNION ALL
  SELECT 152, 'Batumi', 'Gürcüstan', 'Əlifba qülləsi', 'landmark', 'tv_tower', 'Batumi, Gürcüstan', NULL FROM dual UNION ALL
  SELECT 153, 'Batumi', 'Gürcüstan', 'Mavi Körfəz Otel', 'hotel', NULL, 'Mərkəzi küçə 58, Batumi', '135 AZN / gecə' FROM dual UNION ALL
  SELECT 154, 'Batumi', 'Gürcüstan', 'Gündəlik Market', 'market', NULL, 'Bazar küçəsi 21, Batumi', 'Hər gün 08:00–22:00' FROM dual UNION ALL
  SELECT 155, 'Kutaisi', 'Gürcüstan', 'Baqrati kafedralı', 'landmark', 'church', 'Kutaisi, Gürcüstan', NULL FROM dual UNION ALL
  SELECT 156, 'Kutaisi', 'Gürcüstan', 'Çayqırağı Otel', 'hotel', NULL, 'Mərkəzi küçə 2, Kutaisi', '120 AZN / gecə' FROM dual UNION ALL
  SELECT 157, 'Kutaisi', 'Gürcüstan', 'Ulduz Otel', 'hotel', NULL, 'Vağzal küçəsi 1, Kutaisi', '100 AZN / gecə' FROM dual UNION ALL
  SELECT 158, 'Kutaisi', 'Gürcüstan', 'Gündəlik Market', 'market', NULL, 'Bazar küçəsi 55, Kutaisi', 'Hər gün 08:00–22:00' FROM dual UNION ALL
  SELECT 159, 'Berlin', 'Almaniya', 'Brandenburq qapısı', 'landmark', 'gate', 'Berlin, Almaniya', NULL FROM dual UNION ALL
  SELECT 160, 'Berlin', 'Almaniya', 'Berlin teleqülləsi', 'landmark', 'tv_tower', 'Berlin, Almaniya', NULL FROM dual UNION ALL
  SELECT 161, 'Berlin', 'Almaniya', 'Gündəlik Market', 'market', NULL, 'Bazar küçəsi 46, Berlin', 'Hər gün 08:00–22:00' FROM dual UNION ALL
  SELECT 162, 'Münhen', 'Almaniya', 'Frauenkirxe', 'landmark', 'cathedral', 'Münhen, Almaniya', NULL FROM dual UNION ALL
  SELECT 163, 'Münhen', 'Almaniya', 'Panorama Otel', 'hotel', NULL, 'Mərkəzi küçə 58, Münhen', '275 AZN / gecə' FROM dual UNION ALL
  SELECT 164, 'Münhen', 'Almaniya', 'Ulduz Otel', 'hotel', NULL, 'Vağzal küçəsi 1, Münhen', '160 AZN / gecə' FROM dual UNION ALL
  SELECT 165, 'Münhen', 'Almaniya', 'Məhəllə Marketi', 'market', NULL, 'Bazar küçəsi 45, Münhen', 'Hər gün 08:00–22:00' FROM dual UNION ALL
  SELECT 166, 'Hamburq', 'Almaniya', 'Elba Filarmoniyası', 'landmark', 'modern_museum', 'Hamburq, Almaniya', NULL FROM dual UNION ALL
  SELECT 167, 'Hamburq', 'Almaniya', 'Mavi Körfəz Otel', 'hotel', NULL, 'Mərkəzi küçə 22, Hamburq', '275 AZN / gecə' FROM dual UNION ALL
  SELECT 168, 'Hamburq', 'Almaniya', 'Kompas Otel', 'hotel', NULL, 'Vağzal küçəsi 25, Hamburq', '180 AZN / gecə' FROM dual UNION ALL
  SELECT 169, 'Hamburq', 'Almaniya', 'Gündəlik Market', 'market', NULL, 'Bazar küçəsi 56, Hamburq', 'Hər gün 08:00–22:00' FROM dual UNION ALL
  SELECT 170, 'Frankfurt', 'Almaniya', 'Mayn qülləsi', 'landmark', 'skyscraper', 'Frankfurt, Almaniya', NULL FROM dual UNION ALL
  SELECT 171, 'Frankfurt', 'Almaniya', 'Çayqırağı Otel', 'hotel', NULL, 'Mərkəzi küçə 38, Frankfurt', '260 AZN / gecə' FROM dual UNION ALL
  SELECT 172, 'Frankfurt', 'Almaniya', 'Ulduz Otel', 'hotel', NULL, 'Vağzal küçəsi 17, Frankfurt', '190 AZN / gecə' FROM dual UNION ALL
  SELECT 173, 'Frankfurt', 'Almaniya', 'Səbət Market', 'market', NULL, 'Bazar küçəsi 23, Frankfurt', 'Hər gün 08:00–22:00' FROM dual UNION ALL
  SELECT 174, 'Köln', 'Almaniya', 'Köln kafedralı', 'landmark', 'cathedral', 'Köln, Almaniya', NULL FROM dual UNION ALL
  SELECT 175, 'Köln', 'Almaniya', 'Panorama Otel', 'hotel', NULL, 'Mərkəzi küçə 25, Köln', '290 AZN / gecə' FROM dual UNION ALL
  SELECT 176, 'Köln', 'Almaniya', 'Tranzit Otel', 'hotel', NULL, 'Vağzal küçəsi 17, Köln', '205 AZN / gecə' FROM dual UNION ALL
  SELECT 177, 'Köln', 'Almaniya', 'Dad Restoranı', 'restaurant', NULL, 'Bazar küçəsi 19, Köln', '40 AZN / nəfər' FROM dual UNION ALL
  SELECT 178, 'Köln', 'Almaniya', 'Gündəlik Market', 'market', NULL, 'Bazar küçəsi 53, Köln', 'Hər gün 08:00–22:00' FROM dual UNION ALL
  SELECT 179, 'Düsseldorf', 'Almaniya', 'Reyn qülləsi', 'landmark', 'tv_tower', 'Düsseldorf, Almaniya', NULL FROM dual UNION ALL
  SELECT 180, 'Düsseldorf', 'Almaniya', 'Panorama Otel', 'hotel', NULL, 'Mərkəzi küçə 28, Düsseldorf', '235 AZN / gecə' FROM dual UNION ALL
  SELECT 181, 'Düsseldorf', 'Almaniya', 'Forum Otel', 'hotel', NULL, 'Vağzal küçəsi 9, Düsseldorf', '215 AZN / gecə' FROM dual UNION ALL
  SELECT 182, 'Düsseldorf', 'Almaniya', 'Dad Restoranı', 'restaurant', NULL, 'Bazar küçəsi 19, Düsseldorf', '40 AZN / nəfər' FROM dual UNION ALL
  SELECT 183, 'Düsseldorf', 'Almaniya', 'Səbət Market', 'market', NULL, 'Bazar küçəsi 37, Düsseldorf', 'Hər gün 08:00–22:00' FROM dual UNION ALL
  SELECT 184, 'Ştutqart', 'Almaniya', 'Ştutqart teleqülləsi', 'landmark', 'tv_tower', 'Ştutqart, Almaniya', NULL FROM dual UNION ALL
  SELECT 185, 'Ştutqart', 'Almaniya', 'Bağ Otel', 'hotel', NULL, 'Mərkəzi küçə 54, Ştutqart', '270 AZN / gecə' FROM dual UNION ALL
  SELECT 186, 'Ştutqart', 'Almaniya', 'Gündəlik Market', 'market', NULL, 'Bazar küçəsi 22, Ştutqart', 'Hər gün 08:00–22:00' FROM dual UNION ALL
  SELECT 187, 'Drezden', 'Almaniya', 'Frauenkirxe', 'landmark', 'dome', 'Drezden, Almaniya', NULL FROM dual UNION ALL
  SELECT 188, 'Drezden', 'Almaniya', 'Çayqırağı Otel', 'hotel', NULL, 'Mərkəzi küçə 14, Drezden', '250 AZN / gecə' FROM dual UNION ALL
  SELECT 189, 'Drezden', 'Almaniya', 'Kompas Otel', 'hotel', NULL, 'Vağzal küçəsi 17, Drezden', '205 AZN / gecə' FROM dual UNION ALL
  SELECT 190, 'Drezden', 'Almaniya', 'Məhəllə Marketi', 'market', NULL, 'Bazar küçəsi 56, Drezden', 'Hər gün 08:00–22:00' FROM dual UNION ALL
  SELECT 191, 'Leypsiq', 'Almaniya', 'Xalqlar döyüşü abidəsi', 'landmark', 'monument', 'Leypsiq, Almaniya', NULL FROM dual UNION ALL
  SELECT 192, 'Leypsiq', 'Almaniya', 'Meydan Otel', 'hotel', NULL, 'Mərkəzi küçə 2, Leypsiq', '300 AZN / gecə' FROM dual UNION ALL
  SELECT 193, 'Leypsiq', 'Almaniya', 'Kompas Otel', 'hotel', NULL, 'Vağzal küçəsi 17, Leypsiq', '180 AZN / gecə' FROM dual UNION ALL
  SELECT 194, 'Leypsiq', 'Almaniya', 'Səbət Market', 'market', NULL, 'Bazar küçəsi 44, Leypsiq', 'Hər gün 08:00–22:00' FROM dual UNION ALL
  SELECT 195, 'Hannover', 'Almaniya', 'Yeni ratuşa', 'landmark', 'dome', 'Hannover, Almaniya', NULL FROM dual UNION ALL
  SELECT 196, 'Hannover', 'Almaniya', 'Meydan Otel', 'hotel', NULL, 'Mərkəzi küçə 6, Hannover', '325 AZN / gecə' FROM dual UNION ALL
  SELECT 197, 'Hannover', 'Almaniya', 'Ləzzət Bistro', 'restaurant', NULL, 'Bazar küçəsi 7, Hannover', '50 AZN / nəfər' FROM dual UNION ALL
  SELECT 198, 'Hannover', 'Almaniya', 'Məhəllə Marketi', 'market', NULL, 'Bazar küçəsi 37, Hannover', 'Hər gün 08:00–22:00' FROM dual UNION ALL
  SELECT 199, 'Nürnberq', 'Almaniya', 'İmperator qalası', 'landmark', 'castle', 'Nürnberq, Almaniya', NULL FROM dual UNION ALL
  SELECT 200, 'Nürnberq', 'Almaniya', 'Bağ Otel', 'hotel', NULL, 'Mərkəzi küçə 42, Nürnberq', '275 AZN / gecə' FROM dual
) n
JOIN cities d ON d.city = n.city AND d.country = n.country
WHERE NOT EXISTS (SELECT 1 FROM places p WHERE p.city_id = d.id AND LOWER(p.name) = LOWER(n.name))
ORDER BY n.seq;

INSERT INTO places (city_id, name, place_type, variant, address, price_info)
SELECT d.id, n.name, n.place_type, n.variant, n.address, n.price_info
FROM (
  SELECT 201 AS seq, 'Nürnberq' AS city, 'Almaniya' AS country, 'Məhəllə Marketi' AS name, 'market' AS place_type, NULL AS variant, 'Bazar küçəsi 35, Nürnberq' AS address, 'Hər gün 08:00–22:00' AS price_info FROM dual UNION ALL
  SELECT 202, 'Bremen', 'Almaniya', 'Bremen ratuşası', 'landmark', 'palace', 'Bremen, Almaniya', NULL FROM dual UNION ALL
  SELECT 203, 'Bremen', 'Almaniya', 'Çayqırağı Otel', 'hotel', NULL, 'Mərkəzi küçə 14, Bremen', '295 AZN / gecə' FROM dual UNION ALL
  SELECT 204, 'Bremen', 'Almaniya', 'Ulduz Otel', 'hotel', NULL, 'Vağzal küçəsi 33, Bremen', '195 AZN / gecə' FROM dual UNION ALL
  SELECT 205, 'Bremen', 'Almaniya', 'Səbət Market', 'market', NULL, 'Bazar küçəsi 13, Bremen', 'Hər gün 08:00–22:00' FROM dual UNION ALL
  SELECT 206, 'London', 'Böyük Britaniya', 'Biq Ben', 'landmark', 'clock_tower', 'London, Böyük Britaniya', NULL FROM dual UNION ALL
  SELECT 207, 'London', 'Böyük Britaniya', 'London gözü', 'landmark', 'wheel', 'London, Böyük Britaniya', NULL FROM dual UNION ALL
  SELECT 208, 'London', 'Böyük Britaniya', 'Məhəllə Marketi', 'market', NULL, 'Bazar küçəsi 61, London', 'Hər gün 08:00–22:00' FROM dual UNION ALL
  SELECT 209, 'Mançester', 'Böyük Britaniya', 'Mançester ratuşası', 'landmark', 'clock_tower', 'Mançester, Böyük Britaniya', NULL FROM dual UNION ALL
  SELECT 210, 'Mançester', 'Böyük Britaniya', 'Meydan Otel', 'hotel', NULL, 'Mərkəzi küçə 14, Mançester', '430 AZN / gecə' FROM dual UNION ALL
  SELECT 211, 'Mançester', 'Böyük Britaniya', 'Ulduz Otel', 'hotel', NULL, 'Vağzal küçəsi 17, Mançester', '275 AZN / gecə' FROM dual UNION ALL
  SELECT 212, 'Mançester', 'Böyük Britaniya', 'Məhəllə Marketi', 'market', NULL, 'Bazar küçəsi 5, Mançester', 'Hər gün 08:00–22:00' FROM dual UNION ALL
  SELECT 213, 'Birminqem', 'Böyük Britaniya', 'Birminqem kitabxanası', 'landmark', 'modern_museum', 'Birminqem, Böyük Britaniya', NULL FROM dual UNION ALL
  SELECT 214, 'Birminqem', 'Böyük Britaniya', 'Bağ Otel', 'hotel', NULL, 'Mərkəzi küçə 18, Birminqem', '385 AZN / gecə' FROM dual UNION ALL
  SELECT 215, 'Birminqem', 'Böyük Britaniya', 'Kompas Otel', 'hotel', NULL, 'Vağzal küçəsi 1, Birminqem', '235 AZN / gecə' FROM dual UNION ALL
  SELECT 216, 'Birminqem', 'Böyük Britaniya', 'Gündəlik Market', 'market', NULL, 'Bazar küçəsi 14, Birminqem', 'Hər gün 08:00–22:00' FROM dual UNION ALL
  SELECT 217, 'Liverpul', 'Böyük Britaniya', 'Royal Liver binası', 'landmark', 'clock_tower', 'Liverpul, Böyük Britaniya', NULL FROM dual UNION ALL
  SELECT 218, 'Liverpul', 'Böyük Britaniya', 'Sahil Otel', 'hotel', NULL, 'Mərkəzi küçə 2, Liverpul', '435 AZN / gecə' FROM dual UNION ALL
  SELECT 219, 'Liverpul', 'Böyük Britaniya', 'Ulduz Otel', 'hotel', NULL, 'Vağzal küçəsi 33, Liverpul', '285 AZN / gecə' FROM dual UNION ALL
  SELECT 220, 'Liverpul', 'Böyük Britaniya', 'Səbət Market', 'market', NULL, 'Bazar küçəsi 41, Liverpul', 'Hər gün 08:00–22:00' FROM dual UNION ALL
  SELECT 221, 'Edinburq', 'Böyük Britaniya', 'Edinburq qalası', 'landmark', 'castle', 'Edinburq, Böyük Britaniya', NULL FROM dual UNION ALL
  SELECT 222, 'Edinburq', 'Böyük Britaniya', 'Mavi Körfəz Otel', 'hotel', NULL, 'Mərkəzi küçə 58, Edinburq', '415 AZN / gecə' FROM dual UNION ALL
  SELECT 223, 'Edinburq', 'Böyük Britaniya', 'Məhəllə Marketi', 'market', NULL, 'Bazar küçəsi 9, Edinburq', 'Hər gün 08:00–22:00' FROM dual UNION ALL
  SELECT 224, 'Qlazqo', 'Böyük Britaniya', 'Qlazqo kafedralı', 'landmark', 'cathedral', 'Qlazqo, Böyük Britaniya', NULL FROM dual UNION ALL
  SELECT 225, 'Qlazqo', 'Böyük Britaniya', 'Körpü Otel', 'hotel', NULL, 'Mərkəzi küçə 48, Qlazqo', '345 AZN / gecə' FROM dual UNION ALL
  SELECT 226, 'Qlazqo', 'Böyük Britaniya', 'Gündəlik Market', 'market', NULL, 'Bazar küçəsi 24, Qlazqo', 'Hər gün 08:00–22:00' FROM dual UNION ALL
  SELECT 227, 'Kardiff', 'Böyük Britaniya', 'Kardiff qalası', 'landmark', 'castle', 'Kardiff, Böyük Britaniya', NULL FROM dual UNION ALL
  SELECT 228, 'Kardiff', 'Böyük Britaniya', 'Mavi Körfəz Otel', 'hotel', NULL, 'Mərkəzi küçə 34, Kardiff', '365 AZN / gecə' FROM dual UNION ALL
  SELECT 229, 'Kardiff', 'Böyük Britaniya', 'Gündəlik Market', 'market', NULL, 'Bazar küçəsi 5, Kardiff', 'Hər gün 08:00–22:00' FROM dual UNION ALL
  SELECT 230, 'Belfast', 'Böyük Britaniya', 'Titanik muzeyi', 'landmark', 'modern_museum', 'Belfast, Böyük Britaniya', NULL FROM dual UNION ALL
  SELECT 231, 'Belfast', 'Böyük Britaniya', 'Dalğa Otel', 'hotel', NULL, 'Mərkəzi küçə 54, Belfast', '460 AZN / gecə' FROM dual UNION ALL
  SELECT 232, 'Belfast', 'Böyük Britaniya', 'Məhəllə Marketi', 'market', NULL, 'Bazar küçəsi 32, Belfast', 'Hər gün 08:00–22:00' FROM dual UNION ALL
  SELECT 233, 'Bristol', 'Böyük Britaniya', 'Klifton körpüsü', 'landmark', 'bridge', 'Bristol, Böyük Britaniya', NULL FROM dual UNION ALL
  SELECT 234, 'Bristol', 'Böyük Britaniya', 'Körpü Otel', 'hotel', NULL, 'Mərkəzi küçə 42, Bristol', '310 AZN / gecə' FROM dual UNION ALL
  SELECT 235, 'Bristol', 'Böyük Britaniya', 'Gündəlik Market', 'market', NULL, 'Bazar küçəsi 55, Bristol', 'Hər gün 08:00–22:00' FROM dual UNION ALL
  SELECT 236, 'Lids', 'Böyük Britaniya', 'Lids ratuşası', 'landmark', 'clock_tower', 'Lids, Böyük Britaniya', NULL FROM dual UNION ALL
  SELECT 237, 'Lids', 'Böyük Britaniya', 'Bağ Otel', 'hotel', NULL, 'Mərkəzi küçə 21, Lids', '385 AZN / gecə' FROM dual UNION ALL
  SELECT 238, 'Lids', 'Böyük Britaniya', 'Səbət Market', 'market', NULL, 'Bazar küçəsi 70, Lids', 'Hər gün 08:00–22:00' FROM dual UNION ALL
  SELECT 239, 'Oksford', 'Böyük Britaniya', 'Radkliff kamerası', 'landmark', 'dome', 'Oksford, Böyük Britaniya', NULL FROM dual UNION ALL
  SELECT 240, 'Oksford', 'Böyük Britaniya', 'Körpü Otel', 'hotel', NULL, 'Mərkəzi küçə 6, Oksford', '330 AZN / gecə' FROM dual UNION ALL
  SELECT 241, 'Oksford', 'Böyük Britaniya', 'Məhəllə Marketi', 'market', NULL, 'Bazar küçəsi 58, Oksford', 'Hər gün 08:00–22:00' FROM dual UNION ALL
  SELECT 242, 'Kembric', 'Böyük Britaniya', 'Kinqs Kollec kapellası', 'landmark', 'cathedral', 'Kembric, Böyük Britaniya', NULL FROM dual UNION ALL
  SELECT 243, 'Kembric', 'Böyük Britaniya', 'Körpü Otel', 'hotel', NULL, 'Mərkəzi küçə 34, Kembric', '320 AZN / gecə' FROM dual UNION ALL
  SELECT 244, 'Kembric', 'Böyük Britaniya', 'Süfrə Restoranı', 'restaurant', NULL, 'Bazar küçəsi 43, Kembric', '60 AZN / nəfər' FROM dual UNION ALL
  SELECT 245, 'Kembric', 'Böyük Britaniya', 'Gündəlik Market', 'market', NULL, 'Bazar küçəsi 24, Kembric', 'Hər gün 08:00–22:00' FROM dual UNION ALL
  SELECT 246, 'Dublin', 'İrlandiya', 'Dublin qalası', 'landmark', 'castle', 'Dublin, İrlandiya', NULL FROM dual UNION ALL
  SELECT 247, 'Dublin', 'İrlandiya', 'Panorama Otel', 'hotel', NULL, 'Mərkəzi küçə 22, Dublin', '335 AZN / gecə' FROM dual UNION ALL
  SELECT 248, 'Dublin', 'İrlandiya', 'Kompas Otel', 'hotel', NULL, 'Vağzal küçəsi 9, Dublin', '215 AZN / gecə' FROM dual UNION ALL
  SELECT 249, 'Dublin', 'İrlandiya', 'Məhəllə Marketi', 'market', NULL, 'Bazar küçəsi 44, Dublin', 'Hər gün 08:00–22:00' FROM dual UNION ALL
  SELECT 250, 'Kork', 'İrlandiya', 'Sent-Fin-Barr kafedralı', 'landmark', 'cathedral', 'Kork, İrlandiya', NULL FROM dual UNION ALL
  SELECT 251, 'Kork', 'İrlandiya', 'Körpü Otel', 'hotel', NULL, 'Mərkəzi küçə 56, Kork', '390 AZN / gecə' FROM dual UNION ALL
  SELECT 252, 'Kork', 'İrlandiya', 'Yaşıl Market', 'market', NULL, 'Bazar küçəsi 68, Kork', 'Hər gün 08:00–22:00' FROM dual UNION ALL
  SELECT 253, 'Paris', 'Fransa', 'Eyfel qülləsi', 'landmark', 'eiffel', 'Paris, Fransa', NULL FROM dual UNION ALL
  SELECT 254, 'Paris', 'Fransa', 'Zəfər tağı', 'landmark', 'arch', 'Paris, Fransa', NULL FROM dual UNION ALL
  SELECT 255, 'Paris', 'Fransa', 'Məhəllə Marketi', 'market', NULL, 'Bazar küçəsi 71, Paris', 'Hər gün 08:00–22:00' FROM dual UNION ALL
  SELECT 256, 'Marsel', 'Fransa', 'Notr-Dam-de-la-Qard', 'landmark', 'church', 'Marsel, Fransa', NULL FROM dual UNION ALL
  SELECT 257, 'Marsel', 'Fransa', 'Mavi Körfəz Otel', 'hotel', NULL, 'Mərkəzi küçə 58, Marsel', '390 AZN / gecə' FROM dual UNION ALL
  SELECT 258, 'Marsel', 'Fransa', 'Məhəllə Marketi', 'market', NULL, 'Bazar küçəsi 43, Marsel', 'Hər gün 08:00–22:00' FROM dual UNION ALL
  SELECT 259, 'Lion', 'Fransa', 'Furvyer bazilikası', 'landmark', 'cathedral', 'Lion, Fransa', NULL FROM dual UNION ALL
  SELECT 260, 'Lion', 'Fransa', 'Çayqırağı Otel', 'hotel', NULL, 'Mərkəzi küçə 54, Lion', '385 AZN / gecə' FROM dual UNION ALL
  SELECT 261, 'Lion', 'Fransa', 'Qala Restoranı', 'restaurant', NULL, 'Bazar küçəsi 19, Lion', '45 AZN / nəfər' FROM dual UNION ALL
  SELECT 262, 'Lion', 'Fransa', 'Gündəlik Market', 'market', NULL, 'Bazar küçəsi 56, Lion', 'Hər gün 08:00–22:00' FROM dual UNION ALL
  SELECT 263, 'Nitsa', 'Fransa', 'Massena muzeyi', 'landmark', 'palace', 'Nitsa, Fransa', NULL FROM dual UNION ALL
  SELECT 264, 'Nitsa', 'Fransa', 'Sahil Otel', 'hotel', NULL, 'Mərkəzi küçə 42, Nitsa', '285 AZN / gecə' FROM dual UNION ALL
  SELECT 265, 'Nitsa', 'Fransa', 'Süfrə Restoranı', 'restaurant', NULL, 'Bazar küçəsi 33, Nitsa', '55 AZN / nəfər' FROM dual UNION ALL
  SELECT 266, 'Nitsa', 'Fransa', 'Məhəllə Marketi', 'market', NULL, 'Bazar küçəsi 36, Nitsa', 'Hər gün 08:00–22:00' FROM dual UNION ALL
  SELECT 267, 'Tuluza', 'Fransa', 'Sen-Sernen bazilikası', 'landmark', 'church', 'Tuluza, Fransa', NULL FROM dual UNION ALL
  SELECT 268, 'Tuluza', 'Fransa', 'Körpü Otel', 'hotel', NULL, 'Mərkəzi küçə 6, Tuluza', '275 AZN / gecə' FROM dual UNION ALL
  SELECT 269, 'Tuluza', 'Fransa', 'Qala Restoranı', 'restaurant', NULL, 'Bazar küçəsi 41, Tuluza', '55 AZN / nəfər' FROM dual UNION ALL
  SELECT 270, 'Tuluza', 'Fransa', 'Məhəllə Marketi', 'market', NULL, 'Bazar küçəsi 26, Tuluza', 'Hər gün 08:00–22:00' FROM dual UNION ALL
  SELECT 271, 'Bordo', 'Fransa', 'Birja sarayı', 'landmark', 'palace', 'Bordo, Fransa', NULL FROM dual UNION ALL
  SELECT 272, 'Bordo', 'Fransa', 'Çayqırağı Otel', 'hotel', NULL, 'Mərkəzi küçə 30, Bordo', '345 AZN / gecə' FROM dual UNION ALL
  SELECT 273, 'Bordo', 'Fransa', 'Bərəkət Market', 'market', NULL, 'Bazar küçəsi 29, Bordo', 'Hər gün 08:00–22:00' FROM dual UNION ALL
  SELECT 274, 'Lill', 'Fransa', 'Lill ratuşası', 'landmark', 'clock_tower', 'Lill, Fransa', NULL FROM dual UNION ALL
  SELECT 275, 'Lill', 'Fransa', 'Bağ Otel', 'hotel', NULL, 'Mərkəzi küçə 6, Lill', '275 AZN / gecə' FROM dual UNION ALL
  SELECT 276, 'Lill', 'Fransa', 'Ləzzət Bistro', 'restaurant', NULL, 'Bazar küçəsi 7, Lill', '60 AZN / nəfər' FROM dual UNION ALL
  SELECT 277, 'Lill', 'Fransa', 'Məhəllə Marketi', 'market', NULL, 'Bazar küçəsi 41, Lill', 'Hər gün 08:00–22:00' FROM dual UNION ALL
  SELECT 278, 'Strasburq', 'Fransa', 'Strasburq kafedralı', 'landmark', 'cathedral', 'Strasburq, Fransa', NULL FROM dual UNION ALL
  SELECT 279, 'Strasburq', 'Fransa', 'Panorama Otel', 'hotel', NULL, 'Mərkəzi küçə 36, Strasburq', '305 AZN / gecə' FROM dual UNION ALL
  SELECT 280, 'Strasburq', 'Fransa', 'Süfrə Restoranı', 'restaurant', NULL, 'Bazar küçəsi 23, Strasburq', '60 AZN / nəfər' FROM dual UNION ALL
  SELECT 281, 'Strasburq', 'Fransa', 'Gündəlik Market', 'market', NULL, 'Bazar küçəsi 33, Strasburq', 'Hər gün 08:00–22:00' FROM dual UNION ALL
  SELECT 282, 'Nant', 'Fransa', 'Bretan hersoqlarının qalası', 'landmark', 'castle', 'Nant, Fransa', NULL FROM dual UNION ALL
  SELECT 283, 'Nant', 'Fransa', 'Çayqırağı Otel', 'hotel', NULL, 'Mərkəzi küçə 39, Nant', '335 AZN / gecə' FROM dual UNION ALL
  SELECT 284, 'Nant', 'Fransa', 'Kompas Otel', 'hotel', NULL, 'Vağzal küçəsi 1, Nant', '235 AZN / gecə' FROM dual UNION ALL
  SELECT 285, 'Nant', 'Fransa', 'Gündəlik Market', 'market', NULL, 'Bazar küçəsi 68, Nant', 'Hər gün 08:00–22:00' FROM dual UNION ALL
  SELECT 286, 'Monpelye', 'Fransa', 'Monpelye Zəfər tağı', 'landmark', 'arch', 'Monpelye, Fransa', NULL FROM dual UNION ALL
  SELECT 287, 'Monpelye', 'Fransa', 'Meydan Otel', 'hotel', NULL, 'Mərkəzi küçə 14, Monpelye', '345 AZN / gecə' FROM dual UNION ALL
  SELECT 288, 'Monpelye', 'Fransa', 'Ulduz Otel', 'hotel', NULL, 'Vağzal küçəsi 33, Monpelye', '245 AZN / gecə' FROM dual UNION ALL
  SELECT 289, 'Monpelye', 'Fransa', 'Səbət Market', 'market', NULL, 'Bazar küçəsi 45, Monpelye', 'Hər gün 08:00–22:00' FROM dual UNION ALL
  SELECT 290, 'Monako', 'Monako', 'Knyaz sarayı', 'landmark', 'castle', 'Monako, Monako', NULL FROM dual UNION ALL
  SELECT 291, 'Monako', 'Monako', 'Mavi Körfəz Otel', 'hotel', NULL, 'Mərkəzi küçə 10, Monako', '585 AZN / gecə' FROM dual UNION ALL
  SELECT 292, 'Monako', 'Monako', 'Məhəllə Marketi', 'market', NULL, 'Bazar küçəsi 17, Monako', 'Hər gün 08:00–22:00' FROM dual UNION ALL
  SELECT 293, 'Madrid', 'İspaniya', 'Kral sarayı', 'landmark', 'palace', 'Madrid, İspaniya', NULL FROM dual UNION ALL
  SELECT 294, 'Madrid', 'İspaniya', 'Bağ Otel', 'hotel', NULL, 'Mərkəzi küçə 54, Madrid', '310 AZN / gecə' FROM dual UNION ALL
  SELECT 295, 'Madrid', 'İspaniya', 'Ulduz Otel', 'hotel', NULL, 'Vağzal küçəsi 9, Madrid', '160 AZN / gecə' FROM dual UNION ALL
  SELECT 296, 'Madrid', 'İspaniya', 'Səbət Market', 'market', NULL, 'Bazar küçəsi 21, Madrid', 'Hər gün 08:00–22:00' FROM dual UNION ALL
  SELECT 297, 'Barselona', 'İspaniya', 'Saqrada Familiya', 'landmark', 'cathedral', 'Barselona, İspaniya', NULL FROM dual UNION ALL
  SELECT 298, 'Barselona', 'İspaniya', 'Dalğa Otel', 'hotel', NULL, 'Mərkəzi küçə 18, Barselona', '260 AZN / gecə' FROM dual UNION ALL
  SELECT 299, 'Barselona', 'İspaniya', 'Ulduz Otel', 'hotel', NULL, 'Vağzal küçəsi 1, Barselona', '180 AZN / gecə' FROM dual UNION ALL
  SELECT 300, 'Barselona', 'İspaniya', 'Səbət Market', 'market', NULL, 'Bazar küçəsi 53, Barselona', 'Hər gün 08:00–22:00' FROM dual UNION ALL
  SELECT 301, 'Valensiya', 'İspaniya', 'İncəsənət və Elm şəhərciyi', 'landmark', 'modern_museum', 'Valensiya, İspaniya', NULL FROM dual UNION ALL
  SELECT 302, 'Valensiya', 'İspaniya', 'Mavi Körfəz Otel', 'hotel', NULL, 'Mərkəzi küçə 22, Valensiya', '230 AZN / gecə' FROM dual UNION ALL
  SELECT 303, 'Valensiya', 'İspaniya', 'Məhəllə Marketi', 'market', NULL, 'Bazar küçəsi 38, Valensiya', 'Hər gün 08:00–22:00' FROM dual UNION ALL
  SELECT 304, 'Sevilya', 'İspaniya', 'Xiralda', 'landmark', 'clock_tower', 'Sevilya, İspaniya', NULL FROM dual UNION ALL
  SELECT 305, 'Sevilya', 'İspaniya', 'Çayqırağı Otel', 'hotel', NULL, 'Mərkəzi küçə 26, Sevilya', '225 AZN / gecə' FROM dual UNION ALL
  SELECT 306, 'Sevilya', 'İspaniya', 'Ulduz Otel', 'hotel', NULL, 'Vağzal küçəsi 13, Sevilya', '200 AZN / gecə' FROM dual UNION ALL
  SELECT 307, 'Sevilya', 'İspaniya', 'Səbət Market', 'market', NULL, 'Bazar küçəsi 51, Sevilya', 'Hər gün 08:00–22:00' FROM dual UNION ALL
  SELECT 308, 'Bilbao', 'İspaniya', 'Quqqenhaym muzeyi', 'landmark', 'modern_museum', 'Bilbao, İspaniya', NULL FROM dual UNION ALL
  SELECT 309, 'Bilbao', 'İspaniya', 'Körpü Otel', 'hotel', NULL, 'Mərkəzi küçə 42, Bilbao', '295 AZN / gecə' FROM dual UNION ALL
  SELECT 310, 'Bilbao', 'İspaniya', 'Səbət Market', 'market', NULL, 'Bazar küçəsi 25, Bilbao', 'Hər gün 08:00–22:00' FROM dual UNION ALL
  SELECT 311, 'Malaqa', 'İspaniya', 'Alkasaba', 'landmark', 'fortress', 'Malaqa, İspaniya', NULL FROM dual UNION ALL
  SELECT 312, 'Malaqa', 'İspaniya', 'Mavi Körfəz Otel', 'hotel', NULL, 'Mərkəzi küçə 34, Malaqa', '225 AZN / gecə' FROM dual UNION ALL
  SELECT 313, 'Malaqa', 'İspaniya', 'Məhəllə Marketi', 'market', NULL, 'Bazar küçəsi 69, Malaqa', 'Hər gün 08:00–22:00' FROM dual UNION ALL
  SELECT 314, 'Saraqosa', 'İspaniya', 'Pilar bazilikası', 'landmark', 'mosque', 'Saraqosa, İspaniya', NULL FROM dual UNION ALL
  SELECT 315, 'Saraqosa', 'İspaniya', 'Çayqırağı Otel', 'hotel', NULL, 'Mərkəzi küçə 14, Saraqosa', '250 AZN / gecə' FROM dual UNION ALL
  SELECT 316, 'Saraqosa', 'İspaniya', 'Kompas Otel', 'hotel', NULL, 'Vağzal küçəsi 33, Saraqosa', '205 AZN / gecə' FROM dual UNION ALL
  SELECT 317, 'Saraqosa', 'İspaniya', 'Səbət Market', 'market', NULL, 'Bazar küçəsi 70, Saraqosa', 'Hər gün 08:00–22:00' FROM dual UNION ALL
  SELECT 318, 'Qranada', 'İspaniya', 'Əlhəmra', 'landmark', 'castle', 'Qranada, İspaniya', NULL FROM dual UNION ALL
  SELECT 319, 'Qranada', 'İspaniya', 'Dağ Mənzərəsi Otel', 'hotel', NULL, 'Mərkəzi küçə 30, Qranada', '255 AZN / gecə' FROM dual UNION ALL
  SELECT 320, 'Qranada', 'İspaniya', 'Qala Restoranı', 'restaurant', NULL, 'Bazar küçəsi 21, Qranada', '55 AZN / nəfər' FROM dual UNION ALL
  SELECT 321, 'Qranada', 'İspaniya', 'Səbət Market', 'market', NULL, 'Bazar küçəsi 61, Qranada', 'Hər gün 08:00–22:00' FROM dual UNION ALL
  SELECT 322, 'Palma', 'İspaniya', 'Palma kafedralı', 'landmark', 'cathedral', 'Palma, İspaniya', NULL FROM dual UNION ALL
  SELECT 323, 'Palma', 'İspaniya', 'Mavi Körfəz Otel', 'hotel', NULL, 'Mərkəzi küçə 10, Palma', '310 AZN / gecə' FROM dual UNION ALL
  SELECT 324, 'Palma', 'İspaniya', 'Süfrə Restoranı', 'restaurant', NULL, 'Bazar küçəsi 3, Palma', '35 AZN / nəfər' FROM dual UNION ALL
  SELECT 325, 'Palma', 'İspaniya', 'Məhəllə Marketi', 'market', NULL, 'Bazar küçəsi 39, Palma', 'Hər gün 08:00–22:00' FROM dual UNION ALL
  SELECT 326, 'Lissabon', 'Portuqaliya', 'Belen qülləsi', 'landmark', 'castle', 'Lissabon, Portuqaliya', NULL FROM dual UNION ALL
  SELECT 327, 'Lissabon', 'Portuqaliya', 'Sahil Otel', 'hotel', NULL, 'Mərkəzi küçə 14, Lissabon', '260 AZN / gecə' FROM dual UNION ALL
  SELECT 328, 'Lissabon', 'Portuqaliya', 'Tranzit Otel', 'hotel', NULL, 'Vağzal küçəsi 17, Lissabon', '170 AZN / gecə' FROM dual UNION ALL
  SELECT 329, 'Lissabon', 'Portuqaliya', 'Ləzzət Bistro', 'restaurant', NULL, 'Bazar küçəsi 27, Lissabon', '35 AZN / nəfər' FROM dual UNION ALL
  SELECT 330, 'Lissabon', 'Portuqaliya', 'Məhəllə Marketi', 'market', NULL, 'Bazar küçəsi 23, Lissabon', 'Hər gün 08:00–22:00' FROM dual UNION ALL
  SELECT 331, 'Portu', 'Portuqaliya', 'Dom Luiş körpüsü', 'landmark', 'bridge', 'Portu, Portuqaliya', NULL FROM dual UNION ALL
  SELECT 332, 'Portu', 'Portuqaliya', 'Körpü Otel', 'hotel', NULL, 'Mərkəzi küçə 42, Portu', '230 AZN / gecə' FROM dual UNION ALL
  SELECT 333, 'Portu', 'Portuqaliya', 'Ləzzət Bistro', 'restaurant', NULL, 'Bazar küçəsi 47, Portu', '45 AZN / nəfər' FROM dual UNION ALL
  SELECT 334, 'Portu', 'Portuqaliya', 'Məhəllə Marketi', 'market', NULL, 'Bazar küçəsi 69, Portu', 'Hər gün 08:00–22:00' FROM dual UNION ALL
  SELECT 335, 'Roma', 'İtaliya', 'Kolizey', 'landmark', 'colosseum', 'Roma, İtaliya', NULL FROM dual UNION ALL
  SELECT 336, 'Roma', 'İtaliya', 'Müqəddəs Pyotr bazilikası', 'landmark', 'dome', 'Roma, İtaliya', NULL FROM dual UNION ALL
  SELECT 337, 'Roma', 'İtaliya', 'Çayqırağı Otel', 'hotel', NULL, 'Mərkəzi küçə 51, Roma', '305 AZN / gecə' FROM dual UNION ALL
  SELECT 338, 'Roma', 'İtaliya', 'Ulduz Otel', 'hotel', NULL, 'Vağzal küçəsi 25, Roma', '205 AZN / gecə' FROM dual UNION ALL
  SELECT 339, 'Roma', 'İtaliya', 'Gündəlik Market', 'market', NULL, 'Bazar küçəsi 71, Roma', 'Hər gün 08:00–22:00' FROM dual UNION ALL
  SELECT 340, 'Milan', 'İtaliya', 'Milan kafedralı', 'landmark', 'cathedral', 'Milan, İtaliya', NULL FROM dual UNION ALL
  SELECT 341, 'Milan', 'İtaliya', 'Səyahət Otel', 'hotel', NULL, 'Mərkəzi küçə 10, Milan', '315 AZN / gecə' FROM dual UNION ALL
  SELECT 342, 'Milan', 'İtaliya', 'Ulduz Otel', 'hotel', NULL, 'Vağzal küçəsi 17, Milan', '190 AZN / gecə' FROM dual UNION ALL
  SELECT 343, 'Milan', 'İtaliya', 'Məhəllə Marketi', 'market', NULL, 'Bazar küçəsi 37, Milan', 'Hər gün 08:00–22:00' FROM dual UNION ALL
  SELECT 344, 'Venesiya', 'İtaliya', 'Müqəddəs Mark zəng qülləsi', 'landmark', 'clock_tower', 'Venesiya, İtaliya', NULL FROM dual UNION ALL
  SELECT 345, 'Venesiya', 'İtaliya', 'Sahil Otel', 'hotel', NULL, 'Mərkəzi küçə 26, Venesiya', '335 AZN / gecə' FROM dual UNION ALL
  SELECT 346, 'Venesiya', 'İtaliya', 'Ulduz Otel', 'hotel', NULL, 'Vağzal küçəsi 33, Venesiya', '185 AZN / gecə' FROM dual UNION ALL
  SELECT 347, 'Venesiya', 'İtaliya', 'Məhəllə Marketi', 'market', NULL, 'Bazar küçəsi 49, Venesiya', 'Hər gün 08:00–22:00' FROM dual UNION ALL
  SELECT 348, 'Florensiya', 'İtaliya', 'Santa-Maria-del-Fyore', 'landmark', 'dome', 'Florensiya, İtaliya', NULL FROM dual UNION ALL
  SELECT 349, 'Florensiya', 'İtaliya', 'Çayqırağı Otel', 'hotel', NULL, 'Mərkəzi küçə 2, Florensiya', '320 AZN / gecə' FROM dual UNION ALL
  SELECT 350, 'Florensiya', 'İtaliya', 'Kompas Otel', 'hotel', NULL, 'Vağzal küçəsi 1, Florensiya', '215 AZN / gecə' FROM dual UNION ALL
  SELECT 351, 'Florensiya', 'İtaliya', 'Gündəlik Market', 'market', NULL, 'Bazar küçəsi 16, Florensiya', 'Hər gün 08:00–22:00' FROM dual UNION ALL
  SELECT 352, 'Neapol', 'İtaliya', 'Yeni qala', 'landmark', 'castle', 'Neapol, İtaliya', NULL FROM dual UNION ALL
  SELECT 353, 'Neapol', 'İtaliya', 'Dalğa Otel', 'hotel', NULL, 'Mərkəzi küçə 6, Neapol', '265 AZN / gecə' FROM dual UNION ALL
  SELECT 354, 'Neapol', 'İtaliya', 'Ulduz Otel', 'hotel', NULL, 'Vağzal küçəsi 1, Neapol', '160 AZN / gecə' FROM dual UNION ALL
  SELECT 355, 'Neapol', 'İtaliya', 'Səbət Market', 'market', NULL, 'Bazar küçəsi 9, Neapol', 'Hər gün 08:00–22:00' FROM dual UNION ALL
  SELECT 356, 'Turin', 'İtaliya', 'Mole Antonelliana', 'landmark', 'dome', 'Turin, İtaliya', NULL FROM dual UNION ALL
  SELECT 357, 'Turin', 'İtaliya', 'Çayqırağı Otel', 'hotel', NULL, 'Mərkəzi küçə 18, Turin', '345 AZN / gecə' FROM dual UNION ALL
  SELECT 358, 'Turin', 'İtaliya', 'Ləzzət Bistro', 'restaurant', NULL, 'Bazar küçəsi 27, Turin', '40 AZN / nəfər' FROM dual UNION ALL
  SELECT 359, 'Turin', 'İtaliya', 'Məhəllə Marketi', 'market', NULL, 'Bazar küçəsi 47, Turin', 'Hər gün 08:00–22:00' FROM dual UNION ALL
  SELECT 360, 'Bolonya', 'İtaliya', 'İki qüllə', 'landmark', 'leaning_tower', 'Bolonya, İtaliya', NULL FROM dual UNION ALL
  SELECT 361, 'Bolonya', 'İtaliya', 'Meydan Otel', 'hotel', NULL, 'Mərkəzi küçə 34, Bolonya', '270 AZN / gecə' FROM dual UNION ALL
  SELECT 362, 'Bolonya', 'İtaliya', 'Çinar Restoranı', 'restaurant', NULL, 'Bazar küçəsi 25, Bolonya', '45 AZN / nəfər' FROM dual UNION ALL
  SELECT 363, 'Bolonya', 'İtaliya', 'Səbət Market', 'market', NULL, 'Bazar küçəsi 64, Bolonya', 'Hər gün 08:00–22:00' FROM dual UNION ALL
  SELECT 364, 'Genuya', 'İtaliya', 'Genuya mayakı', 'landmark', 'lighthouse', 'Genuya, İtaliya', NULL FROM dual UNION ALL
  SELECT 365, 'Genuya', 'İtaliya', 'Mavi Körfəz Otel', 'hotel', NULL, 'Mərkəzi küçə 34, Genuya', '340 AZN / gecə' FROM dual UNION ALL
  SELECT 366, 'Genuya', 'İtaliya', 'Səbət Market', 'market', NULL, 'Bazar küçəsi 38, Genuya', 'Hər gün 08:00–22:00' FROM dual UNION ALL
  SELECT 367, 'Palermo', 'İtaliya', 'Palermo kafedralı', 'landmark', 'cathedral', 'Palermo, İtaliya', NULL FROM dual UNION ALL
  SELECT 368, 'Palermo', 'İtaliya', 'Dalğa Otel', 'hotel', NULL, 'Mərkəzi küçə 8, Palermo', '290 AZN / gecə' FROM dual UNION ALL
  SELECT 369, 'Palermo', 'İtaliya', 'Süfrə Restoranı', 'restaurant', NULL, 'Bazar küçəsi 37, Palermo', '55 AZN / nəfər' FROM dual UNION ALL
  SELECT 370, 'Palermo', 'İtaliya', 'Səbət Market', 'market', NULL, 'Bazar küçəsi 42, Palermo', 'Hər gün 08:00–22:00' FROM dual UNION ALL
  SELECT 371, 'Piza', 'İtaliya', 'Piza qülləsi', 'landmark', 'leaning_tower', 'Piza, İtaliya', NULL FROM dual UNION ALL
  SELECT 372, 'Piza', 'İtaliya', 'Panorama Otel', 'hotel', NULL, 'Mərkəzi küçə 9, Piza', '335 AZN / gecə' FROM dual UNION ALL
  SELECT 373, 'Piza', 'İtaliya', 'Süfrə Restoranı', 'restaurant', NULL, 'Bazar küçəsi 13, Piza', '55 AZN / nəfər' FROM dual UNION ALL
  SELECT 374, 'Piza', 'İtaliya', 'Məhəllə Marketi', 'market', NULL, 'Bazar küçəsi 49, Piza', 'Hər gün 08:00–22:00' FROM dual UNION ALL
  SELECT 375, 'Verona', 'İtaliya', 'Verona arenası', 'landmark', 'colosseum', 'Verona, İtaliya', NULL FROM dual UNION ALL
  SELECT 376, 'Verona', 'İtaliya', 'Panorama Otel', 'hotel', NULL, 'Mərkəzi küçə 42, Verona', '230 AZN / gecə' FROM dual UNION ALL
  SELECT 377, 'Verona', 'İtaliya', 'Dad Restoranı', 'restaurant', NULL, 'Bazar küçəsi 29, Verona', '60 AZN / nəfər' FROM dual UNION ALL
  SELECT 378, 'Verona', 'İtaliya', 'Məhəllə Marketi', 'market', NULL, 'Bazar küçəsi 49, Verona', 'Hər gün 08:00–22:00' FROM dual UNION ALL
  SELECT 379, 'Bari', 'İtaliya', 'Şvabiya qalası', 'landmark', 'castle', 'Bari, İtaliya', NULL FROM dual UNION ALL
  SELECT 380, 'Bari', 'İtaliya', 'Mavi Körfəz Otel', 'hotel', NULL, 'Mərkəzi küçə 23, Bari', '290 AZN / gecə' FROM dual UNION ALL
  SELECT 381, 'Bari', 'İtaliya', 'Süfrə Restoranı', 'restaurant', NULL, 'Bazar küçəsi 3, Bari', '40 AZN / nəfər' FROM dual UNION ALL
  SELECT 382, 'Bari', 'İtaliya', 'Gündəlik Market', 'market', NULL, 'Bazar küçəsi 53, Bari', 'Hər gün 08:00–22:00' FROM dual UNION ALL
  SELECT 383, 'San-Marino', 'San-Marino', 'Quaita qalası', 'landmark', 'castle', 'San-Marino, San-Marino', NULL FROM dual UNION ALL
  SELECT 384, 'San-Marino', 'San-Marino', 'Zirvə Otel', 'hotel', NULL, 'Mərkəzi küçə 38, San-Marino', '185 AZN / gecə' FROM dual UNION ALL
  SELECT 385, 'San-Marino', 'San-Marino', 'Kompas Otel', 'hotel', NULL, 'Vağzal küçəsi 33, San-Marino', '165 AZN / gecə' FROM dual UNION ALL
  SELECT 386, 'San-Marino', 'San-Marino', 'Səbət Market', 'market', NULL, 'Bazar küçəsi 74, San-Marino', 'Hər gün 08:00–22:00' FROM dual UNION ALL
  SELECT 387, 'Valletta', 'Malta', 'Müqəddəs Yəhya kafedralı', 'landmark', 'church', 'Valletta, Malta', NULL FROM dual UNION ALL
  SELECT 388, 'Valletta', 'Malta', 'Dalğa Otel', 'hotel', NULL, 'Mərkəzi küçə 30, Valletta', '225 AZN / gecə' FROM dual UNION ALL
  SELECT 389, 'Valletta', 'Malta', 'Gündəlik Market', 'market', NULL, 'Bazar küçəsi 24, Valletta', 'Hər gün 08:00–22:00' FROM dual UNION ALL
  SELECT 390, 'Sürix', 'İsveçrə', 'Qrosmünster', 'landmark', 'cathedral', 'Sürix, İsveçrə', NULL FROM dual UNION ALL
  SELECT 391, 'Sürix', 'İsveçrə', 'Çayqırağı Otel', 'hotel', NULL, 'Mərkəzi küçə 42, Sürix', '450 AZN / gecə' FROM dual UNION ALL
  SELECT 392, 'Sürix', 'İsveçrə', 'Bərəkət Market', 'market', NULL, 'Bazar küçəsi 22, Sürix', 'Hər gün 08:00–22:00' FROM dual UNION ALL
  SELECT 393, 'Cenevrə', 'İsveçrə', 'Millətlər Sarayı', 'landmark', 'palace', 'Cenevrə, İsveçrə', NULL FROM dual UNION ALL
  SELECT 394, 'Cenevrə', 'İsveçrə', 'Çayqırağı Otel', 'hotel', NULL, 'Mərkəzi küçə 26, Cenevrə', '415 AZN / gecə' FROM dual UNION ALL
  SELECT 395, 'Cenevrə', 'İsveçrə', 'Ulduz Otel', 'hotel', NULL, 'Vağzal küçəsi 9, Cenevrə', '320 AZN / gecə' FROM dual UNION ALL
  SELECT 396, 'Cenevrə', 'İsveçrə', 'Gündəlik Market', 'market', NULL, 'Bazar küçəsi 63, Cenevrə', 'Hər gün 08:00–22:00' FROM dual UNION ALL
  SELECT 397, 'Bazel', 'İsveçrə', 'Bazel kafedralı', 'landmark', 'cathedral', 'Bazel, İsveçrə', NULL FROM dual UNION ALL
  SELECT 398, 'Bazel', 'İsveçrə', 'Çayqırağı Otel', 'hotel', NULL, 'Mərkəzi küçə 18, Bazel', '540 AZN / gecə' FROM dual UNION ALL
  SELECT 399, 'Bazel', 'İsveçrə', 'Ləzzət Bistro', 'restaurant', NULL, 'Bazar küçəsi 7, Bazel', '85 AZN / nəfər' FROM dual UNION ALL
  SELECT 400, 'Bazel', 'İsveçrə', 'Səbət Market', 'market', NULL, 'Bazar küçəsi 7, Bazel', 'Hər gün 08:00–22:00' FROM dual
) n
JOIN cities d ON d.city = n.city AND d.country = n.country
WHERE NOT EXISTS (SELECT 1 FROM places p WHERE p.city_id = d.id AND LOWER(p.name) = LOWER(n.name))
ORDER BY n.seq;

INSERT INTO places (city_id, name, place_type, variant, address, price_info)
SELECT d.id, n.name, n.place_type, n.variant, n.address, n.price_info
FROM (
  SELECT 401 AS seq, 'Bern' AS city, 'İsveçrə' AS country, 'Bern saat qülləsi' AS name, 'landmark' AS place_type, 'clock_tower' AS variant, 'Bern, İsveçrə' AS address, NULL AS price_info FROM dual UNION ALL
  SELECT 402, 'Bern', 'İsveçrə', 'Körpü Otel', 'hotel', NULL, 'Mərkəzi küçə 4, Bern', '430 AZN / gecə' FROM dual UNION ALL
  SELECT 403, 'Bern', 'İsveçrə', 'Ulduz Otel', 'hotel', NULL, 'Vağzal küçəsi 17, Bern', '325 AZN / gecə' FROM dual UNION ALL
  SELECT 404, 'Bern', 'İsveçrə', 'Məhəllə Marketi', 'market', NULL, 'Bazar küçəsi 49, Bern', 'Hər gün 08:00–22:00' FROM dual UNION ALL
  SELECT 405, 'Lozanna', 'İsveçrə', 'Lozanna kafedralı', 'landmark', 'cathedral', 'Lozanna, İsveçrə', NULL FROM dual UNION ALL
  SELECT 406, 'Lozanna', 'İsveçrə', 'Zirvə Otel', 'hotel', NULL, 'Mərkəzi küçə 2, Lozanna', '505 AZN / gecə' FROM dual UNION ALL
  SELECT 407, 'Lozanna', 'İsveçrə', 'Ulduz Otel', 'hotel', NULL, 'Vağzal küçəsi 1, Lozanna', '340 AZN / gecə' FROM dual UNION ALL
  SELECT 408, 'Lozanna', 'İsveçrə', 'Gündəlik Market', 'market', NULL, 'Bazar küçəsi 37, Lozanna', 'Hər gün 08:00–22:00' FROM dual UNION ALL
  SELECT 409, 'Vyana', 'Avstriya', 'Şönbrunn sarayı', 'landmark', 'palace', 'Vyana, Avstriya', NULL FROM dual UNION ALL
  SELECT 410, 'Vyana', 'Avstriya', 'Müqəddəs Stefan kafedralı', 'landmark', 'cathedral', 'Vyana, Avstriya', NULL FROM dual UNION ALL
  SELECT 411, 'Vyana', 'Avstriya', 'Panorama Otel', 'hotel', NULL, 'Mərkəzi küçə 30, Vyana', '315 AZN / gecə' FROM dual UNION ALL
  SELECT 412, 'Vyana', 'Avstriya', 'Ulduz Otel', 'hotel', NULL, 'Vağzal küçəsi 33, Vyana', '220 AZN / gecə' FROM dual UNION ALL
  SELECT 413, 'Vyana', 'Avstriya', 'Məhəllə Marketi', 'market', NULL, 'Bazar küçəsi 45, Vyana', 'Hər gün 08:00–22:00' FROM dual UNION ALL
  SELECT 414, 'Zalsburq', 'Avstriya', 'Hohenzalsburq qalası', 'landmark', 'castle', 'Zalsburq, Avstriya', NULL FROM dual UNION ALL
  SELECT 415, 'Zalsburq', 'Avstriya', 'Dağ Mənzərəsi Otel', 'hotel', NULL, 'Mərkəzi küçə 6, Zalsburq', '325 AZN / gecə' FROM dual UNION ALL
  SELECT 416, 'Zalsburq', 'Avstriya', 'Gündəlik Market', 'market', NULL, 'Bazar küçəsi 72, Zalsburq', 'Hər gün 08:00–22:00' FROM dual UNION ALL
  SELECT 417, 'Qrats', 'Avstriya', 'Qrats saat qülləsi', 'landmark', 'clock_tower', 'Qrats, Avstriya', NULL FROM dual UNION ALL
  SELECT 418, 'Qrats', 'Avstriya', 'Körpü Otel', 'hotel', NULL, 'Mərkəzi küçə 2, Qrats', '335 AZN / gecə' FROM dual UNION ALL
  SELECT 419, 'Qrats', 'Avstriya', 'Kompas Otel', 'hotel', NULL, 'Vağzal küçəsi 9, Qrats', '170 AZN / gecə' FROM dual UNION ALL
  SELECT 420, 'Qrats', 'Avstriya', 'Məhəllə Marketi', 'market', NULL, 'Bazar küçəsi 42, Qrats', 'Hər gün 08:00–22:00' FROM dual UNION ALL
  SELECT 421, 'İnsbruk', 'Avstriya', 'Hofburq sarayı', 'landmark', 'palace', 'İnsbruk, Avstriya', NULL FROM dual UNION ALL
  SELECT 422, 'İnsbruk', 'Avstriya', 'Bulud Otel', 'hotel', NULL, 'Mərkəzi küçə 10, İnsbruk', '340 AZN / gecə' FROM dual UNION ALL
  SELECT 423, 'İnsbruk', 'Avstriya', 'Səbət Market', 'market', NULL, 'Bazar küçəsi 50, İnsbruk', 'Hər gün 08:00–22:00' FROM dual UNION ALL
  SELECT 424, 'Amsterdam', 'Niderland', 'De Qoyer yel dəyirmanı', 'landmark', 'windmill', 'Amsterdam, Niderland', NULL FROM dual UNION ALL
  SELECT 425, 'Amsterdam', 'Niderland', 'Reyksmüzeum', 'landmark', 'palace', 'Amsterdam, Niderland', NULL FROM dual UNION ALL
  SELECT 426, 'Amsterdam', 'Niderland', 'Panorama Otel', 'hotel', NULL, 'Mərkəzi küçə 58, Amsterdam', '295 AZN / gecə' FROM dual UNION ALL
  SELECT 427, 'Amsterdam', 'Niderland', 'Qala Restoranı', 'restaurant', NULL, 'Bazar küçəsi 11, Amsterdam', '45 AZN / nəfər' FROM dual UNION ALL
  SELECT 428, 'Amsterdam', 'Niderland', 'Məhəllə Marketi', 'market', NULL, 'Bazar küçəsi 30, Amsterdam', 'Hər gün 08:00–22:00' FROM dual UNION ALL
  SELECT 429, 'Rotterdam', 'Niderland', 'Erazm körpüsü', 'landmark', 'bridge', 'Rotterdam, Niderland', NULL FROM dual UNION ALL
  SELECT 430, 'Rotterdam', 'Niderland', 'Çayqırağı Otel', 'hotel', NULL, 'Mərkəzi küçə 38, Rotterdam', '335 AZN / gecə' FROM dual UNION ALL
  SELECT 431, 'Rotterdam', 'Niderland', 'Ulduz Otel', 'hotel', NULL, 'Vağzal küçəsi 25, Rotterdam', '260 AZN / gecə' FROM dual UNION ALL
  SELECT 432, 'Rotterdam', 'Niderland', 'Gündəlik Market', 'market', NULL, 'Bazar küçəsi 21, Rotterdam', 'Hər gün 08:00–22:00' FROM dual UNION ALL
  SELECT 433, 'Haaqa', 'Niderland', 'Sülh sarayı', 'landmark', 'clock_tower', 'Haaqa, Niderland', NULL FROM dual UNION ALL
  SELECT 434, 'Haaqa', 'Niderland', 'Dalğa Otel', 'hotel', NULL, 'Mərkəzi küçə 58, Haaqa', '295 AZN / gecə' FROM dual UNION ALL
  SELECT 435, 'Haaqa', 'Niderland', 'Ləzzət Bistro', 'restaurant', NULL, 'Bazar küçəsi 17, Haaqa', '55 AZN / nəfər' FROM dual UNION ALL
  SELECT 436, 'Haaqa', 'Niderland', 'Gündəlik Market', 'market', NULL, 'Bazar küçəsi 35, Haaqa', 'Hər gün 08:00–22:00' FROM dual UNION ALL
  SELECT 437, 'Utrext', 'Niderland', 'Dom qülləsi', 'landmark', 'clock_tower', 'Utrext, Niderland', NULL FROM dual UNION ALL
  SELECT 438, 'Utrext', 'Niderland', 'Körpü Otel', 'hotel', NULL, 'Mərkəzi küçə 56, Utrext', '375 AZN / gecə' FROM dual UNION ALL
  SELECT 439, 'Utrext', 'Niderland', 'Bərəkət Market', 'market', NULL, 'Bazar küçəsi 68, Utrext', 'Hər gün 08:00–22:00' FROM dual UNION ALL
  SELECT 440, 'Eyndhoven', 'Niderland', 'Evoluon', 'landmark', 'modern_museum', 'Eyndhoven, Niderland', NULL FROM dual UNION ALL
  SELECT 441, 'Eyndhoven', 'Niderland', 'Meydan Otel', 'hotel', NULL, 'Mərkəzi küçə 22, Eyndhoven', '325 AZN / gecə' FROM dual UNION ALL
  SELECT 442, 'Eyndhoven', 'Niderland', 'Çinar Restoranı', 'restaurant', NULL, 'Bazar küçəsi 35, Eyndhoven', '50 AZN / nəfər' FROM dual UNION ALL
  SELECT 443, 'Eyndhoven', 'Niderland', 'Gündəlik Market', 'market', NULL, 'Bazar küçəsi 32, Eyndhoven', 'Hər gün 08:00–22:00' FROM dual UNION ALL
  SELECT 444, 'Brüssel', 'Belçika', 'Atomium', 'landmark', 'atomium', 'Brüssel, Belçika', NULL FROM dual UNION ALL
  SELECT 445, 'Brüssel', 'Belçika', 'Brüssel ratuşası', 'landmark', 'clock_tower', 'Brüssel, Belçika', NULL FROM dual UNION ALL
  SELECT 446, 'Brüssel', 'Belçika', 'Səyahət Otel', 'hotel', NULL, 'Mərkəzi küçə 58, Brüssel', '260 AZN / gecə' FROM dual UNION ALL
  SELECT 447, 'Brüssel', 'Belçika', 'Kompas Otel', 'hotel', NULL, 'Vağzal küçəsi 9, Brüssel', '190 AZN / gecə' FROM dual UNION ALL
  SELECT 448, 'Brüssel', 'Belçika', 'Səbət Market', 'market', NULL, 'Bazar küçəsi 12, Brüssel', 'Hər gün 08:00–22:00' FROM dual UNION ALL
  SELECT 449, 'Antverpen', 'Belçika', 'Antverpen kafedralı', 'landmark', 'cathedral', 'Antverpen, Belçika', NULL FROM dual UNION ALL
  SELECT 450, 'Antverpen', 'Belçika', 'Panorama Otel', 'hotel', NULL, 'Mərkəzi küçə 46, Antverpen', '335 AZN / gecə' FROM dual UNION ALL
  SELECT 451, 'Antverpen', 'Belçika', 'Gündəlik Market', 'market', NULL, 'Bazar küçəsi 26, Antverpen', 'Hər gün 08:00–22:00' FROM dual UNION ALL
  SELECT 452, 'Brügge', 'Belçika', 'Belfri qülləsi', 'landmark', 'clock_tower', 'Brügge, Belçika', NULL FROM dual UNION ALL
  SELECT 453, 'Brügge', 'Belçika', 'Panorama Otel', 'hotel', NULL, 'Mərkəzi küçə 46, Brügge', '265 AZN / gecə' FROM dual UNION ALL
  SELECT 454, 'Brügge', 'Belçika', 'Məhəllə Marketi', 'market', NULL, 'Bazar küçəsi 13, Brügge', 'Hər gün 08:00–22:00' FROM dual UNION ALL
  SELECT 455, 'Gent', 'Belçika', 'Qravensten qalası', 'landmark', 'castle', 'Gent, Belçika', NULL FROM dual UNION ALL
  SELECT 456, 'Gent', 'Belçika', 'Çayqırağı Otel', 'hotel', NULL, 'Mərkəzi küçə 12, Gent', '260 AZN / gecə' FROM dual UNION ALL
  SELECT 457, 'Gent', 'Belçika', 'Çinar Restoranı', 'restaurant', NULL, 'Bazar küçəsi 5, Gent', '55 AZN / nəfər' FROM dual UNION ALL
  SELECT 458, 'Gent', 'Belçika', 'Gündəlik Market', 'market', NULL, 'Bazar küçəsi 52, Gent', 'Hər gün 08:00–22:00' FROM dual UNION ALL
  SELECT 459, 'Lüksemburq', 'Lüksemburq', 'Böyük Hersoq sarayı', 'landmark', 'palace', 'Lüksemburq, Lüksemburq', NULL FROM dual UNION ALL
  SELECT 460, 'Lüksemburq', 'Lüksemburq', 'Körpü Otel', 'hotel', NULL, 'Mərkəzi küçə 18, Lüksemburq', '310 AZN / gecə' FROM dual UNION ALL
  SELECT 461, 'Lüksemburq', 'Lüksemburq', 'Dad Restoranı', 'restaurant', NULL, 'Bazar küçəsi 43, Lüksemburq', '65 AZN / nəfər' FROM dual UNION ALL
  SELECT 462, 'Lüksemburq', 'Lüksemburq', 'Məhəllə Marketi', 'market', NULL, 'Bazar küçəsi 8, Lüksemburq', 'Hər gün 08:00–22:00' FROM dual UNION ALL
  SELECT 463, 'Kopenhagen', 'Danimarka', 'Rozenborq qalası', 'landmark', 'castle', 'Kopenhagen, Danimarka', NULL FROM dual UNION ALL
  SELECT 464, 'Kopenhagen', 'Danimarka', 'Sahil Otel', 'hotel', NULL, 'Mərkəzi küçə 50, Kopenhagen', '335 AZN / gecə' FROM dual UNION ALL
  SELECT 465, 'Kopenhagen', 'Danimarka', 'Kompas Otel', 'hotel', NULL, 'Vağzal küçəsi 33, Kopenhagen', '275 AZN / gecə' FROM dual UNION ALL
  SELECT 466, 'Kopenhagen', 'Danimarka', 'Məhəllə Marketi', 'market', NULL, 'Bazar küçəsi 52, Kopenhagen', 'Hər gün 08:00–22:00' FROM dual UNION ALL
  SELECT 467, 'Orhus', 'Danimarka', 'ARoS muzeyi', 'landmark', 'modern_museum', 'Orhus, Danimarka', NULL FROM dual UNION ALL
  SELECT 468, 'Orhus', 'Danimarka', 'Mavi Körfəz Otel', 'hotel', NULL, 'Mərkəzi küçə 10, Orhus', '395 AZN / gecə' FROM dual UNION ALL
  SELECT 469, 'Orhus', 'Danimarka', 'Süfrə Restoranı', 'restaurant', NULL, 'Bazar küçəsi 43, Orhus', '55 AZN / nəfər' FROM dual UNION ALL
  SELECT 470, 'Orhus', 'Danimarka', 'Səbət Market', 'market', NULL, 'Bazar küçəsi 51, Orhus', 'Hər gün 08:00–22:00' FROM dual UNION ALL
  SELECT 471, 'Stokholm', 'İsveç', 'Stokholm ratuşası', 'landmark', 'clock_tower', 'Stokholm, İsveç', NULL FROM dual UNION ALL
  SELECT 472, 'Stokholm', 'İsveç', 'Mavi Körfəz Otel', 'hotel', NULL, 'Mərkəzi küçə 46, Stokholm', '380 AZN / gecə' FROM dual UNION ALL
  SELECT 473, 'Stokholm', 'İsveç', 'Forum Otel', 'hotel', NULL, 'Vağzal küçəsi 37, Stokholm', '240 AZN / gecə' FROM dual UNION ALL
  SELECT 474, 'Stokholm', 'İsveç', 'Dad Restoranı', 'restaurant', NULL, 'Bazar küçəsi 19, Stokholm', '45 AZN / nəfər' FROM dual UNION ALL
  SELECT 475, 'Stokholm', 'İsveç', 'Gündəlik Market', 'market', NULL, 'Bazar küçəsi 41, Stokholm', 'Hər gün 08:00–22:00' FROM dual UNION ALL
  SELECT 476, 'Göteborq', 'İsveç', 'Göteborq operası', 'landmark', 'modern_museum', 'Göteborq, İsveç', NULL FROM dual UNION ALL
  SELECT 477, 'Göteborq', 'İsveç', 'Dalğa Otel', 'hotel', NULL, 'Mərkəzi küçə 18, Göteborq', '320 AZN / gecə' FROM dual UNION ALL
  SELECT 478, 'Göteborq', 'İsveç', 'Gündəlik Market', 'market', NULL, 'Bazar küçəsi 49, Göteborq', 'Hər gün 08:00–22:00' FROM dual UNION ALL
  SELECT 479, 'Malmö', 'İsveç', 'Törninq Torso', 'landmark', 'skyscraper', 'Malmö, İsveç', NULL FROM dual UNION ALL
  SELECT 480, 'Malmö', 'İsveç', 'Mavi Körfəz Otel', 'hotel', NULL, 'Mərkəzi küçə 30, Malmö', '290 AZN / gecə' FROM dual UNION ALL
  SELECT 481, 'Malmö', 'İsveç', 'Süfrə Restoranı', 'restaurant', NULL, 'Bazar küçəsi 15, Malmö', '45 AZN / nəfər' FROM dual UNION ALL
  SELECT 482, 'Malmö', 'İsveç', 'Məhəllə Marketi', 'market', NULL, 'Bazar küçəsi 5, Malmö', 'Hər gün 08:00–22:00' FROM dual UNION ALL
  SELECT 483, 'Oslo', 'Norveç', 'Oslo Opera Teatrı', 'landmark', 'modern_museum', 'Oslo, Norveç', NULL FROM dual UNION ALL
  SELECT 484, 'Oslo', 'Norveç', 'Dalğa Otel', 'hotel', NULL, 'Mərkəzi küçə 57, Oslo', '430 AZN / gecə' FROM dual UNION ALL
  SELECT 485, 'Oslo', 'Norveç', 'Qala Restoranı', 'restaurant', NULL, 'Bazar küçəsi 21, Oslo', '80 AZN / nəfər' FROM dual UNION ALL
  SELECT 486, 'Oslo', 'Norveç', 'Yaşıl Market', 'market', NULL, 'Bazar küçəsi 25, Oslo', 'Hər gün 08:00–22:00' FROM dual UNION ALL
  SELECT 487, 'Bergen', 'Norveç', 'Bergenhus qalası', 'landmark', 'fortress', 'Bergen, Norveç', NULL FROM dual UNION ALL
  SELECT 488, 'Bergen', 'Norveç', 'Mavi Körfəz Otel', 'hotel', NULL, 'Mərkəzi küçə 58, Bergen', '320 AZN / gecə' FROM dual UNION ALL
  SELECT 489, 'Bergen', 'Norveç', 'Səbət Market', 'market', NULL, 'Bazar küçəsi 44, Bergen', 'Hər gün 08:00–22:00' FROM dual UNION ALL
  SELECT 490, 'Tronheym', 'Norveç', 'Nidaros kafedralı', 'landmark', 'cathedral', 'Tronheym, Norveç', NULL FROM dual UNION ALL
  SELECT 491, 'Tronheym', 'Norveç', 'Dalğa Otel', 'hotel', NULL, 'Mərkəzi küçə 54, Tronheym', '335 AZN / gecə' FROM dual UNION ALL
  SELECT 492, 'Tronheym', 'Norveç', 'Məhəllə Marketi', 'market', NULL, 'Bazar küçəsi 54, Tronheym', 'Hər gün 08:00–22:00' FROM dual UNION ALL
  SELECT 493, 'Helsinki', 'Finlandiya', 'Helsinki kafedralı', 'landmark', 'dome', 'Helsinki, Finlandiya', NULL FROM dual UNION ALL
  SELECT 494, 'Helsinki', 'Finlandiya', 'Sahil Otel', 'hotel', NULL, 'Mərkəzi küçə 38, Helsinki', '360 AZN / gecə' FROM dual UNION ALL
  SELECT 495, 'Helsinki', 'Finlandiya', 'Kompas Otel', 'hotel', NULL, 'Vağzal küçəsi 17, Helsinki', '235 AZN / gecə' FROM dual UNION ALL
  SELECT 496, 'Helsinki', 'Finlandiya', 'Səbət Market', 'market', NULL, 'Bazar küçəsi 36, Helsinki', 'Hər gün 08:00–22:00' FROM dual UNION ALL
  SELECT 497, 'Tampere', 'Finlandiya', 'Nyasinneula qülləsi', 'landmark', 'tv_tower', 'Tampere, Finlandiya', NULL FROM dual UNION ALL
  SELECT 498, 'Tampere', 'Finlandiya', 'Meydan Otel', 'hotel', NULL, 'Mərkəzi küçə 50, Tampere', '305 AZN / gecə' FROM dual UNION ALL
  SELECT 499, 'Tampere', 'Finlandiya', 'Ulduz Otel', 'hotel', NULL, 'Vağzal küçəsi 17, Tampere', '210 AZN / gecə' FROM dual UNION ALL
  SELECT 500, 'Tampere', 'Finlandiya', 'Gündəlik Market', 'market', NULL, 'Bazar küçəsi 37, Tampere', 'Hər gün 08:00–22:00' FROM dual UNION ALL
  SELECT 501, 'Turku', 'Finlandiya', 'Turku qalası', 'landmark', 'castle', 'Turku, Finlandiya', NULL FROM dual UNION ALL
  SELECT 502, 'Turku', 'Finlandiya', 'Mavi Körfəz Otel', 'hotel', NULL, 'Mərkəzi küçə 46, Turku', '305 AZN / gecə' FROM dual UNION ALL
  SELECT 503, 'Turku', 'Finlandiya', 'Çinar Restoranı', 'restaurant', NULL, 'Bazar küçəsi 5, Turku', '60 AZN / nəfər' FROM dual UNION ALL
  SELECT 504, 'Turku', 'Finlandiya', 'Səbət Market', 'market', NULL, 'Bazar küçəsi 38, Turku', 'Hər gün 08:00–22:00' FROM dual UNION ALL
  SELECT 505, 'Reykyavik', 'İslandiya', 'Hallqrimskirkya', 'landmark', 'church', 'Reykyavik, İslandiya', NULL FROM dual UNION ALL
  SELECT 506, 'Reykyavik', 'İslandiya', 'Sahil Otel', 'hotel', NULL, 'Mərkəzi küçə 14, Reykyavik', '400 AZN / gecə' FROM dual UNION ALL
  SELECT 507, 'Reykyavik', 'İslandiya', 'Ulduz Otel', 'hotel', NULL, 'Vağzal küçəsi 33, Reykyavik', '330 AZN / gecə' FROM dual UNION ALL
  SELECT 508, 'Reykyavik', 'İslandiya', 'Gündəlik Market', 'market', NULL, 'Bazar küçəsi 63, Reykyavik', 'Hər gün 08:00–22:00' FROM dual UNION ALL
  SELECT 509, 'Varşava', 'Polşa', 'Mədəniyyət və Elm Sarayı', 'landmark', 'skyscraper', 'Varşava, Polşa', NULL FROM dual UNION ALL
  SELECT 510, 'Varşava', 'Polşa', 'Panorama Otel', 'hotel', NULL, 'Mərkəzi küçə 46, Varşava', '205 AZN / gecə' FROM dual UNION ALL
  SELECT 511, 'Varşava', 'Polşa', 'Kompas Otel', 'hotel', NULL, 'Vağzal küçəsi 25, Varşava', '135 AZN / gecə' FROM dual UNION ALL
  SELECT 512, 'Varşava', 'Polşa', 'Məhəllə Marketi', 'market', NULL, 'Bazar küçəsi 70, Varşava', 'Hər gün 08:00–22:00' FROM dual UNION ALL
  SELECT 513, 'Krakov', 'Polşa', 'Vavel qalası', 'landmark', 'castle', 'Krakov, Polşa', NULL FROM dual UNION ALL
  SELECT 514, 'Krakov', 'Polşa', 'Panorama Otel', 'hotel', NULL, 'Mərkəzi küçə 22, Krakov', '195 AZN / gecə' FROM dual UNION ALL
  SELECT 515, 'Krakov', 'Polşa', 'Məhəllə Marketi', 'market', NULL, 'Bazar küçəsi 66, Krakov', 'Hər gün 08:00–22:00' FROM dual UNION ALL
  SELECT 516, 'Qdansk', 'Polşa', 'Müqəddəs Məryəm kilsəsi', 'landmark', 'cathedral', 'Qdansk, Polşa', NULL FROM dual UNION ALL
  SELECT 517, 'Qdansk', 'Polşa', 'Dalğa Otel', 'hotel', NULL, 'Mərkəzi küçə 50, Qdansk', '185 AZN / gecə' FROM dual UNION ALL
  SELECT 518, 'Qdansk', 'Polşa', 'Kompas Otel', 'hotel', NULL, 'Vağzal küçəsi 33, Qdansk', '130 AZN / gecə' FROM dual UNION ALL
  SELECT 519, 'Qdansk', 'Polşa', 'Səbət Market', 'market', NULL, 'Bazar küçəsi 46, Qdansk', 'Hər gün 08:00–22:00' FROM dual UNION ALL
  SELECT 520, 'Vrotslav', 'Polşa', 'Vrotslav ratuşası', 'landmark', 'clock_tower', 'Vrotslav, Polşa', NULL FROM dual UNION ALL
  SELECT 521, 'Vrotslav', 'Polşa', 'Panorama Otel', 'hotel', NULL, 'Mərkəzi küçə 58, Vrotslav', '200 AZN / gecə' FROM dual UNION ALL
  SELECT 522, 'Vrotslav', 'Polşa', 'Səbət Market', 'market', NULL, 'Bazar küçəsi 26, Vrotslav', 'Hər gün 08:00–22:00' FROM dual UNION ALL
  SELECT 523, 'Poznan', 'Polşa', 'Poznan ratuşası', 'landmark', 'palace', 'Poznan, Polşa', NULL FROM dual UNION ALL
  SELECT 524, 'Poznan', 'Polşa', 'Bağ Otel', 'hotel', NULL, 'Mərkəzi küçə 9, Poznan', '180 AZN / gecə' FROM dual UNION ALL
  SELECT 525, 'Poznan', 'Polşa', 'Çinar Restoranı', 'restaurant', NULL, 'Bazar küçəsi 35, Poznan', '25 AZN / nəfər' FROM dual UNION ALL
  SELECT 526, 'Poznan', 'Polşa', 'Gündəlik Market', 'market', NULL, 'Bazar küçəsi 39, Poznan', 'Hər gün 08:00–22:00' FROM dual UNION ALL
  SELECT 527, 'Lodz', 'Polşa', 'Poznanski sarayı', 'landmark', 'palace', 'Lodz, Polşa', NULL FROM dual UNION ALL
  SELECT 528, 'Lodz', 'Polşa', 'Səyahət Otel', 'hotel', NULL, 'Mərkəzi küçə 13, Lodz', '200 AZN / gecə' FROM dual UNION ALL
  SELECT 529, 'Lodz', 'Polşa', 'Gündəlik Market', 'market', NULL, 'Bazar küçəsi 54, Lodz', 'Hər gün 08:00–22:00' FROM dual UNION ALL
  SELECT 530, 'Praqa', 'Çexiya', 'Praqa qalası', 'landmark', 'castle', 'Praqa, Çexiya', NULL FROM dual UNION ALL
  SELECT 531, 'Praqa', 'Çexiya', 'Karl körpüsü', 'landmark', 'bridge', 'Praqa, Çexiya', NULL FROM dual UNION ALL
  SELECT 532, 'Praqa', 'Çexiya', 'Çayqırağı Otel', 'hotel', NULL, 'Mərkəzi küçə 42, Praqa', '195 AZN / gecə' FROM dual UNION ALL
  SELECT 533, 'Praqa', 'Çexiya', 'Kompas Otel', 'hotel', NULL, 'Vağzal küçəsi 33, Praqa', '135 AZN / gecə' FROM dual UNION ALL
  SELECT 534, 'Praqa', 'Çexiya', 'Səbət Market', 'market', NULL, 'Bazar küçəsi 72, Praqa', 'Hər gün 08:00–22:00' FROM dual UNION ALL
  SELECT 535, 'Brno', 'Çexiya', 'Şpilberk qalası', 'landmark', 'fortress', 'Brno, Çexiya', NULL FROM dual UNION ALL
  SELECT 536, 'Brno', 'Çexiya', 'Bağ Otel', 'hotel', NULL, 'Mərkəzi küçə 27, Brno', '195 AZN / gecə' FROM dual UNION ALL
  SELECT 537, 'Brno', 'Çexiya', 'Kompas Otel', 'hotel', NULL, 'Vağzal küçəsi 25, Brno', '135 AZN / gecə' FROM dual UNION ALL
  SELECT 538, 'Brno', 'Çexiya', 'Səbət Market', 'market', NULL, 'Bazar küçəsi 68, Brno', 'Hər gün 08:00–22:00' FROM dual UNION ALL
  SELECT 539, 'Bratislava', 'Slovakiya', 'Bratislava qalası', 'landmark', 'castle', 'Bratislava, Slovakiya', NULL FROM dual UNION ALL
  SELECT 540, 'Bratislava', 'Slovakiya', 'Çayqırağı Otel', 'hotel', NULL, 'Mərkəzi küçə 46, Bratislava', '160 AZN / gecə' FROM dual UNION ALL
  SELECT 541, 'Bratislava', 'Slovakiya', 'Qala Restoranı', 'restaurant', NULL, 'Bazar küçəsi 21, Bratislava', '40 AZN / nəfər' FROM dual UNION ALL
  SELECT 542, 'Bratislava', 'Slovakiya', 'Məhəllə Marketi', 'market', NULL, 'Bazar küçəsi 58, Bratislava', 'Hər gün 08:00–22:00' FROM dual UNION ALL
  SELECT 543, 'Koşitse', 'Slovakiya', 'Müqəddəs Elizabet kafedralı', 'landmark', 'cathedral', 'Koşitse, Slovakiya', NULL FROM dual UNION ALL
  SELECT 544, 'Koşitse', 'Slovakiya', 'Bağ Otel', 'hotel', NULL, 'Mərkəzi küçə 2, Koşitse', '195 AZN / gecə' FROM dual UNION ALL
  SELECT 545, 'Koşitse', 'Slovakiya', 'Ulduz Otel', 'hotel', NULL, 'Vağzal küçəsi 9, Koşitse', '105 AZN / gecə' FROM dual UNION ALL
  SELECT 546, 'Koşitse', 'Slovakiya', 'Qala Restoranı', 'restaurant', NULL, 'Bazar küçəsi 31, Koşitse', '35 AZN / nəfər' FROM dual UNION ALL
  SELECT 547, 'Koşitse', 'Slovakiya', 'Məhəllə Marketi', 'market', NULL, 'Bazar küçəsi 34, Koşitse', 'Hər gün 08:00–22:00' FROM dual UNION ALL
  SELECT 548, 'Budapeşt', 'Macarıstan', 'Macarıstan parlamenti', 'landmark', 'dome', 'Budapeşt, Macarıstan', NULL FROM dual UNION ALL
  SELECT 549, 'Budapeşt', 'Macarıstan', 'Zəncirli körpü', 'landmark', 'bridge', 'Budapeşt, Macarıstan', NULL FROM dual UNION ALL
  SELECT 550, 'Budapeşt', 'Macarıstan', 'Panorama Otel', 'hotel', NULL, 'Mərkəzi küçə 46, Budapeşt', '160 AZN / gecə' FROM dual UNION ALL
  SELECT 551, 'Budapeşt', 'Macarıstan', 'Kompas Otel', 'hotel', NULL, 'Vağzal küçəsi 25, Budapeşt', '120 AZN / gecə' FROM dual UNION ALL
  SELECT 552, 'Budapeşt', 'Macarıstan', 'Səbət Market', 'market', NULL, 'Bazar küçəsi 10, Budapeşt', 'Hər gün 08:00–22:00' FROM dual UNION ALL
  SELECT 553, 'Debretsen', 'Macarıstan', 'Böyük kilsə', 'landmark', 'church', 'Debretsen, Macarıstan', NULL FROM dual UNION ALL
  SELECT 554, 'Debretsen', 'Macarıstan', 'Meydan Otel', 'hotel', NULL, 'Mərkəzi küçə 54, Debretsen', '170 AZN / gecə' FROM dual UNION ALL
  SELECT 555, 'Debretsen', 'Macarıstan', 'Gündəlik Market', 'market', NULL, 'Bazar küçəsi 42, Debretsen', 'Hər gün 08:00–22:00' FROM dual UNION ALL
  SELECT 556, 'Buxarest', 'Rumıniya', 'Parlament sarayı', 'landmark', 'palace', 'Buxarest, Rumıniya', NULL FROM dual UNION ALL
  SELECT 557, 'Buxarest', 'Rumıniya', 'Meydan Otel', 'hotel', NULL, 'Mərkəzi küçə 26, Buxarest', '140 AZN / gecə' FROM dual UNION ALL
  SELECT 558, 'Buxarest', 'Rumıniya', 'Kompas Otel', 'hotel', NULL, 'Vağzal küçəsi 17, Buxarest', '125 AZN / gecə' FROM dual UNION ALL
  SELECT 559, 'Buxarest', 'Rumıniya', 'Səbət Market', 'market', NULL, 'Bazar küçəsi 36, Buxarest', 'Hər gün 08:00–22:00' FROM dual UNION ALL
  SELECT 560, 'Kluj-Napoka', 'Rumıniya', 'Müqəddəs Mixail kilsəsi', 'landmark', 'cathedral', 'Kluj-Napoka, Rumıniya', NULL FROM dual UNION ALL
  SELECT 561, 'Kluj-Napoka', 'Rumıniya', 'Dağ Mənzərəsi Otel', 'hotel', NULL, 'Mərkəzi küçə 6, Kluj-Napoka', '165 AZN / gecə' FROM dual UNION ALL
  SELECT 562, 'Kluj-Napoka', 'Rumıniya', 'Gündəlik Market', 'market', NULL, 'Bazar küçəsi 39, Kluj-Napoka', 'Hər gün 08:00–22:00' FROM dual UNION ALL
  SELECT 563, 'Timişoara', 'Rumıniya', 'Metropolit kafedralı', 'landmark', 'orthodox', 'Timişoara, Rumıniya', NULL FROM dual UNION ALL
  SELECT 564, 'Timişoara', 'Rumıniya', 'Səyahət Otel', 'hotel', NULL, 'Mərkəzi küçə 22, Timişoara', '145 AZN / gecə' FROM dual UNION ALL
  SELECT 565, 'Timişoara', 'Rumıniya', 'Dad Restoranı', 'restaurant', NULL, 'Bazar küçəsi 43, Timişoara', '30 AZN / nəfər' FROM dual UNION ALL
  SELECT 566, 'Timişoara', 'Rumıniya', 'Məhəllə Marketi', 'market', NULL, 'Bazar küçəsi 74, Timişoara', 'Hər gün 08:00–22:00' FROM dual UNION ALL
  SELECT 567, 'Braşov', 'Rumıniya', 'Qara kilsə', 'landmark', 'cathedral', 'Braşov, Rumıniya', NULL FROM dual UNION ALL
  SELECT 568, 'Braşov', 'Rumıniya', 'Zirvə Otel', 'hotel', NULL, 'Mərkəzi küçə 26, Braşov', '190 AZN / gecə' FROM dual UNION ALL
  SELECT 569, 'Braşov', 'Rumıniya', 'Kompas Otel', 'hotel', NULL, 'Vağzal küçəsi 9, Braşov', '105 AZN / gecə' FROM dual UNION ALL
  SELECT 570, 'Braşov', 'Rumıniya', 'Səbət Market', 'market', NULL, 'Bazar küçəsi 12, Braşov', 'Hər gün 08:00–22:00' FROM dual UNION ALL
  SELECT 571, 'Sofiya', 'Bolqarıstan', 'Aleksandr Nevski kafedralı', 'landmark', 'orthodox', 'Sofiya, Bolqarıstan', NULL FROM dual UNION ALL
  SELECT 572, 'Sofiya', 'Bolqarıstan', 'Dağ Mənzərəsi Otel', 'hotel', NULL, 'Mərkəzi küçə 37, Sofiya', '150 AZN / gecə' FROM dual UNION ALL
  SELECT 573, 'Sofiya', 'Bolqarıstan', 'Kompas Otel', 'hotel', NULL, 'Vağzal küçəsi 17, Sofiya', '95 AZN / gecə' FROM dual UNION ALL
  SELECT 574, 'Sofiya', 'Bolqarıstan', 'Səbət Market', 'market', NULL, 'Bazar küçəsi 30, Sofiya', 'Hər gün 08:00–22:00' FROM dual UNION ALL
  SELECT 575, 'Varna', 'Bolqarıstan', 'Varna kafedralı', 'landmark', 'orthodox', 'Varna, Bolqarıstan', NULL FROM dual UNION ALL
  SELECT 576, 'Varna', 'Bolqarıstan', 'Sahil Otel', 'hotel', NULL, 'Mərkəzi küçə 22, Varna', '170 AZN / gecə' FROM dual UNION ALL
  SELECT 577, 'Varna', 'Bolqarıstan', 'Dad Restoranı', 'restaurant', NULL, 'Bazar küçəsi 39, Varna', '30 AZN / nəfər' FROM dual UNION ALL
  SELECT 578, 'Varna', 'Bolqarıstan', 'Məhəllə Marketi', 'market', NULL, 'Bazar küçəsi 28, Varna', 'Hər gün 08:00–22:00' FROM dual UNION ALL
  SELECT 579, 'Plovdiv', 'Bolqarıstan', 'Roma teatrı', 'landmark', 'colosseum', 'Plovdiv, Bolqarıstan', NULL FROM dual UNION ALL
  SELECT 580, 'Plovdiv', 'Bolqarıstan', 'Panorama Otel', 'hotel', NULL, 'Mərkəzi küçə 46, Plovdiv', '140 AZN / gecə' FROM dual UNION ALL
  SELECT 581, 'Plovdiv', 'Bolqarıstan', 'Çinar Restoranı', 'restaurant', NULL, 'Bazar küçəsi 25, Plovdiv', '25 AZN / nəfər' FROM dual UNION ALL
  SELECT 582, 'Plovdiv', 'Bolqarıstan', 'Məhəllə Marketi', 'market', NULL, 'Bazar küçəsi 25, Plovdiv', 'Hər gün 08:00–22:00' FROM dual UNION ALL
  SELECT 583, 'Belqrad', 'Serbiya', 'Müqəddəs Sava məbədi', 'landmark', 'dome', 'Belqrad, Serbiya', NULL FROM dual UNION ALL
  SELECT 584, 'Belqrad', 'Serbiya', 'Körpü Otel', 'hotel', NULL, 'Mərkəzi küçə 14, Belqrad', '180 AZN / gecə' FROM dual UNION ALL
  SELECT 585, 'Belqrad', 'Serbiya', 'Ulduz Otel', 'hotel', NULL, 'Vağzal küçəsi 1, Belqrad', '115 AZN / gecə' FROM dual UNION ALL
  SELECT 586, 'Belqrad', 'Serbiya', 'Məhəllə Marketi', 'market', NULL, 'Bazar küçəsi 15, Belqrad', 'Hər gün 08:00–22:00' FROM dual UNION ALL
  SELECT 587, 'Novi-Sad', 'Serbiya', 'Petrovaradin qalası', 'landmark', 'fortress', 'Novi-Sad, Serbiya', NULL FROM dual UNION ALL
  SELECT 588, 'Novi-Sad', 'Serbiya', 'Panorama Otel', 'hotel', NULL, 'Mərkəzi küçə 34, Novi-Sad', '140 AZN / gecə' FROM dual UNION ALL
  SELECT 589, 'Novi-Sad', 'Serbiya', 'Gündəlik Market', 'market', NULL, 'Bazar küçəsi 60, Novi-Sad', 'Hər gün 08:00–22:00' FROM dual UNION ALL
  SELECT 590, 'Zaqreb', 'Xorvatiya', 'Zaqreb kafedralı', 'landmark', 'cathedral', 'Zaqreb, Xorvatiya', NULL FROM dual UNION ALL
  SELECT 591, 'Zaqreb', 'Xorvatiya', 'Səyahət Otel', 'hotel', NULL, 'Mərkəzi küçə 38, Zaqreb', '230 AZN / gecə' FROM dual UNION ALL
  SELECT 592, 'Zaqreb', 'Xorvatiya', 'Kompas Otel', 'hotel', NULL, 'Vağzal küçəsi 9, Zaqreb', '160 AZN / gecə' FROM dual UNION ALL
  SELECT 593, 'Zaqreb', 'Xorvatiya', 'Səbət Market', 'market', NULL, 'Bazar küçəsi 50, Zaqreb', 'Hər gün 08:00–22:00' FROM dual UNION ALL
  SELECT 594, 'Split', 'Xorvatiya', 'Diokletian sarayı', 'landmark', 'fortress', 'Split, Xorvatiya', NULL FROM dual UNION ALL
  SELECT 595, 'Split', 'Xorvatiya', 'Dalğa Otel', 'hotel', NULL, 'Mərkəzi küçə 26, Split', '225 AZN / gecə' FROM dual UNION ALL
  SELECT 596, 'Split', 'Xorvatiya', 'Kompas Otel', 'hotel', NULL, 'Vağzal küçəsi 33, Split', '145 AZN / gecə' FROM dual UNION ALL
  SELECT 597, 'Split', 'Xorvatiya', 'Məhəllə Marketi', 'market', NULL, 'Bazar küçəsi 59, Split', 'Hər gün 08:00–22:00' FROM dual UNION ALL
  SELECT 598, 'Dubrovnik', 'Xorvatiya', 'Dubrovnik qala divarları', 'landmark', 'fortress', 'Dubrovnik, Xorvatiya', NULL FROM dual UNION ALL
  SELECT 599, 'Dubrovnik', 'Xorvatiya', 'Mavi Körfəz Otel', 'hotel', NULL, 'Mərkəzi küçə 46, Dubrovnik', '265 AZN / gecə' FROM dual UNION ALL
  SELECT 600, 'Dubrovnik', 'Xorvatiya', 'Gündəlik Market', 'market', NULL, 'Bazar küçəsi 20, Dubrovnik', 'Hər gün 08:00–22:00' FROM dual
) n
JOIN cities d ON d.city = n.city AND d.country = n.country
WHERE NOT EXISTS (SELECT 1 FROM places p WHERE p.city_id = d.id AND LOWER(p.name) = LOWER(n.name))
ORDER BY n.seq;

INSERT INTO places (city_id, name, place_type, variant, address, price_info)
SELECT d.id, n.name, n.place_type, n.variant, n.address, n.price_info
FROM (
  SELECT 601 AS seq, 'Lyublyana' AS city, 'Sloveniya' AS country, 'Lyublyana qalası' AS name, 'landmark' AS place_type, 'castle' AS variant, 'Lyublyana, Sloveniya' AS address, NULL AS price_info FROM dual UNION ALL
  SELECT 602, 'Lyublyana', 'Sloveniya', 'Körpü Otel', 'hotel', NULL, 'Mərkəzi küçə 42, Lyublyana', '250 AZN / gecə' FROM dual UNION ALL
  SELECT 603, 'Lyublyana', 'Sloveniya', 'Gündəlik Market', 'market', NULL, 'Bazar küçəsi 48, Lyublyana', 'Hər gün 08:00–22:00' FROM dual UNION ALL
  SELECT 604, 'Sarayevo', 'Bosniya və Herseqovina', 'Qazi Xosrov bəy məscidi', 'landmark', 'mosque', 'Sarayevo, Bosniya və Herseqovina', NULL FROM dual UNION ALL
  SELECT 605, 'Sarayevo', 'Bosniya və Herseqovina', 'Dağ Mənzərəsi Otel', 'hotel', NULL, 'Mərkəzi küçə 54, Sarayevo', '140 AZN / gecə' FROM dual UNION ALL
  SELECT 606, 'Sarayevo', 'Bosniya və Herseqovina', 'Səbət Market', 'market', NULL, 'Bazar küçəsi 17, Sarayevo', 'Hər gün 08:00–22:00' FROM dual UNION ALL
  SELECT 607, 'Mostar', 'Bosniya və Herseqovina', 'Köhnə körpü', 'landmark', 'bridge', 'Mostar, Bosniya və Herseqovina', NULL FROM dual UNION ALL
  SELECT 608, 'Mostar', 'Bosniya və Herseqovina', 'Çayqırağı Otel', 'hotel', NULL, 'Mərkəzi küçə 14, Mostar', '140 AZN / gecə' FROM dual UNION ALL
  SELECT 609, 'Mostar', 'Bosniya və Herseqovina', 'Ulduz Otel', 'hotel', NULL, 'Vağzal küçəsi 33, Mostar', '100 AZN / gecə' FROM dual UNION ALL
  SELECT 610, 'Mostar', 'Bosniya və Herseqovina', 'Səbət Market', 'market', NULL, 'Bazar küçəsi 59, Mostar', 'Hər gün 08:00–22:00' FROM dual UNION ALL
  SELECT 611, 'Skopye', 'Şimali Makedoniya', 'Daş körpü', 'landmark', 'bridge', 'Skopye, Şimali Makedoniya', NULL FROM dual UNION ALL
  SELECT 612, 'Skopye', 'Şimali Makedoniya', 'Çayqırağı Otel', 'hotel', NULL, 'Mərkəzi küçə 38, Skopye', '130 AZN / gecə' FROM dual UNION ALL
  SELECT 613, 'Skopye', 'Şimali Makedoniya', 'Kompas Otel', 'hotel', NULL, 'Vağzal küçəsi 1, Skopye', '75 AZN / gecə' FROM dual UNION ALL
  SELECT 614, 'Skopye', 'Şimali Makedoniya', 'Səbət Market', 'market', NULL, 'Bazar küçəsi 60, Skopye', 'Hər gün 08:00–22:00' FROM dual UNION ALL
  SELECT 615, 'Tirana', 'Albaniya', 'Ədhəm bəy məscidi', 'landmark', 'mosque', 'Tirana, Albaniya', NULL FROM dual UNION ALL
  SELECT 616, 'Tirana', 'Albaniya', 'Zirvə Otel', 'hotel', NULL, 'Mərkəzi küçə 32, Tirana', '140 AZN / gecə' FROM dual UNION ALL
  SELECT 617, 'Tirana', 'Albaniya', 'Yaşıl Market', 'market', NULL, 'Bazar küçəsi 18, Tirana', 'Hər gün 08:00–22:00' FROM dual UNION ALL
  SELECT 618, 'Podqoritsa', 'Monteneqro', 'Millennium körpüsü', 'landmark', 'bridge', 'Podqoritsa, Monteneqro', NULL FROM dual UNION ALL
  SELECT 619, 'Podqoritsa', 'Monteneqro', 'Bulud Otel', 'hotel', NULL, 'Mərkəzi küçə 34, Podqoritsa', '195 AZN / gecə' FROM dual UNION ALL
  SELECT 620, 'Podqoritsa', 'Monteneqro', 'Məhəllə Marketi', 'market', NULL, 'Bazar küçəsi 12, Podqoritsa', 'Hər gün 08:00–22:00' FROM dual UNION ALL
  SELECT 621, 'Afina', 'Yunanıstan', 'Parfenon', 'landmark', 'greek_temple', 'Afina, Yunanıstan', NULL FROM dual UNION ALL
  SELECT 622, 'Afina', 'Yunanıstan', 'Dalğa Otel', 'hotel', NULL, 'Mərkəzi küçə 42, Afina', '260 AZN / gecə' FROM dual UNION ALL
  SELECT 623, 'Afina', 'Yunanıstan', 'Qala Restoranı', 'restaurant', NULL, 'Bazar küçəsi 31, Afina', '40 AZN / nəfər' FROM dual UNION ALL
  SELECT 624, 'Afina', 'Yunanıstan', 'Gündəlik Market', 'market', NULL, 'Bazar küçəsi 35, Afina', 'Hər gün 08:00–22:00' FROM dual UNION ALL
  SELECT 625, 'Saloniki', 'Yunanıstan', 'Ağ qüllə', 'landmark', 'tomb_tower', 'Saloniki, Yunanıstan', NULL FROM dual UNION ALL
  SELECT 626, 'Saloniki', 'Yunanıstan', 'Sahil Otel', 'hotel', NULL, 'Mərkəzi küçə 2, Saloniki', '180 AZN / gecə' FROM dual UNION ALL
  SELECT 627, 'Saloniki', 'Yunanıstan', 'Kompas Otel', 'hotel', NULL, 'Vağzal küçəsi 17, Saloniki', '140 AZN / gecə' FROM dual UNION ALL
  SELECT 628, 'Saloniki', 'Yunanıstan', 'Səbət Market', 'market', NULL, 'Bazar küçəsi 48, Saloniki', 'Hər gün 08:00–22:00' FROM dual UNION ALL
  SELECT 629, 'İraklion', 'Yunanıstan', 'Kules qalası', 'landmark', 'fortress', 'İraklion, Yunanıstan', NULL FROM dual UNION ALL
  SELECT 630, 'İraklion', 'Yunanıstan', 'Mavi Körfəz Otel', 'hotel', NULL, 'Mərkəzi küçə 46, İraklion', '190 AZN / gecə' FROM dual UNION ALL
  SELECT 631, 'İraklion', 'Yunanıstan', 'Gündəlik Market', 'market', NULL, 'Bazar küçəsi 13, İraklion', 'Hər gün 08:00–22:00' FROM dual UNION ALL
  SELECT 632, 'Rodos', 'Yunanıstan', 'Böyük maqistrlər sarayı', 'landmark', 'castle', 'Rodos, Yunanıstan', NULL FROM dual UNION ALL
  SELECT 633, 'Rodos', 'Yunanıstan', 'Dalğa Otel', 'hotel', NULL, 'Mərkəzi küçə 38, Rodos', '225 AZN / gecə' FROM dual UNION ALL
  SELECT 634, 'Rodos', 'Yunanıstan', 'Tranzit Otel', 'hotel', NULL, 'Vağzal küçəsi 5, Rodos', '135 AZN / gecə' FROM dual UNION ALL
  SELECT 635, 'Rodos', 'Yunanıstan', 'Ləzzət Bistro', 'restaurant', NULL, 'Bazar küçəsi 27, Rodos', '30 AZN / nəfər' FROM dual UNION ALL
  SELECT 636, 'Rodos', 'Yunanıstan', 'Səbət Market', 'market', NULL, 'Bazar küçəsi 71, Rodos', 'Hər gün 08:00–22:00' FROM dual UNION ALL
  SELECT 637, 'Nikosiya', 'Kipr', 'Famaqusta qapısı', 'landmark', 'fortress', 'Nikosiya, Kipr', NULL FROM dual UNION ALL
  SELECT 638, 'Nikosiya', 'Kipr', 'Səyahət Otel', 'hotel', NULL, 'Mərkəzi küçə 34, Nikosiya', '195 AZN / gecə' FROM dual UNION ALL
  SELECT 639, 'Nikosiya', 'Kipr', 'Məhəllə Marketi', 'market', NULL, 'Bazar küçəsi 38, Nikosiya', 'Hər gün 08:00–22:00' FROM dual UNION ALL
  SELECT 640, 'Limassol', 'Kipr', 'Limassol qalası', 'landmark', 'fortress', 'Limassol, Kipr', NULL FROM dual UNION ALL
  SELECT 641, 'Limassol', 'Kipr', 'Dalğa Otel', 'hotel', NULL, 'Mərkəzi küçə 6, Limassol', '210 AZN / gecə' FROM dual UNION ALL
  SELECT 642, 'Limassol', 'Kipr', 'Çinar Restoranı', 'restaurant', NULL, 'Bazar küçəsi 19, Limassol', '40 AZN / nəfər' FROM dual UNION ALL
  SELECT 643, 'Limassol', 'Kipr', 'Səbət Market', 'market', NULL, 'Bazar küçəsi 36, Limassol', 'Hər gün 08:00–22:00' FROM dual UNION ALL
  SELECT 644, 'Kiyev', 'Ukrayna', 'Müqəddəs Sofiya kafedralı', 'landmark', 'orthodox', 'Kiyev, Ukrayna', NULL FROM dual UNION ALL
  SELECT 645, 'Kiyev', 'Ukrayna', 'Panorama Otel', 'hotel', NULL, 'Mərkəzi küçə 30, Kiyev', '145 AZN / gecə' FROM dual UNION ALL
  SELECT 646, 'Kiyev', 'Ukrayna', 'Ulduz Otel', 'hotel', NULL, 'Vağzal küçəsi 25, Kiyev', '100 AZN / gecə' FROM dual UNION ALL
  SELECT 647, 'Kiyev', 'Ukrayna', 'Gündəlik Market', 'market', NULL, 'Bazar küçəsi 7, Kiyev', 'Hər gün 08:00–22:00' FROM dual UNION ALL
  SELECT 648, 'Lvov', 'Ukrayna', 'Lvov opera teatrı', 'landmark', 'palace', 'Lvov, Ukrayna', NULL FROM dual UNION ALL
  SELECT 649, 'Lvov', 'Ukrayna', 'Səyahət Otel', 'hotel', NULL, 'Mərkəzi küçə 37, Lvov', '115 AZN / gecə' FROM dual UNION ALL
  SELECT 650, 'Lvov', 'Ukrayna', 'Süfrə Restoranı', 'restaurant', NULL, 'Bazar küçəsi 43, Lvov', '20 AZN / nəfər' FROM dual UNION ALL
  SELECT 651, 'Lvov', 'Ukrayna', 'Gündəlik Market', 'market', NULL, 'Bazar küçəsi 33, Lvov', 'Hər gün 08:00–22:00' FROM dual UNION ALL
  SELECT 652, 'Odessa', 'Ukrayna', 'Odessa opera teatrı', 'landmark', 'dome', 'Odessa, Ukrayna', NULL FROM dual UNION ALL
  SELECT 653, 'Odessa', 'Ukrayna', 'Mavi Körfəz Otel', 'hotel', NULL, 'Mərkəzi küçə 58, Odessa', '125 AZN / gecə' FROM dual UNION ALL
  SELECT 654, 'Odessa', 'Ukrayna', 'Ulduz Otel', 'hotel', NULL, 'Vağzal küçəsi 33, Odessa', '80 AZN / gecə' FROM dual UNION ALL
  SELECT 655, 'Odessa', 'Ukrayna', 'Səbət Market', 'market', NULL, 'Bazar küçəsi 47, Odessa', 'Hər gün 08:00–22:00' FROM dual UNION ALL
  SELECT 656, 'Xarkov', 'Ukrayna', 'Derjprom binası', 'landmark', 'skyscraper', 'Xarkov, Ukrayna', NULL FROM dual UNION ALL
  SELECT 657, 'Xarkov', 'Ukrayna', 'Bağ Otel', 'hotel', NULL, 'Mərkəzi küçə 6, Xarkov', '145 AZN / gecə' FROM dual UNION ALL
  SELECT 658, 'Xarkov', 'Ukrayna', 'Ulduz Otel', 'hotel', NULL, 'Vağzal küçəsi 25, Xarkov', '85 AZN / gecə' FROM dual UNION ALL
  SELECT 659, 'Xarkov', 'Ukrayna', 'Səbət Market', 'market', NULL, 'Bazar küçəsi 17, Xarkov', 'Hər gün 08:00–22:00' FROM dual UNION ALL
  SELECT 660, 'Kişinyov', 'Moldova', 'Kişinyov Zəfər tağı', 'landmark', 'arch', 'Kişinyov, Moldova', NULL FROM dual UNION ALL
  SELECT 661, 'Kişinyov', 'Moldova', 'Bağ Otel', 'hotel', NULL, 'Mərkəzi küçə 18, Kişinyov', '145 AZN / gecə' FROM dual UNION ALL
  SELECT 662, 'Kişinyov', 'Moldova', 'Səbət Market', 'market', NULL, 'Bazar küçəsi 15, Kişinyov', 'Hər gün 08:00–22:00' FROM dual UNION ALL
  SELECT 663, 'Minsk', 'Belarus', 'Milli Kitabxana', 'landmark', 'modern_museum', 'Minsk, Belarus', NULL FROM dual UNION ALL
  SELECT 664, 'Minsk', 'Belarus', 'Bağ Otel', 'hotel', NULL, 'Mərkəzi küçə 26, Minsk', '150 AZN / gecə' FROM dual UNION ALL
  SELECT 665, 'Minsk', 'Belarus', 'Kompas Otel', 'hotel', NULL, 'Vağzal küçəsi 25, Minsk', '85 AZN / gecə' FROM dual UNION ALL
  SELECT 666, 'Minsk', 'Belarus', 'Süfrə Restoranı', 'restaurant', NULL, 'Bazar küçəsi 3, Minsk', '20 AZN / nəfər' FROM dual UNION ALL
  SELECT 667, 'Minsk', 'Belarus', 'Səbət Market', 'market', NULL, 'Bazar küçəsi 9, Minsk', 'Hər gün 08:00–22:00' FROM dual UNION ALL
  SELECT 668, 'Brest', 'Belarus', 'Brest qalası', 'landmark', 'fortress', 'Brest, Belarus', NULL FROM dual UNION ALL
  SELECT 669, 'Brest', 'Belarus', 'Körpü Otel', 'hotel', NULL, 'Mərkəzi küçə 50, Brest', '155 AZN / gecə' FROM dual UNION ALL
  SELECT 670, 'Brest', 'Belarus', 'Kompas Otel', 'hotel', NULL, 'Vağzal küçəsi 33, Brest', '105 AZN / gecə' FROM dual UNION ALL
  SELECT 671, 'Brest', 'Belarus', 'Səbət Market', 'market', NULL, 'Bazar küçəsi 66, Brest', 'Hər gün 08:00–22:00' FROM dual UNION ALL
  SELECT 672, 'Riqa', 'Latviya', 'Qarabaşlılar evi', 'landmark', 'palace', 'Riqa, Latviya', NULL FROM dual UNION ALL
  SELECT 673, 'Riqa', 'Latviya', 'Panorama Otel', 'hotel', NULL, 'Mərkəzi küçə 47, Riqa', '150 AZN / gecə' FROM dual UNION ALL
  SELECT 674, 'Riqa', 'Latviya', 'Çinar Restoranı', 'restaurant', NULL, 'Bazar küçəsi 45, Riqa', '40 AZN / nəfər' FROM dual UNION ALL
  SELECT 675, 'Riqa', 'Latviya', 'Məhəllə Marketi', 'market', NULL, 'Bazar küçəsi 19, Riqa', 'Hər gün 08:00–22:00' FROM dual UNION ALL
  SELECT 676, 'Tallin', 'Estoniya', 'Aleksandr Nevski kafedralı', 'landmark', 'orthodox', 'Tallin, Estoniya', NULL FROM dual UNION ALL
  SELECT 677, 'Tallin', 'Estoniya', 'Dalğa Otel', 'hotel', NULL, 'Mərkəzi küçə 42, Tallin', '180 AZN / gecə' FROM dual UNION ALL
  SELECT 678, 'Tallin', 'Estoniya', 'Dad Restoranı', 'restaurant', NULL, 'Bazar küçəsi 39, Tallin', '40 AZN / nəfər' FROM dual UNION ALL
  SELECT 679, 'Tallin', 'Estoniya', 'Gündəlik Market', 'market', NULL, 'Bazar küçəsi 19, Tallin', 'Hər gün 08:00–22:00' FROM dual UNION ALL
  SELECT 680, 'Tartu', 'Estoniya', 'Tartu ratuşası', 'landmark', 'clock_tower', 'Tartu, Estoniya', NULL FROM dual UNION ALL
  SELECT 681, 'Tartu', 'Estoniya', 'Panorama Otel', 'hotel', NULL, 'Mərkəzi küçə 30, Tartu', '175 AZN / gecə' FROM dual UNION ALL
  SELECT 682, 'Tartu', 'Estoniya', 'Süfrə Restoranı', 'restaurant', NULL, 'Bazar küçəsi 43, Tartu', '30 AZN / nəfər' FROM dual UNION ALL
  SELECT 683, 'Tartu', 'Estoniya', 'Məhəllə Marketi', 'market', NULL, 'Bazar küçəsi 64, Tartu', 'Hər gün 08:00–22:00' FROM dual UNION ALL
  SELECT 684, 'Vilnüs', 'Litva', 'Gediminas qülləsi', 'landmark', 'castle', 'Vilnüs, Litva', NULL FROM dual UNION ALL
  SELECT 685, 'Vilnüs', 'Litva', 'Çayqırağı Otel', 'hotel', NULL, 'Mərkəzi küçə 8, Vilnüs', '210 AZN / gecə' FROM dual UNION ALL
  SELECT 686, 'Vilnüs', 'Litva', 'Gündəlik Market', 'market', NULL, 'Bazar küçəsi 50, Vilnüs', 'Hər gün 08:00–22:00' FROM dual UNION ALL
  SELECT 687, 'Kaunas', 'Litva', 'Kaunas qalası', 'landmark', 'castle', 'Kaunas, Litva', NULL FROM dual UNION ALL
  SELECT 688, 'Kaunas', 'Litva', 'Çayqırağı Otel', 'hotel', NULL, 'Mərkəzi küçə 26, Kaunas', '190 AZN / gecə' FROM dual UNION ALL
  SELECT 689, 'Kaunas', 'Litva', 'Kompas Otel', 'hotel', NULL, 'Vağzal küçəsi 17, Kaunas', '115 AZN / gecə' FROM dual UNION ALL
  SELECT 690, 'Kaunas', 'Litva', 'Gündəlik Market', 'market', NULL, 'Bazar küçəsi 40, Kaunas', 'Hər gün 08:00–22:00' FROM dual UNION ALL
  SELECT 691, 'Moskva', 'Rusiya', 'Müqəddəs Vasili kafedralı', 'landmark', 'orthodox', 'Moskva, Rusiya', NULL FROM dual UNION ALL
  SELECT 692, 'Moskva', 'Rusiya', 'Spasskaya qülləsi', 'landmark', 'clock_tower', 'Moskva, Rusiya', NULL FROM dual UNION ALL
  SELECT 693, 'Moskva', 'Rusiya', 'Körpü Otel', 'hotel', NULL, 'Mərkəzi küçə 30, Moskva', '145 AZN / gecə' FROM dual UNION ALL
  SELECT 694, 'Moskva', 'Rusiya', 'Ulduz Otel', 'hotel', NULL, 'Vağzal küçəsi 1, Moskva', '120 AZN / gecə' FROM dual UNION ALL
  SELECT 695, 'Moskva', 'Rusiya', 'Gündəlik Market', 'market', NULL, 'Bazar küçəsi 33, Moskva', 'Hər gün 08:00–22:00' FROM dual UNION ALL
  SELECT 696, 'Sankt-Peterburq', 'Rusiya', 'İsaak kafedralı', 'landmark', 'dome', 'Sankt-Peterburq, Rusiya', NULL FROM dual UNION ALL
  SELECT 697, 'Sankt-Peterburq', 'Rusiya', 'Qış sarayı', 'landmark', 'palace', 'Sankt-Peterburq, Rusiya', NULL FROM dual UNION ALL
  SELECT 698, 'Sankt-Peterburq', 'Rusiya', 'Çayqırağı Otel', 'hotel', NULL, 'Mərkəzi küçə 38, Sankt-Peterburq', '190 AZN / gecə' FROM dual UNION ALL
  SELECT 699, 'Sankt-Peterburq', 'Rusiya', 'Ulduz Otel', 'hotel', NULL, 'Vağzal küçəsi 17, Sankt-Peterburq', '115 AZN / gecə' FROM dual UNION ALL
  SELECT 700, 'Sankt-Peterburq', 'Rusiya', 'Məhəllə Marketi', 'market', NULL, 'Bazar küçəsi 49, Sankt-Peterburq', 'Hər gün 08:00–22:00' FROM dual UNION ALL
  SELECT 701, 'Kazan', 'Rusiya', 'Qul Şərif məscidi', 'landmark', 'mosque', 'Kazan, Rusiya', NULL FROM dual UNION ALL
  SELECT 702, 'Kazan', 'Rusiya', 'Panorama Otel', 'hotel', NULL, 'Mərkəzi küçə 58, Kazan', '155 AZN / gecə' FROM dual UNION ALL
  SELECT 703, 'Kazan', 'Rusiya', 'Kompas Otel', 'hotel', NULL, 'Vağzal küçəsi 9, Kazan', '115 AZN / gecə' FROM dual UNION ALL
  SELECT 704, 'Kazan', 'Rusiya', 'Məhəllə Marketi', 'market', NULL, 'Bazar küçəsi 44, Kazan', 'Hər gün 08:00–22:00' FROM dual UNION ALL
  SELECT 705, 'Soçi', 'Rusiya', 'Soçi dəniz vağzalı', 'landmark', 'clock_tower', 'Soçi, Rusiya', NULL FROM dual UNION ALL
  SELECT 706, 'Soçi', 'Rusiya', 'Dalğa Otel', 'hotel', NULL, 'Mərkəzi küçə 9, Soçi', '175 AZN / gecə' FROM dual UNION ALL
  SELECT 707, 'Soçi', 'Rusiya', 'Qala Restoranı', 'restaurant', NULL, 'Bazar küçəsi 21, Soçi', '35 AZN / nəfər' FROM dual UNION ALL
  SELECT 708, 'Soçi', 'Rusiya', 'Gündəlik Market', 'market', NULL, 'Bazar küçəsi 71, Soçi', 'Hər gün 08:00–22:00' FROM dual UNION ALL
  SELECT 709, 'Yekaterinburq', 'Rusiya', 'Qan üzərində məbəd', 'landmark', 'orthodox', 'Yekaterinburq, Rusiya', NULL FROM dual UNION ALL
  SELECT 710, 'Yekaterinburq', 'Rusiya', 'Bağ Otel', 'hotel', NULL, 'Mərkəzi küçə 42, Yekaterinburq', '155 AZN / gecə' FROM dual UNION ALL
  SELECT 711, 'Yekaterinburq', 'Rusiya', 'Tranzit Otel', 'hotel', NULL, 'Vağzal küçəsi 9, Yekaterinburq', '130 AZN / gecə' FROM dual UNION ALL
  SELECT 712, 'Yekaterinburq', 'Rusiya', 'Ləzzət Bistro', 'restaurant', NULL, 'Bazar küçəsi 7, Yekaterinburq', '30 AZN / nəfər' FROM dual UNION ALL
  SELECT 713, 'Yekaterinburq', 'Rusiya', 'Gündəlik Market', 'market', NULL, 'Bazar küçəsi 7, Yekaterinburq', 'Hər gün 08:00–22:00' FROM dual UNION ALL
  SELECT 714, 'Novosibirsk', 'Rusiya', 'Novosibirsk opera teatrı', 'landmark', 'dome', 'Novosibirsk, Rusiya', NULL FROM dual UNION ALL
  SELECT 715, 'Novosibirsk', 'Rusiya', 'Çayqırağı Otel', 'hotel', NULL, 'Mərkəzi küçə 26, Novosibirsk', '205 AZN / gecə' FROM dual UNION ALL
  SELECT 716, 'Novosibirsk', 'Rusiya', 'Ulduz Otel', 'hotel', NULL, 'Vağzal küçəsi 9, Novosibirsk', '125 AZN / gecə' FROM dual UNION ALL
  SELECT 717, 'Novosibirsk', 'Rusiya', 'Səbət Market', 'market', NULL, 'Bazar küçəsi 7, Novosibirsk', 'Hər gün 08:00–22:00' FROM dual UNION ALL
  SELECT 718, 'Həştərxan', 'Rusiya', 'Həştərxan kremli', 'landmark', 'orthodox', 'Həştərxan, Rusiya', NULL FROM dual UNION ALL
  SELECT 719, 'Həştərxan', 'Rusiya', 'Körpü Otel', 'hotel', NULL, 'Mərkəzi küçə 6, Həştərxan', '160 AZN / gecə' FROM dual UNION ALL
  SELECT 720, 'Həştərxan', 'Rusiya', 'Məhəllə Marketi', 'market', NULL, 'Bazar küçəsi 12, Həştərxan', 'Hər gün 08:00–22:00' FROM dual UNION ALL
  SELECT 721, 'Mahaçqala', 'Rusiya', 'Mahaçqala Cümə məscidi', 'landmark', 'mosque', 'Mahaçqala, Rusiya', NULL FROM dual UNION ALL
  SELECT 722, 'Mahaçqala', 'Rusiya', 'Dalğa Otel', 'hotel', NULL, 'Mərkəzi küçə 30, Mahaçqala', '170 AZN / gecə' FROM dual UNION ALL
  SELECT 723, 'Mahaçqala', 'Rusiya', 'Məhəllə Marketi', 'market', NULL, 'Bazar küçəsi 54, Mahaçqala', 'Hər gün 08:00–22:00' FROM dual UNION ALL
  SELECT 724, 'Dərbənd', 'Rusiya', 'Narınqala', 'landmark', 'fortress', 'Dərbənd, Rusiya', NULL FROM dual UNION ALL
  SELECT 725, 'Dərbənd', 'Rusiya', 'Mavi Körfəz Otel', 'hotel', NULL, 'Mərkəzi küçə 34, Dərbənd', '195 AZN / gecə' FROM dual UNION ALL
  SELECT 726, 'Dərbənd', 'Rusiya', 'Məhəllə Marketi', 'market', NULL, 'Bazar küçəsi 39, Dərbənd', 'Hər gün 08:00–22:00' FROM dual UNION ALL
  SELECT 727, 'Vladivostok', 'Rusiya', 'Rus körpüsü', 'landmark', 'bridge', 'Vladivostok, Rusiya', NULL FROM dual UNION ALL
  SELECT 728, 'Vladivostok', 'Rusiya', 'Mavi Körfəz Otel', 'hotel', NULL, 'Mərkəzi küçə 34, Vladivostok', '195 AZN / gecə' FROM dual UNION ALL
  SELECT 729, 'Vladivostok', 'Rusiya', 'Səbət Market', 'market', NULL, 'Bazar küçəsi 50, Vladivostok', 'Hər gün 08:00–22:00' FROM dual UNION ALL
  SELECT 730, 'Kalininqrad', 'Rusiya', 'Könisberq kafedralı', 'landmark', 'cathedral', 'Kalininqrad, Rusiya', NULL FROM dual UNION ALL
  SELECT 731, 'Kalininqrad', 'Rusiya', 'Çayqırağı Otel', 'hotel', NULL, 'Mərkəzi küçə 15, Kalininqrad', '170 AZN / gecə' FROM dual UNION ALL
  SELECT 732, 'Kalininqrad', 'Rusiya', 'Forum Otel', 'hotel', NULL, 'Vağzal küçəsi 25, Kalininqrad', '125 AZN / gecə' FROM dual UNION ALL
  SELECT 733, 'Kalininqrad', 'Rusiya', 'Dad Restoranı', 'restaurant', NULL, 'Bazar küçəsi 9, Kalininqrad', '25 AZN / nəfər' FROM dual UNION ALL
  SELECT 734, 'Kalininqrad', 'Rusiya', 'Bərəkət Market', 'market', NULL, 'Bazar küçəsi 57, Kalininqrad', 'Hər gün 08:00–22:00' FROM dual UNION ALL
  SELECT 735, 'Nijni-Novqorod', 'Rusiya', 'Nijni-Novqorod kremli', 'landmark', 'fortress', 'Nijni-Novqorod, Rusiya', NULL FROM dual UNION ALL
  SELECT 736, 'Nijni-Novqorod', 'Rusiya', 'Çayqırağı Otel', 'hotel', NULL, 'Mərkəzi küçə 2, Nijni-Novqorod', '180 AZN / gecə' FROM dual UNION ALL
  SELECT 737, 'Nijni-Novqorod', 'Rusiya', 'Kompas Otel', 'hotel', NULL, 'Vağzal küçəsi 25, Nijni-Novqorod', '105 AZN / gecə' FROM dual UNION ALL
  SELECT 738, 'Nijni-Novqorod', 'Rusiya', 'Gündəlik Market', 'market', NULL, 'Bazar küçəsi 72, Nijni-Novqorod', 'Hər gün 08:00–22:00' FROM dual UNION ALL
  SELECT 739, 'Ufa', 'Rusiya', 'Lalə-Tülpan məscidi', 'landmark', 'mosque', 'Ufa, Rusiya', NULL FROM dual UNION ALL
  SELECT 740, 'Ufa', 'Rusiya', 'Meydan Otel', 'hotel', NULL, 'Mərkəzi küçə 4, Ufa', '160 AZN / gecə' FROM dual UNION ALL
  SELECT 741, 'Ufa', 'Rusiya', 'Kompas Otel', 'hotel', NULL, 'Vağzal küçəsi 1, Ufa', '130 AZN / gecə' FROM dual UNION ALL
  SELECT 742, 'Ufa', 'Rusiya', 'Səbət Market', 'market', NULL, 'Bazar küçəsi 50, Ufa', 'Hər gün 08:00–22:00' FROM dual UNION ALL
  SELECT 743, 'Qroznı', 'Rusiya', 'Çeçenistanın Ürəyi məscidi', 'landmark', 'mosque', 'Qroznı, Rusiya', NULL FROM dual UNION ALL
  SELECT 744, 'Qroznı', 'Rusiya', 'Bağ Otel', 'hotel', NULL, 'Mərkəzi küçə 45, Qroznı', '155 AZN / gecə' FROM dual UNION ALL
  SELECT 745, 'Qroznı', 'Rusiya', 'Qala Restoranı', 'restaurant', NULL, 'Bazar küçəsi 51, Qroznı', '25 AZN / nəfər' FROM dual UNION ALL
  SELECT 746, 'Qroznı', 'Rusiya', 'Gündəlik Market', 'market', NULL, 'Bazar küçəsi 33, Qroznı', 'Hər gün 08:00–22:00' FROM dual UNION ALL
  SELECT 747, 'Volqoqrad', 'Rusiya', 'Ana Vətən çağırır', 'landmark', 'statue', 'Volqoqrad, Rusiya', NULL FROM dual UNION ALL
  SELECT 748, 'Volqoqrad', 'Rusiya', 'Panorama Otel', 'hotel', NULL, 'Mərkəzi küçə 34, Volqoqrad', '150 AZN / gecə' FROM dual UNION ALL
  SELECT 749, 'Volqoqrad', 'Rusiya', 'Kompas Otel', 'hotel', NULL, 'Vağzal küçəsi 1, Volqoqrad', '130 AZN / gecə' FROM dual UNION ALL
  SELECT 750, 'Volqoqrad', 'Rusiya', 'Gündəlik Market', 'market', NULL, 'Bazar küçəsi 74, Volqoqrad', 'Hər gün 08:00–22:00' FROM dual UNION ALL
  SELECT 751, 'Tehran', 'İran', 'Azadlıq qülləsi', 'landmark', 'arch', 'Tehran, İran', NULL FROM dual UNION ALL
  SELECT 752, 'Tehran', 'İran', 'Milad qülləsi', 'landmark', 'tv_tower', 'Tehran, İran', NULL FROM dual UNION ALL
  SELECT 753, 'Tehran', 'İran', 'Zirvə Otel', 'hotel', NULL, 'Mərkəzi küçə 4, Tehran', '115 AZN / gecə' FROM dual UNION ALL
  SELECT 754, 'Tehran', 'İran', 'Tranzit Otel', 'hotel', NULL, 'Vağzal küçəsi 5, Tehran', '75 AZN / gecə' FROM dual UNION ALL
  SELECT 755, 'Tehran', 'İran', 'Dad Restoranı', 'restaurant', NULL, 'Bazar küçəsi 9, Tehran', '20 AZN / nəfər' FROM dual UNION ALL
  SELECT 756, 'Tehran', 'İran', 'Məhəllə Marketi', 'market', NULL, 'Bazar küçəsi 27, Tehran', 'Hər gün 08:00–22:00' FROM dual UNION ALL
  SELECT 757, 'Təbriz', 'İran', 'Göy məscid', 'landmark', 'mosque', 'Təbriz, İran', NULL FROM dual UNION ALL
  SELECT 758, 'Təbriz', 'İran', 'Ərk qalası', 'landmark', 'fortress', 'Təbriz, İran', NULL FROM dual UNION ALL
  SELECT 759, 'Təbriz', 'İran', 'Dağ Mənzərəsi Otel', 'hotel', NULL, 'Mərkəzi küçə 42, Təbriz', '100 AZN / gecə' FROM dual UNION ALL
  SELECT 760, 'Təbriz', 'İran', 'Forum Otel', 'hotel', NULL, 'Vağzal küçəsi 1, Təbriz', '65 AZN / gecə' FROM dual UNION ALL
  SELECT 761, 'Təbriz', 'İran', 'Süfrə Restoranı', 'restaurant', NULL, 'Bazar küçəsi 33, Təbriz', '20 AZN / nəfər' FROM dual UNION ALL
  SELECT 762, 'Təbriz', 'İran', 'Gündəlik Market', 'market', NULL, 'Bazar küçəsi 5, Təbriz', 'Hər gün 08:00–22:00' FROM dual UNION ALL
  SELECT 763, 'Ərdəbil', 'İran', 'Şeyx Səfi türbəsi', 'landmark', 'tomb_tower', 'Ərdəbil, İran', NULL FROM dual UNION ALL
  SELECT 764, 'Ərdəbil', 'İran', 'Dağ Mənzərəsi Otel', 'hotel', NULL, 'Mərkəzi küçə 6, Ərdəbil', '130 AZN / gecə' FROM dual UNION ALL
  SELECT 765, 'Ərdəbil', 'İran', 'Gündəlik Market', 'market', NULL, 'Bazar küçəsi 5, Ərdəbil', 'Hər gün 08:00–22:00' FROM dual UNION ALL
  SELECT 766, 'İsfahan', 'İran', 'Şah məscidi', 'landmark', 'madrasa', 'İsfahan, İran', NULL FROM dual UNION ALL
  SELECT 767, 'İsfahan', 'İran', 'Karvan Otel', 'hotel', NULL, 'Mərkəzi küçə 58, İsfahan', '120 AZN / gecə' FROM dual UNION ALL
  SELECT 768, 'İsfahan', 'İran', 'Forum Otel', 'hotel', NULL, 'Vağzal küçəsi 13, İsfahan', '70 AZN / gecə' FROM dual UNION ALL
  SELECT 769, 'İsfahan', 'İran', 'Qala Restoranı', 'restaurant', NULL, 'Bazar küçəsi 31, İsfahan', '20 AZN / nəfər' FROM dual UNION ALL
  SELECT 770, 'İsfahan', 'İran', 'Səbət Market', 'market', NULL, 'Bazar küçəsi 59, İsfahan', 'Hər gün 08:00–22:00' FROM dual UNION ALL
  SELECT 771, 'Şiraz', 'İran', 'Kərim xan qalası', 'landmark', 'fortress', 'Şiraz, İran', NULL FROM dual UNION ALL
  SELECT 772, 'Şiraz', 'İran', 'Dağ Mənzərəsi Otel', 'hotel', NULL, 'Mərkəzi küçə 2, Şiraz', '110 AZN / gecə' FROM dual UNION ALL
  SELECT 773, 'Şiraz', 'İran', 'Kompas Otel', 'hotel', NULL, 'Vağzal küçəsi 33, Şiraz', '65 AZN / gecə' FROM dual UNION ALL
  SELECT 774, 'Şiraz', 'İran', 'Səbət Market', 'market', NULL, 'Bazar küçəsi 64, Şiraz', 'Hər gün 08:00–22:00' FROM dual UNION ALL
  SELECT 775, 'Məşhəd', 'İran', 'İmam Rza hərəmi', 'landmark', 'mosque', 'Məşhəd, İran', NULL FROM dual UNION ALL
  SELECT 776, 'Məşhəd', 'İran', 'Karvan Otel', 'hotel', NULL, 'Mərkəzi küçə 54, Məşhəd', '125 AZN / gecə' FROM dual UNION ALL
  SELECT 777, 'Məşhəd', 'İran', 'Ulduz Otel', 'hotel', NULL, 'Vağzal küçəsi 5, Məşhəd', '85 AZN / gecə' FROM dual UNION ALL
  SELECT 778, 'Məşhəd', 'İran', 'Dad Restoranı', 'restaurant', NULL, 'Bazar küçəsi 9, Məşhəd', '20 AZN / nəfər' FROM dual UNION ALL
  SELECT 779, 'Məşhəd', 'İran', 'Səbət Market', 'market', NULL, 'Bazar küçəsi 28, Məşhəd', 'Hər gün 08:00–22:00' FROM dual UNION ALL
  SELECT 780, 'Urmiya', 'İran', 'Urmiya Cümə məscidi', 'landmark', 'mosque', 'Urmiya, İran', NULL FROM dual UNION ALL
  SELECT 781, 'Urmiya', 'İran', 'Bağ Otel', 'hotel', NULL, 'Mərkəzi küçə 18, Urmiya', '105 AZN / gecə' FROM dual UNION ALL
  SELECT 782, 'Urmiya', 'İran', 'Qala Restoranı', 'restaurant', NULL, 'Bazar küçəsi 16, Urmiya', '20 AZN / nəfər' FROM dual UNION ALL
  SELECT 783, 'Urmiya', 'İran', 'Məhəllə Marketi', 'market', NULL, 'Bazar küçəsi 6, Urmiya', 'Hər gün 08:00–22:00' FROM dual UNION ALL
  SELECT 784, 'Zəncan', 'İran', 'Sultaniyyə günbəzi', 'landmark', 'mausoleum', 'Zəncan, İran', NULL FROM dual UNION ALL
  SELECT 785, 'Zəncan', 'İran', 'Bulud Otel', 'hotel', NULL, 'Mərkəzi küçə 10, Zəncan', '90 AZN / gecə' FROM dual UNION ALL
  SELECT 786, 'Zəncan', 'İran', 'Məhəllə Marketi', 'market', NULL, 'Bazar küçəsi 14, Zəncan', 'Hər gün 08:00–22:00' FROM dual UNION ALL
  SELECT 787, 'Rəşt', 'İran', 'Rəşt bələdiyyə binası', 'landmark', 'clock_tower', 'Rəşt, İran', NULL FROM dual UNION ALL
  SELECT 788, 'Rəşt', 'İran', 'Mavi Körfəz Otel', 'hotel', NULL, 'Mərkəzi küçə 42, Rəşt', '100 AZN / gecə' FROM dual UNION ALL
  SELECT 789, 'Rəşt', 'İran', 'Ləzzət Bistro', 'restaurant', NULL, 'Bazar küçəsi 29, Rəşt', '20 AZN / nəfər' FROM dual UNION ALL
  SELECT 790, 'Rəşt', 'İran', 'Bərəkət Market', 'market', NULL, 'Bazar küçəsi 49, Rəşt', 'Hər gün 08:00–22:00' FROM dual UNION ALL
  SELECT 791, 'Bağdad', 'İraq', 'Kazimiyyə məscidi', 'landmark', 'mosque', 'Bağdad, İraq', NULL FROM dual UNION ALL
  SELECT 792, 'Bağdad', 'İraq', 'Çayqırağı Otel', 'hotel', NULL, 'Mərkəzi küçə 50, Bağdad', '135 AZN / gecə' FROM dual UNION ALL
  SELECT 793, 'Bağdad', 'İraq', 'Ulduz Otel', 'hotel', NULL, 'Vağzal küçəsi 29, Bağdad', '110 AZN / gecə' FROM dual UNION ALL
  SELECT 794, 'Bağdad', 'İraq', 'Səbət Market', 'market', NULL, 'Bazar küçəsi 39, Bağdad', 'Hər gün 08:00–22:00' FROM dual UNION ALL
  SELECT 795, 'Ərbil', 'İraq', 'Ərbil qalası', 'landmark', 'fortress', 'Ərbil, İraq', NULL FROM dual UNION ALL
  SELECT 796, 'Ərbil', 'İraq', 'Meydan Otel', 'hotel', NULL, 'Mərkəzi küçə 46, Ərbil', '175 AZN / gecə' FROM dual UNION ALL
  SELECT 797, 'Ərbil', 'İraq', 'Ulduz Otel', 'hotel', NULL, 'Vağzal küçəsi 25, Ərbil', '110 AZN / gecə' FROM dual UNION ALL
  SELECT 798, 'Ərbil', 'İraq', 'Məhəllə Marketi', 'market', NULL, 'Bazar küçəsi 65, Ərbil', 'Hər gün 08:00–22:00' FROM dual UNION ALL
  SELECT 799, 'Kərbəla', 'İraq', 'İmam Hüseyn hərəmi', 'landmark', 'mosque', 'Kərbəla, İraq', NULL FROM dual UNION ALL
  SELECT 800, 'Kərbəla', 'İraq', 'Karvan Otel', 'hotel', NULL, 'Mərkəzi küçə 58, Kərbəla', '175 AZN / gecə' FROM dual
) n
JOIN cities d ON d.city = n.city AND d.country = n.country
WHERE NOT EXISTS (SELECT 1 FROM places p WHERE p.city_id = d.id AND LOWER(p.name) = LOWER(n.name))
ORDER BY n.seq;

INSERT INTO places (city_id, name, place_type, variant, address, price_info)
SELECT d.id, n.name, n.place_type, n.variant, n.address, n.price_info
FROM (
  SELECT 801 AS seq, 'Kərbəla' AS city, 'İraq' AS country, 'Məhəllə Marketi' AS name, 'market' AS place_type, NULL AS variant, 'Bazar küçəsi 5, Kərbəla' AS address, 'Hər gün 08:00–22:00' AS price_info FROM dual UNION ALL
  SELECT 802, 'Nəcəf', 'İraq', 'İmam Əli hərəmi', 'landmark', 'mosque', 'Nəcəf, İraq', NULL FROM dual UNION ALL
  SELECT 803, 'Nəcəf', 'İraq', 'Karvan Otel', 'hotel', NULL, 'Mərkəzi küçə 46, Nəcəf', '150 AZN / gecə' FROM dual UNION ALL
  SELECT 804, 'Nəcəf', 'İraq', 'Süfrə Restoranı', 'restaurant', NULL, 'Bazar küçəsi 43, Nəcəf', '25 AZN / nəfər' FROM dual UNION ALL
  SELECT 805, 'Nəcəf', 'İraq', 'Səbət Market', 'market', NULL, 'Bazar küçəsi 51, Nəcəf', 'Hər gün 08:00–22:00' FROM dual UNION ALL
  SELECT 806, 'Ər-Riyad', 'Səudiyyə Ərəbistanı', 'Krallıq Mərkəzi', 'landmark', 'skyscraper', 'Ər-Riyad, Səudiyyə Ərəbistanı', NULL FROM dual UNION ALL
  SELECT 807, 'Ər-Riyad', 'Səudiyyə Ərəbistanı', 'Oazis Otel', 'hotel', NULL, 'Mərkəzi küçə 6, Ər-Riyad', '265 AZN / gecə' FROM dual UNION ALL
  SELECT 808, 'Ər-Riyad', 'Səudiyyə Ərəbistanı', 'Kompas Otel', 'hotel', NULL, 'Vağzal küçəsi 1, Ər-Riyad', '185 AZN / gecə' FROM dual UNION ALL
  SELECT 809, 'Ər-Riyad', 'Səudiyyə Ərəbistanı', 'Gündəlik Market', 'market', NULL, 'Bazar küçəsi 68, Ər-Riyad', 'Hər gün 08:00–22:00' FROM dual UNION ALL
  SELECT 810, 'Ciddə', 'Səudiyyə Ərəbistanı', 'Ər-Rəhmə məscidi', 'landmark', 'mosque', 'Ciddə, Səudiyyə Ərəbistanı', NULL FROM dual UNION ALL
  SELECT 811, 'Ciddə', 'Səudiyyə Ərəbistanı', 'Mavi Körfəz Otel', 'hotel', NULL, 'Mərkəzi küçə 10, Ciddə', '245 AZN / gecə' FROM dual UNION ALL
  SELECT 812, 'Ciddə', 'Səudiyyə Ərəbistanı', 'Ulduz Otel', 'hotel', NULL, 'Vağzal küçəsi 9, Ciddə', '165 AZN / gecə' FROM dual UNION ALL
  SELECT 813, 'Ciddə', 'Səudiyyə Ərəbistanı', 'Səbət Market', 'market', NULL, 'Bazar küçəsi 37, Ciddə', 'Hər gün 08:00–22:00' FROM dual UNION ALL
  SELECT 814, 'Məkkə', 'Səudiyyə Ərəbistanı', 'Saat qülləsi', 'landmark', 'clock_tower', 'Məkkə, Səudiyyə Ərəbistanı', NULL FROM dual UNION ALL
  SELECT 815, 'Məkkə', 'Səudiyyə Ərəbistanı', 'Karvan Otel', 'hotel', NULL, 'Mərkəzi küçə 6, Məkkə', '315 AZN / gecə' FROM dual UNION ALL
  SELECT 816, 'Məkkə', 'Səudiyyə Ərəbistanı', 'Ulduz Otel', 'hotel', NULL, 'Vağzal küçəsi 25, Məkkə', '205 AZN / gecə' FROM dual UNION ALL
  SELECT 817, 'Məkkə', 'Səudiyyə Ərəbistanı', 'Səbət Market', 'market', NULL, 'Bazar küçəsi 65, Məkkə', 'Hər gün 08:00–22:00' FROM dual UNION ALL
  SELECT 818, 'Mədinə', 'Səudiyyə Ərəbistanı', 'Məscidün-Nəbəvi', 'landmark', 'mosque', 'Mədinə, Səudiyyə Ərəbistanı', NULL FROM dual UNION ALL
  SELECT 819, 'Mədinə', 'Səudiyyə Ərəbistanı', 'Karvan Otel', 'hotel', NULL, 'Mərkəzi küçə 30, Mədinə', '235 AZN / gecə' FROM dual UNION ALL
  SELECT 820, 'Mədinə', 'Səudiyyə Ərəbistanı', 'Forum Otel', 'hotel', NULL, 'Vağzal küçəsi 33, Mədinə', '210 AZN / gecə' FROM dual UNION ALL
  SELECT 821, 'Mədinə', 'Səudiyyə Ərəbistanı', 'Qala Restoranı', 'restaurant', NULL, 'Bazar küçəsi 23, Mədinə', '40 AZN / nəfər' FROM dual UNION ALL
  SELECT 822, 'Mədinə', 'Səudiyyə Ərəbistanı', 'Gündəlik Market', 'market', NULL, 'Bazar küçəsi 29, Mədinə', 'Hər gün 08:00–22:00' FROM dual UNION ALL
  SELECT 823, 'Dubay', 'BƏƏ', 'Burc Xəlifə', 'landmark', 'skyscraper', 'Dubay, BƏƏ', NULL FROM dual UNION ALL
  SELECT 824, 'Dubay', 'BƏƏ', 'Dubay çərçivəsi', 'landmark', 'arch', 'Dubay, BƏƏ', NULL FROM dual UNION ALL
  SELECT 825, 'Dubay', 'BƏƏ', 'Məhəllə Marketi', 'market', NULL, 'Bazar küçəsi 35, Dubay', 'Hər gün 08:00–22:00' FROM dual UNION ALL
  SELECT 826, 'Əbu-Dabi', 'BƏƏ', 'Şeyx Zayed məscidi', 'landmark', 'mosque', 'Əbu-Dabi, BƏƏ', NULL FROM dual UNION ALL
  SELECT 827, 'Əbu-Dabi', 'BƏƏ', 'Mavi Körfəz Otel', 'hotel', NULL, 'Mərkəzi küçə 17, Əbu-Dabi', '300 AZN / gecə' FROM dual UNION ALL
  SELECT 828, 'Əbu-Dabi', 'BƏƏ', 'Kompas Otel', 'hotel', NULL, 'Vağzal küçəsi 9, Əbu-Dabi', '240 AZN / gecə' FROM dual UNION ALL
  SELECT 829, 'Əbu-Dabi', 'BƏƏ', 'Səbət Market', 'market', NULL, 'Bazar küçəsi 12, Əbu-Dabi', 'Hər gün 08:00–22:00' FROM dual UNION ALL
  SELECT 830, 'Şarja', 'BƏƏ', 'Nur məscidi', 'landmark', 'mosque', 'Şarja, BƏƏ', NULL FROM dual UNION ALL
  SELECT 831, 'Şarja', 'BƏƏ', 'Sahil Otel', 'hotel', NULL, 'Mərkəzi küçə 2, Şarja', '405 AZN / gecə' FROM dual UNION ALL
  SELECT 832, 'Şarja', 'BƏƏ', 'Ulduz Otel', 'hotel', NULL, 'Vağzal küçəsi 9, Şarja', '240 AZN / gecə' FROM dual UNION ALL
  SELECT 833, 'Şarja', 'BƏƏ', 'Səbət Market', 'market', NULL, 'Bazar küçəsi 59, Şarja', 'Hər gün 08:00–22:00' FROM dual UNION ALL
  SELECT 834, 'Doha', 'Qətər', 'İslam İncəsənəti Muzeyi', 'landmark', 'modern_museum', 'Doha, Qətər', NULL FROM dual UNION ALL
  SELECT 835, 'Doha', 'Qətər', 'Sahil Otel', 'hotel', NULL, 'Mərkəzi küçə 38, Doha', '350 AZN / gecə' FROM dual UNION ALL
  SELECT 836, 'Doha', 'Qətər', 'Tranzit Otel', 'hotel', NULL, 'Vağzal küçəsi 33, Doha', '200 AZN / gecə' FROM dual UNION ALL
  SELECT 837, 'Doha', 'Qətər', 'Çinar Restoranı', 'restaurant', NULL, 'Bazar küçəsi 25, Doha', '55 AZN / nəfər' FROM dual UNION ALL
  SELECT 838, 'Doha', 'Qətər', 'Məhəllə Marketi', 'market', NULL, 'Bazar küçəsi 63, Doha', 'Hər gün 08:00–22:00' FROM dual UNION ALL
  SELECT 839, 'Əl-Küveyt', 'Küveyt', 'Küveyt qüllələri', 'landmark', 'tv_tower', 'Əl-Küveyt, Küveyt', NULL FROM dual UNION ALL
  SELECT 840, 'Əl-Küveyt', 'Küveyt', 'Mavi Körfəz Otel', 'hotel', NULL, 'Mərkəzi küçə 10, Əl-Küveyt', '315 AZN / gecə' FROM dual UNION ALL
  SELECT 841, 'Əl-Küveyt', 'Küveyt', 'Gündəlik Market', 'market', NULL, 'Bazar küçəsi 70, Əl-Küveyt', 'Hər gün 08:00–22:00' FROM dual UNION ALL
  SELECT 842, 'Manama', 'Bəhreyn', 'Dünya Ticarət Mərkəzi', 'landmark', 'twin_towers', 'Manama, Bəhreyn', NULL FROM dual UNION ALL
  SELECT 843, 'Manama', 'Bəhreyn', 'Mavi Körfəz Otel', 'hotel', NULL, 'Mərkəzi küçə 46, Manama', '300 AZN / gecə' FROM dual UNION ALL
  SELECT 844, 'Manama', 'Bəhreyn', 'Səbət Market', 'market', NULL, 'Bazar küçəsi 27, Manama', 'Hər gün 08:00–22:00' FROM dual UNION ALL
  SELECT 845, 'Məsqət', 'Oman', 'Sultan Qabus məscidi', 'landmark', 'mosque', 'Məsqət, Oman', NULL FROM dual UNION ALL
  SELECT 846, 'Məsqət', 'Oman', 'Sahil Otel', 'hotel', NULL, 'Mərkəzi küçə 2, Məsqət', '290 AZN / gecə' FROM dual UNION ALL
  SELECT 847, 'Məsqət', 'Oman', 'Ulduz Otel', 'hotel', NULL, 'Vağzal küçəsi 33, Məsqət', '195 AZN / gecə' FROM dual UNION ALL
  SELECT 848, 'Məsqət', 'Oman', 'Məhəllə Marketi', 'market', NULL, 'Bazar küçəsi 27, Məsqət', 'Hər gün 08:00–22:00' FROM dual UNION ALL
  SELECT 849, 'Səna', 'Yəmən', 'Yəmən darvazası', 'landmark', 'fortress', 'Səna, Yəmən', NULL FROM dual UNION ALL
  SELECT 850, 'Səna', 'Yəmən', 'Dağ Mənzərəsi Otel', 'hotel', NULL, 'Mərkəzi küçə 19, Səna', '85 AZN / gecə' FROM dual UNION ALL
  SELECT 851, 'Səna', 'Yəmən', 'Kompas Otel', 'hotel', NULL, 'Vağzal küçəsi 1, Səna', '55 AZN / gecə' FROM dual UNION ALL
  SELECT 852, 'Səna', 'Yəmən', 'Gündəlik Market', 'market', NULL, 'Bazar küçəsi 12, Səna', 'Hər gün 08:00–22:00' FROM dual UNION ALL
  SELECT 853, 'Əmman', 'İordaniya', 'Herkules məbədi', 'landmark', 'greek_temple', 'Əmman, İordaniya', NULL FROM dual UNION ALL
  SELECT 854, 'Əmman', 'İordaniya', 'Dağ Mənzərəsi Otel', 'hotel', NULL, 'Mərkəzi küçə 38, Əmman', '180 AZN / gecə' FROM dual UNION ALL
  SELECT 855, 'Əmman', 'İordaniya', 'Kompas Otel', 'hotel', NULL, 'Vağzal küçəsi 13, Əmman', '150 AZN / gecə' FROM dual UNION ALL
  SELECT 856, 'Əmman', 'İordaniya', 'Süfrə Restoranı', 'restaurant', NULL, 'Bazar küçəsi 33, Əmman', '35 AZN / nəfər' FROM dual UNION ALL
  SELECT 857, 'Əmman', 'İordaniya', 'Səbət Market', 'market', NULL, 'Bazar küçəsi 51, Əmman', 'Hər gün 08:00–22:00' FROM dual UNION ALL
  SELECT 858, 'Beyrut', 'Livan', 'Məhəmməd əl-Əmin məscidi', 'landmark', 'mosque', 'Beyrut, Livan', NULL FROM dual UNION ALL
  SELECT 859, 'Beyrut', 'Livan', 'Mavi Körfəz Otel', 'hotel', NULL, 'Mərkəzi küçə 34, Beyrut', '190 AZN / gecə' FROM dual UNION ALL
  SELECT 860, 'Beyrut', 'Livan', 'Ulduz Otel', 'hotel', NULL, 'Vağzal küçəsi 13, Beyrut', '140 AZN / gecə' FROM dual UNION ALL
  SELECT 861, 'Beyrut', 'Livan', 'Yaşıl Market', 'market', NULL, 'Bazar küçəsi 24, Beyrut', 'Hər gün 08:00–22:00' FROM dual UNION ALL
  SELECT 862, 'Dəməşq', 'Suriya', 'Əməvilər məscidi', 'landmark', 'mosque', 'Dəməşq, Suriya', NULL FROM dual UNION ALL
  SELECT 863, 'Dəməşq', 'Suriya', 'Səhra Ulduzu Otel', 'hotel', NULL, 'Mərkəzi küçə 35, Dəməşq', '95 AZN / gecə' FROM dual UNION ALL
  SELECT 864, 'Dəməşq', 'Suriya', 'Forum Otel', 'hotel', NULL, 'Vağzal küçəsi 33, Dəməşq', '80 AZN / gecə' FROM dual UNION ALL
  SELECT 865, 'Dəməşq', 'Suriya', 'Qala Restoranı', 'restaurant', NULL, 'Bazar küçəsi 31, Dəməşq', '20 AZN / nəfər' FROM dual UNION ALL
  SELECT 866, 'Dəməşq', 'Suriya', 'Yaşıl Market', 'market', NULL, 'Bazar küçəsi 37, Dəməşq', 'Hər gün 08:00–22:00' FROM dual UNION ALL
  SELECT 867, 'Hələb', 'Suriya', 'Hələb qalası', 'landmark', 'fortress', 'Hələb, Suriya', NULL FROM dual UNION ALL
  SELECT 868, 'Hələb', 'Suriya', 'Meydan Otel', 'hotel', NULL, 'Mərkəzi küçə 54, Hələb', '100 AZN / gecə' FROM dual UNION ALL
  SELECT 869, 'Hələb', 'Suriya', 'Kompas Otel', 'hotel', NULL, 'Vağzal küçəsi 17, Hələb', '60 AZN / gecə' FROM dual UNION ALL
  SELECT 870, 'Hələb', 'Suriya', 'Məhəllə Marketi', 'market', NULL, 'Bazar küçəsi 38, Hələb', 'Hər gün 08:00–22:00' FROM dual UNION ALL
  SELECT 871, 'Təl-Əviv', 'İsrail', 'Azrieli mərkəzi', 'landmark', 'twin_towers', 'Təl-Əviv, İsrail', NULL FROM dual UNION ALL
  SELECT 872, 'Təl-Əviv', 'İsrail', 'Sahil Otel', 'hotel', NULL, 'Mərkəzi küçə 34, Təl-Əviv', '410 AZN / gecə' FROM dual UNION ALL
  SELECT 873, 'Təl-Əviv', 'İsrail', 'Qala Restoranı', 'restaurant', NULL, 'Bazar küçəsi 31, Təl-Əviv', '75 AZN / nəfər' FROM dual UNION ALL
  SELECT 874, 'Təl-Əviv', 'İsrail', 'Məhəllə Marketi', 'market', NULL, 'Bazar küçəsi 65, Təl-Əviv', 'Hər gün 08:00–22:00' FROM dual UNION ALL
  SELECT 875, 'Hayfa', 'İsrail', 'Bəhai bağları məbədi', 'landmark', 'dome', 'Hayfa, İsrail', NULL FROM dual UNION ALL
  SELECT 876, 'Hayfa', 'İsrail', 'Sahil Otel', 'hotel', NULL, 'Mərkəzi küçə 18, Hayfa', '415 AZN / gecə' FROM dual UNION ALL
  SELECT 877, 'Hayfa', 'İsrail', 'Gündəlik Market', 'market', NULL, 'Bazar küçəsi 58, Hayfa', 'Hər gün 08:00–22:00' FROM dual UNION ALL
  SELECT 878, 'Almatı', 'Qazaxıstan', 'Yüksəliş kafedralı', 'landmark', 'orthodox', 'Almatı, Qazaxıstan', NULL FROM dual UNION ALL
  SELECT 879, 'Almatı', 'Qazaxıstan', 'Səbət Market', 'market', NULL, 'Bazar küçəsi 64, Almatı', 'Hər gün 08:00–22:00' FROM dual UNION ALL
  SELECT 880, 'Astana', 'Qazaxıstan', 'Bayterek', 'landmark', 'tv_tower', 'Astana, Qazaxıstan', NULL FROM dual UNION ALL
  SELECT 881, 'Astana', 'Qazaxıstan', 'Xan Şatır', 'landmark', 'modern_museum', 'Astana, Qazaxıstan', NULL FROM dual UNION ALL
  SELECT 882, 'Astana', 'Qazaxıstan', 'Bağ Otel', 'hotel', NULL, 'Mərkəzi küçə 18, Astana', '175 AZN / gecə' FROM dual UNION ALL
  SELECT 883, 'Astana', 'Qazaxıstan', 'Gündəlik Market', 'market', NULL, 'Bazar küçəsi 40, Astana', 'Hər gün 08:00–22:00' FROM dual UNION ALL
  SELECT 884, 'Aktau', 'Qazaxıstan', 'Aktau mayakı', 'landmark', 'lighthouse', 'Aktau, Qazaxıstan', NULL FROM dual UNION ALL
  SELECT 885, 'Aktau', 'Qazaxıstan', 'Sahil Otel', 'hotel', NULL, 'Mərkəzi küçə 50, Aktau', '160 AZN / gecə' FROM dual UNION ALL
  SELECT 886, 'Aktau', 'Qazaxıstan', 'Ulduz Otel', 'hotel', NULL, 'Vağzal küçəsi 25, Aktau', '110 AZN / gecə' FROM dual UNION ALL
  SELECT 887, 'Aktau', 'Qazaxıstan', 'Məhəllə Marketi', 'market', NULL, 'Bazar küçəsi 63, Aktau', 'Hər gün 08:00–22:00' FROM dual UNION ALL
  SELECT 888, 'Türküstan', 'Qazaxıstan', 'Xoca Əhməd Yəsəvi türbəsi', 'landmark', 'madrasa', 'Türküstan, Qazaxıstan', NULL FROM dual UNION ALL
  SELECT 889, 'Türküstan', 'Qazaxıstan', 'Səhra Ulduzu Otel', 'hotel', NULL, 'Mərkəzi küçə 50, Türküstan', '135 AZN / gecə' FROM dual UNION ALL
  SELECT 890, 'Türküstan', 'Qazaxıstan', 'Ulduz Otel', 'hotel', NULL, 'Vağzal küçəsi 33, Türküstan', '125 AZN / gecə' FROM dual UNION ALL
  SELECT 891, 'Türküstan', 'Qazaxıstan', 'Məhəllə Marketi', 'market', NULL, 'Bazar küçəsi 63, Türküstan', 'Hər gün 08:00–22:00' FROM dual UNION ALL
  SELECT 892, 'Daşkənd', 'Özbəkistan', 'Həzrəti İmam məscidi', 'landmark', 'mosque', 'Daşkənd, Özbəkistan', NULL FROM dual UNION ALL
  SELECT 893, 'Daşkənd', 'Özbəkistan', 'Səyahət Otel', 'hotel', NULL, 'Mərkəzi küçə 10, Daşkənd', '120 AZN / gecə' FROM dual UNION ALL
  SELECT 894, 'Daşkənd', 'Özbəkistan', 'Ulduz Otel', 'hotel', NULL, 'Vağzal küçəsi 9, Daşkənd', '90 AZN / gecə' FROM dual UNION ALL
  SELECT 895, 'Daşkənd', 'Özbəkistan', 'Səbət Market', 'market', NULL, 'Bazar küçəsi 25, Daşkənd', 'Hər gün 08:00–22:00' FROM dual UNION ALL
  SELECT 896, 'Səmərqənd', 'Özbəkistan', 'Registan', 'landmark', 'madrasa', 'Səmərqənd, Özbəkistan', NULL FROM dual UNION ALL
  SELECT 897, 'Səmərqənd', 'Özbəkistan', 'Əmir Teymur türbəsi', 'landmark', 'mausoleum', 'Səmərqənd, Özbəkistan', NULL FROM dual UNION ALL
  SELECT 898, 'Səmərqənd', 'Özbəkistan', 'Oazis Otel', 'hotel', NULL, 'Mərkəzi küçə 14, Səmərqənd', '120 AZN / gecə' FROM dual UNION ALL
  SELECT 899, 'Səmərqənd', 'Özbəkistan', 'Kompas Otel', 'hotel', NULL, 'Vağzal küçəsi 33, Səmərqənd', '95 AZN / gecə' FROM dual UNION ALL
  SELECT 900, 'Səmərqənd', 'Özbəkistan', 'Gündəlik Market', 'market', NULL, 'Bazar küçəsi 36, Səmərqənd', 'Hər gün 08:00–22:00' FROM dual UNION ALL
  SELECT 901, 'Buxara', 'Özbəkistan', 'Mir-Ərəb mədrəsəsi', 'landmark', 'madrasa', 'Buxara, Özbəkistan', NULL FROM dual UNION ALL
  SELECT 902, 'Buxara', 'Özbəkistan', 'Səhra Ulduzu Otel', 'hotel', NULL, 'Mərkəzi küçə 38, Buxara', '125 AZN / gecə' FROM dual UNION ALL
  SELECT 903, 'Buxara', 'Özbəkistan', 'Kompas Otel', 'hotel', NULL, 'Vağzal küçəsi 1, Buxara', '80 AZN / gecə' FROM dual UNION ALL
  SELECT 904, 'Buxara', 'Özbəkistan', 'Gündəlik Market', 'market', NULL, 'Bazar küçəsi 68, Buxara', 'Hər gün 08:00–22:00' FROM dual UNION ALL
  SELECT 905, 'Xivə', 'Özbəkistan', 'İçan-Qala', 'landmark', 'fortress', 'Xivə, Özbəkistan', NULL FROM dual UNION ALL
  SELECT 906, 'Xivə', 'Özbəkistan', 'Karvan Otel', 'hotel', NULL, 'Mərkəzi küçə 23, Xivə', '140 AZN / gecə' FROM dual UNION ALL
  SELECT 907, 'Xivə', 'Özbəkistan', 'Məhəllə Marketi', 'market', NULL, 'Bazar küçəsi 74, Xivə', 'Hər gün 08:00–22:00' FROM dual UNION ALL
  SELECT 908, 'Aşqabad', 'Türkmənistan', 'Neytrallıq abidəsi', 'landmark', 'monument', 'Aşqabad, Türkmənistan', NULL FROM dual UNION ALL
  SELECT 909, 'Aşqabad', 'Türkmənistan', 'Səhra Ulduzu Otel', 'hotel', NULL, 'Mərkəzi küçə 2, Aşqabad', '130 AZN / gecə' FROM dual UNION ALL
  SELECT 910, 'Aşqabad', 'Türkmənistan', 'Ulduz Otel', 'hotel', NULL, 'Vağzal küçəsi 1, Aşqabad', '115 AZN / gecə' FROM dual UNION ALL
  SELECT 911, 'Aşqabad', 'Türkmənistan', 'Səbət Market', 'market', NULL, 'Bazar küçəsi 17, Aşqabad', 'Hər gün 08:00–22:00' FROM dual UNION ALL
  SELECT 912, 'Bişkek', 'Qırğızıstan', 'Manas abidəsi', 'landmark', 'statue', 'Bişkek, Qırğızıstan', NULL FROM dual UNION ALL
  SELECT 913, 'Bişkek', 'Qırğızıstan', 'Zirvə Otel', 'hotel', NULL, 'Mərkəzi küçə 50, Bişkek', '110 AZN / gecə' FROM dual UNION ALL
  SELECT 914, 'Bişkek', 'Qırğızıstan', 'Ulduz Otel', 'hotel', NULL, 'Vağzal küçəsi 25, Bişkek', '70 AZN / gecə' FROM dual UNION ALL
  SELECT 915, 'Bişkek', 'Qırğızıstan', 'Gündəlik Market', 'market', NULL, 'Bazar küçəsi 17, Bişkek', 'Hər gün 08:00–22:00' FROM dual UNION ALL
  SELECT 916, 'Oş', 'Qırğızıstan', 'Süleyman-Too məscidi', 'landmark', 'mosque', 'Oş, Qırğızıstan', NULL FROM dual UNION ALL
  SELECT 917, 'Oş', 'Qırğızıstan', 'Bulud Otel', 'hotel', NULL, 'Mərkəzi küçə 56, Oş', '100 AZN / gecə' FROM dual UNION ALL
  SELECT 918, 'Oş', 'Qırğızıstan', 'Çinar Restoranı', 'restaurant', NULL, 'Bazar küçəsi 45, Oş', '25 AZN / nəfər' FROM dual UNION ALL
  SELECT 919, 'Oş', 'Qırğızıstan', 'Gündəlik Market', 'market', NULL, 'Bazar küçəsi 13, Oş', 'Hər gün 08:00–22:00' FROM dual UNION ALL
  SELECT 920, 'Düşənbə', 'Tacikistan', 'İsmayıl Samani tağı', 'landmark', 'arch', 'Düşənbə, Tacikistan', NULL FROM dual UNION ALL
  SELECT 921, 'Düşənbə', 'Tacikistan', 'Dağ Mənzərəsi Otel', 'hotel', NULL, 'Mərkəzi küçə 42, Düşənbə', '115 AZN / gecə' FROM dual UNION ALL
  SELECT 922, 'Düşənbə', 'Tacikistan', 'Məhəllə Marketi', 'market', NULL, 'Bazar küçəsi 27, Düşənbə', 'Hər gün 08:00–22:00' FROM dual UNION ALL
  SELECT 923, 'Kabil', 'Əfqanıstan', 'Əbdürrəhman xan türbəsi', 'landmark', 'mausoleum', 'Kabil, Əfqanıstan', NULL FROM dual UNION ALL
  SELECT 924, 'Kabil', 'Əfqanıstan', 'Dağ Mənzərəsi Otel', 'hotel', NULL, 'Mərkəzi küçə 34, Kabil', '105 AZN / gecə' FROM dual UNION ALL
  SELECT 925, 'Kabil', 'Əfqanıstan', 'Ulduz Otel', 'hotel', NULL, 'Vağzal küçəsi 1, Kabil', '60 AZN / gecə' FROM dual UNION ALL
  SELECT 926, 'Kabil', 'Əfqanıstan', 'Məhəllə Marketi', 'market', NULL, 'Bazar küçəsi 11, Kabil', 'Hər gün 08:00–22:00' FROM dual UNION ALL
  SELECT 927, 'İslamabad', 'Pakistan', 'Faysal məscidi', 'landmark', 'mosque', 'İslamabad, Pakistan', NULL FROM dual UNION ALL
  SELECT 928, 'İslamabad', 'Pakistan', 'Dağ Mənzərəsi Otel', 'hotel', NULL, 'Mərkəzi küçə 6, İslamabad', '105 AZN / gecə' FROM dual UNION ALL
  SELECT 929, 'İslamabad', 'Pakistan', 'Dad Restoranı', 'restaurant', NULL, 'Bazar küçəsi 39, İslamabad', '20 AZN / nəfər' FROM dual UNION ALL
  SELECT 930, 'İslamabad', 'Pakistan', 'Səbət Market', 'market', NULL, 'Bazar küçəsi 15, İslamabad', 'Hər gün 08:00–22:00' FROM dual UNION ALL
  SELECT 931, 'Kəraçi', 'Pakistan', 'Cinnah türbəsi', 'landmark', 'mausoleum', 'Kəraçi, Pakistan', NULL FROM dual UNION ALL
  SELECT 932, 'Kəraçi', 'Pakistan', 'Dalğa Otel', 'hotel', NULL, 'Mərkəzi küçə 30, Kəraçi', '115 AZN / gecə' FROM dual UNION ALL
  SELECT 933, 'Kəraçi', 'Pakistan', 'Kompas Otel', 'hotel', NULL, 'Vağzal küçəsi 1, Kəraçi', '85 AZN / gecə' FROM dual UNION ALL
  SELECT 934, 'Kəraçi', 'Pakistan', 'Gündəlik Market', 'market', NULL, 'Bazar küçəsi 38, Kəraçi', 'Hər gün 08:00–22:00' FROM dual UNION ALL
  SELECT 935, 'Lahor', 'Pakistan', 'Badşahi məscidi', 'landmark', 'mosque', 'Lahor, Pakistan', NULL FROM dual UNION ALL
  SELECT 936, 'Lahor', 'Pakistan', 'Meydan Otel', 'hotel', NULL, 'Mərkəzi küçə 26, Lahor', '105 AZN / gecə' FROM dual UNION ALL
  SELECT 937, 'Lahor', 'Pakistan', 'Kompas Otel', 'hotel', NULL, 'Vağzal küçəsi 17, Lahor', '80 AZN / gecə' FROM dual UNION ALL
  SELECT 938, 'Lahor', 'Pakistan', 'Məhəllə Marketi', 'market', NULL, 'Bazar küçəsi 56, Lahor', 'Hər gün 08:00–22:00' FROM dual UNION ALL
  SELECT 939, 'Dehli', 'Hindistan', 'Hindistan qapısı', 'landmark', 'arch', 'Dehli, Hindistan', NULL FROM dual UNION ALL
  SELECT 940, 'Dehli', 'Hindistan', 'Qırmızı qala', 'landmark', 'fortress', 'Dehli, Hindistan', NULL FROM dual UNION ALL
  SELECT 941, 'Dehli', 'Hindistan', 'Meydan Otel', 'hotel', NULL, 'Mərkəzi küçə 38, Dehli', '125 AZN / gecə' FROM dual UNION ALL
  SELECT 942, 'Dehli', 'Hindistan', 'Forum Otel', 'hotel', NULL, 'Vağzal küçəsi 13, Dehli', '80 AZN / gecə' FROM dual UNION ALL
  SELECT 943, 'Dehli', 'Hindistan', 'Dad Restoranı', 'restaurant', NULL, 'Bazar küçəsi 9, Dehli', '20 AZN / nəfər' FROM dual UNION ALL
  SELECT 944, 'Dehli', 'Hindistan', 'Gündəlik Market', 'market', NULL, 'Bazar küçəsi 23, Dehli', 'Hər gün 08:00–22:00' FROM dual UNION ALL
  SELECT 945, 'Mumbay', 'Hindistan', 'Hindistan darvazası', 'landmark', 'arch', 'Mumbay, Hindistan', NULL FROM dual UNION ALL
  SELECT 946, 'Mumbay', 'Hindistan', 'Dalğa Otel', 'hotel', NULL, 'Mərkəzi küçə 6, Mumbay', '130 AZN / gecə' FROM dual UNION ALL
  SELECT 947, 'Mumbay', 'Hindistan', 'Ulduz Otel', 'hotel', NULL, 'Vağzal küçəsi 25, Mumbay', '100 AZN / gecə' FROM dual UNION ALL
  SELECT 948, 'Mumbay', 'Hindistan', 'Gündəlik Market', 'market', NULL, 'Bazar küçəsi 39, Mumbay', 'Hər gün 08:00–22:00' FROM dual UNION ALL
  SELECT 949, 'Aqra', 'Hindistan', 'Tac Mahal', 'landmark', 'mausoleum', 'Aqra, Hindistan', NULL FROM dual UNION ALL
  SELECT 950, 'Aqra', 'Hindistan', 'Körpü Otel', 'hotel', NULL, 'Mərkəzi küçə 18, Aqra', '140 AZN / gecə' FROM dual UNION ALL
  SELECT 951, 'Aqra', 'Hindistan', 'Kompas Otel', 'hotel', NULL, 'Vağzal küçəsi 31, Aqra', '80 AZN / gecə' FROM dual UNION ALL
  SELECT 952, 'Aqra', 'Hindistan', 'Yaşıl Market', 'market', NULL, 'Bazar küçəsi 59, Aqra', 'Hər gün 08:00–22:00' FROM dual UNION ALL
  SELECT 953, 'Banqalor', 'Hindistan', 'Banqalor sarayı', 'landmark', 'castle', 'Banqalor, Hindistan', NULL FROM dual UNION ALL
  SELECT 954, 'Banqalor', 'Hindistan', 'Səyahət Otel', 'hotel', NULL, 'Mərkəzi küçə 34, Banqalor', '165 AZN / gecə' FROM dual UNION ALL
  SELECT 955, 'Banqalor', 'Hindistan', 'Ulduz Otel', 'hotel', NULL, 'Vağzal küçəsi 25, Banqalor', '100 AZN / gecə' FROM dual UNION ALL
  SELECT 956, 'Banqalor', 'Hindistan', 'Səbət Market', 'market', NULL, 'Bazar küçəsi 45, Banqalor', 'Hər gün 08:00–22:00' FROM dual UNION ALL
  SELECT 957, 'Kəlküttə', 'Hindistan', 'Viktoriya memorialı', 'landmark', 'dome', 'Kəlküttə, Hindistan', NULL FROM dual UNION ALL
  SELECT 958, 'Kəlküttə', 'Hindistan', 'Panorama Otel', 'hotel', NULL, 'Mərkəzi küçə 10, Kəlküttə', '110 AZN / gecə' FROM dual UNION ALL
  SELECT 959, 'Kəlküttə', 'Hindistan', 'Forum Otel', 'hotel', NULL, 'Vağzal küçəsi 33, Kəlküttə', '95 AZN / gecə' FROM dual UNION ALL
  SELECT 960, 'Kəlküttə', 'Hindistan', 'Qala Restoranı', 'restaurant', NULL, 'Bazar küçəsi 51, Kəlküttə', '20 AZN / nəfər' FROM dual UNION ALL
  SELECT 961, 'Kəlküttə', 'Hindistan', 'Səbət Market', 'market', NULL, 'Bazar küçəsi 37, Kəlküttə', 'Hər gün 08:00–22:00' FROM dual UNION ALL
  SELECT 962, 'Çennay', 'Hindistan', 'Kapalişvara məbədi', 'landmark', 'gopuram', 'Çennay, Hindistan', NULL FROM dual UNION ALL
  SELECT 963, 'Çennay', 'Hindistan', 'Mavi Körfəz Otel', 'hotel', NULL, 'Mərkəzi küçə 34, Çennay', '130 AZN / gecə' FROM dual UNION ALL
  SELECT 964, 'Çennay', 'Hindistan', 'Kompas Otel', 'hotel', NULL, 'Vağzal küçəsi 9, Çennay', '80 AZN / gecə' FROM dual UNION ALL
  SELECT 965, 'Çennay', 'Hindistan', 'Məhəllə Marketi', 'market', NULL, 'Bazar küçəsi 56, Çennay', 'Hər gün 08:00–22:00' FROM dual UNION ALL
  SELECT 966, 'Heydərabad', 'Hindistan', 'Çarminar', 'landmark', 'madrasa', 'Heydərabad, Hindistan', NULL FROM dual UNION ALL
  SELECT 967, 'Heydərabad', 'Hindistan', 'Səyahət Otel', 'hotel', NULL, 'Mərkəzi küçə 46, Heydərabad', '145 AZN / gecə' FROM dual UNION ALL
  SELECT 968, 'Heydərabad', 'Hindistan', 'Ulduz Otel', 'hotel', NULL, 'Vağzal küçəsi 25, Heydərabad', '95 AZN / gecə' FROM dual UNION ALL
  SELECT 969, 'Heydərabad', 'Hindistan', 'Gündəlik Market', 'market', NULL, 'Bazar küçəsi 53, Heydərabad', 'Hər gün 08:00–22:00' FROM dual UNION ALL
  SELECT 970, 'Caypur', 'Hindistan', 'Küləklər sarayı', 'landmark', 'palace', 'Caypur, Hindistan', NULL FROM dual UNION ALL
  SELECT 971, 'Caypur', 'Hindistan', 'Karvan Otel', 'hotel', NULL, 'Mərkəzi küçə 10, Caypur', '155 AZN / gecə' FROM dual UNION ALL
  SELECT 972, 'Caypur', 'Hindistan', 'Kompas Otel', 'hotel', NULL, 'Vağzal küçəsi 1, Caypur', '85 AZN / gecə' FROM dual UNION ALL
  SELECT 973, 'Caypur', 'Hindistan', 'Məhəllə Marketi', 'market', NULL, 'Bazar küçəsi 26, Caypur', 'Hər gün 08:00–22:00' FROM dual UNION ALL
  SELECT 974, 'Varanasi', 'Hindistan', 'Kaşi Vişvanath məbədi', 'landmark', 'gopuram', 'Varanasi, Hindistan', NULL FROM dual UNION ALL
  SELECT 975, 'Varanasi', 'Hindistan', 'Panorama Otel', 'hotel', NULL, 'Mərkəzi küçə 46, Varanasi', '130 AZN / gecə' FROM dual UNION ALL
  SELECT 976, 'Varanasi', 'Hindistan', 'Ulduz Otel', 'hotel', NULL, 'Vağzal küçəsi 25, Varanasi', '85 AZN / gecə' FROM dual UNION ALL
  SELECT 977, 'Varanasi', 'Hindistan', 'Gündəlik Market', 'market', NULL, 'Bazar küçəsi 59, Varanasi', 'Hər gün 08:00–22:00' FROM dual UNION ALL
  SELECT 978, 'Puna', 'Hindistan', 'Şanivar Vada', 'landmark', 'fortress', 'Puna, Hindistan', NULL FROM dual UNION ALL
  SELECT 979, 'Puna', 'Hindistan', 'Meydan Otel', 'hotel', NULL, 'Mərkəzi küçə 44, Puna', '115 AZN / gecə' FROM dual UNION ALL
  SELECT 980, 'Puna', 'Hindistan', 'Ulduz Otel', 'hotel', NULL, 'Vağzal küçəsi 33, Puna', '80 AZN / gecə' FROM dual UNION ALL
  SELECT 981, 'Puna', 'Hindistan', 'Məhəllə Marketi', 'market', NULL, 'Bazar küçəsi 49, Puna', 'Hər gün 08:00–22:00' FROM dual UNION ALL
  SELECT 982, 'Katmandu', 'Nepal', 'Boudhanath', 'landmark', 'stupa', 'Katmandu, Nepal', NULL FROM dual UNION ALL
  SELECT 983, 'Katmandu', 'Nepal', 'Dağ Mənzərəsi Otel', 'hotel', NULL, 'Mərkəzi küçə 18, Katmandu', '115 AZN / gecə' FROM dual UNION ALL
  SELECT 984, 'Katmandu', 'Nepal', 'Kompas Otel', 'hotel', NULL, 'Vağzal küçəsi 25, Katmandu', '70 AZN / gecə' FROM dual UNION ALL
  SELECT 985, 'Katmandu', 'Nepal', 'Məhəllə Marketi', 'market', NULL, 'Bazar küçəsi 42, Katmandu', 'Hər gün 08:00–22:00' FROM dual UNION ALL
  SELECT 986, 'Dəkkə', 'Banqladeş', 'Lalbaq qalası', 'landmark', 'fortress', 'Dəkkə, Banqladeş', NULL FROM dual UNION ALL
  SELECT 987, 'Dəkkə', 'Banqladeş', 'Panorama Otel', 'hotel', NULL, 'Mərkəzi küçə 58, Dəkkə', '105 AZN / gecə' FROM dual UNION ALL
  SELECT 988, 'Dəkkə', 'Banqladeş', 'Tranzit Otel', 'hotel', NULL, 'Vağzal küçəsi 33, Dəkkə', '85 AZN / gecə' FROM dual UNION ALL
  SELECT 989, 'Dəkkə', 'Banqladeş', 'Qala Restoranı', 'restaurant', NULL, 'Bazar küçəsi 41, Dəkkə', '20 AZN / nəfər' FROM dual UNION ALL
  SELECT 990, 'Dəkkə', 'Banqladeş', 'Yaşıl Market', 'market', NULL, 'Bazar küçəsi 12, Dəkkə', 'Hər gün 08:00–22:00' FROM dual UNION ALL
  SELECT 991, 'Kolombo', 'Şri-Lanka', 'Lotus qülləsi', 'landmark', 'tv_tower', 'Kolombo, Şri-Lanka', NULL FROM dual UNION ALL
  SELECT 992, 'Kolombo', 'Şri-Lanka', 'Dalğa Otel', 'hotel', NULL, 'Mərkəzi küçə 18, Kolombo', '160 AZN / gecə' FROM dual UNION ALL
  SELECT 993, 'Kolombo', 'Şri-Lanka', 'Dad Restoranı', 'restaurant', NULL, 'Bazar küçəsi 9, Kolombo', '20 AZN / nəfər' FROM dual UNION ALL
  SELECT 994, 'Kolombo', 'Şri-Lanka', 'Gündəlik Market', 'market', NULL, 'Bazar küçəsi 31, Kolombo', 'Hər gün 08:00–22:00' FROM dual UNION ALL
  SELECT 995, 'Male', 'Maldiv adaları', 'Böyük Cümə məscidi', 'landmark', 'mosque', 'Male, Maldiv adaları', NULL FROM dual UNION ALL
  SELECT 996, 'Male', 'Maldiv adaları', 'Mavi Körfəz Otel', 'hotel', NULL, 'Mərkəzi küçə 59, Male', '285 AZN / gecə' FROM dual UNION ALL
  SELECT 997, 'Male', 'Maldiv adaları', 'Ləzzət Bistro', 'restaurant', NULL, 'Bazar küçəsi 47, Male', '60 AZN / nəfər' FROM dual UNION ALL
  SELECT 998, 'Male', 'Maldiv adaları', 'Gündəlik Market', 'market', NULL, 'Bazar küçəsi 5, Male', 'Hər gün 08:00–22:00' FROM dual UNION ALL
  SELECT 999, 'Pekin', 'Çin', 'Qadağan olunmuş şəhər', 'landmark', 'asian_temple', 'Pekin, Çin', NULL FROM dual UNION ALL
  SELECT 1000, 'Pekin', 'Çin', 'Səma məbədi', 'landmark', 'pagoda', 'Pekin, Çin', NULL FROM dual
) n
JOIN cities d ON d.city = n.city AND d.country = n.country
WHERE NOT EXISTS (SELECT 1 FROM places p WHERE p.city_id = d.id AND LOWER(p.name) = LOWER(n.name))
ORDER BY n.seq;

INSERT INTO places (city_id, name, place_type, variant, address, price_info)
SELECT d.id, n.name, n.place_type, n.variant, n.address, n.price_info
FROM (
  SELECT 1001 AS seq, 'Pekin' AS city, 'Çin' AS country, 'Bağ Otel' AS name, 'hotel' AS place_type, NULL AS variant, 'Mərkəzi küçə 34, Pekin' AS address, '230 AZN / gecə' AS price_info FROM dual UNION ALL
  SELECT 1002, 'Pekin', 'Çin', 'Tranzit Otel', 'hotel', NULL, 'Vağzal küçəsi 9, Pekin', '140 AZN / gecə' FROM dual UNION ALL
  SELECT 1003, 'Pekin', 'Çin', 'Dad Restoranı', 'restaurant', NULL, 'Bazar küçəsi 9, Pekin', '30 AZN / nəfər' FROM dual UNION ALL
  SELECT 1004, 'Pekin', 'Çin', 'Gündəlik Market', 'market', NULL, 'Bazar küçəsi 45, Pekin', 'Hər gün 08:00–22:00' FROM dual UNION ALL
  SELECT 1005, 'Şanxay', 'Çin', 'Şərq İncisi qülləsi', 'landmark', 'tv_tower', 'Şanxay, Çin', NULL FROM dual UNION ALL
  SELECT 1006, 'Şanxay', 'Çin', 'Şanxay qülləsi', 'landmark', 'skyscraper', 'Şanxay, Çin', NULL FROM dual UNION ALL
  SELECT 1007, 'Şanxay', 'Çin', 'Çayqırağı Otel', 'hotel', NULL, 'Mərkəzi küçə 50, Şanxay', '195 AZN / gecə' FROM dual UNION ALL
  SELECT 1008, 'Şanxay', 'Çin', 'Kompas Otel', 'hotel', NULL, 'Vağzal küçəsi 33, Şanxay', '145 AZN / gecə' FROM dual UNION ALL
  SELECT 1009, 'Şanxay', 'Çin', 'Gündəlik Market', 'market', NULL, 'Bazar küçəsi 50, Şanxay', 'Hər gün 08:00–22:00' FROM dual UNION ALL
  SELECT 1010, 'Quançjou', 'Çin', 'Kanton qülləsi', 'landmark', 'tv_tower', 'Quançjou, Çin', NULL FROM dual UNION ALL
  SELECT 1011, 'Quançjou', 'Çin', 'Çayqırağı Otel', 'hotel', NULL, 'Mərkəzi küçə 50, Quançjou', '225 AZN / gecə' FROM dual UNION ALL
  SELECT 1012, 'Quançjou', 'Çin', 'Ulduz Otel', 'hotel', NULL, 'Vağzal küçəsi 1, Quançjou', '110 AZN / gecə' FROM dual UNION ALL
  SELECT 1013, 'Quançjou', 'Çin', 'Gündəlik Market', 'market', NULL, 'Bazar küçəsi 43, Quançjou', 'Hər gün 08:00–22:00' FROM dual UNION ALL
  SELECT 1014, 'Şençjen', 'Çin', 'Pinqan mərkəzi', 'landmark', 'skyscraper', 'Şençjen, Çin', NULL FROM dual UNION ALL
  SELECT 1015, 'Şençjen', 'Çin', 'Sahil Otel', 'hotel', NULL, 'Mərkəzi küçə 14, Şençjen', '235 AZN / gecə' FROM dual UNION ALL
  SELECT 1016, 'Şençjen', 'Çin', 'Kompas Otel', 'hotel', NULL, 'Vağzal küçəsi 17, Şençjen', '125 AZN / gecə' FROM dual UNION ALL
  SELECT 1017, 'Şençjen', 'Çin', 'Məhəllə Marketi', 'market', NULL, 'Bazar küçəsi 34, Şençjen', 'Hər gün 08:00–22:00' FROM dual UNION ALL
  SELECT 1018, 'Sian', 'Çin', 'Vəhşi Qaz paqodası', 'landmark', 'pagoda', 'Sian, Çin', NULL FROM dual UNION ALL
  SELECT 1019, 'Sian', 'Çin', 'Meydan Otel', 'hotel', NULL, 'Mərkəzi küçə 35, Sian', '220 AZN / gecə' FROM dual UNION ALL
  SELECT 1020, 'Sian', 'Çin', 'Tranzit Otel', 'hotel', NULL, 'Vağzal küçəsi 25, Sian', '145 AZN / gecə' FROM dual UNION ALL
  SELECT 1021, 'Sian', 'Çin', 'Süfrə Restoranı', 'restaurant', NULL, 'Bazar küçəsi 33, Sian', '35 AZN / nəfər' FROM dual UNION ALL
  SELECT 1022, 'Sian', 'Çin', 'Gündəlik Market', 'market', NULL, 'Bazar küçəsi 43, Sian', 'Hər gün 08:00–22:00' FROM dual UNION ALL
  SELECT 1023, 'Çendu', 'Çin', 'Venşu monastırı', 'landmark', 'asian_temple', 'Çendu, Çin', NULL FROM dual UNION ALL
  SELECT 1024, 'Çendu', 'Çin', 'Bağ Otel', 'hotel', NULL, 'Mərkəzi küçə 18, Çendu', '220 AZN / gecə' FROM dual UNION ALL
  SELECT 1025, 'Çendu', 'Çin', 'Kompas Otel', 'hotel', NULL, 'Vağzal küçəsi 25, Çendu', '135 AZN / gecə' FROM dual UNION ALL
  SELECT 1026, 'Çendu', 'Çin', 'Məhəllə Marketi', 'market', NULL, 'Bazar küçəsi 66, Çendu', 'Hər gün 08:00–22:00' FROM dual UNION ALL
  SELECT 1027, 'Uhan', 'Çin', 'Sarı Durna qülləsi', 'landmark', 'pagoda', 'Uhan, Çin', NULL FROM dual UNION ALL
  SELECT 1028, 'Uhan', 'Çin', 'Çayqırağı Otel', 'hotel', NULL, 'Mərkəzi küçə 55, Uhan', '180 AZN / gecə' FROM dual UNION ALL
  SELECT 1029, 'Uhan', 'Çin', 'Tranzit Otel', 'hotel', NULL, 'Vağzal küçəsi 9, Uhan', '125 AZN / gecə' FROM dual UNION ALL
  SELECT 1030, 'Uhan', 'Çin', 'Dad Restoranı', 'restaurant', NULL, 'Bazar küçəsi 49, Uhan', '35 AZN / nəfər' FROM dual UNION ALL
  SELECT 1031, 'Uhan', 'Çin', 'Səbət Market', 'market', NULL, 'Bazar küçəsi 5, Uhan', 'Hər gün 08:00–22:00' FROM dual UNION ALL
  SELECT 1032, 'Hançjou', 'Çin', 'Leyfen paqodası', 'landmark', 'pagoda', 'Hançjou, Çin', NULL FROM dual UNION ALL
  SELECT 1033, 'Hançjou', 'Çin', 'Panorama Otel', 'hotel', NULL, 'Mərkəzi küçə 46, Hançjou', '235 AZN / gecə' FROM dual UNION ALL
  SELECT 1034, 'Hançjou', 'Çin', 'Forum Otel', 'hotel', NULL, 'Vağzal küçəsi 25, Hançjou', '155 AZN / gecə' FROM dual UNION ALL
  SELECT 1035, 'Hançjou', 'Çin', 'Qala Restoranı', 'restaurant', NULL, 'Bazar küçəsi 51, Hançjou', '30 AZN / nəfər' FROM dual UNION ALL
  SELECT 1036, 'Hançjou', 'Çin', 'Gündəlik Market', 'market', NULL, 'Bazar küçəsi 45, Hançjou', 'Hər gün 08:00–22:00' FROM dual UNION ALL
  SELECT 1037, 'Çuntsin', 'Çin', 'Daş qala paqodası', 'landmark', 'pagoda', 'Çuntsin, Çin', NULL FROM dual UNION ALL
  SELECT 1038, 'Çuntsin', 'Çin', 'Körpü Otel', 'hotel', NULL, 'Mərkəzi küçə 54, Çuntsin', '175 AZN / gecə' FROM dual UNION ALL
  SELECT 1039, 'Çuntsin', 'Çin', 'Ulduz Otel', 'hotel', NULL, 'Vağzal küçəsi 25, Çuntsin', '125 AZN / gecə' FROM dual UNION ALL
  SELECT 1040, 'Çuntsin', 'Çin', 'Səbət Market', 'market', NULL, 'Bazar küçəsi 53, Çuntsin', 'Hər gün 08:00–22:00' FROM dual UNION ALL
  SELECT 1041, 'Nankin', 'Çin', 'Sun Yatsen türbəsi', 'landmark', 'asian_temple', 'Nankin, Çin', NULL FROM dual UNION ALL
  SELECT 1042, 'Nankin', 'Çin', 'Körpü Otel', 'hotel', NULL, 'Mərkəzi küçə 30, Nankin', '225 AZN / gecə' FROM dual UNION ALL
  SELECT 1043, 'Nankin', 'Çin', 'Ulduz Otel', 'hotel', NULL, 'Vağzal küçəsi 17, Nankin', '125 AZN / gecə' FROM dual UNION ALL
  SELECT 1044, 'Nankin', 'Çin', 'Gündəlik Market', 'market', NULL, 'Bazar küçəsi 43, Nankin', 'Hər gün 08:00–22:00' FROM dual UNION ALL
  SELECT 1045, 'Harbin', 'Çin', 'Müqəddəs Sofiya kilsəsi', 'landmark', 'orthodox', 'Harbin, Çin', NULL FROM dual UNION ALL
  SELECT 1046, 'Harbin', 'Çin', 'Çayqırağı Otel', 'hotel', NULL, 'Mərkəzi küçə 38, Harbin', '230 AZN / gecə' FROM dual UNION ALL
  SELECT 1047, 'Harbin', 'Çin', 'Kompas Otel', 'hotel', NULL, 'Vağzal küçəsi 1, Harbin', '110 AZN / gecə' FROM dual UNION ALL
  SELECT 1048, 'Harbin', 'Çin', 'Gündəlik Market', 'market', NULL, 'Bazar küçəsi 6, Harbin', 'Hər gün 08:00–22:00' FROM dual UNION ALL
  SELECT 1049, 'Urumçi', 'Çin', 'Qırmızı təpə paqodası', 'landmark', 'pagoda', 'Urumçi, Çin', NULL FROM dual UNION ALL
  SELECT 1050, 'Urumçi', 'Çin', 'Zirvə Otel', 'hotel', NULL, 'Mərkəzi küçə 56, Urumçi', '180 AZN / gecə' FROM dual UNION ALL
  SELECT 1051, 'Urumçi', 'Çin', 'Ulduz Otel', 'hotel', NULL, 'Vağzal küçəsi 17, Urumçi', '150 AZN / gecə' FROM dual UNION ALL
  SELECT 1052, 'Urumçi', 'Çin', 'Səbət Market', 'market', NULL, 'Bazar küçəsi 61, Urumçi', 'Hər gün 08:00–22:00' FROM dual UNION ALL
  SELECT 1053, 'Lhasa', 'Çin', 'Potala sarayı', 'landmark', 'fortress', 'Lhasa, Çin', NULL FROM dual UNION ALL
  SELECT 1054, 'Lhasa', 'Çin', 'Bulud Otel', 'hotel', NULL, 'Mərkəzi küçə 54, Lhasa', '175 AZN / gecə' FROM dual UNION ALL
  SELECT 1055, 'Lhasa', 'Çin', 'Süfrə Restoranı', 'restaurant', NULL, 'Bazar küçəsi 51, Lhasa', '30 AZN / nəfər' FROM dual UNION ALL
  SELECT 1056, 'Lhasa', 'Çin', 'Gündəlik Market', 'market', NULL, 'Bazar küçəsi 31, Lhasa', 'Hər gün 08:00–22:00' FROM dual UNION ALL
  SELECT 1057, 'Honkonq', 'Çin', 'Çin Bankı qülləsi', 'landmark', 'skyscraper', 'Honkonq, Çin', NULL FROM dual UNION ALL
  SELECT 1058, 'Honkonq', 'Çin', 'Sahil Otel', 'hotel', NULL, 'Mərkəzi küçə 2, Honkonq', '290 AZN / gecə' FROM dual UNION ALL
  SELECT 1059, 'Honkonq', 'Çin', 'Ulduz Otel', 'hotel', NULL, 'Vağzal küçəsi 1, Honkonq', '235 AZN / gecə' FROM dual UNION ALL
  SELECT 1060, 'Honkonq', 'Çin', 'Gündəlik Market', 'market', NULL, 'Bazar küçəsi 55, Honkonq', 'Hər gün 08:00–22:00' FROM dual UNION ALL
  SELECT 1061, 'Makao', 'Çin', 'Makao qülləsi', 'landmark', 'tv_tower', 'Makao, Çin', NULL FROM dual UNION ALL
  SELECT 1062, 'Makao', 'Çin', 'Mavi Körfəz Otel', 'hotel', NULL, 'Mərkəzi küçə 30, Makao', '280 AZN / gecə' FROM dual UNION ALL
  SELECT 1063, 'Makao', 'Çin', 'Ləzzət Bistro', 'restaurant', NULL, 'Bazar küçəsi 17, Makao', '45 AZN / nəfər' FROM dual UNION ALL
  SELECT 1064, 'Makao', 'Çin', 'Gündəlik Market', 'market', NULL, 'Bazar küçəsi 38, Makao', 'Hər gün 08:00–22:00' FROM dual UNION ALL
  SELECT 1065, 'Ulan-Bator', 'Monqolustan', 'Qandan monastırı', 'landmark', 'asian_temple', 'Ulan-Bator, Monqolustan', NULL FROM dual UNION ALL
  SELECT 1066, 'Ulan-Bator', 'Monqolustan', 'Dağ Mənzərəsi Otel', 'hotel', NULL, 'Mərkəzi küçə 26, Ulan-Bator', '115 AZN / gecə' FROM dual UNION ALL
  SELECT 1067, 'Ulan-Bator', 'Monqolustan', 'Ulduz Otel', 'hotel', NULL, 'Vağzal küçəsi 1, Ulan-Bator', '75 AZN / gecə' FROM dual UNION ALL
  SELECT 1068, 'Ulan-Bator', 'Monqolustan', 'Səbət Market', 'market', NULL, 'Bazar küçəsi 9, Ulan-Bator', 'Hər gün 08:00–22:00' FROM dual UNION ALL
  SELECT 1069, 'Seul', 'Cənubi Koreya', 'Kyonbokkun sarayı', 'landmark', 'asian_temple', 'Seul, Cənubi Koreya', NULL FROM dual UNION ALL
  SELECT 1070, 'Seul', 'Cənubi Koreya', 'Namsan qülləsi', 'landmark', 'tv_tower', 'Seul, Cənubi Koreya', NULL FROM dual UNION ALL
  SELECT 1071, 'Seul', 'Cənubi Koreya', 'Çayqırağı Otel', 'hotel', NULL, 'Mərkəzi küçə 26, Seul', '265 AZN / gecə' FROM dual UNION ALL
  SELECT 1072, 'Seul', 'Cənubi Koreya', 'Ulduz Otel', 'hotel', NULL, 'Vağzal küçəsi 33, Seul', '205 AZN / gecə' FROM dual UNION ALL
  SELECT 1073, 'Seul', 'Cənubi Koreya', 'Məhəllə Marketi', 'market', NULL, 'Bazar küçəsi 73, Seul', 'Hər gün 08:00–22:00' FROM dual UNION ALL
  SELECT 1074, 'Pusan', 'Cənubi Koreya', 'Kvanqan körpüsü', 'landmark', 'bridge', 'Pusan, Cənubi Koreya', NULL FROM dual UNION ALL
  SELECT 1075, 'Pusan', 'Cənubi Koreya', 'Dalğa Otel', 'hotel', NULL, 'Mərkəzi küçə 34, Pusan', '215 AZN / gecə' FROM dual UNION ALL
  SELECT 1076, 'Pusan', 'Cənubi Koreya', 'Kompas Otel', 'hotel', NULL, 'Vağzal küçəsi 17, Pusan', '175 AZN / gecə' FROM dual UNION ALL
  SELECT 1077, 'Pusan', 'Cənubi Koreya', 'Ləzzət Bistro', 'restaurant', NULL, 'Bazar küçəsi 27, Pusan', '40 AZN / nəfər' FROM dual UNION ALL
  SELECT 1078, 'Pusan', 'Cənubi Koreya', 'Məhəllə Marketi', 'market', NULL, 'Bazar küçəsi 7, Pusan', 'Hər gün 08:00–22:00' FROM dual UNION ALL
  SELECT 1079, 'İnçxon', 'Cənubi Koreya', 'İnçxon körpüsü', 'landmark', 'bridge', 'İnçxon, Cənubi Koreya', NULL FROM dual UNION ALL
  SELECT 1080, 'İnçxon', 'Cənubi Koreya', 'Dalğa Otel', 'hotel', NULL, 'Mərkəzi küçə 30, İnçxon', '275 AZN / gecə' FROM dual UNION ALL
  SELECT 1081, 'İnçxon', 'Cənubi Koreya', 'Kompas Otel', 'hotel', NULL, 'Vağzal küçəsi 25, İnçxon', '165 AZN / gecə' FROM dual UNION ALL
  SELECT 1082, 'İnçxon', 'Cənubi Koreya', 'Gündəlik Market', 'market', NULL, 'Bazar küçəsi 54, İnçxon', 'Hər gün 08:00–22:00' FROM dual UNION ALL
  SELECT 1083, 'Tokio', 'Yaponiya', 'Tokio qülləsi', 'landmark', 'eiffel', 'Tokio, Yaponiya', NULL FROM dual UNION ALL
  SELECT 1084, 'Tokio', 'Yaponiya', 'Senso-ci məbədi', 'landmark', 'pagoda', 'Tokio, Yaponiya', NULL FROM dual UNION ALL
  SELECT 1085, 'Tokio', 'Yaponiya', 'Məhəllə Marketi', 'market', NULL, 'Bazar küçəsi 16, Tokio', 'Hər gün 08:00–22:00' FROM dual UNION ALL
  SELECT 1086, 'Osaka', 'Yaponiya', 'Osaka qalası', 'landmark', 'pagoda', 'Osaka, Yaponiya', NULL FROM dual UNION ALL
  SELECT 1087, 'Osaka', 'Yaponiya', 'Dalğa Otel', 'hotel', NULL, 'Mərkəzi küçə 2, Osaka', '325 AZN / gecə' FROM dual UNION ALL
  SELECT 1088, 'Osaka', 'Yaponiya', 'Tranzit Otel', 'hotel', NULL, 'Vağzal küçəsi 25, Osaka', '240 AZN / gecə' FROM dual UNION ALL
  SELECT 1089, 'Osaka', 'Yaponiya', 'Çinar Restoranı', 'restaurant', NULL, 'Bazar küçəsi 45, Osaka', '65 AZN / nəfər' FROM dual UNION ALL
  SELECT 1090, 'Osaka', 'Yaponiya', 'Məhəllə Marketi', 'market', NULL, 'Bazar küçəsi 42, Osaka', 'Hər gün 08:00–22:00' FROM dual UNION ALL
  SELECT 1091, 'Kioto', 'Yaponiya', 'Kinkaku-ci', 'landmark', 'pagoda', 'Kioto, Yaponiya', NULL FROM dual UNION ALL
  SELECT 1092, 'Kioto', 'Yaponiya', 'Nico qalası', 'landmark', 'asian_temple', 'Kioto, Yaponiya', NULL FROM dual UNION ALL
  SELECT 1093, 'Kioto', 'Yaponiya', 'Zirvə Otel', 'hotel', NULL, 'Mərkəzi küçə 26, Kioto', '280 AZN / gecə' FROM dual UNION ALL
  SELECT 1094, 'Kioto', 'Yaponiya', 'Kompas Otel', 'hotel', NULL, 'Vağzal küçəsi 25, Kioto', '195 AZN / gecə' FROM dual UNION ALL
  SELECT 1095, 'Kioto', 'Yaponiya', 'Gündəlik Market', 'market', NULL, 'Bazar küçəsi 10, Kioto', 'Hər gün 08:00–22:00' FROM dual UNION ALL
  SELECT 1096, 'Naqoya', 'Yaponiya', 'Naqoya qalası', 'landmark', 'pagoda', 'Naqoya, Yaponiya', NULL FROM dual UNION ALL
  SELECT 1097, 'Naqoya', 'Yaponiya', 'Dalğa Otel', 'hotel', NULL, 'Mərkəzi küçə 42, Naqoya', '275 AZN / gecə' FROM dual UNION ALL
  SELECT 1098, 'Naqoya', 'Yaponiya', 'Ulduz Otel', 'hotel', NULL, 'Vağzal küçəsi 5, Naqoya', '220 AZN / gecə' FROM dual UNION ALL
  SELECT 1099, 'Naqoya', 'Yaponiya', 'Səbət Market', 'market', NULL, 'Bazar küçəsi 21, Naqoya', 'Hər gün 08:00–22:00' FROM dual UNION ALL
  SELECT 1100, 'Sapporo', 'Yaponiya', 'Sapporo saat qülləsi', 'landmark', 'clock_tower', 'Sapporo, Yaponiya', NULL FROM dual UNION ALL
  SELECT 1101, 'Sapporo', 'Yaponiya', 'Zirvə Otel', 'hotel', NULL, 'Mərkəzi küçə 14, Sapporo', '345 AZN / gecə' FROM dual UNION ALL
  SELECT 1102, 'Sapporo', 'Yaponiya', 'Ulduz Otel', 'hotel', NULL, 'Vağzal küçəsi 5, Sapporo', '220 AZN / gecə' FROM dual UNION ALL
  SELECT 1103, 'Sapporo', 'Yaponiya', 'Bərəkət Market', 'market', NULL, 'Bazar küçəsi 38, Sapporo', 'Hər gün 08:00–22:00' FROM dual UNION ALL
  SELECT 1104, 'Fukuoka', 'Yaponiya', 'Fukuoka qülləsi', 'landmark', 'tv_tower', 'Fukuoka, Yaponiya', NULL FROM dual UNION ALL
  SELECT 1105, 'Fukuoka', 'Yaponiya', 'Dalğa Otel', 'hotel', NULL, 'Mərkəzi küçə 54, Fukuoka', '310 AZN / gecə' FROM dual UNION ALL
  SELECT 1106, 'Fukuoka', 'Yaponiya', 'Kompas Otel', 'hotel', NULL, 'Vağzal küçəsi 9, Fukuoka', '180 AZN / gecə' FROM dual UNION ALL
  SELECT 1107, 'Fukuoka', 'Yaponiya', 'Səbət Market', 'market', NULL, 'Bazar küçəsi 18, Fukuoka', 'Hər gün 08:00–22:00' FROM dual UNION ALL
  SELECT 1108, 'Xirosima', 'Yaponiya', 'Sülh memorialı', 'landmark', 'dome', 'Xirosima, Yaponiya', NULL FROM dual UNION ALL
  SELECT 1109, 'Xirosima', 'Yaponiya', 'Dalğa Otel', 'hotel', NULL, 'Mərkəzi küçə 6, Xirosima', '265 AZN / gecə' FROM dual UNION ALL
  SELECT 1110, 'Xirosima', 'Yaponiya', 'Forum Otel', 'hotel', NULL, 'Vağzal küçəsi 33, Xirosima', '215 AZN / gecə' FROM dual UNION ALL
  SELECT 1111, 'Xirosima', 'Yaponiya', 'Qala Restoranı', 'restaurant', NULL, 'Bazar küçəsi 11, Xirosima', '45 AZN / nəfər' FROM dual UNION ALL
  SELECT 1112, 'Xirosima', 'Yaponiya', 'Səbət Market', 'market', NULL, 'Bazar küçəsi 11, Xirosima', 'Hər gün 08:00–22:00' FROM dual UNION ALL
  SELECT 1113, 'Yokohama', 'Yaponiya', 'Kosmo Klok', 'landmark', 'wheel', 'Yokohama, Yaponiya', NULL FROM dual UNION ALL
  SELECT 1114, 'Yokohama', 'Yaponiya', 'Mavi Körfəz Otel', 'hotel', NULL, 'Mərkəzi küçə 58, Yokohama', '335 AZN / gecə' FROM dual UNION ALL
  SELECT 1115, 'Yokohama', 'Yaponiya', 'Kompas Otel', 'hotel', NULL, 'Vağzal küçəsi 9, Yokohama', '235 AZN / gecə' FROM dual UNION ALL
  SELECT 1116, 'Yokohama', 'Yaponiya', 'Məhəllə Marketi', 'market', NULL, 'Bazar küçəsi 20, Yokohama', 'Hər gün 08:00–22:00' FROM dual UNION ALL
  SELECT 1117, 'Kobe', 'Yaponiya', 'Kobe port qülləsi', 'landmark', 'tv_tower', 'Kobe, Yaponiya', NULL FROM dual UNION ALL
  SELECT 1118, 'Kobe', 'Yaponiya', 'Dalğa Otel', 'hotel', NULL, 'Mərkəzi küçə 49, Kobe', '355 AZN / gecə' FROM dual UNION ALL
  SELECT 1119, 'Kobe', 'Yaponiya', 'Kompas Otel', 'hotel', NULL, 'Vağzal küçəsi 17, Kobe', '195 AZN / gecə' FROM dual UNION ALL
  SELECT 1120, 'Kobe', 'Yaponiya', 'Gündəlik Market', 'market', NULL, 'Bazar küçəsi 46, Kobe', 'Hər gün 08:00–22:00' FROM dual UNION ALL
  SELECT 1121, 'Sinqapur', 'Sinqapur', 'Marina-Bey-Sends', 'landmark', 'marina_bay', 'Sinqapur, Sinqapur', NULL FROM dual UNION ALL
  SELECT 1122, 'Sinqapur', 'Sinqapur', 'Sinqapur Flayer', 'landmark', 'wheel', 'Sinqapur, Sinqapur', NULL FROM dual UNION ALL
  SELECT 1123, 'Sinqapur', 'Sinqapur', 'Dalğa Otel', 'hotel', NULL, 'Mərkəzi küçə 2, Sinqapur', '350 AZN / gecə' FROM dual UNION ALL
  SELECT 1124, 'Sinqapur', 'Sinqapur', 'Ulduz Otel', 'hotel', NULL, 'Vağzal küçəsi 25, Sinqapur', '335 AZN / gecə' FROM dual UNION ALL
  SELECT 1125, 'Sinqapur', 'Sinqapur', 'Məhəllə Marketi', 'market', NULL, 'Bazar küçəsi 61, Sinqapur', 'Hər gün 08:00–22:00' FROM dual UNION ALL
  SELECT 1126, 'Kuala-Lumpur', 'Malayziya', 'Petronas qüllələri', 'landmark', 'twin_towers', 'Kuala-Lumpur, Malayziya', NULL FROM dual UNION ALL
  SELECT 1127, 'Kuala-Lumpur', 'Malayziya', 'Meydan Otel', 'hotel', NULL, 'Mərkəzi küçə 46, Kuala-Lumpur', '165 AZN / gecə' FROM dual UNION ALL
  SELECT 1128, 'Kuala-Lumpur', 'Malayziya', 'Kompas Otel', 'hotel', NULL, 'Vağzal küçəsi 17, Kuala-Lumpur', '95 AZN / gecə' FROM dual UNION ALL
  SELECT 1129, 'Kuala-Lumpur', 'Malayziya', 'Məhəllə Marketi', 'market', NULL, 'Bazar küçəsi 38, Kuala-Lumpur', 'Hər gün 08:00–22:00' FROM dual UNION ALL
  SELECT 1130, 'Corctaun', 'Malayziya', 'Kek Lok Si', 'landmark', 'pagoda', 'Corctaun, Malayziya', NULL FROM dual UNION ALL
  SELECT 1131, 'Corctaun', 'Malayziya', 'Dalğa Otel', 'hotel', NULL, 'Mərkəzi küçə 18, Corctaun', '175 AZN / gecə' FROM dual UNION ALL
  SELECT 1132, 'Corctaun', 'Malayziya', 'Məhəllə Marketi', 'market', NULL, 'Bazar küçəsi 17, Corctaun', 'Hər gün 08:00–22:00' FROM dual UNION ALL
  SELECT 1133, 'Cakarta', 'İndoneziya', 'Milli Abidə', 'landmark', 'monument', 'Cakarta, İndoneziya', NULL FROM dual UNION ALL
  SELECT 1134, 'Cakarta', 'İndoneziya', 'Dalğa Otel', 'hotel', NULL, 'Mərkəzi küçə 54, Cakarta', '140 AZN / gecə' FROM dual UNION ALL
  SELECT 1135, 'Cakarta', 'İndoneziya', 'Ulduz Otel', 'hotel', NULL, 'Vağzal küçəsi 1, Cakarta', '90 AZN / gecə' FROM dual UNION ALL
  SELECT 1136, 'Cakarta', 'İndoneziya', 'Səbət Market', 'market', NULL, 'Bazar küçəsi 53, Cakarta', 'Hər gün 08:00–22:00' FROM dual UNION ALL
  SELECT 1137, 'Denpasar', 'İndoneziya', 'Bacra Sandhi abidəsi', 'landmark', 'stupa', 'Denpasar, İndoneziya', NULL FROM dual UNION ALL
  SELECT 1138, 'Denpasar', 'İndoneziya', 'Sahil Otel', 'hotel', NULL, 'Mərkəzi küçə 38, Denpasar', '125 AZN / gecə' FROM dual UNION ALL
  SELECT 1139, 'Denpasar', 'İndoneziya', 'Tranzit Otel', 'hotel', NULL, 'Vağzal küçəsi 25, Denpasar', '85 AZN / gecə' FROM dual UNION ALL
  SELECT 1140, 'Denpasar', 'İndoneziya', 'Qala Restoranı', 'restaurant', NULL, 'Bazar küçəsi 31, Denpasar', '25 AZN / nəfər' FROM dual UNION ALL
  SELECT 1141, 'Denpasar', 'İndoneziya', 'Məhəllə Marketi', 'market', NULL, 'Bazar küçəsi 55, Denpasar', 'Hər gün 08:00–22:00' FROM dual UNION ALL
  SELECT 1142, 'Cokyakarta', 'İndoneziya', 'Borobudur', 'landmark', 'stupa', 'Cokyakarta, İndoneziya', NULL FROM dual UNION ALL
  SELECT 1143, 'Cokyakarta', 'İndoneziya', 'Bulud Otel', 'hotel', NULL, 'Mərkəzi küçə 22, Cokyakarta', '100 AZN / gecə' FROM dual UNION ALL
  SELECT 1144, 'Cokyakarta', 'İndoneziya', 'Ləzzət Bistro', 'restaurant', NULL, 'Bazar küçəsi 17, Cokyakarta', '20 AZN / nəfər' FROM dual UNION ALL
  SELECT 1145, 'Cokyakarta', 'İndoneziya', 'Gündəlik Market', 'market', NULL, 'Bazar küçəsi 35, Cokyakarta', 'Hər gün 08:00–22:00' FROM dual UNION ALL
  SELECT 1146, 'Banqkok', 'Tailand', 'Vat Arun', 'landmark', 'stupa', 'Banqkok, Tailand', NULL FROM dual UNION ALL
  SELECT 1147, 'Banqkok', 'Tailand', 'Böyük saray', 'landmark', 'asian_temple', 'Banqkok, Tailand', NULL FROM dual UNION ALL
  SELECT 1148, 'Banqkok', 'Tailand', 'Körpü Otel', 'hotel', NULL, 'Mərkəzi küçə 54, Banqkok', '130 AZN / gecə' FROM dual UNION ALL
  SELECT 1149, 'Banqkok', 'Tailand', 'Tranzit Otel', 'hotel', NULL, 'Vağzal küçəsi 9, Banqkok', '90 AZN / gecə' FROM dual UNION ALL
  SELECT 1150, 'Banqkok', 'Tailand', 'Qala Restoranı', 'restaurant', NULL, 'Bazar küçəsi 31, Banqkok', '25 AZN / nəfər' FROM dual UNION ALL
  SELECT 1151, 'Banqkok', 'Tailand', 'Gündəlik Market', 'market', NULL, 'Bazar küçəsi 33, Banqkok', 'Hər gün 08:00–22:00' FROM dual UNION ALL
  SELECT 1152, 'Pxuket', 'Tailand', 'Böyük Budda', 'landmark', 'statue', 'Pxuket, Tailand', NULL FROM dual UNION ALL
  SELECT 1153, 'Pxuket', 'Tailand', 'Sahil Otel', 'hotel', NULL, 'Mərkəzi küçə 3, Pxuket', '125 AZN / gecə' FROM dual UNION ALL
  SELECT 1154, 'Pxuket', 'Tailand', 'Ulduz Otel', 'hotel', NULL, 'Vağzal küçəsi 9, Pxuket', '85 AZN / gecə' FROM dual UNION ALL
  SELECT 1155, 'Pxuket', 'Tailand', 'Məhəllə Marketi', 'market', NULL, 'Bazar küçəsi 27, Pxuket', 'Hər gün 08:00–22:00' FROM dual UNION ALL
  SELECT 1156, 'Çianqmay', 'Tailand', 'Doy-Suthep', 'landmark', 'stupa', 'Çianqmay, Tailand', NULL FROM dual UNION ALL
  SELECT 1157, 'Çianqmay', 'Tailand', 'Zirvə Otel', 'hotel', NULL, 'Mərkəzi küçə 10, Çianqmay', '155 AZN / gecə' FROM dual UNION ALL
  SELECT 1158, 'Çianqmay', 'Tailand', 'Süfrə Restoranı', 'restaurant', NULL, 'Bazar küçəsi 13, Çianqmay', '25 AZN / nəfər' FROM dual UNION ALL
  SELECT 1159, 'Çianqmay', 'Tailand', 'Gündəlik Market', 'market', NULL, 'Bazar küçəsi 25, Çianqmay', 'Hər gün 08:00–22:00' FROM dual UNION ALL
  SELECT 1160, 'Hanoy', 'Vyetnam', 'Bir Sütun paqodası', 'landmark', 'pagoda', 'Hanoy, Vyetnam', NULL FROM dual UNION ALL
  SELECT 1161, 'Hanoy', 'Vyetnam', 'Panorama Otel', 'hotel', NULL, 'Mərkəzi küçə 26, Hanoy', '125 AZN / gecə' FROM dual UNION ALL
  SELECT 1162, 'Hanoy', 'Vyetnam', 'Forum Otel', 'hotel', NULL, 'Vağzal küçəsi 17, Hanoy', '75 AZN / gecə' FROM dual UNION ALL
  SELECT 1163, 'Hanoy', 'Vyetnam', 'Ləzzət Bistro', 'restaurant', NULL, 'Bazar küçəsi 37, Hanoy', '25 AZN / nəfər' FROM dual UNION ALL
  SELECT 1164, 'Hanoy', 'Vyetnam', 'Təzə Market', 'market', NULL, 'Bazar küçəsi 17, Hanoy', 'Hər gün 08:00–22:00' FROM dual UNION ALL
  SELECT 1165, 'Hoşimin', 'Vyetnam', 'Notr-Dam kafedralı', 'landmark', 'cathedral', 'Hoşimin, Vyetnam', NULL FROM dual UNION ALL
  SELECT 1166, 'Hoşimin', 'Vyetnam', 'Çayqırağı Otel', 'hotel', NULL, 'Mərkəzi küçə 38, Hoşimin', '120 AZN / gecə' FROM dual UNION ALL
  SELECT 1167, 'Hoşimin', 'Vyetnam', 'Ulduz Otel', 'hotel', NULL, 'Vağzal küçəsi 17, Hoşimin', '65 AZN / gecə' FROM dual UNION ALL
  SELECT 1168, 'Hoşimin', 'Vyetnam', 'Səbət Market', 'market', NULL, 'Bazar küçəsi 49, Hoşimin', 'Hər gün 08:00–22:00' FROM dual UNION ALL
  SELECT 1169, 'Dananq', 'Vyetnam', 'Əjdaha körpüsü', 'landmark', 'bridge', 'Dananq, Vyetnam', NULL FROM dual UNION ALL
  SELECT 1170, 'Dananq', 'Vyetnam', 'Dalğa Otel', 'hotel', NULL, 'Mərkəzi küçə 30, Dananq', '120 AZN / gecə' FROM dual UNION ALL
  SELECT 1171, 'Dananq', 'Vyetnam', 'Məhəllə Marketi', 'market', NULL, 'Bazar küçəsi 67, Dananq', 'Hər gün 08:00–22:00' FROM dual UNION ALL
  SELECT 1172, 'Pnompen', 'Kamboca', 'Kral sarayı', 'landmark', 'asian_temple', 'Pnompen, Kamboca', NULL FROM dual UNION ALL
  SELECT 1173, 'Pnompen', 'Kamboca', 'Panorama Otel', 'hotel', NULL, 'Mərkəzi küçə 34, Pnompen', '95 AZN / gecə' FROM dual UNION ALL
  SELECT 1174, 'Pnompen', 'Kamboca', 'Ulduz Otel', 'hotel', NULL, 'Vağzal küçəsi 1, Pnompen', '65 AZN / gecə' FROM dual UNION ALL
  SELECT 1175, 'Pnompen', 'Kamboca', 'Səbət Market', 'market', NULL, 'Bazar küçəsi 71, Pnompen', 'Hər gün 08:00–22:00' FROM dual UNION ALL
  SELECT 1176, 'Siemreap', 'Kamboca', 'Anqkor-Vat', 'landmark', 'gopuram', 'Siemreap, Kamboca', NULL FROM dual UNION ALL
  SELECT 1177, 'Siemreap', 'Kamboca', 'Bağ Otel', 'hotel', NULL, 'Mərkəzi küçə 42, Siemreap', '95 AZN / gecə' FROM dual UNION ALL
  SELECT 1178, 'Siemreap', 'Kamboca', 'Süfrə Restoranı', 'restaurant', NULL, 'Bazar küçəsi 13, Siemreap', '20 AZN / nəfər' FROM dual UNION ALL
  SELECT 1179, 'Siemreap', 'Kamboca', 'Gündəlik Market', 'market', NULL, 'Bazar küçəsi 53, Siemreap', 'Hər gün 08:00–22:00' FROM dual UNION ALL
  SELECT 1180, 'Vyentyan', 'Laos', 'Pha That Luanq', 'landmark', 'stupa', 'Vyentyan, Laos', NULL FROM dual UNION ALL
  SELECT 1181, 'Vyentyan', 'Laos', 'Panorama Otel', 'hotel', NULL, 'Mərkəzi küçə 22, Vyentyan', '105 AZN / gecə' FROM dual UNION ALL
  SELECT 1182, 'Vyentyan', 'Laos', 'Səbət Market', 'market', NULL, 'Bazar küçəsi 18, Vyentyan', 'Hər gün 08:00–22:00' FROM dual UNION ALL
  SELECT 1183, 'Yanqon', 'Myanma', 'Şvedaqon paqodası', 'landmark', 'stupa', 'Yanqon, Myanma', NULL FROM dual UNION ALL
  SELECT 1184, 'Yanqon', 'Myanma', 'Panorama Otel', 'hotel', NULL, 'Mərkəzi küçə 26, Yanqon', '110 AZN / gecə' FROM dual UNION ALL
  SELECT 1185, 'Yanqon', 'Myanma', 'Ulduz Otel', 'hotel', NULL, 'Vağzal küçəsi 9, Yanqon', '80 AZN / gecə' FROM dual UNION ALL
  SELECT 1186, 'Yanqon', 'Myanma', 'Səbət Market', 'market', NULL, 'Bazar küçəsi 51, Yanqon', 'Hər gün 08:00–22:00' FROM dual UNION ALL
  SELECT 1187, 'Manila', 'Filippin', 'Santyaqo qalası', 'landmark', 'fortress', 'Manila, Filippin', NULL FROM dual UNION ALL
  SELECT 1188, 'Manila', 'Filippin', 'Sahil Otel', 'hotel', NULL, 'Mərkəzi küçə 38, Manila', '125 AZN / gecə' FROM dual UNION ALL
  SELECT 1189, 'Manila', 'Filippin', 'Ulduz Otel', 'hotel', NULL, 'Vağzal küçəsi 1, Manila', '75 AZN / gecə' FROM dual UNION ALL
  SELECT 1190, 'Manila', 'Filippin', 'Məhəllə Marketi', 'market', NULL, 'Bazar küçəsi 7, Manila', 'Hər gün 08:00–22:00' FROM dual UNION ALL
  SELECT 1191, 'Sebu', 'Filippin', 'San-Pedro qalası', 'landmark', 'fortress', 'Sebu, Filippin', NULL FROM dual UNION ALL
  SELECT 1192, 'Sebu', 'Filippin', 'Mavi Körfəz Otel', 'hotel', NULL, 'Mərkəzi küçə 59, Sebu', '115 AZN / gecə' FROM dual UNION ALL
  SELECT 1193, 'Sebu', 'Filippin', 'Süfrə Restoranı', 'restaurant', NULL, 'Bazar küçəsi 33, Sebu', '25 AZN / nəfər' FROM dual UNION ALL
  SELECT 1194, 'Sebu', 'Filippin', 'Məhəllə Marketi', 'market', NULL, 'Bazar küçəsi 42, Sebu', 'Hər gün 08:00–22:00' FROM dual UNION ALL
  SELECT 1195, 'Bəndər-Səri-Bəqavan', 'Bruney', 'Ömər Əli Seyfəddin məscidi', 'landmark', 'mosque', 'Bəndər-Səri-Bəqavan, Bruney', NULL FROM dual UNION ALL
  SELECT 1196, 'Bəndər-Səri-Bəqavan', 'Bruney', 'Çayqırağı Otel', 'hotel', NULL, 'Mərkəzi küçə 2, Bəndər-Səri-Bəqavan', '165 AZN / gecə' FROM dual UNION ALL
  SELECT 1197, 'Bəndər-Səri-Bəqavan', 'Bruney', 'Ulduz Otel', 'hotel', NULL, 'Vağzal küçəsi 5, Bəndər-Səri-Bəqavan', '140 AZN / gecə' FROM dual UNION ALL
  SELECT 1198, 'Bəndər-Səri-Bəqavan', 'Bruney', 'Yaşıl Market', 'market', NULL, 'Bazar küçəsi 22, Bəndər-Səri-Bəqavan', 'Hər gün 08:00–22:00' FROM dual UNION ALL
  SELECT 1199, 'Qahirə', 'Misir', 'Giza ehramları', 'landmark', 'pyramid', 'Qahirə, Misir', NULL FROM dual UNION ALL
  SELECT 1200, 'Qahirə', 'Misir', 'Məhəmməd Əli məscidi', 'landmark', 'mosque', 'Qahirə, Misir', NULL FROM dual
) n
JOIN cities d ON d.city = n.city AND d.country = n.country
WHERE NOT EXISTS (SELECT 1 FROM places p WHERE p.city_id = d.id AND LOWER(p.name) = LOWER(n.name))
ORDER BY n.seq;

INSERT INTO places (city_id, name, place_type, variant, address, price_info)
SELECT d.id, n.name, n.place_type, n.variant, n.address, n.price_info
FROM (
  SELECT 1201 AS seq, 'Qahirə' AS city, 'Misir' AS country, 'Oazis Otel' AS name, 'hotel' AS place_type, NULL AS variant, 'Mərkəzi küçə 32, Qahirə' AS address, '155 AZN / gecə' AS price_info FROM dual UNION ALL
  SELECT 1202, 'Qahirə', 'Misir', 'Tranzit Otel', 'hotel', NULL, 'Vağzal küçəsi 1, Qahirə', '95 AZN / gecə' FROM dual UNION ALL
  SELECT 1203, 'Qahirə', 'Misir', 'Qala Restoranı', 'restaurant', NULL, 'Bazar küçəsi 31, Qahirə', '25 AZN / nəfər' FROM dual UNION ALL
  SELECT 1204, 'Qahirə', 'Misir', 'Səbət Market', 'market', NULL, 'Bazar küçəsi 5, Qahirə', 'Hər gün 08:00–22:00' FROM dual UNION ALL
  SELECT 1205, 'İskəndəriyyə', 'Misir', 'Qayıtbəy qalası', 'landmark', 'fortress', 'İskəndəriyyə, Misir', NULL FROM dual UNION ALL
  SELECT 1206, 'İskəndəriyyə', 'Misir', 'Sahil Otel', 'hotel', NULL, 'Mərkəzi küçə 4, İskəndəriyyə', '150 AZN / gecə' FROM dual UNION ALL
  SELECT 1207, 'İskəndəriyyə', 'Misir', 'Ulduz Otel', 'hotel', NULL, 'Vağzal küçəsi 9, İskəndəriyyə', '105 AZN / gecə' FROM dual UNION ALL
  SELECT 1208, 'İskəndəriyyə', 'Misir', 'Səbət Market', 'market', NULL, 'Bazar küçəsi 37, İskəndəriyyə', 'Hər gün 08:00–22:00' FROM dual UNION ALL
  SELECT 1209, 'Lüksor', 'Misir', 'Karnak məbədi', 'landmark', 'greek_temple', 'Lüksor, Misir', NULL FROM dual UNION ALL
  SELECT 1210, 'Lüksor', 'Misir', 'Karvan Otel', 'hotel', NULL, 'Mərkəzi küçə 3, Lüksor', '160 AZN / gecə' FROM dual UNION ALL
  SELECT 1211, 'Lüksor', 'Misir', 'Ulduz Otel', 'hotel', NULL, 'Vağzal küçəsi 21, Lüksor', '105 AZN / gecə' FROM dual UNION ALL
  SELECT 1212, 'Lüksor', 'Misir', 'Bərəkət Market', 'market', NULL, 'Bazar küçəsi 36, Lüksor', 'Hər gün 08:00–22:00' FROM dual UNION ALL
  SELECT 1213, 'Şarm-əl-Şeyx', 'Misir', 'Səhabə məscidi', 'landmark', 'mosque', 'Şarm-əl-Şeyx, Misir', NULL FROM dual UNION ALL
  SELECT 1214, 'Şarm-əl-Şeyx', 'Misir', 'Sahil Otel', 'hotel', NULL, 'Mərkəzi küçə 2, Şarm-əl-Şeyx', '110 AZN / gecə' FROM dual UNION ALL
  SELECT 1215, 'Şarm-əl-Şeyx', 'Misir', 'Kompas Otel', 'hotel', NULL, 'Vağzal küçəsi 9, Şarm-əl-Şeyx', '90 AZN / gecə' FROM dual UNION ALL
  SELECT 1216, 'Şarm-əl-Şeyx', 'Misir', 'Gündəlik Market', 'market', NULL, 'Bazar küçəsi 48, Şarm-əl-Şeyx', 'Hər gün 08:00–22:00' FROM dual UNION ALL
  SELECT 1217, 'Hurqada', 'Misir', 'Əl-Mina məscidi', 'landmark', 'mosque', 'Hurqada, Misir', NULL FROM dual UNION ALL
  SELECT 1218, 'Hurqada', 'Misir', 'Dalğa Otel', 'hotel', NULL, 'Mərkəzi küçə 42, Hurqada', '120 AZN / gecə' FROM dual UNION ALL
  SELECT 1219, 'Hurqada', 'Misir', 'Səbət Market', 'market', NULL, 'Bazar küçəsi 64, Hurqada', 'Hər gün 08:00–22:00' FROM dual UNION ALL
  SELECT 1220, 'Əlcəzair', 'Əlcəzair', 'Şəhidlər abidəsi', 'landmark', 'monument', 'Əlcəzair, Əlcəzair', NULL FROM dual UNION ALL
  SELECT 1221, 'Əlcəzair', 'Əlcəzair', 'Mavi Körfəz Otel', 'hotel', NULL, 'Mərkəzi küçə 22, Əlcəzair', '145 AZN / gecə' FROM dual UNION ALL
  SELECT 1222, 'Əlcəzair', 'Əlcəzair', 'Ulduz Otel', 'hotel', NULL, 'Vağzal küçəsi 1, Əlcəzair', '75 AZN / gecə' FROM dual UNION ALL
  SELECT 1223, 'Əlcəzair', 'Əlcəzair', 'Gündəlik Market', 'market', NULL, 'Bazar küçəsi 59, Əlcəzair', 'Hər gün 08:00–22:00' FROM dual UNION ALL
  SELECT 1224, 'Oran', 'Əlcəzair', 'Santa-Kruz qalası', 'landmark', 'fortress', 'Oran, Əlcəzair', NULL FROM dual UNION ALL
  SELECT 1225, 'Oran', 'Əlcəzair', 'Dalğa Otel', 'hotel', NULL, 'Mərkəzi küçə 12, Oran', '150 AZN / gecə' FROM dual UNION ALL
  SELECT 1226, 'Oran', 'Əlcəzair', 'Səbət Market', 'market', NULL, 'Bazar küçəsi 24, Oran', 'Hər gün 08:00–22:00' FROM dual UNION ALL
  SELECT 1227, 'Tunis', 'Tunis', 'Zeytunə məscidi', 'landmark', 'mosque', 'Tunis, Tunis', NULL FROM dual UNION ALL
  SELECT 1228, 'Tunis', 'Tunis', 'Dalğa Otel', 'hotel', NULL, 'Mərkəzi küçə 18, Tunis', '130 AZN / gecə' FROM dual UNION ALL
  SELECT 1229, 'Tunis', 'Tunis', 'Dad Restoranı', 'restaurant', NULL, 'Bazar küçəsi 39, Tunis', '25 AZN / nəfər' FROM dual UNION ALL
  SELECT 1230, 'Tunis', 'Tunis', 'Məhəllə Marketi', 'market', NULL, 'Bazar küçəsi 8, Tunis', 'Hər gün 08:00–22:00' FROM dual UNION ALL
  SELECT 1231, 'Tripoli', 'Liviya', 'Qırmızı qala', 'landmark', 'fortress', 'Tripoli, Liviya', NULL FROM dual UNION ALL
  SELECT 1232, 'Tripoli', 'Liviya', 'Sahil Otel', 'hotel', NULL, 'Mərkəzi küçə 2, Tripoli', '110 AZN / gecə' FROM dual UNION ALL
  SELECT 1233, 'Tripoli', 'Liviya', 'Ulduz Otel', 'hotel', NULL, 'Vağzal küçəsi 33, Tripoli', '80 AZN / gecə' FROM dual UNION ALL
  SELECT 1234, 'Tripoli', 'Liviya', 'Məhəllə Marketi', 'market', NULL, 'Bazar küçəsi 65, Tripoli', 'Hər gün 08:00–22:00' FROM dual UNION ALL
  SELECT 1235, 'Kasablanka', 'Mərakeş', 'II Həsən məscidi', 'landmark', 'mosque', 'Kasablanka, Mərakeş', NULL FROM dual UNION ALL
  SELECT 1236, 'Kasablanka', 'Mərakeş', 'Dalğa Otel', 'hotel', NULL, 'Mərkəzi küçə 42, Kasablanka', '120 AZN / gecə' FROM dual UNION ALL
  SELECT 1237, 'Kasablanka', 'Mərakeş', 'Kompas Otel', 'hotel', NULL, 'Vağzal küçəsi 9, Kasablanka', '85 AZN / gecə' FROM dual UNION ALL
  SELECT 1238, 'Kasablanka', 'Mərakeş', 'Səbət Market', 'market', NULL, 'Bazar küçəsi 44, Kasablanka', 'Hər gün 08:00–22:00' FROM dual UNION ALL
  SELECT 1239, 'Mərakeş', 'Mərakeş', 'Kutubiyyə məscidi', 'landmark', 'mosque', 'Mərakeş, Mərakeş', NULL FROM dual UNION ALL
  SELECT 1240, 'Mərakeş', 'Mərakeş', 'Oazis Otel', 'hotel', NULL, 'Mərkəzi küçə 54, Mərakeş', '130 AZN / gecə' FROM dual UNION ALL
  SELECT 1241, 'Mərakeş', 'Mərakeş', 'Məhəllə Marketi', 'market', NULL, 'Bazar küçəsi 63, Mərakeş', 'Hər gün 08:00–22:00' FROM dual UNION ALL
  SELECT 1242, 'Rabat', 'Mərakeş', 'Həsən qülləsi', 'landmark', 'clock_tower', 'Rabat, Mərakeş', NULL FROM dual UNION ALL
  SELECT 1243, 'Rabat', 'Mərakeş', 'Dalğa Otel', 'hotel', NULL, 'Mərkəzi küçə 14, Rabat', '180 AZN / gecə' FROM dual UNION ALL
  SELECT 1244, 'Rabat', 'Mərakeş', 'Ulduz Otel', 'hotel', NULL, 'Vağzal küçəsi 17, Rabat', '115 AZN / gecə' FROM dual UNION ALL
  SELECT 1245, 'Rabat', 'Mərakeş', 'Gündəlik Market', 'market', NULL, 'Bazar küçəsi 5, Rabat', 'Hər gün 08:00–22:00' FROM dual UNION ALL
  SELECT 1246, 'Fes', 'Mərakeş', 'Bu-Cəlud qapısı', 'landmark', 'arch', 'Fes, Mərakeş', NULL FROM dual UNION ALL
  SELECT 1247, 'Fes', 'Mərakeş', 'Dağ Mənzərəsi Otel', 'hotel', NULL, 'Mərkəzi küçə 18, Fes', '145 AZN / gecə' FROM dual UNION ALL
  SELECT 1248, 'Fes', 'Mərakeş', 'Ulduz Otel', 'hotel', NULL, 'Vağzal küçəsi 17, Fes', '95 AZN / gecə' FROM dual UNION ALL
  SELECT 1249, 'Fes', 'Mərakeş', 'Məhəllə Marketi', 'market', NULL, 'Bazar küçəsi 69, Fes', 'Hər gün 08:00–22:00' FROM dual UNION ALL
  SELECT 1250, 'Tanjer', 'Mərakeş', 'Tanjer Kasbası', 'landmark', 'fortress', 'Tanjer, Mərakeş', NULL FROM dual UNION ALL
  SELECT 1251, 'Tanjer', 'Mərakeş', 'Sahil Otel', 'hotel', NULL, 'Mərkəzi küçə 30, Tanjer', '165 AZN / gecə' FROM dual UNION ALL
  SELECT 1252, 'Tanjer', 'Mərakeş', 'Təzə Market', 'market', NULL, 'Bazar küçəsi 73, Tanjer', 'Hər gün 08:00–22:00' FROM dual UNION ALL
  SELECT 1253, 'Xartum', 'Sudan', 'Xartum Böyük məscidi', 'landmark', 'mosque', 'Xartum, Sudan', NULL FROM dual UNION ALL
  SELECT 1254, 'Xartum', 'Sudan', 'Çayqırağı Otel', 'hotel', NULL, 'Mərkəzi küçə 60, Xartum', '120 AZN / gecə' FROM dual UNION ALL
  SELECT 1255, 'Xartum', 'Sudan', 'Kompas Otel', 'hotel', NULL, 'Vağzal küçəsi 25, Xartum', '85 AZN / gecə' FROM dual UNION ALL
  SELECT 1256, 'Xartum', 'Sudan', 'Məhəllə Marketi', 'market', NULL, 'Bazar küçəsi 74, Xartum', 'Hər gün 08:00–22:00' FROM dual UNION ALL
  SELECT 1257, 'Əddis-Əbəbə', 'Efiopiya', 'Müqəddəs Üçlük kafedralı', 'landmark', 'church', 'Əddis-Əbəbə, Efiopiya', NULL FROM dual UNION ALL
  SELECT 1258, 'Əddis-Əbəbə', 'Efiopiya', 'Dağ Mənzərəsi Otel', 'hotel', NULL, 'Mərkəzi küçə 30, Əddis-Əbəbə', '155 AZN / gecə' FROM dual UNION ALL
  SELECT 1259, 'Əddis-Əbəbə', 'Efiopiya', 'Tranzit Otel', 'hotel', NULL, 'Vağzal küçəsi 1, Əddis-Əbəbə', '100 AZN / gecə' FROM dual UNION ALL
  SELECT 1260, 'Əddis-Əbəbə', 'Efiopiya', 'Ləzzət Bistro', 'restaurant', NULL, 'Bazar küçəsi 37, Əddis-Əbəbə', '30 AZN / nəfər' FROM dual UNION ALL
  SELECT 1261, 'Əddis-Əbəbə', 'Efiopiya', 'Gündəlik Market', 'market', NULL, 'Bazar küçəsi 63, Əddis-Əbəbə', 'Hər gün 08:00–22:00' FROM dual UNION ALL
  SELECT 1262, 'Nayrobi', 'Keniya', 'Kenyatta Konqres Mərkəzi', 'landmark', 'skyscraper', 'Nayrobi, Keniya', NULL FROM dual UNION ALL
  SELECT 1263, 'Nayrobi', 'Keniya', 'Səyahət Otel', 'hotel', NULL, 'Mərkəzi küçə 58, Nayrobi', '175 AZN / gecə' FROM dual UNION ALL
  SELECT 1264, 'Nayrobi', 'Keniya', 'Ulduz Otel', 'hotel', NULL, 'Vağzal küçəsi 25, Nayrobi', '95 AZN / gecə' FROM dual UNION ALL
  SELECT 1265, 'Nayrobi', 'Keniya', 'Səbət Market', 'market', NULL, 'Bazar küçəsi 41, Nayrobi', 'Hər gün 08:00–22:00' FROM dual UNION ALL
  SELECT 1266, 'Mombasa', 'Keniya', 'Fort-Cizus', 'landmark', 'fortress', 'Mombasa, Keniya', NULL FROM dual UNION ALL
  SELECT 1267, 'Mombasa', 'Keniya', 'Sahil Otel', 'hotel', NULL, 'Mərkəzi küçə 50, Mombasa', '185 AZN / gecə' FROM dual UNION ALL
  SELECT 1268, 'Mombasa', 'Keniya', 'Kompas Otel', 'hotel', NULL, 'Vağzal küçəsi 9, Mombasa', '115 AZN / gecə' FROM dual UNION ALL
  SELECT 1269, 'Mombasa', 'Keniya', 'Məhəllə Marketi', 'market', NULL, 'Bazar küçəsi 58, Mombasa', 'Hər gün 08:00–22:00' FROM dual UNION ALL
  SELECT 1270, 'Dar-əs-Salam', 'Tanzaniya', 'Azania Front kilsəsi', 'landmark', 'church', 'Dar-əs-Salam, Tanzaniya', NULL FROM dual UNION ALL
  SELECT 1271, 'Dar-əs-Salam', 'Tanzaniya', 'Mavi Körfəz Otel', 'hotel', NULL, 'Mərkəzi küçə 34, Dar-əs-Salam', '140 AZN / gecə' FROM dual UNION ALL
  SELECT 1272, 'Dar-əs-Salam', 'Tanzaniya', 'Kompas Otel', 'hotel', NULL, 'Vağzal küçəsi 17, Dar-əs-Salam', '100 AZN / gecə' FROM dual UNION ALL
  SELECT 1273, 'Dar-əs-Salam', 'Tanzaniya', 'Məhəllə Marketi', 'market', NULL, 'Bazar küçəsi 8, Dar-əs-Salam', 'Hər gün 08:00–22:00' FROM dual UNION ALL
  SELECT 1274, 'Zənzibar', 'Tanzaniya', 'Möcüzələr evi', 'landmark', 'clock_tower', 'Zənzibar, Tanzaniya', NULL FROM dual UNION ALL
  SELECT 1275, 'Zənzibar', 'Tanzaniya', 'Mavi Körfəz Otel', 'hotel', NULL, 'Mərkəzi küçə 46, Zənzibar', '175 AZN / gecə' FROM dual UNION ALL
  SELECT 1276, 'Zənzibar', 'Tanzaniya', 'Səbət Market', 'market', NULL, 'Bazar küçəsi 42, Zənzibar', 'Hər gün 08:00–22:00' FROM dual UNION ALL
  SELECT 1277, 'Kampala', 'Uqanda', 'Uqanda Milli Məscidi', 'landmark', 'mosque', 'Kampala, Uqanda', NULL FROM dual UNION ALL
  SELECT 1278, 'Kampala', 'Uqanda', 'Bulud Otel', 'hotel', NULL, 'Mərkəzi küçə 41, Kampala', '130 AZN / gecə' FROM dual UNION ALL
  SELECT 1279, 'Kampala', 'Uqanda', 'Ulduz Otel', 'hotel', NULL, 'Vağzal küçəsi 25, Kampala', '75 AZN / gecə' FROM dual UNION ALL
  SELECT 1280, 'Kampala', 'Uqanda', 'Gündəlik Market', 'market', NULL, 'Bazar küçəsi 23, Kampala', 'Hər gün 08:00–22:00' FROM dual UNION ALL
  SELECT 1281, 'Kiqali', 'Ruanda', 'Kiqali Konqres Mərkəzi', 'landmark', 'modern_museum', 'Kiqali, Ruanda', NULL FROM dual UNION ALL
  SELECT 1282, 'Kiqali', 'Ruanda', 'Zirvə Otel', 'hotel', NULL, 'Mərkəzi küçə 50, Kiqali', '145 AZN / gecə' FROM dual UNION ALL
  SELECT 1283, 'Kiqali', 'Ruanda', 'Kompas Otel', 'hotel', NULL, 'Vağzal küçəsi 33, Kiqali', '105 AZN / gecə' FROM dual UNION ALL
  SELECT 1284, 'Kiqali', 'Ruanda', 'Səbət Market', 'market', NULL, 'Bazar küçəsi 39, Kiqali', 'Hər gün 08:00–22:00' FROM dual UNION ALL
  SELECT 1285, 'Laqos', 'Nigeriya', 'Milli Teatr', 'landmark', 'modern_museum', 'Laqos, Nigeriya', NULL FROM dual UNION ALL
  SELECT 1286, 'Laqos', 'Nigeriya', 'Mavi Körfəz Otel', 'hotel', NULL, 'Mərkəzi küçə 22, Laqos', '195 AZN / gecə' FROM dual UNION ALL
  SELECT 1287, 'Laqos', 'Nigeriya', 'Ulduz Otel', 'hotel', NULL, 'Vağzal küçəsi 25, Laqos', '105 AZN / gecə' FROM dual UNION ALL
  SELECT 1288, 'Laqos', 'Nigeriya', 'Səbət Market', 'market', NULL, 'Bazar küçəsi 29, Laqos', 'Hər gün 08:00–22:00' FROM dual UNION ALL
  SELECT 1289, 'Abuca', 'Nigeriya', 'Abuca Milli Məscidi', 'landmark', 'mosque', 'Abuca, Nigeriya', NULL FROM dual UNION ALL
  SELECT 1290, 'Abuca', 'Nigeriya', 'Səyahət Otel', 'hotel', NULL, 'Mərkəzi küçə 22, Abuca', '195 AZN / gecə' FROM dual UNION ALL
  SELECT 1291, 'Abuca', 'Nigeriya', 'Çinar Restoranı', 'restaurant', NULL, 'Bazar küçəsi 25, Abuca', '30 AZN / nəfər' FROM dual UNION ALL
  SELECT 1292, 'Abuca', 'Nigeriya', 'Səbət Market', 'market', NULL, 'Bazar küçəsi 71, Abuca', 'Hər gün 08:00–22:00' FROM dual UNION ALL
  SELECT 1293, 'Akkra', 'Qana', 'Qara Ulduz tağı', 'landmark', 'arch', 'Akkra, Qana', NULL FROM dual UNION ALL
  SELECT 1294, 'Akkra', 'Qana', 'Mavi Körfəz Otel', 'hotel', NULL, 'Mərkəzi küçə 2, Akkra', '190 AZN / gecə' FROM dual UNION ALL
  SELECT 1295, 'Akkra', 'Qana', 'Ulduz Otel', 'hotel', NULL, 'Vağzal küçəsi 9, Akkra', '125 AZN / gecə' FROM dual UNION ALL
  SELECT 1296, 'Akkra', 'Qana', 'Gündəlik Market', 'market', NULL, 'Bazar küçəsi 69, Akkra', 'Hər gün 08:00–22:00' FROM dual UNION ALL
  SELECT 1297, 'Dakar', 'Seneqal', 'Afrika İntibahı abidəsi', 'landmark', 'statue', 'Dakar, Seneqal', NULL FROM dual UNION ALL
  SELECT 1298, 'Dakar', 'Seneqal', 'Mavi Körfəz Otel', 'hotel', NULL, 'Mərkəzi küçə 14, Dakar', '145 AZN / gecə' FROM dual UNION ALL
  SELECT 1299, 'Dakar', 'Seneqal', 'Kompas Otel', 'hotel', NULL, 'Vağzal küçəsi 33, Dakar', '105 AZN / gecə' FROM dual UNION ALL
  SELECT 1300, 'Dakar', 'Seneqal', 'Məhəllə Marketi', 'market', NULL, 'Bazar küçəsi 68, Dakar', 'Hər gün 08:00–22:00' FROM dual UNION ALL
  SELECT 1301, 'Bamako', 'Mali', 'Bamako Böyük məscidi', 'landmark', 'mosque', 'Bamako, Mali', NULL FROM dual UNION ALL
  SELECT 1302, 'Bamako', 'Mali', 'Körpü Otel', 'hotel', NULL, 'Mərkəzi küçə 54, Bamako', '105 AZN / gecə' FROM dual UNION ALL
  SELECT 1303, 'Bamako', 'Mali', 'Ulduz Otel', 'hotel', NULL, 'Vağzal küçəsi 9, Bamako', '80 AZN / gecə' FROM dual UNION ALL
  SELECT 1304, 'Bamako', 'Mali', 'Səbət Market', 'market', NULL, 'Bazar küçəsi 59, Bamako', 'Hər gün 08:00–22:00' FROM dual UNION ALL
  SELECT 1305, 'Luanda', 'Anqola', 'Aqostinyo Neto memorialı', 'landmark', 'monument', 'Luanda, Anqola', NULL FROM dual UNION ALL
  SELECT 1306, 'Luanda', 'Anqola', 'Sahil Otel', 'hotel', NULL, 'Mərkəzi küçə 26, Luanda', '215 AZN / gecə' FROM dual UNION ALL
  SELECT 1307, 'Luanda', 'Anqola', 'Ulduz Otel', 'hotel', NULL, 'Vağzal küçəsi 25, Luanda', '125 AZN / gecə' FROM dual UNION ALL
  SELECT 1308, 'Luanda', 'Anqola', 'Gündəlik Market', 'market', NULL, 'Bazar küçəsi 15, Luanda', 'Hər gün 08:00–22:00' FROM dual UNION ALL
  SELECT 1309, 'Kinşasa', 'Konqo Demokratik Respublikası', 'Limete qülləsi', 'landmark', 'tv_tower', 'Kinşasa, Konqo Demokratik Respublikası', NULL FROM dual UNION ALL
  SELECT 1310, 'Kinşasa', 'Konqo Demokratik Respublikası', 'Çayqırağı Otel', 'hotel', NULL, 'Mərkəzi küçə 50, Kinşasa', '205 AZN / gecə' FROM dual UNION ALL
  SELECT 1311, 'Kinşasa', 'Konqo Demokratik Respublikası', 'Ulduz Otel', 'hotel', NULL, 'Vağzal küçəsi 25, Kinşasa', '125 AZN / gecə' FROM dual UNION ALL
  SELECT 1312, 'Kinşasa', 'Konqo Demokratik Respublikası', 'Məhəllə Marketi', 'market', NULL, 'Bazar küçəsi 23, Kinşasa', 'Hər gün 08:00–22:00' FROM dual UNION ALL
  SELECT 1313, 'Yaunde', 'Kamerun', 'Birlik abidəsi', 'landmark', 'monument', 'Yaunde, Kamerun', NULL FROM dual UNION ALL
  SELECT 1314, 'Yaunde', 'Kamerun', 'Bulud Otel', 'hotel', NULL, 'Mərkəzi küçə 22, Yaunde', '140 AZN / gecə' FROM dual UNION ALL
  SELECT 1315, 'Yaunde', 'Kamerun', 'Tranzit Otel', 'hotel', NULL, 'Vağzal küçəsi 25, Yaunde', '80 AZN / gecə' FROM dual UNION ALL
  SELECT 1316, 'Yaunde', 'Kamerun', 'Çinar Restoranı', 'restaurant', NULL, 'Bazar küçəsi 5, Yaunde', '25 AZN / nəfər' FROM dual UNION ALL
  SELECT 1317, 'Yaunde', 'Kamerun', 'Səbət Market', 'market', NULL, 'Bazar küçəsi 29, Yaunde', 'Hər gün 08:00–22:00' FROM dual UNION ALL
  SELECT 1318, 'Lusaka', 'Zambiya', 'Azadlıq heykəli', 'landmark', 'statue', 'Lusaka, Zambiya', NULL FROM dual UNION ALL
  SELECT 1319, 'Lusaka', 'Zambiya', 'Meydan Otel', 'hotel', NULL, 'Mərkəzi küçə 38, Lusaka', '135 AZN / gecə' FROM dual UNION ALL
  SELECT 1320, 'Lusaka', 'Zambiya', 'Ulduz Otel', 'hotel', NULL, 'Vağzal küçəsi 33, Lusaka', '95 AZN / gecə' FROM dual UNION ALL
  SELECT 1321, 'Lusaka', 'Zambiya', 'Səbət Market', 'market', NULL, 'Bazar küçəsi 45, Lusaka', 'Hər gün 08:00–22:00' FROM dual UNION ALL
  SELECT 1322, 'Harare', 'Zimbabve', 'Milli Qəhrəmanlar abidəsi', 'landmark', 'monument', 'Harare, Zimbabve', NULL FROM dual UNION ALL
  SELECT 1323, 'Harare', 'Zimbabve', 'Səyahət Otel', 'hotel', NULL, 'Mərkəzi küçə 58, Harare', '115 AZN / gecə' FROM dual UNION ALL
  SELECT 1324, 'Harare', 'Zimbabve', 'Ulduz Otel', 'hotel', NULL, 'Vağzal küçəsi 9, Harare', '95 AZN / gecə' FROM dual UNION ALL
  SELECT 1325, 'Harare', 'Zimbabve', 'Gündəlik Market', 'market', NULL, 'Bazar küçəsi 7, Harare', 'Hər gün 08:00–22:00' FROM dual UNION ALL
  SELECT 1326, 'Vindhuk', 'Namibiya', 'Xristos kilsəsi', 'landmark', 'church', 'Vindhuk, Namibiya', NULL FROM dual UNION ALL
  SELECT 1327, 'Vindhuk', 'Namibiya', 'Karvan Otel', 'hotel', NULL, 'Mərkəzi küçə 46, Vindhuk', '115 AZN / gecə' FROM dual UNION ALL
  SELECT 1328, 'Vindhuk', 'Namibiya', 'Məhəllə Marketi', 'market', NULL, 'Bazar küçəsi 63, Vindhuk', 'Hər gün 08:00–22:00' FROM dual UNION ALL
  SELECT 1329, 'Qaborone', 'Botsvana', 'Üç Dikqosi abidəsi', 'landmark', 'statue', 'Qaborone, Botsvana', NULL FROM dual UNION ALL
  SELECT 1330, 'Qaborone', 'Botsvana', 'Səhra Ulduzu Otel', 'hotel', NULL, 'Mərkəzi küçə 14, Qaborone', '165 AZN / gecə' FROM dual UNION ALL
  SELECT 1331, 'Qaborone', 'Botsvana', 'Ulduz Otel', 'hotel', NULL, 'Vağzal küçəsi 25, Qaborone', '100 AZN / gecə' FROM dual UNION ALL
  SELECT 1332, 'Qaborone', 'Botsvana', 'Məhəllə Marketi', 'market', NULL, 'Bazar küçəsi 57, Qaborone', 'Hər gün 08:00–22:00' FROM dual UNION ALL
  SELECT 1333, 'Keyptaun', 'Cənubi Afrika', 'Ümid qalası', 'landmark', 'fortress', 'Keyptaun, Cənubi Afrika', NULL FROM dual UNION ALL
  SELECT 1334, 'Keyptaun', 'Cənubi Afrika', 'Qrin-Point mayakı', 'landmark', 'lighthouse', 'Keyptaun, Cənubi Afrika', NULL FROM dual UNION ALL
  SELECT 1335, 'Keyptaun', 'Cənubi Afrika', 'Sahil Otel', 'hotel', NULL, 'Mərkəzi küçə 14, Keyptaun', '180 AZN / gecə' FROM dual UNION ALL
  SELECT 1336, 'Keyptaun', 'Cənubi Afrika', 'Ulduz Otel', 'hotel', NULL, 'Vağzal küçəsi 17, Keyptaun', '100 AZN / gecə' FROM dual UNION ALL
  SELECT 1337, 'Keyptaun', 'Cənubi Afrika', 'Məhəllə Marketi', 'market', NULL, 'Bazar küçəsi 21, Keyptaun', 'Hər gün 08:00–22:00' FROM dual UNION ALL
  SELECT 1338, 'Yohannesburq', 'Cənubi Afrika', 'Hillbrou qülləsi', 'landmark', 'tv_tower', 'Yohannesburq, Cənubi Afrika', NULL FROM dual UNION ALL
  SELECT 1339, 'Yohannesburq', 'Cənubi Afrika', 'Bağ Otel', 'hotel', NULL, 'Mərkəzi küçə 54, Yohannesburq', '180 AZN / gecə' FROM dual UNION ALL
  SELECT 1340, 'Yohannesburq', 'Cənubi Afrika', 'Ulduz Otel', 'hotel', NULL, 'Vağzal küçəsi 1, Yohannesburq', '115 AZN / gecə' FROM dual UNION ALL
  SELECT 1341, 'Yohannesburq', 'Cənubi Afrika', 'Gündəlik Market', 'market', NULL, 'Bazar küçəsi 55, Yohannesburq', 'Hər gün 08:00–22:00' FROM dual UNION ALL
  SELECT 1342, 'Durban', 'Cənubi Afrika', 'Mozes Mabida stadionu', 'landmark', 'colosseum', 'Durban, Cənubi Afrika', NULL FROM dual UNION ALL
  SELECT 1343, 'Durban', 'Cənubi Afrika', 'Sahil Otel', 'hotel', NULL, 'Mərkəzi küçə 38, Durban', '190 AZN / gecə' FROM dual UNION ALL
  SELECT 1344, 'Durban', 'Cənubi Afrika', 'Ulduz Otel', 'hotel', NULL, 'Vağzal küçəsi 25, Durban', '105 AZN / gecə' FROM dual UNION ALL
  SELECT 1345, 'Durban', 'Cənubi Afrika', 'Səbət Market', 'market', NULL, 'Bazar küçəsi 39, Durban', 'Hər gün 08:00–22:00' FROM dual UNION ALL
  SELECT 1346, 'Pretoriya', 'Cənubi Afrika', 'İttifaq binaları', 'landmark', 'palace', 'Pretoriya, Cənubi Afrika', NULL FROM dual UNION ALL
  SELECT 1347, 'Pretoriya', 'Cənubi Afrika', 'Meydan Otel', 'hotel', NULL, 'Mərkəzi küçə 14, Pretoriya', '165 AZN / gecə' FROM dual UNION ALL
  SELECT 1348, 'Pretoriya', 'Cənubi Afrika', 'Ulduz Otel', 'hotel', NULL, 'Vağzal küçəsi 33, Pretoriya', '120 AZN / gecə' FROM dual UNION ALL
  SELECT 1349, 'Pretoriya', 'Cənubi Afrika', 'Gündəlik Market', 'market', NULL, 'Bazar küçəsi 39, Pretoriya', 'Hər gün 08:00–22:00' FROM dual UNION ALL
  SELECT 1350, 'Maputu', 'Mozambik', 'Maputu vağzalı', 'landmark', 'dome', 'Maputu, Mozambik', NULL FROM dual UNION ALL
  SELECT 1351, 'Maputu', 'Mozambik', 'Dalğa Otel', 'hotel', NULL, 'Mərkəzi küçə 42, Maputu', '170 AZN / gecə' FROM dual UNION ALL
  SELECT 1352, 'Maputu', 'Mozambik', 'Ulduz Otel', 'hotel', NULL, 'Vağzal küçəsi 33, Maputu', '95 AZN / gecə' FROM dual UNION ALL
  SELECT 1353, 'Maputu', 'Mozambik', 'Səbət Market', 'market', NULL, 'Bazar küçəsi 61, Maputu', 'Hər gün 08:00–22:00' FROM dual UNION ALL
  SELECT 1354, 'Antananarivu', 'Madaqaskar', 'Rova sarayı', 'landmark', 'palace', 'Antananarivu, Madaqaskar', NULL FROM dual UNION ALL
  SELECT 1355, 'Antananarivu', 'Madaqaskar', 'Zirvə Otel', 'hotel', NULL, 'Mərkəzi küçə 2, Antananarivu', '90 AZN / gecə' FROM dual UNION ALL
  SELECT 1356, 'Antananarivu', 'Madaqaskar', 'Ulduz Otel', 'hotel', NULL, 'Vağzal küçəsi 9, Antananarivu', '85 AZN / gecə' FROM dual UNION ALL
  SELECT 1357, 'Antananarivu', 'Madaqaskar', 'Gündəlik Market', 'market', NULL, 'Bazar küçəsi 65, Antananarivu', 'Hər gün 08:00–22:00' FROM dual UNION ALL
  SELECT 1358, 'Port-Lui', 'Mavriki', 'Adelaida qalası', 'landmark', 'fortress', 'Port-Lui, Mavriki', NULL FROM dual UNION ALL
  SELECT 1359, 'Port-Lui', 'Mavriki', 'Sahil Otel', 'hotel', NULL, 'Mərkəzi küçə 46, Port-Lui', '200 AZN / gecə' FROM dual UNION ALL
  SELECT 1360, 'Port-Lui', 'Mavriki', 'Çinar Restoranı', 'restaurant', NULL, 'Bazar küçəsi 17, Port-Lui', '45 AZN / nəfər' FROM dual UNION ALL
  SELECT 1361, 'Port-Lui', 'Mavriki', 'Gündəlik Market', 'market', NULL, 'Bazar küçəsi 6, Port-Lui', 'Hər gün 08:00–22:00' FROM dual UNION ALL
  SELECT 1362, 'Viktoriya', 'Seyşel adaları', 'Viktoriya saat qülləsi', 'landmark', 'clock_tower', 'Viktoriya, Seyşel adaları', NULL FROM dual UNION ALL
  SELECT 1363, 'Viktoriya', 'Seyşel adaları', 'Mavi Körfəz Otel', 'hotel', NULL, 'Mərkəzi küçə 24, Viktoriya', '405 AZN / gecə' FROM dual UNION ALL
  SELECT 1364, 'Viktoriya', 'Seyşel adaları', 'Yaşıl Market', 'market', NULL, 'Bazar küçəsi 49, Viktoriya', 'Hər gün 08:00–22:00' FROM dual UNION ALL
  SELECT 1365, 'Nyu-York', 'ABŞ', 'Azadlıq heykəli', 'landmark', 'statue', 'Nyu-York, ABŞ', NULL FROM dual UNION ALL
  SELECT 1366, 'Nyu-York', 'ABŞ', 'Empayr-Steyt-Bildinq', 'landmark', 'skyscraper', 'Nyu-York, ABŞ', NULL FROM dual UNION ALL
  SELECT 1367, 'Nyu-York', 'ABŞ', 'Səbət Market', 'market', NULL, 'Bazar küçəsi 7, Nyu-York', 'Hər gün 08:00–22:00' FROM dual UNION ALL
  SELECT 1368, 'Vaşinqton', 'ABŞ', 'Kapitoli', 'landmark', 'dome', 'Vaşinqton, ABŞ', NULL FROM dual UNION ALL
  SELECT 1369, 'Vaşinqton', 'ABŞ', 'Vaşinqton abidəsi', 'landmark', 'monument', 'Vaşinqton, ABŞ', NULL FROM dual UNION ALL
  SELECT 1370, 'Vaşinqton', 'ABŞ', 'Panorama Otel', 'hotel', NULL, 'Mərkəzi küçə 34, Vaşinqton', '390 AZN / gecə' FROM dual UNION ALL
  SELECT 1371, 'Vaşinqton', 'ABŞ', 'Çinar Restoranı', 'restaurant', NULL, 'Bazar küçəsi 15, Vaşinqton', '75 AZN / nəfər' FROM dual UNION ALL
  SELECT 1372, 'Vaşinqton', 'ABŞ', 'Gündəlik Market', 'market', NULL, 'Bazar küçəsi 57, Vaşinqton', 'Hər gün 08:00–22:00' FROM dual UNION ALL
  SELECT 1373, 'Los-Anceles', 'ABŞ', 'Qriffit rəsədxanası', 'landmark', 'dome', 'Los-Anceles, ABŞ', NULL FROM dual UNION ALL
  SELECT 1374, 'Los-Anceles', 'ABŞ', 'Mavi Körfəz Otel', 'hotel', NULL, 'Mərkəzi küçə 46, Los-Anceles', '450 AZN / gecə' FROM dual UNION ALL
  SELECT 1375, 'Los-Anceles', 'ABŞ', 'Kompas Otel', 'hotel', NULL, 'Vağzal küçəsi 17, Los-Anceles', '275 AZN / gecə' FROM dual UNION ALL
  SELECT 1376, 'Los-Anceles', 'ABŞ', 'Məhəllə Marketi', 'market', NULL, 'Bazar küçəsi 66, Los-Anceles', 'Hər gün 08:00–22:00' FROM dual UNION ALL
  SELECT 1377, 'San-Fransisko', 'ABŞ', 'Qızıl Qapı körpüsü', 'landmark', 'bridge', 'San-Fransisko, ABŞ', NULL FROM dual UNION ALL
  SELECT 1378, 'San-Fransisko', 'ABŞ', 'Sahil Otel', 'hotel', NULL, 'Mərkəzi küçə 38, San-Fransisko', '475 AZN / gecə' FROM dual UNION ALL
  SELECT 1379, 'San-Fransisko', 'ABŞ', 'Kompas Otel', 'hotel', NULL, 'Vağzal küçəsi 9, San-Fransisko', '270 AZN / gecə' FROM dual UNION ALL
  SELECT 1380, 'San-Fransisko', 'ABŞ', 'Gündəlik Market', 'market', NULL, 'Bazar küçəsi 24, San-Fransisko', 'Hər gün 08:00–22:00' FROM dual UNION ALL
  SELECT 1381, 'Çikaqo', 'ABŞ', 'Uillis qülləsi', 'landmark', 'skyscraper', 'Çikaqo, ABŞ', NULL FROM dual UNION ALL
  SELECT 1382, 'Çikaqo', 'ABŞ', 'Sahil Otel', 'hotel', NULL, 'Mərkəzi küçə 38, Çikaqo', '345 AZN / gecə' FROM dual UNION ALL
  SELECT 1383, 'Çikaqo', 'ABŞ', 'Ulduz Otel', 'hotel', NULL, 'Vağzal küçəsi 9, Çikaqo', '235 AZN / gecə' FROM dual UNION ALL
  SELECT 1384, 'Çikaqo', 'ABŞ', 'Gündəlik Market', 'market', NULL, 'Bazar küçəsi 15, Çikaqo', 'Hər gün 08:00–22:00' FROM dual UNION ALL
  SELECT 1385, 'Mayami', 'ABŞ', 'Azadlıq qülləsi', 'landmark', 'skyscraper', 'Mayami, ABŞ', NULL FROM dual UNION ALL
  SELECT 1386, 'Mayami', 'ABŞ', 'Dalğa Otel', 'hotel', NULL, 'Mərkəzi küçə 30, Mayami', '335 AZN / gecə' FROM dual UNION ALL
  SELECT 1387, 'Mayami', 'ABŞ', 'Səbət Market', 'market', NULL, 'Bazar küçəsi 65, Mayami', 'Hər gün 08:00–22:00' FROM dual UNION ALL
  SELECT 1388, 'Boston', 'ABŞ', 'Massaçusets ştat evi', 'landmark', 'dome', 'Boston, ABŞ', NULL FROM dual UNION ALL
  SELECT 1389, 'Boston', 'ABŞ', 'Sahil Otel', 'hotel', NULL, 'Mərkəzi küçə 50, Boston', '435 AZN / gecə' FROM dual UNION ALL
  SELECT 1390, 'Boston', 'ABŞ', 'Ulduz Otel', 'hotel', NULL, 'Vağzal küçəsi 33, Boston', '285 AZN / gecə' FROM dual UNION ALL
  SELECT 1391, 'Boston', 'ABŞ', 'Səbət Market', 'market', NULL, 'Bazar küçəsi 29, Boston', 'Hər gün 08:00–22:00' FROM dual UNION ALL
  SELECT 1392, 'Las-Veqas', 'ABŞ', 'Lüksor ehramı', 'landmark', 'pyramid', 'Las-Veqas, ABŞ', NULL FROM dual UNION ALL
  SELECT 1393, 'Las-Veqas', 'ABŞ', 'Hay-Roller', 'landmark', 'wheel', 'Las-Veqas, ABŞ', NULL FROM dual UNION ALL
  SELECT 1394, 'Las-Veqas', 'ABŞ', 'Oazis Otel', 'hotel', NULL, 'Mərkəzi küçə 54, Las-Veqas', '355 AZN / gecə' FROM dual UNION ALL
  SELECT 1395, 'Las-Veqas', 'ABŞ', 'Qala Restoranı', 'restaurant', NULL, 'Bazar küçəsi 41, Las-Veqas', '70 AZN / nəfər' FROM dual UNION ALL
  SELECT 1396, 'Las-Veqas', 'ABŞ', 'Bərəkət Market', 'market', NULL, 'Bazar küçəsi 35, Las-Veqas', 'Hər gün 08:00–22:00' FROM dual UNION ALL
  SELECT 1397, 'Sietl', 'ABŞ', 'Speys-Nidl', 'landmark', 'tv_tower', 'Sietl, ABŞ', NULL FROM dual UNION ALL
  SELECT 1398, 'Sietl', 'ABŞ', 'Dalğa Otel', 'hotel', NULL, 'Mərkəzi küçə 42, Sietl', '330 AZN / gecə' FROM dual UNION ALL
  SELECT 1399, 'Sietl', 'ABŞ', 'Qala Restoranı', 'restaurant', NULL, 'Bazar küçəsi 11, Sietl', '55 AZN / nəfər' FROM dual UNION ALL
  SELECT 1400, 'Sietl', 'ABŞ', 'Məhəllə Marketi', 'market', NULL, 'Bazar küçəsi 11, Sietl', 'Hər gün 08:00–22:00' FROM dual
) n
JOIN cities d ON d.city = n.city AND d.country = n.country
WHERE NOT EXISTS (SELECT 1 FROM places p WHERE p.city_id = d.id AND LOWER(p.name) = LOWER(n.name))
ORDER BY n.seq;

INSERT INTO places (city_id, name, place_type, variant, address, price_info)
SELECT d.id, n.name, n.place_type, n.variant, n.address, n.price_info
FROM (
  SELECT 1401 AS seq, 'Hyuston' AS city, 'ABŞ' AS country, 'San-Xasinto abidəsi' AS name, 'landmark' AS place_type, 'monument' AS variant, 'Hyuston, ABŞ' AS address, NULL AS price_info FROM dual UNION ALL
  SELECT 1402, 'Hyuston', 'ABŞ', 'Səyahət Otel', 'hotel', NULL, 'Mərkəzi küçə 22, Hyuston', '365 AZN / gecə' FROM dual UNION ALL
  SELECT 1403, 'Hyuston', 'ABŞ', 'Ulduz Otel', 'hotel', NULL, 'Vağzal küçəsi 33, Hyuston', '320 AZN / gecə' FROM dual UNION ALL
  SELECT 1404, 'Hyuston', 'ABŞ', 'Məhəllə Marketi', 'market', NULL, 'Bazar küçəsi 57, Hyuston', 'Hər gün 08:00–22:00' FROM dual UNION ALL
  SELECT 1405, 'Dallas', 'ABŞ', 'Reunion qülləsi', 'landmark', 'tv_tower', 'Dallas, ABŞ', NULL FROM dual UNION ALL
  SELECT 1406, 'Dallas', 'ABŞ', 'Meydan Otel', 'hotel', NULL, 'Mərkəzi küçə 50, Dallas', '405 AZN / gecə' FROM dual UNION ALL
  SELECT 1407, 'Dallas', 'ABŞ', 'Kompas Otel', 'hotel', NULL, 'Vağzal küçəsi 5, Dallas', '270 AZN / gecə' FROM dual UNION ALL
  SELECT 1408, 'Dallas', 'ABŞ', 'Səbət Market', 'market', NULL, 'Bazar küçəsi 20, Dallas', 'Hər gün 08:00–22:00' FROM dual UNION ALL
  SELECT 1409, 'Atlanta', 'ABŞ', 'Atlanta gözü', 'landmark', 'wheel', 'Atlanta, ABŞ', NULL FROM dual UNION ALL
  SELECT 1410, 'Atlanta', 'ABŞ', 'Meydan Otel', 'hotel', NULL, 'Mərkəzi küçə 42, Atlanta', '380 AZN / gecə' FROM dual UNION ALL
  SELECT 1411, 'Atlanta', 'ABŞ', 'Süfrə Restoranı', 'restaurant', NULL, 'Bazar küçəsi 3, Atlanta', '55 AZN / nəfər' FROM dual UNION ALL
  SELECT 1412, 'Atlanta', 'ABŞ', 'Gündəlik Market', 'market', NULL, 'Bazar küçəsi 13, Atlanta', 'Hər gün 08:00–22:00' FROM dual UNION ALL
  SELECT 1413, 'Filadelfiya', 'ABŞ', 'Müstəqillik zalı', 'landmark', 'clock_tower', 'Filadelfiya, ABŞ', NULL FROM dual UNION ALL
  SELECT 1414, 'Filadelfiya', 'ABŞ', 'Panorama Otel', 'hotel', NULL, 'Mərkəzi küçə 58, Filadelfiya', '375 AZN / gecə' FROM dual UNION ALL
  SELECT 1415, 'Filadelfiya', 'ABŞ', 'Ulduz Otel', 'hotel', NULL, 'Vağzal küçəsi 21, Filadelfiya', '240 AZN / gecə' FROM dual UNION ALL
  SELECT 1416, 'Filadelfiya', 'ABŞ', 'Yaşıl Market', 'market', NULL, 'Bazar küçəsi 38, Filadelfiya', 'Hər gün 08:00–22:00' FROM dual UNION ALL
  SELECT 1417, 'Denver', 'ABŞ', 'Kolorado Kapitolisi', 'landmark', 'dome', 'Denver, ABŞ', NULL FROM dual UNION ALL
  SELECT 1418, 'Denver', 'ABŞ', 'Zirvə Otel', 'hotel', NULL, 'Mərkəzi küçə 50, Denver', '335 AZN / gecə' FROM dual UNION ALL
  SELECT 1419, 'Denver', 'ABŞ', 'Ulduz Otel', 'hotel', NULL, 'Vağzal küçəsi 1, Denver', '305 AZN / gecə' FROM dual UNION ALL
  SELECT 1420, 'Denver', 'ABŞ', 'Məhəllə Marketi', 'market', NULL, 'Bazar küçəsi 65, Denver', 'Hər gün 08:00–22:00' FROM dual UNION ALL
  SELECT 1421, 'San-Dieqo', 'ABŞ', 'Kaliforniya qülləsi', 'landmark', 'clock_tower', 'San-Dieqo, ABŞ', NULL FROM dual UNION ALL
  SELECT 1422, 'San-Dieqo', 'ABŞ', 'Dalğa Otel', 'hotel', NULL, 'Mərkəzi küçə 14, San-Dieqo', '355 AZN / gecə' FROM dual UNION ALL
  SELECT 1423, 'San-Dieqo', 'ABŞ', 'Ulduz Otel', 'hotel', NULL, 'Vağzal küçəsi 5, San-Dieqo', '235 AZN / gecə' FROM dual UNION ALL
  SELECT 1424, 'San-Dieqo', 'ABŞ', 'Dad Restoranı', 'restaurant', NULL, 'Bazar küçəsi 9, San-Dieqo', '65 AZN / nəfər' FROM dual UNION ALL
  SELECT 1425, 'San-Dieqo', 'ABŞ', 'Gündəlik Market', 'market', NULL, 'Bazar küçəsi 14, San-Dieqo', 'Hər gün 08:00–22:00' FROM dual UNION ALL
  SELECT 1426, 'Orlando', 'ABŞ', 'Sindirella qalası', 'landmark', 'castle', 'Orlando, ABŞ', NULL FROM dual UNION ALL
  SELECT 1427, 'Orlando', 'ABŞ', 'Bağ Otel', 'hotel', NULL, 'Mərkəzi küçə 30, Orlando', '435 AZN / gecə' FROM dual UNION ALL
  SELECT 1428, 'Orlando', 'ABŞ', 'Məhəllə Marketi', 'market', NULL, 'Bazar küçəsi 56, Orlando', 'Hər gün 08:00–22:00' FROM dual UNION ALL
  SELECT 1429, 'Yeni Orlean', 'ABŞ', 'Müqəddəs Lüdovik kafedralı', 'landmark', 'cathedral', 'Yeni Orlean, ABŞ', NULL FROM dual UNION ALL
  SELECT 1430, 'Yeni Orlean', 'ABŞ', 'Çayqırağı Otel', 'hotel', NULL, 'Mərkəzi küçə 26, Yeni Orlean', '480 AZN / gecə' FROM dual UNION ALL
  SELECT 1431, 'Yeni Orlean', 'ABŞ', 'Ulduz Otel', 'hotel', NULL, 'Vağzal küçəsi 33, Yeni Orlean', '320 AZN / gecə' FROM dual UNION ALL
  SELECT 1432, 'Yeni Orlean', 'ABŞ', 'Məhəllə Marketi', 'market', NULL, 'Bazar küçəsi 17, Yeni Orlean', 'Hər gün 08:00–22:00' FROM dual UNION ALL
  SELECT 1433, 'Detroyt', 'ABŞ', 'Renessans Mərkəzi', 'landmark', 'skyscraper', 'Detroyt, ABŞ', NULL FROM dual UNION ALL
  SELECT 1434, 'Detroyt', 'ABŞ', 'Çayqırağı Otel', 'hotel', NULL, 'Mərkəzi küçə 26, Detroyt', '450 AZN / gecə' FROM dual UNION ALL
  SELECT 1435, 'Detroyt', 'ABŞ', 'Ulduz Otel', 'hotel', NULL, 'Vağzal küçəsi 25, Detroyt', '240 AZN / gecə' FROM dual UNION ALL
  SELECT 1436, 'Detroyt', 'ABŞ', 'Gündəlik Market', 'market', NULL, 'Bazar küçəsi 47, Detroyt', 'Hər gün 08:00–22:00' FROM dual UNION ALL
  SELECT 1437, 'Sent-Luis', 'ABŞ', 'Sent-Luis tağı', 'landmark', 'arch', 'Sent-Luis, ABŞ', NULL FROM dual UNION ALL
  SELECT 1438, 'Sent-Luis', 'ABŞ', 'Panorama Otel', 'hotel', NULL, 'Mərkəzi küçə 58, Sent-Luis', '375 AZN / gecə' FROM dual UNION ALL
  SELECT 1439, 'Sent-Luis', 'ABŞ', 'Səbət Market', 'market', NULL, 'Bazar küçəsi 13, Sent-Luis', 'Hər gün 08:00–22:00' FROM dual UNION ALL
  SELECT 1440, 'Neşvil', 'ABŞ', 'Neşvil Parfenonu', 'landmark', 'greek_temple', 'Neşvil, ABŞ', NULL FROM dual UNION ALL
  SELECT 1441, 'Neşvil', 'ABŞ', 'Çayqırağı Otel', 'hotel', NULL, 'Mərkəzi küçə 50, Neşvil', '435 AZN / gecə' FROM dual UNION ALL
  SELECT 1442, 'Neşvil', 'ABŞ', 'Ulduz Otel', 'hotel', NULL, 'Vağzal küçəsi 33, Neşvil', '245 AZN / gecə' FROM dual UNION ALL
  SELECT 1443, 'Neşvil', 'ABŞ', 'Səbət Market', 'market', NULL, 'Bazar küçəsi 29, Neşvil', 'Hər gün 08:00–22:00' FROM dual UNION ALL
  SELECT 1444, 'Ostin', 'ABŞ', 'Texas Kapitolisi', 'landmark', 'dome', 'Ostin, ABŞ', NULL FROM dual UNION ALL
  SELECT 1445, 'Ostin', 'ABŞ', 'Panorama Otel', 'hotel', NULL, 'Mərkəzi küçə 10, Ostin', '470 AZN / gecə' FROM dual UNION ALL
  SELECT 1446, 'Ostin', 'ABŞ', 'Ulduz Otel', 'hotel', NULL, 'Vağzal küçəsi 9, Ostin', '270 AZN / gecə' FROM dual UNION ALL
  SELECT 1447, 'Ostin', 'ABŞ', 'Səbət Market', 'market', NULL, 'Bazar küçəsi 27, Ostin', 'Hər gün 08:00–22:00' FROM dual UNION ALL
  SELECT 1448, 'Portlend', 'ABŞ', 'Pittok malikanəsi', 'landmark', 'palace', 'Portlend, ABŞ', NULL FROM dual UNION ALL
  SELECT 1449, 'Portlend', 'ABŞ', 'Panorama Otel', 'hotel', NULL, 'Mərkəzi küçə 46, Portlend', '385 AZN / gecə' FROM dual UNION ALL
  SELECT 1450, 'Portlend', 'ABŞ', 'Səbət Market', 'market', NULL, 'Bazar küçəsi 66, Portlend', 'Hər gün 08:00–22:00' FROM dual UNION ALL
  SELECT 1451, 'Solt-Leyk-Siti', 'ABŞ', 'Solt-Leyk məbədi', 'landmark', 'cathedral', 'Solt-Leyk-Siti, ABŞ', NULL FROM dual UNION ALL
  SELECT 1452, 'Solt-Leyk-Siti', 'ABŞ', 'Bulud Otel', 'hotel', NULL, 'Mərkəzi küçə 22, Solt-Leyk-Siti', '365 AZN / gecə' FROM dual UNION ALL
  SELECT 1453, 'Solt-Leyk-Siti', 'ABŞ', 'Dad Restoranı', 'restaurant', NULL, 'Bazar küçəsi 19, Solt-Leyk-Siti', '60 AZN / nəfər' FROM dual UNION ALL
  SELECT 1454, 'Solt-Leyk-Siti', 'ABŞ', 'Məhəllə Marketi', 'market', NULL, 'Bazar küçəsi 47, Solt-Leyk-Siti', 'Hər gün 08:00–22:00' FROM dual UNION ALL
  SELECT 1455, 'Honolulu', 'ABŞ', 'İolani sarayı', 'landmark', 'palace', 'Honolulu, ABŞ', NULL FROM dual UNION ALL
  SELECT 1456, 'Honolulu', 'ABŞ', 'Sahil Otel', 'hotel', NULL, 'Mərkəzi küçə 38, Honolulu', '375 AZN / gecə' FROM dual UNION ALL
  SELECT 1457, 'Honolulu', 'ABŞ', 'Kompas Otel', 'hotel', NULL, 'Vağzal küçəsi 29, Honolulu', '280 AZN / gecə' FROM dual UNION ALL
  SELECT 1458, 'Honolulu', 'ABŞ', 'Səbət Market', 'market', NULL, 'Bazar küçəsi 42, Honolulu', 'Hər gün 08:00–22:00' FROM dual UNION ALL
  SELECT 1459, 'Toronto', 'Kanada', 'Si-En qülləsi', 'landmark', 'tv_tower', 'Toronto, Kanada', NULL FROM dual UNION ALL
  SELECT 1460, 'Toronto', 'Kanada', 'Sahil Otel', 'hotel', NULL, 'Mərkəzi küçə 50, Toronto', '370 AZN / gecə' FROM dual UNION ALL
  SELECT 1461, 'Toronto', 'Kanada', 'Kompas Otel', 'hotel', NULL, 'Vağzal küçəsi 33, Toronto', '255 AZN / gecə' FROM dual UNION ALL
  SELECT 1462, 'Toronto', 'Kanada', 'Məhəllə Marketi', 'market', NULL, 'Bazar küçəsi 20, Toronto', 'Hər gün 08:00–22:00' FROM dual UNION ALL
  SELECT 1463, 'Monreal', 'Kanada', 'Notr-Dam bazilikası', 'landmark', 'cathedral', 'Monreal, Kanada', NULL FROM dual UNION ALL
  SELECT 1464, 'Monreal', 'Kanada', 'Körpü Otel', 'hotel', NULL, 'Mərkəzi küçə 30, Monreal', '400 AZN / gecə' FROM dual UNION ALL
  SELECT 1465, 'Monreal', 'Kanada', 'Ulduz Otel', 'hotel', NULL, 'Vağzal küçəsi 1, Monreal', '260 AZN / gecə' FROM dual UNION ALL
  SELECT 1466, 'Monreal', 'Kanada', 'Gündəlik Market', 'market', NULL, 'Bazar küçəsi 69, Monreal', 'Hər gün 08:00–22:00' FROM dual UNION ALL
  SELECT 1467, 'Vankuver', 'Kanada', 'Layons-Qeyt körpüsü', 'landmark', 'bridge', 'Vankuver, Kanada', NULL FROM dual UNION ALL
  SELECT 1468, 'Vankuver', 'Kanada', 'Dalğa Otel', 'hotel', NULL, 'Mərkəzi küçə 30, Vankuver', '315 AZN / gecə' FROM dual UNION ALL
  SELECT 1469, 'Vankuver', 'Kanada', 'Gündəlik Market', 'market', NULL, 'Bazar küçəsi 12, Vankuver', 'Hər gün 08:00–22:00' FROM dual UNION ALL
  SELECT 1470, 'Ottava', 'Kanada', 'Kanada parlamenti', 'landmark', 'clock_tower', 'Ottava, Kanada', NULL FROM dual UNION ALL
  SELECT 1471, 'Ottava', 'Kanada', 'Çayqırağı Otel', 'hotel', NULL, 'Mərkəzi küçə 38, Ottava', '290 AZN / gecə' FROM dual UNION ALL
  SELECT 1472, 'Ottava', 'Kanada', 'Ulduz Otel', 'hotel', NULL, 'Vağzal küçəsi 25, Ottava', '220 AZN / gecə' FROM dual UNION ALL
  SELECT 1473, 'Ottava', 'Kanada', 'Gündəlik Market', 'market', NULL, 'Bazar küçəsi 25, Ottava', 'Hər gün 08:00–22:00' FROM dual UNION ALL
  SELECT 1474, 'Kalqari', 'Kanada', 'Kalqari qülləsi', 'landmark', 'tv_tower', 'Kalqari, Kanada', NULL FROM dual UNION ALL
  SELECT 1475, 'Kalqari', 'Kanada', 'Dağ Mənzərəsi Otel', 'hotel', NULL, 'Mərkəzi küçə 15, Kalqari', '330 AZN / gecə' FROM dual UNION ALL
  SELECT 1476, 'Kalqari', 'Kanada', 'Ulduz Otel', 'hotel', NULL, 'Vağzal küçəsi 17, Kalqari', '220 AZN / gecə' FROM dual UNION ALL
  SELECT 1477, 'Kalqari', 'Kanada', 'Məhəllə Marketi', 'market', NULL, 'Bazar küçəsi 23, Kalqari', 'Hər gün 08:00–22:00' FROM dual UNION ALL
  SELECT 1478, 'Kvebek', 'Kanada', 'Şato-Frontenak', 'landmark', 'castle', 'Kvebek, Kanada', NULL FROM dual UNION ALL
  SELECT 1479, 'Kvebek', 'Kanada', 'Çayqırağı Otel', 'hotel', NULL, 'Mərkəzi küçə 38, Kvebek', '345 AZN / gecə' FROM dual UNION ALL
  SELECT 1480, 'Kvebek', 'Kanada', 'Ulduz Otel', 'hotel', NULL, 'Vağzal küçəsi 1, Kvebek', '245 AZN / gecə' FROM dual UNION ALL
  SELECT 1481, 'Kvebek', 'Kanada', 'Gündəlik Market', 'market', NULL, 'Bazar küçəsi 35, Kvebek', 'Hər gün 08:00–22:00' FROM dual UNION ALL
  SELECT 1482, 'Mexiko', 'Meksika', 'Gözəl Sənətlər Sarayı', 'landmark', 'dome', 'Mexiko, Meksika', NULL FROM dual UNION ALL
  SELECT 1483, 'Mexiko', 'Meksika', 'Teotiuakan ehramı', 'landmark', 'step_pyramid', 'Mexiko, Meksika', NULL FROM dual UNION ALL
  SELECT 1484, 'Mexiko', 'Meksika', 'Zirvə Otel', 'hotel', NULL, 'Mərkəzi küçə 38, Mexiko', '170 AZN / gecə' FROM dual UNION ALL
  SELECT 1485, 'Mexiko', 'Meksika', 'Ulduz Otel', 'hotel', NULL, 'Vağzal küçəsi 17, Mexiko', '115 AZN / gecə' FROM dual UNION ALL
  SELECT 1486, 'Mexiko', 'Meksika', 'Səbət Market', 'market', NULL, 'Bazar küçəsi 71, Mexiko', 'Hər gün 08:00–22:00' FROM dual UNION ALL
  SELECT 1487, 'Kankun', 'Meksika', 'El-Rey məbədi', 'landmark', 'step_pyramid', 'Kankun, Meksika', NULL FROM dual UNION ALL
  SELECT 1488, 'Kankun', 'Meksika', 'Sahil Otel', 'hotel', NULL, 'Mərkəzi küçə 38, Kankun', '170 AZN / gecə' FROM dual UNION ALL
  SELECT 1489, 'Kankun', 'Meksika', 'Ulduz Otel', 'hotel', NULL, 'Vağzal küçəsi 17, Kankun', '115 AZN / gecə' FROM dual UNION ALL
  SELECT 1490, 'Kankun', 'Meksika', 'Məhəllə Marketi', 'market', NULL, 'Bazar küçəsi 49, Kankun', 'Hər gün 08:00–22:00' FROM dual UNION ALL
  SELECT 1491, 'Qvadalaxara', 'Meksika', 'Qvadalaxara kafedralı', 'landmark', 'cathedral', 'Qvadalaxara, Meksika', NULL FROM dual UNION ALL
  SELECT 1492, 'Qvadalaxara', 'Meksika', 'Meydan Otel', 'hotel', NULL, 'Mərkəzi küçə 2, Qvadalaxara', '180 AZN / gecə' FROM dual UNION ALL
  SELECT 1493, 'Qvadalaxara', 'Meksika', 'Forum Otel', 'hotel', NULL, 'Vağzal küçəsi 25, Qvadalaxara', '125 AZN / gecə' FROM dual UNION ALL
  SELECT 1494, 'Qvadalaxara', 'Meksika', 'Dad Restoranı', 'restaurant', NULL, 'Bazar küçəsi 43, Qvadalaxara', '35 AZN / nəfər' FROM dual UNION ALL
  SELECT 1495, 'Qvadalaxara', 'Meksika', 'Məhəllə Marketi', 'market', NULL, 'Bazar küçəsi 43, Qvadalaxara', 'Hər gün 08:00–22:00' FROM dual UNION ALL
  SELECT 1496, 'Monterrey', 'Meksika', 'Ticarət mayakı', 'landmark', 'monument', 'Monterrey, Meksika', NULL FROM dual UNION ALL
  SELECT 1497, 'Monterrey', 'Meksika', 'Dağ Mənzərəsi Otel', 'hotel', NULL, 'Mərkəzi küçə 30, Monterrey', '185 AZN / gecə' FROM dual UNION ALL
  SELECT 1498, 'Monterrey', 'Meksika', 'Kompas Otel', 'hotel', NULL, 'Vağzal küçəsi 37, Monterrey', '140 AZN / gecə' FROM dual UNION ALL
  SELECT 1499, 'Monterrey', 'Meksika', 'Bərəkət Market', 'market', NULL, 'Bazar küçəsi 67, Monterrey', 'Hər gün 08:00–22:00' FROM dual UNION ALL
  SELECT 1500, 'Merida', 'Meksika', 'Merida kafedralı', 'landmark', 'cathedral', 'Merida, Meksika', NULL FROM dual UNION ALL
  SELECT 1501, 'Merida', 'Meksika', 'Bağ Otel', 'hotel', NULL, 'Mərkəzi küçə 30, Merida', '200 AZN / gecə' FROM dual UNION ALL
  SELECT 1502, 'Merida', 'Meksika', 'Səbət Market', 'market', NULL, 'Bazar küçəsi 37, Merida', 'Hər gün 08:00–22:00' FROM dual UNION ALL
  SELECT 1503, 'Havana', 'Kuba', 'Havana Kapitolisi', 'landmark', 'dome', 'Havana, Kuba', NULL FROM dual UNION ALL
  SELECT 1504, 'Havana', 'Kuba', 'Sahil Otel', 'hotel', NULL, 'Mərkəzi küçə 14, Havana', '165 AZN / gecə' FROM dual UNION ALL
  SELECT 1505, 'Havana', 'Kuba', 'Ulduz Otel', 'hotel', NULL, 'Vağzal küçəsi 25, Havana', '95 AZN / gecə' FROM dual UNION ALL
  SELECT 1506, 'Havana', 'Kuba', 'Məhəllə Marketi', 'market', NULL, 'Bazar küçəsi 59, Havana', 'Hər gün 08:00–22:00' FROM dual UNION ALL
  SELECT 1507, 'Kinqston', 'Yamayka', 'Devon-Haus', 'landmark', 'palace', 'Kinqston, Yamayka', NULL FROM dual UNION ALL
  SELECT 1508, 'Kinqston', 'Yamayka', 'Mavi Körfəz Otel', 'hotel', NULL, 'Mərkəzi küçə 34, Kinqston', '295 AZN / gecə' FROM dual UNION ALL
  SELECT 1509, 'Kinqston', 'Yamayka', 'Kompas Otel', 'hotel', NULL, 'Vağzal küçəsi 5, Kinqston', '150 AZN / gecə' FROM dual UNION ALL
  SELECT 1510, 'Kinqston', 'Yamayka', 'Səbət Market', 'market', NULL, 'Bazar küçəsi 20, Kinqston', 'Hər gün 08:00–22:00' FROM dual UNION ALL
  SELECT 1511, 'Santo-Dominqo', 'Dominikan Respublikası', 'Kolumb sarayı', 'landmark', 'palace', 'Santo-Dominqo, Dominikan Respublikası', NULL FROM dual UNION ALL
  SELECT 1512, 'Santo-Dominqo', 'Dominikan Respublikası', 'Sahil Otel', 'hotel', NULL, 'Mərkəzi küçə 26, Santo-Dominqo', '170 AZN / gecə' FROM dual UNION ALL
  SELECT 1513, 'Santo-Dominqo', 'Dominikan Respublikası', 'Ulduz Otel', 'hotel', NULL, 'Vağzal küçəsi 17, Santo-Dominqo', '140 AZN / gecə' FROM dual UNION ALL
  SELECT 1514, 'Santo-Dominqo', 'Dominikan Respublikası', 'Gündəlik Market', 'market', NULL, 'Bazar küçəsi 49, Santo-Dominqo', 'Hər gün 08:00–22:00' FROM dual UNION ALL
  SELECT 1515, 'San-Xuan', 'Puerto-Riko', 'El-Morro qalası', 'landmark', 'fortress', 'San-Xuan, Puerto-Riko', NULL FROM dual UNION ALL
  SELECT 1516, 'San-Xuan', 'Puerto-Riko', 'Mavi Körfəz Otel', 'hotel', NULL, 'Mərkəzi küçə 46, San-Xuan', '280 AZN / gecə' FROM dual UNION ALL
  SELECT 1517, 'San-Xuan', 'Puerto-Riko', 'Səbət Market', 'market', NULL, 'Bazar küçəsi 30, San-Xuan', 'Hər gün 08:00–22:00' FROM dual UNION ALL
  SELECT 1518, 'Panama', 'Panama', 'Amerikalar körpüsü', 'landmark', 'bridge', 'Panama, Panama', NULL FROM dual UNION ALL
  SELECT 1519, 'Panama', 'Panama', 'Dalğa Otel', 'hotel', NULL, 'Mərkəzi küçə 56, Panama', '250 AZN / gecə' FROM dual UNION ALL
  SELECT 1520, 'Panama', 'Panama', 'Çinar Restoranı', 'restaurant', NULL, 'Bazar küçəsi 45, Panama', '45 AZN / nəfər' FROM dual UNION ALL
  SELECT 1521, 'Panama', 'Panama', 'Gündəlik Market', 'market', NULL, 'Bazar küçəsi 36, Panama', 'Hər gün 08:00–22:00' FROM dual UNION ALL
  SELECT 1522, 'San-Xose', 'Kosta-Rika', 'Milli Teatr', 'landmark', 'palace', 'San-Xose, Kosta-Rika', NULL FROM dual UNION ALL
  SELECT 1523, 'San-Xose', 'Kosta-Rika', 'Bulud Otel', 'hotel', NULL, 'Mərkəzi küçə 22, San-Xose', '210 AZN / gecə' FROM dual UNION ALL
  SELECT 1524, 'San-Xose', 'Kosta-Rika', 'Məhəllə Marketi', 'market', NULL, 'Bazar küçəsi 6, San-Xose', 'Hər gün 08:00–22:00' FROM dual UNION ALL
  SELECT 1525, 'Qvatemala', 'Qvatemala', 'Qvatemala kafedralı', 'landmark', 'cathedral', 'Qvatemala, Qvatemala', NULL FROM dual UNION ALL
  SELECT 1526, 'Qvatemala', 'Qvatemala', 'Dağ Mənzərəsi Otel', 'hotel', NULL, 'Mərkəzi küçə 54, Qvatemala', '140 AZN / gecə' FROM dual UNION ALL
  SELECT 1527, 'Qvatemala', 'Qvatemala', 'Ulduz Otel', 'hotel', NULL, 'Vağzal küçəsi 33, Qvatemala', '95 AZN / gecə' FROM dual UNION ALL
  SELECT 1528, 'Qvatemala', 'Qvatemala', 'Səbət Market', 'market', NULL, 'Bazar küçəsi 5, Qvatemala', 'Hər gün 08:00–22:00' FROM dual UNION ALL
  SELECT 1529, 'Nassau', 'Baham adaları', 'Şarlotta qalası', 'landmark', 'fortress', 'Nassau, Baham adaları', NULL FROM dual UNION ALL
  SELECT 1530, 'Nassau', 'Baham adaları', 'Mavi Körfəz Otel', 'hotel', NULL, 'Mərkəzi küçə 34, Nassau', '365 AZN / gecə' FROM dual UNION ALL
  SELECT 1531, 'Nassau', 'Baham adaları', 'Gündəlik Market', 'market', NULL, 'Bazar küçəsi 49, Nassau', 'Hər gün 08:00–22:00' FROM dual UNION ALL
  SELECT 1532, 'Rio-de-Janeyro', 'Braziliya', 'Xilaskar Məsih heykəli', 'landmark', 'christ', 'Rio-de-Janeyro, Braziliya', NULL FROM dual UNION ALL
  SELECT 1533, 'Rio-de-Janeyro', 'Braziliya', 'Sahil Otel', 'hotel', NULL, 'Mərkəzi küçə 14, Rio-de-Janeyro', '150 AZN / gecə' FROM dual UNION ALL
  SELECT 1534, 'Rio-de-Janeyro', 'Braziliya', 'Kompas Otel', 'hotel', NULL, 'Vağzal küçəsi 1, Rio-de-Janeyro', '100 AZN / gecə' FROM dual UNION ALL
  SELECT 1535, 'Rio-de-Janeyro', 'Braziliya', 'Səbət Market', 'market', NULL, 'Bazar küçəsi 32, Rio-de-Janeyro', 'Hər gün 08:00–22:00' FROM dual UNION ALL
  SELECT 1536, 'San-Paulu', 'Braziliya', 'San-Paulu kafedralı', 'landmark', 'cathedral', 'San-Paulu, Braziliya', NULL FROM dual UNION ALL
  SELECT 1537, 'San-Paulu', 'Braziliya', 'Bağ Otel', 'hotel', NULL, 'Mərkəzi küçə 30, San-Paulu', '155 AZN / gecə' FROM dual UNION ALL
  SELECT 1538, 'San-Paulu', 'Braziliya', 'Tranzit Otel', 'hotel', NULL, 'Vağzal küçəsi 33, San-Paulu', '130 AZN / gecə' FROM dual UNION ALL
  SELECT 1539, 'San-Paulu', 'Braziliya', 'Dad Restoranı', 'restaurant', NULL, 'Bazar küçəsi 19, San-Paulu', '25 AZN / nəfər' FROM dual UNION ALL
  SELECT 1540, 'San-Paulu', 'Braziliya', 'Gündəlik Market', 'market', NULL, 'Bazar küçəsi 37, San-Paulu', 'Hər gün 08:00–22:00' FROM dual UNION ALL
  SELECT 1541, 'Brazilia', 'Braziliya', 'Brazilia kafedralı', 'landmark', 'modern_museum', 'Brazilia, Braziliya', NULL FROM dual UNION ALL
  SELECT 1542, 'Brazilia', 'Braziliya', 'Meydan Otel', 'hotel', NULL, 'Mərkəzi küçə 38, Brazilia', '190 AZN / gecə' FROM dual UNION ALL
  SELECT 1543, 'Brazilia', 'Braziliya', 'Forum Otel', 'hotel', NULL, 'Vağzal küçəsi 17, Brazilia', '130 AZN / gecə' FROM dual UNION ALL
  SELECT 1544, 'Brazilia', 'Braziliya', 'Ləzzət Bistro', 'restaurant', NULL, 'Bazar küçəsi 37, Brazilia', '35 AZN / nəfər' FROM dual UNION ALL
  SELECT 1545, 'Brazilia', 'Braziliya', 'Məhəllə Marketi', 'market', NULL, 'Bazar küçəsi 23, Brazilia', 'Hər gün 08:00–22:00' FROM dual UNION ALL
  SELECT 1546, 'Salvador', 'Braziliya', 'Barra mayakı', 'landmark', 'lighthouse', 'Salvador, Braziliya', NULL FROM dual UNION ALL
  SELECT 1547, 'Salvador', 'Braziliya', 'Mavi Körfəz Otel', 'hotel', NULL, 'Mərkəzi küçə 22, Salvador', '180 AZN / gecə' FROM dual UNION ALL
  SELECT 1548, 'Salvador', 'Braziliya', 'Ulduz Otel', 'hotel', NULL, 'Vağzal küçəsi 9, Salvador', '130 AZN / gecə' FROM dual UNION ALL
  SELECT 1549, 'Salvador', 'Braziliya', 'Səbət Market', 'market', NULL, 'Bazar küçəsi 67, Salvador', 'Hər gün 08:00–22:00' FROM dual UNION ALL
  SELECT 1550, 'Manaus', 'Braziliya', 'Amazonas teatrı', 'landmark', 'dome', 'Manaus, Braziliya', NULL FROM dual UNION ALL
  SELECT 1551, 'Manaus', 'Braziliya', 'Çayqırağı Otel', 'hotel', NULL, 'Mərkəzi küçə 50, Manaus', '185 AZN / gecə' FROM dual UNION ALL
  SELECT 1552, 'Manaus', 'Braziliya', 'Ulduz Otel', 'hotel', NULL, 'Vağzal küçəsi 17, Manaus', '110 AZN / gecə' FROM dual UNION ALL
  SELECT 1553, 'Manaus', 'Braziliya', 'Gündəlik Market', 'market', NULL, 'Bazar küçəsi 11, Manaus', 'Hər gün 08:00–22:00' FROM dual UNION ALL
  SELECT 1554, 'Kuritiba', 'Braziliya', 'Botanika bağı sarayı', 'landmark', 'palace', 'Kuritiba, Braziliya', NULL FROM dual UNION ALL
  SELECT 1555, 'Kuritiba', 'Braziliya', 'Bağ Otel', 'hotel', NULL, 'Mərkəzi küçə 42, Kuritiba', '140 AZN / gecə' FROM dual UNION ALL
  SELECT 1556, 'Kuritiba', 'Braziliya', 'Forum Otel', 'hotel', NULL, 'Vağzal küçəsi 9, Kuritiba', '115 AZN / gecə' FROM dual UNION ALL
  SELECT 1557, 'Kuritiba', 'Braziliya', 'Dad Restoranı', 'restaurant', NULL, 'Bazar küçəsi 9, Kuritiba', '25 AZN / nəfər' FROM dual UNION ALL
  SELECT 1558, 'Kuritiba', 'Braziliya', 'Məhəllə Marketi', 'market', NULL, 'Bazar küçəsi 59, Kuritiba', 'Hər gün 08:00–22:00' FROM dual UNION ALL
  SELECT 1559, 'Buenos-Ayres', 'Argentina', 'Buenos-Ayres obeliski', 'landmark', 'monument', 'Buenos-Ayres, Argentina', NULL FROM dual UNION ALL
  SELECT 1560, 'Buenos-Ayres', 'Argentina', 'Çəhrayı ev', 'landmark', 'palace', 'Buenos-Ayres, Argentina', NULL FROM dual UNION ALL
  SELECT 1561, 'Buenos-Ayres', 'Argentina', 'Panorama Otel', 'hotel', NULL, 'Mərkəzi küçə 34, Buenos-Ayres', '140 AZN / gecə' FROM dual UNION ALL
  SELECT 1562, 'Buenos-Ayres', 'Argentina', 'Kompas Otel', 'hotel', NULL, 'Vağzal küçəsi 9, Buenos-Ayres', '120 AZN / gecə' FROM dual UNION ALL
  SELECT 1563, 'Buenos-Ayres', 'Argentina', 'Səbət Market', 'market', NULL, 'Bazar küçəsi 46, Buenos-Ayres', 'Hər gün 08:00–22:00' FROM dual UNION ALL
  SELECT 1564, 'Kordova', 'Argentina', 'Kordova kafedralı', 'landmark', 'church', 'Kordova, Argentina', NULL FROM dual UNION ALL
  SELECT 1565, 'Kordova', 'Argentina', 'Meydan Otel', 'hotel', NULL, 'Mərkəzi küçə 50, Kordova', '185 AZN / gecə' FROM dual UNION ALL
  SELECT 1566, 'Kordova', 'Argentina', 'Ulduz Otel', 'hotel', NULL, 'Vağzal küçəsi 25, Kordova', '125 AZN / gecə' FROM dual UNION ALL
  SELECT 1567, 'Kordova', 'Argentina', 'Gündəlik Market', 'market', NULL, 'Bazar küçəsi 59, Kordova', 'Hər gün 08:00–22:00' FROM dual UNION ALL
  SELECT 1568, 'Uşuaya', 'Argentina', 'Le-Ekleryor mayakı', 'landmark', 'lighthouse', 'Uşuaya, Argentina', NULL FROM dual UNION ALL
  SELECT 1569, 'Uşuaya', 'Argentina', 'Sahil Otel', 'hotel', NULL, 'Mərkəzi küçə 10, Uşuaya', '135 AZN / gecə' FROM dual UNION ALL
  SELECT 1570, 'Uşuaya', 'Argentina', 'Qala Restoranı', 'restaurant', NULL, 'Bazar küçəsi 23, Uşuaya', '25 AZN / nəfər' FROM dual UNION ALL
  SELECT 1571, 'Uşuaya', 'Argentina', 'Məhəllə Marketi', 'market', NULL, 'Bazar küçəsi 31, Uşuaya', 'Hər gün 08:00–22:00' FROM dual UNION ALL
  SELECT 1572, 'Santyaqo', 'Çili', 'Qran-Torre-Santyaqo', 'landmark', 'skyscraper', 'Santyaqo, Çili', NULL FROM dual UNION ALL
  SELECT 1573, 'Santyaqo', 'Çili', 'Zirvə Otel', 'hotel', NULL, 'Mərkəzi küçə 50, Santyaqo', '225 AZN / gecə' FROM dual UNION ALL
  SELECT 1574, 'Santyaqo', 'Çili', 'Ulduz Otel', 'hotel', NULL, 'Vağzal küçəsi 25, Santyaqo', '125 AZN / gecə' FROM dual UNION ALL
  SELECT 1575, 'Santyaqo', 'Çili', 'Məhəllə Marketi', 'market', NULL, 'Bazar küçəsi 15, Santyaqo', 'Hər gün 08:00–22:00' FROM dual UNION ALL
  SELECT 1576, 'Valparaiso', 'Çili', 'Baburitsa sarayı', 'landmark', 'palace', 'Valparaiso, Çili', NULL FROM dual UNION ALL
  SELECT 1577, 'Valparaiso', 'Çili', 'Dalğa Otel', 'hotel', NULL, 'Mərkəzi küçə 54, Valparaiso', '235 AZN / gecə' FROM dual UNION ALL
  SELECT 1578, 'Valparaiso', 'Çili', 'Səbət Market', 'market', NULL, 'Bazar küçəsi 60, Valparaiso', 'Hər gün 08:00–22:00' FROM dual UNION ALL
  SELECT 1579, 'Lima', 'Peru', 'Lima kafedralı', 'landmark', 'cathedral', 'Lima, Peru', NULL FROM dual UNION ALL
  SELECT 1580, 'Lima', 'Peru', 'Sahil Otel', 'hotel', NULL, 'Mərkəzi küçə 43, Lima', '190 AZN / gecə' FROM dual UNION ALL
  SELECT 1581, 'Lima', 'Peru', 'Kompas Otel', 'hotel', NULL, 'Vağzal küçəsi 25, Lima', '95 AZN / gecə' FROM dual UNION ALL
  SELECT 1582, 'Lima', 'Peru', 'Səbət Market', 'market', NULL, 'Bazar küçəsi 34, Lima', 'Hər gün 08:00–22:00' FROM dual UNION ALL
  SELECT 1583, 'Kusko', 'Peru', 'Saksayuaman', 'landmark', 'step_pyramid', 'Kusko, Peru', NULL FROM dual UNION ALL
  SELECT 1584, 'Kusko', 'Peru', 'Dağ Mənzərəsi Otel', 'hotel', NULL, 'Mərkəzi küçə 6, Kusko', '150 AZN / gecə' FROM dual UNION ALL
  SELECT 1585, 'Kusko', 'Peru', 'Gündəlik Market', 'market', NULL, 'Bazar küçəsi 72, Kusko', 'Hər gün 08:00–22:00' FROM dual UNION ALL
  SELECT 1586, 'Boqota', 'Kolumbiya', 'Monserrate kilsəsi', 'landmark', 'church', 'Boqota, Kolumbiya', NULL FROM dual UNION ALL
  SELECT 1587, 'Boqota', 'Kolumbiya', 'Dağ Mənzərəsi Otel', 'hotel', NULL, 'Mərkəzi küçə 18, Boqota', '145 AZN / gecə' FROM dual UNION ALL
  SELECT 1588, 'Boqota', 'Kolumbiya', 'Ulduz Otel', 'hotel', NULL, 'Vağzal küçəsi 33, Boqota', '80 AZN / gecə' FROM dual UNION ALL
  SELECT 1589, 'Boqota', 'Kolumbiya', 'Səbət Market', 'market', NULL, 'Bazar küçəsi 51, Boqota', 'Hər gün 08:00–22:00' FROM dual UNION ALL
  SELECT 1590, 'Medelyin', 'Kolumbiya', 'Metropolit kafedralı', 'landmark', 'cathedral', 'Medelyin, Kolumbiya', NULL FROM dual UNION ALL
  SELECT 1591, 'Medelyin', 'Kolumbiya', 'Bulud Otel', 'hotel', NULL, 'Mərkəzi küçə 46, Medelyin', '140 AZN / gecə' FROM dual UNION ALL
  SELECT 1592, 'Medelyin', 'Kolumbiya', 'Kompas Otel', 'hotel', NULL, 'Vağzal küçəsi 33, Medelyin', '100 AZN / gecə' FROM dual UNION ALL
  SELECT 1593, 'Medelyin', 'Kolumbiya', 'Səbət Market', 'market', NULL, 'Bazar küçəsi 50, Medelyin', 'Hər gün 08:00–22:00' FROM dual UNION ALL
  SELECT 1594, 'Kartaxena', 'Kolumbiya', 'San-Felipe qalası', 'landmark', 'fortress', 'Kartaxena, Kolumbiya', NULL FROM dual UNION ALL
  SELECT 1595, 'Kartaxena', 'Kolumbiya', 'Dalğa Otel', 'hotel', NULL, 'Mərkəzi küçə 6, Kartaxena', '140 AZN / gecə' FROM dual UNION ALL
  SELECT 1596, 'Kartaxena', 'Kolumbiya', 'Kompas Otel', 'hotel', NULL, 'Vağzal küçəsi 9, Kartaxena', '105 AZN / gecə' FROM dual UNION ALL
  SELECT 1597, 'Kartaxena', 'Kolumbiya', 'Məhəllə Marketi', 'market', NULL, 'Bazar küçəsi 54, Kartaxena', 'Hər gün 08:00–22:00' FROM dual UNION ALL
  SELECT 1598, 'Karakas', 'Venesuela', 'Milli Panteon', 'landmark', 'church', 'Karakas, Venesuela', NULL FROM dual UNION ALL
  SELECT 1599, 'Karakas', 'Venesuela', 'Zirvə Otel', 'hotel', NULL, 'Mərkəzi küçə 59, Karakas', '150 AZN / gecə' FROM dual UNION ALL
  SELECT 1600, 'Karakas', 'Venesuela', 'Ulduz Otel', 'hotel', NULL, 'Vağzal küçəsi 17, Karakas', '115 AZN / gecə' FROM dual
) n
JOIN cities d ON d.city = n.city AND d.country = n.country
WHERE NOT EXISTS (SELECT 1 FROM places p WHERE p.city_id = d.id AND LOWER(p.name) = LOWER(n.name))
ORDER BY n.seq;

INSERT INTO places (city_id, name, place_type, variant, address, price_info)
SELECT d.id, n.name, n.place_type, n.variant, n.address, n.price_info
FROM (
  SELECT 1601 AS seq, 'Karakas' AS city, 'Venesuela' AS country, 'Məhəllə Marketi' AS name, 'market' AS place_type, NULL AS variant, 'Bazar küçəsi 29, Karakas' AS address, 'Hər gün 08:00–22:00' AS price_info FROM dual UNION ALL
  SELECT 1602, 'Kito', 'Ekvador', 'Milli And bazilikası', 'landmark', 'cathedral', 'Kito, Ekvador', NULL FROM dual UNION ALL
  SELECT 1603, 'Kito', 'Ekvador', 'Bulud Otel', 'hotel', NULL, 'Mərkəzi küçə 25, Kito', '155 AZN / gecə' FROM dual UNION ALL
  SELECT 1604, 'Kito', 'Ekvador', 'Ulduz Otel', 'hotel', NULL, 'Vağzal küçəsi 33, Kito', '100 AZN / gecə' FROM dual UNION ALL
  SELECT 1605, 'Kito', 'Ekvador', 'Məhəllə Marketi', 'market', NULL, 'Bazar küçəsi 51, Kito', 'Hər gün 08:00–22:00' FROM dual UNION ALL
  SELECT 1606, 'Quayakil', 'Ekvador', 'Santa-Ana mayakı', 'landmark', 'lighthouse', 'Quayakil, Ekvador', NULL FROM dual UNION ALL
  SELECT 1607, 'Quayakil', 'Ekvador', 'Panorama Otel', 'hotel', NULL, 'Mərkəzi küçə 46, Quayakil', '140 AZN / gecə' FROM dual UNION ALL
  SELECT 1608, 'Quayakil', 'Ekvador', 'Kompas Otel', 'hotel', NULL, 'Vağzal küçəsi 1, Quayakil', '95 AZN / gecə' FROM dual UNION ALL
  SELECT 1609, 'Quayakil', 'Ekvador', 'Səbət Market', 'market', NULL, 'Bazar küçəsi 23, Quayakil', 'Hər gün 08:00–22:00' FROM dual UNION ALL
  SELECT 1610, 'La-Pas', 'Boliviya', 'San-Fransisko bazilikası', 'landmark', 'church', 'La-Pas, Boliviya', NULL FROM dual UNION ALL
  SELECT 1611, 'La-Pas', 'Boliviya', 'Zirvə Otel', 'hotel', NULL, 'Mərkəzi küçə 50, La-Pas', '130 AZN / gecə' FROM dual UNION ALL
  SELECT 1612, 'La-Pas', 'Boliviya', 'Ulduz Otel', 'hotel', NULL, 'Vağzal küçəsi 9, La-Pas', '75 AZN / gecə' FROM dual UNION ALL
  SELECT 1613, 'La-Pas', 'Boliviya', 'Məhəllə Marketi', 'market', NULL, 'Bazar küçəsi 29, La-Pas', 'Hər gün 08:00–22:00' FROM dual UNION ALL
  SELECT 1614, 'Montevideo', 'Uruqvay', 'Salvo sarayı', 'landmark', 'clock_tower', 'Montevideo, Uruqvay', NULL FROM dual UNION ALL
  SELECT 1615, 'Montevideo', 'Uruqvay', 'Dalğa Otel', 'hotel', NULL, 'Mərkəzi küçə 26, Montevideo', '220 AZN / gecə' FROM dual UNION ALL
  SELECT 1616, 'Montevideo', 'Uruqvay', 'Ulduz Otel', 'hotel', NULL, 'Vağzal küçəsi 17, Montevideo', '115 AZN / gecə' FROM dual UNION ALL
  SELECT 1617, 'Montevideo', 'Uruqvay', 'Məhəllə Marketi', 'market', NULL, 'Bazar küçəsi 23, Montevideo', 'Hər gün 08:00–22:00' FROM dual UNION ALL
  SELECT 1618, 'Asunson', 'Paraqvay', 'Qəhrəmanlar Panteonu', 'landmark', 'dome', 'Asunson, Paraqvay', NULL FROM dual UNION ALL
  SELECT 1619, 'Asunson', 'Paraqvay', 'Körpü Otel', 'hotel', NULL, 'Mərkəzi küçə 46, Asunson', '135 AZN / gecə' FROM dual UNION ALL
  SELECT 1620, 'Asunson', 'Paraqvay', 'Kompas Otel', 'hotel', NULL, 'Vağzal küçəsi 33, Asunson', '100 AZN / gecə' FROM dual UNION ALL
  SELECT 1621, 'Asunson', 'Paraqvay', 'Məhəllə Marketi', 'market', NULL, 'Bazar küçəsi 72, Asunson', 'Hər gün 08:00–22:00' FROM dual UNION ALL
  SELECT 1622, 'Sidney', 'Avstraliya', 'Sidney Opera Teatrı', 'landmark', 'opera_sails', 'Sidney, Avstraliya', NULL FROM dual UNION ALL
  SELECT 1623, 'Sidney', 'Avstraliya', 'Harbor körpüsü', 'landmark', 'bridge', 'Sidney, Avstraliya', NULL FROM dual UNION ALL
  SELECT 1624, 'Sidney', 'Avstraliya', 'Sahil Otel', 'hotel', NULL, 'Mərkəzi küçə 4, Sidney', '380 AZN / gecə' FROM dual UNION ALL
  SELECT 1625, 'Sidney', 'Avstraliya', 'Tranzit Otel', 'hotel', NULL, 'Vağzal küçəsi 25, Sidney', '215 AZN / gecə' FROM dual UNION ALL
  SELECT 1626, 'Sidney', 'Avstraliya', 'Ləzzət Bistro', 'restaurant', NULL, 'Bazar küçəsi 27, Sidney', '50 AZN / nəfər' FROM dual UNION ALL
  SELECT 1627, 'Sidney', 'Avstraliya', 'Məhəllə Marketi', 'market', NULL, 'Bazar küçəsi 41, Sidney', 'Hər gün 08:00–22:00' FROM dual UNION ALL
  SELECT 1628, 'Melburn', 'Avstraliya', 'Flinders-Strit vağzalı', 'landmark', 'dome', 'Melburn, Avstraliya', NULL FROM dual UNION ALL
  SELECT 1629, 'Melburn', 'Avstraliya', 'Çayqırağı Otel', 'hotel', NULL, 'Mərkəzi küçə 38, Melburn', '390 AZN / gecə' FROM dual UNION ALL
  SELECT 1630, 'Melburn', 'Avstraliya', 'Ulduz Otel', 'hotel', NULL, 'Vağzal küçəsi 33, Melburn', '215 AZN / gecə' FROM dual UNION ALL
  SELECT 1631, 'Melburn', 'Avstraliya', 'Məhəllə Marketi', 'market', NULL, 'Bazar küçəsi 69, Melburn', 'Hər gün 08:00–22:00' FROM dual UNION ALL
  SELECT 1632, 'Brisben', 'Avstraliya', 'Stori körpüsü', 'landmark', 'bridge', 'Brisben, Avstraliya', NULL FROM dual UNION ALL
  SELECT 1633, 'Brisben', 'Avstraliya', 'Çayqırağı Otel', 'hotel', NULL, 'Mərkəzi küçə 38, Brisben', '390 AZN / gecə' FROM dual UNION ALL
  SELECT 1634, 'Brisben', 'Avstraliya', 'Ulduz Otel', 'hotel', NULL, 'Vağzal küçəsi 20, Brisben', '195 AZN / gecə' FROM dual UNION ALL
  SELECT 1635, 'Brisben', 'Avstraliya', 'Səbət Market', 'market', NULL, 'Bazar küçəsi 24, Brisben', 'Hər gün 08:00–22:00' FROM dual UNION ALL
  SELECT 1636, 'Pert', 'Avstraliya', 'Zəng qülləsi', 'landmark', 'clock_tower', 'Pert, Avstraliya', NULL FROM dual UNION ALL
  SELECT 1637, 'Pert', 'Avstraliya', 'Körpü Otel', 'hotel', NULL, 'Mərkəzi küçə 26, Pert', '315 AZN / gecə' FROM dual UNION ALL
  SELECT 1638, 'Pert', 'Avstraliya', 'Ulduz Otel', 'hotel', NULL, 'Vağzal küçəsi 17, Pert', '195 AZN / gecə' FROM dual UNION ALL
  SELECT 1639, 'Pert', 'Avstraliya', 'Məhəllə Marketi', 'market', NULL, 'Bazar küçəsi 33, Pert', 'Hər gün 08:00–22:00' FROM dual UNION ALL
  SELECT 1640, 'Adelaida', 'Avstraliya', 'Müqəddəs Pyotr kafedralı', 'landmark', 'cathedral', 'Adelaida, Avstraliya', NULL FROM dual UNION ALL
  SELECT 1641, 'Adelaida', 'Avstraliya', 'Mavi Körfəz Otel', 'hotel', NULL, 'Mərkəzi küçə 58, Adelaida', '360 AZN / gecə' FROM dual UNION ALL
  SELECT 1642, 'Adelaida', 'Avstraliya', 'Kompas Otel', 'hotel', NULL, 'Vağzal küçəsi 33, Adelaida', '260 AZN / gecə' FROM dual UNION ALL
  SELECT 1643, 'Adelaida', 'Avstraliya', 'Məhəllə Marketi', 'market', NULL, 'Bazar küçəsi 10, Adelaida', 'Hər gün 08:00–22:00' FROM dual UNION ALL
  SELECT 1644, 'Kanberra', 'Avstraliya', 'Avstraliya parlamenti', 'landmark', 'monument', 'Kanberra, Avstraliya', NULL FROM dual UNION ALL
  SELECT 1645, 'Kanberra', 'Avstraliya', 'Meydan Otel', 'hotel', NULL, 'Mərkəzi küçə 50, Kanberra', '275 AZN / gecə' FROM dual UNION ALL
  SELECT 1646, 'Kanberra', 'Avstraliya', 'Ulduz Otel', 'hotel', NULL, 'Vağzal küçəsi 33, Kanberra', '260 AZN / gecə' FROM dual UNION ALL
  SELECT 1647, 'Kanberra', 'Avstraliya', 'Səbət Market', 'market', NULL, 'Bazar küçəsi 67, Kanberra', 'Hər gün 08:00–22:00' FROM dual UNION ALL
  SELECT 1648, 'Qold-Kost', 'Avstraliya', 'Q1 qülləsi', 'landmark', 'skyscraper', 'Qold-Kost, Avstraliya', NULL FROM dual UNION ALL
  SELECT 1649, 'Qold-Kost', 'Avstraliya', 'Dalğa Otel', 'hotel', NULL, 'Mərkəzi küçə 18, Qold-Kost', '335 AZN / gecə' FROM dual UNION ALL
  SELECT 1650, 'Qold-Kost', 'Avstraliya', 'Gündəlik Market', 'market', NULL, 'Bazar küçəsi 61, Qold-Kost', 'Hər gün 08:00–22:00' FROM dual UNION ALL
  SELECT 1651, 'Oklend', 'Yeni Zelandiya', 'Skay qülləsi', 'landmark', 'tv_tower', 'Oklend, Yeni Zelandiya', NULL FROM dual UNION ALL
  SELECT 1652, 'Oklend', 'Yeni Zelandiya', 'Mavi Körfəz Otel', 'hotel', NULL, 'Mərkəzi küçə 10, Oklend', '340 AZN / gecə' FROM dual UNION ALL
  SELECT 1653, 'Oklend', 'Yeni Zelandiya', 'Səbət Market', 'market', NULL, 'Bazar küçəsi 33, Oklend', 'Hər gün 08:00–22:00' FROM dual UNION ALL
  SELECT 1654, 'Vellinqton', 'Yeni Zelandiya', 'Parlament binası', 'landmark', 'modern_museum', 'Vellinqton, Yeni Zelandiya', NULL FROM dual UNION ALL
  SELECT 1655, 'Vellinqton', 'Yeni Zelandiya', 'Sahil Otel', 'hotel', NULL, 'Mərkəzi küçə 2, Vellinqton', '290 AZN / gecə' FROM dual UNION ALL
  SELECT 1656, 'Vellinqton', 'Yeni Zelandiya', 'Kompas Otel', 'hotel', NULL, 'Vağzal küçəsi 9, Vellinqton', '225 AZN / gecə' FROM dual UNION ALL
  SELECT 1657, 'Vellinqton', 'Yeni Zelandiya', 'Səbət Market', 'market', NULL, 'Bazar küçəsi 66, Vellinqton', 'Hər gün 08:00–22:00' FROM dual UNION ALL
  SELECT 1658, 'Kraystçörç', 'Yeni Zelandiya', 'Kraystçörç kafedralı', 'landmark', 'cathedral', 'Kraystçörç, Yeni Zelandiya', NULL FROM dual UNION ALL
  SELECT 1659, 'Kraystçörç', 'Yeni Zelandiya', 'Sahil Otel', 'hotel', NULL, 'Mərkəzi küçə 38, Kraystçörç', '320 AZN / gecə' FROM dual UNION ALL
  SELECT 1660, 'Kraystçörç', 'Yeni Zelandiya', 'Kompas Otel', 'hotel', NULL, 'Vağzal küçəsi 1, Kraystçörç', '210 AZN / gecə' FROM dual UNION ALL
  SELECT 1661, 'Kraystçörç', 'Yeni Zelandiya', 'Səbət Market', 'market', NULL, 'Bazar küçəsi 72, Kraystçörç', 'Hər gün 08:00–22:00' FROM dual UNION ALL
  SELECT 1662, 'Suva', 'Fici', 'Hökumət binası', 'landmark', 'clock_tower', 'Suva, Fici', NULL FROM dual UNION ALL
  SELECT 1663, 'Suva', 'Fici', 'Dalğa Otel', 'hotel', NULL, 'Mərkəzi küçə 11, Suva', '245 AZN / gecə' FROM dual UNION ALL
  SELECT 1664, 'Suva', 'Fici', 'Dad Restoranı', 'restaurant', NULL, 'Bazar küçəsi 49, Suva', '45 AZN / nəfər' FROM dual UNION ALL
  SELECT 1665, 'Suva', 'Fici', 'Məhəllə Marketi', 'market', NULL, 'Bazar küçəsi 38, Suva', 'Hər gün 08:00–22:00' FROM dual UNION ALL
  SELECT 1666, 'Port-Morsbi', 'Papua-Yeni Qvineya', 'Parlament evi', 'landmark', 'modern_museum', 'Port-Morsbi, Papua-Yeni Qvineya', NULL FROM dual UNION ALL
  SELECT 1667, 'Port-Morsbi', 'Papua-Yeni Qvineya', 'Mavi Körfəz Otel', 'hotel', NULL, 'Mərkəzi küçə 58, Port-Morsbi', '230 AZN / gecə' FROM dual UNION ALL
  SELECT 1668, 'Port-Morsbi', 'Papua-Yeni Qvineya', 'Gündəlik Market', 'market', NULL, 'Bazar küçəsi 68, Port-Morsbi', 'Hər gün 08:00–22:00' FROM dual UNION ALL
  SELECT 1669, 'Numea', 'Yeni Kaledoniya', 'Müqəddəs Yusif kafedralı', 'landmark', 'cathedral', 'Numea, Yeni Kaledoniya', NULL FROM dual UNION ALL
  SELECT 1670, 'Numea', 'Yeni Kaledoniya', 'Mavi Körfəz Otel', 'hotel', NULL, 'Mərkəzi küçə 30, Numea', '225 AZN / gecə' FROM dual UNION ALL
  SELECT 1671, 'Numea', 'Yeni Kaledoniya', 'Dad Restoranı', 'restaurant', NULL, 'Bazar küçəsi 39, Numea', '50 AZN / nəfər' FROM dual UNION ALL
  SELECT 1672, 'Numea', 'Yeni Kaledoniya', 'Məhəllə Marketi', 'market', NULL, 'Bazar küçəsi 53, Numea', 'Hər gün 08:00–22:00' FROM dual UNION ALL
  SELECT 1673, 'Papeete', 'Fransa Polineziyası', 'Papeete kafedralı', 'landmark', 'church', 'Papeete, Fransa Polineziyası', NULL FROM dual UNION ALL
  SELECT 1674, 'Papeete', 'Fransa Polineziyası', 'Sahil Otel', 'hotel', NULL, 'Mərkəzi küçə 14, Papeete', '385 AZN / gecə' FROM dual UNION ALL
  SELECT 1675, 'Papeete', 'Fransa Polineziyası', 'Tranzit Otel', 'hotel', NULL, 'Vağzal küçəsi 33, Papeete', '265 AZN / gecə' FROM dual UNION ALL
  SELECT 1676, 'Papeete', 'Fransa Polineziyası', 'Süfrə Restoranı', 'restaurant', NULL, 'Bazar küçəsi 13, Papeete', '70 AZN / nəfər' FROM dual UNION ALL
  SELECT 1677, 'Papeete', 'Fransa Polineziyası', 'Gündəlik Market', 'market', NULL, 'Bazar küçəsi 71, Papeete', 'Hər gün 08:00–22:00' FROM dual
) n
JOIN cities d ON d.city = n.city AND d.country = n.country
WHERE NOT EXISTS (SELECT 1 FROM places p WHERE p.city_id = d.id AND LOWER(p.name) = LOWER(n.name))
ORDER BY n.seq;

COMMIT;
