-- Dünya və Azərbaycan şəhərləri: 425 şəhər (399 xarici, 26 Azərbaycan).
-- setup.py bu faylı özü icra edir. SQL Developer-də də olar: EZAMIYYET istifadəçisi ilə F5.
-- Koordinat və əhali: GeoNames (geonames.org, CC BY 4.0). Heç nə silinmir.
-- MERGE: şəhər artıq varsa, yalnız səhnə məlumatı yazılır (koordinatı və məkanları dəyişmir),
-- yoxdursa, əlavə olunur. Ona görə faylı təkrar icra etmək təhlükəsizdir.
-- terrain: coast, river, mountain, desert, plain. scene_style: azeri, euro, nordic, medit, east, india, asia, modern, tropic.

-- Asiya
MERGE INTO cities d
USING (
  SELECT 'Bakı' AS city, 'Azərbaycan' AS country, 40.3777 AS latitude, 49.892 AS longitude, 'Asiya' AS continent, 1116513 AS population, 'azeri' AS scene_style, 'coast' AS terrain FROM dual UNION ALL
  SELECT 'Sumqayıt', 'Azərbaycan', 40.5897, 49.6686, 'Asiya', 265150, 'azeri', 'coast' FROM dual UNION ALL
  SELECT 'Gəncə', 'Azərbaycan', 40.6828, 46.3606, 'Asiya', 313300, 'azeri', 'river' FROM dual UNION ALL
  SELECT 'Şəki', 'Azərbaycan', 41.1919, 47.1706, 'Asiya', 63000, 'azeri', 'mountain' FROM dual UNION ALL
  SELECT 'Lənkəran', 'Azərbaycan', 38.7543, 48.8506, 'Asiya', 240300, 'azeri', 'coast' FROM dual UNION ALL
  SELECT 'Quba', 'Azərbaycan', 41.3611, 48.5134, 'Asiya', 22405, 'azeri', 'mountain' FROM dual UNION ALL
  SELECT 'Mingəçevir', 'Azərbaycan', 40.764, 47.0595, 'Asiya', 95453, 'azeri', 'river' FROM dual UNION ALL
  SELECT 'Şuşa', 'Azərbaycan', 39.7601, 46.7499, 'Asiya', 18662, 'azeri', 'mountain' FROM dual UNION ALL
  SELECT 'Naxçıvan', 'Azərbaycan', 39.2089, 45.4122, 'Asiya', 64754, 'azeri', 'mountain' FROM dual UNION ALL
  SELECT 'Şirvan', 'Azərbaycan', 39.9378, 48.929, 'Asiya', 70220, 'azeri', 'river' FROM dual UNION ALL
  SELECT 'Xankəndi', 'Azərbaycan', 39.8177, 46.7528, 'Asiya', 53100, 'azeri', 'mountain' FROM dual UNION ALL
  SELECT 'Yevlax', 'Azərbaycan', 40.6183, 47.1501, 'Asiya', 127400, 'azeri', 'river' FROM dual UNION ALL
  SELECT 'Şamaxı', 'Azərbaycan', 40.6314, 48.6414, 'Asiya', 29403, 'azeri', 'mountain' FROM dual UNION ALL
  SELECT 'Qəbələ', 'Azərbaycan', 40.9825, 47.8491, 'Asiya', 11867, 'azeri', 'mountain' FROM dual UNION ALL
  SELECT 'Zaqatala', 'Azərbaycan', 41.6316, 46.6448, 'Asiya', 18277, 'azeri', 'mountain' FROM dual UNION ALL
  SELECT 'Qusar', 'Azərbaycan', 41.4275, 48.4302, 'Asiya', 16022, 'azeri', 'mountain' FROM dual UNION ALL
  SELECT 'Qazax', 'Azərbaycan', 41.0925, 45.3656, 'Asiya', 18903, 'azeri', 'river' FROM dual UNION ALL
  SELECT 'Ağdam', 'Azərbaycan', 39.991, 46.9274, 'Asiya', 39451, 'azeri', 'plain' FROM dual UNION ALL
  SELECT 'Füzuli', 'Azərbaycan', 39.6009, 47.1453, 'Asiya', 26765, 'azeri', 'plain' FROM dual UNION ALL
  SELECT 'Astara', 'Azərbaycan', 38.456, 48.875, 'Asiya', 15190, 'azeri', 'coast' FROM dual UNION ALL
  SELECT 'Bərdə', 'Azərbaycan', 40.3758, 47.1262, 'Asiya', 37372, 'azeri', 'river' FROM dual UNION ALL
  SELECT 'Göyçay', 'Azərbaycan', 40.6506, 47.7422, 'Asiya', 35348, 'azeri', 'river' FROM dual UNION ALL
  SELECT 'Ordubad', 'Azərbaycan', 38.9096, 46.0227, 'Asiya', 9781, 'azeri', 'mountain' FROM dual UNION ALL
  SELECT 'Xaçmaz', 'Azərbaycan', 41.4643, 48.8056, 'Asiya', 37175, 'azeri', 'plain' FROM dual UNION ALL
  SELECT 'Masallı', 'Azərbaycan', 39.0353, 48.6654, 'Asiya', 9604, 'azeri', 'mountain' FROM dual UNION ALL
  SELECT 'Salyan', 'Azərbaycan', 39.5962, 48.9848, 'Asiya', 36555, 'azeri', 'river' FROM dual UNION ALL
  SELECT 'İstanbul', 'Türkiyə', 41.0138, 28.9497, 'Asiya', 14804116, 'medit', 'coast' FROM dual UNION ALL
  SELECT 'Ankara', 'Türkiyə', 39.9199, 32.8543, 'Asiya', 3517182, 'medit', 'plain' FROM dual UNION ALL
  SELECT 'İzmir', 'Türkiyə', 38.4127, 27.1384, 'Asiya', 2500603, 'medit', 'coast' FROM dual UNION ALL
  SELECT 'Antalya', 'Türkiyə', 36.9081, 30.6956, 'Asiya', 758188, 'medit', 'coast' FROM dual UNION ALL
  SELECT 'Bursa', 'Türkiyə', 40.1956, 29.0601, 'Asiya', 1412701, 'medit', 'mountain' FROM dual UNION ALL
  SELECT 'Adana', 'Türkiyə', 36.9862, 35.3253, 'Asiya', 1248988, 'medit', 'river' FROM dual UNION ALL
  SELECT 'Konya', 'Türkiyə', 37.8713, 32.4846, 'Asiya', 875530, 'medit', 'plain' FROM dual UNION ALL
  SELECT 'Trabzon', 'Türkiyə', 41.005, 39.7269, 'Asiya', 244083, 'medit', 'coast' FROM dual UNION ALL
  SELECT 'Qars', 'Türkiyə', 40.5983, 43.0855, 'Asiya', 77486, 'medit', 'mountain' FROM dual UNION ALL
  SELECT 'Ərzurum', 'Türkiyə', 39.9086, 41.2769, 'Asiya', 420691, 'medit', 'mountain' FROM dual UNION ALL
  SELECT 'Qaziantep', 'Türkiyə', 37.0594, 37.3825, 'Asiya', 1065975, 'medit', 'plain' FROM dual UNION ALL
  SELECT 'Tbilisi', 'Gürcüstan', 41.6941, 44.8337, 'Asiya', 1049498, 'medit', 'mountain' FROM dual UNION ALL
  SELECT 'Batumi', 'Gürcüstan', 41.6423, 41.6339, 'Asiya', 121806, 'medit', 'coast' FROM dual UNION ALL
  SELECT 'Kutaisi', 'Gürcüstan', 42.2679, 42.6946, 'Asiya', 178338, 'medit', 'river' FROM dual UNION ALL
  SELECT 'Nikosiya', 'Kipr', 35.1753, 33.3642, 'Asiya', 200452, 'medit', 'plain' FROM dual UNION ALL
  SELECT 'Limassol', 'Kipr', 34.6841, 33.0379, 'Asiya', 154000, 'medit', 'coast' FROM dual UNION ALL
  SELECT 'Yekaterinburq', 'Rusiya', 56.8519, 60.6122, 'Asiya', 1349772, 'euro', 'plain' FROM dual UNION ALL
  SELECT 'Novosibirsk', 'Rusiya', 55.0415, 82.9346, 'Asiya', 1419007, 'euro', 'river' FROM dual UNION ALL
  SELECT 'Vladivostok', 'Rusiya', 43.1056, 131.8735, 'Asiya', 587022, 'euro', 'coast' FROM dual UNION ALL
  SELECT 'Tehran', 'İran', 35.6944, 51.4215, 'Asiya', 7153309, 'east', 'mountain' FROM dual UNION ALL
  SELECT 'Təbriz', 'İran', 38.08, 46.2919, 'Asiya', 1424641, 'east', 'mountain' FROM dual UNION ALL
  SELECT 'Ərdəbil', 'İran', 38.2498, 48.2933, 'Asiya', 410753, 'east', 'mountain' FROM dual UNION ALL
  SELECT 'İsfahan', 'İran', 32.6525, 51.6746, 'Asiya', 1547164, 'east', 'desert' FROM dual UNION ALL
  SELECT 'Şiraz', 'İran', 29.6103, 52.5311, 'Asiya', 1249942, 'east', 'mountain' FROM dual UNION ALL
  SELECT 'Məşhəd', 'İran', 36.3156, 59.568, 'Asiya', 2307177, 'east', 'desert' FROM dual UNION ALL
  SELECT 'Urmiya', 'İran', 37.5527, 45.0761, 'Asiya', 577307, 'east', 'plain' FROM dual UNION ALL
  SELECT 'Zəncan', 'İran', 36.6764, 48.4963, 'Asiya', 357471, 'east', 'mountain' FROM dual UNION ALL
  SELECT 'Rəşt', 'İran', 37.2761, 49.5886, 'Asiya', 594590, 'east', 'coast' FROM dual UNION ALL
  SELECT 'Bağdad', 'İraq', 33.3406, 44.4009, 'Asiya', 7216000, 'east', 'river' FROM dual UNION ALL
  SELECT 'Ərbil', 'İraq', 36.1833, 44.0119, 'Asiya', 932800, 'east', 'plain' FROM dual UNION ALL
  SELECT 'Kərbəla', 'İraq', 32.616, 44.0249, 'Asiya', 434450, 'east', 'desert' FROM dual UNION ALL
  SELECT 'Nəcəf', 'İraq', 32.0259, 44.3462, 'Asiya', 482576, 'east', 'desert' FROM dual UNION ALL
  SELECT 'Ər-Riyad', 'Səudiyyə Ərəbistanı', 24.6877, 46.7219, 'Asiya', 4205961, 'east', 'desert' FROM dual UNION ALL
  SELECT 'Ciddə', 'Səudiyyə Ərəbistanı', 21.4901, 39.1862, 'Asiya', 2867446, 'east', 'coast' FROM dual UNION ALL
  SELECT 'Məkkə', 'Səudiyyə Ərəbistanı', 21.4266, 39.8256, 'Asiya', 1323624, 'east', 'desert' FROM dual UNION ALL
  SELECT 'Mədinə', 'Səudiyyə Ərəbistanı', 24.4686, 39.6142, 'Asiya', 1300000, 'east', 'desert' FROM dual UNION ALL
  SELECT 'Dubay', 'BƏƏ', 25.0772, 55.3093, 'Asiya', 2956587, 'modern', 'coast' FROM dual UNION ALL
  SELECT 'Əbu-Dabi', 'BƏƏ', 24.4512, 54.397, 'Asiya', 603492, 'modern', 'coast' FROM dual UNION ALL
  SELECT 'Şarja', 'BƏƏ', 25.3374, 55.4121, 'Asiya', 1324473, 'modern', 'coast' FROM dual UNION ALL
  SELECT 'Doha', 'Qətər', 25.2855, 51.531, 'Asiya', 344939, 'modern', 'coast' FROM dual UNION ALL
  SELECT 'Əl-Küveyt', 'Küveyt', 29.3697, 47.9783, 'Asiya', 60064, 'modern', 'coast' FROM dual UNION ALL
  SELECT 'Manama', 'Bəhreyn', 26.2279, 50.5857, 'Asiya', 147074, 'modern', 'coast' FROM dual UNION ALL
  SELECT 'Məsqət', 'Oman', 23.5841, 58.4078, 'Asiya', 797000, 'east', 'coast' FROM dual UNION ALL
  SELECT 'Səna', 'Yəmən', 15.3547, 44.2067, 'Asiya', 1937451, 'east', 'mountain' FROM dual UNION ALL
  SELECT 'Əmman', 'İordaniya', 31.9552, 35.945, 'Asiya', 1275857, 'east', 'mountain' FROM dual UNION ALL
  SELECT 'Beyrut', 'Livan', 33.8933, 35.5016, 'Asiya', 1916100, 'medit', 'coast' FROM dual UNION ALL
  SELECT 'Dəməşq', 'Suriya', 33.5102, 36.2913, 'Asiya', 1569394, 'east', 'desert' FROM dual UNION ALL
  SELECT 'Hələb', 'Suriya', 36.2012, 37.1612, 'Asiya', 1602264, 'east', 'plain' FROM dual UNION ALL
  SELECT 'Təl-Əviv', 'İsrail', 32.0809, 34.7806, 'Asiya', 432892, 'modern', 'coast' FROM dual UNION ALL
  SELECT 'Hayfa', 'İsrail', 32.8184, 34.9885, 'Asiya', 267300, 'modern', 'coast' FROM dual UNION ALL
  SELECT 'Almatı', 'Qazaxıstan', 43.2567, 76.9286, 'Asiya', 2000900, 'modern', 'mountain' FROM dual UNION ALL
  SELECT 'Astana', 'Qazaxıstan', 51.1801, 71.446, 'Asiya', 345604, 'modern', 'plain' FROM dual UNION ALL
  SELECT 'Aktau', 'Qazaxıstan', 43.65, 51.1667, 'Asiya', 147443, 'modern', 'coast' FROM dual UNION ALL
  SELECT 'Türküstan', 'Qazaxıstan', 43.2973, 68.2518, 'Asiya', 97360, 'modern', 'desert' FROM dual
) n
ON (LOWER(d.city) = LOWER(n.city) AND LOWER(d.country) = LOWER(n.country))
WHEN MATCHED THEN UPDATE SET d.continent = n.continent, d.population = n.population, d.scene_style = n.scene_style, d.terrain = n.terrain
WHEN NOT MATCHED THEN INSERT (city, country, latitude, longitude, continent, population, scene_style, terrain)
  VALUES (n.city, n.country, n.latitude, n.longitude, n.continent, n.population, n.scene_style, n.terrain);

-- Asiya
MERGE INTO cities d
USING (
  SELECT 'Daşkənd' AS city, 'Özbəkistan' AS country, 41.2647 AS latitude, 69.2163 AS longitude, 'Asiya' AS continent, 1978028 AS population, 'east' AS scene_style, 'plain' AS terrain FROM dual UNION ALL
  SELECT 'Səmərqənd', 'Özbəkistan', 39.6542, 66.9597, 'Asiya', 319366, 'east', 'desert' FROM dual UNION ALL
  SELECT 'Buxara', 'Özbəkistan', 39.7747, 64.4286, 'Asiya', 247644, 'east', 'desert' FROM dual UNION ALL
  SELECT 'Xivə', 'Özbəkistan', 41.3783, 60.3639, 'Asiya', 55567, 'east', 'desert' FROM dual UNION ALL
  SELECT 'Aşqabad', 'Türkmənistan', 37.95, 58.3833, 'Asiya', 727700, 'east', 'desert' FROM dual UNION ALL
  SELECT 'Bişkek', 'Qırğızıstan', 42.87, 74.59, 'Asiya', 900000, 'east', 'mountain' FROM dual UNION ALL
  SELECT 'Oş', 'Qırğızıstan', 40.5283, 72.7985, 'Asiya', 200000, 'east', 'mountain' FROM dual UNION ALL
  SELECT 'Düşənbə', 'Tacikistan', 38.5358, 68.779, 'Asiya', 679400, 'east', 'mountain' FROM dual UNION ALL
  SELECT 'Kabil', 'Əfqanıstan', 34.5281, 69.1723, 'Asiya', 3043532, 'east', 'mountain' FROM dual UNION ALL
  SELECT 'İslamabad', 'Pakistan', 33.7215, 73.0433, 'Asiya', 601600, 'india', 'mountain' FROM dual UNION ALL
  SELECT 'Kəraçi', 'Pakistan', 24.8608, 67.0104, 'Asiya', 11624219, 'india', 'coast' FROM dual UNION ALL
  SELECT 'Lahor', 'Pakistan', 31.558, 74.3507, 'Asiya', 6310888, 'india', 'plain' FROM dual UNION ALL
  SELECT 'Dehli', 'Hindistan', 28.6519, 77.2315, 'Asiya', 10927986, 'india', 'plain' FROM dual UNION ALL
  SELECT 'Mumbay', 'Hindistan', 19.0728, 72.8826, 'Asiya', 12691836, 'india', 'coast' FROM dual UNION ALL
  SELECT 'Aqra', 'Hindistan', 27.1833, 78.0167, 'Asiya', 1430055, 'india', 'river' FROM dual UNION ALL
  SELECT 'Banqalor', 'Hindistan', 12.9719, 77.5937, 'Asiya', 5104047, 'india', 'plain' FROM dual UNION ALL
  SELECT 'Kəlküttə', 'Hindistan', 22.5626, 88.363, 'Asiya', 4631392, 'india', 'river' FROM dual UNION ALL
  SELECT 'Çennay', 'Hindistan', 13.0878, 80.2785, 'Asiya', 4328063, 'india', 'coast' FROM dual UNION ALL
  SELECT 'Heydərabad', 'Hindistan', 17.384, 78.4564, 'Asiya', 3597816, 'india', 'plain' FROM dual UNION ALL
  SELECT 'Caypur', 'Hindistan', 26.9196, 75.7878, 'Asiya', 2711758, 'india', 'desert' FROM dual UNION ALL
  SELECT 'Varanasi', 'Hindistan', 25.3167, 83.0104, 'Asiya', 1164404, 'india', 'river' FROM dual UNION ALL
  SELECT 'Puna', 'Hindistan', 18.5196, 73.8554, 'Asiya', 2935744, 'india', 'plain' FROM dual UNION ALL
  SELECT 'Katmandu', 'Nepal', 27.7017, 85.3206, 'Asiya', 1442271, 'india', 'mountain' FROM dual UNION ALL
  SELECT 'Dəkkə', 'Banqladeş', 23.7104, 90.4074, 'Asiya', 10356500, 'india', 'river' FROM dual UNION ALL
  SELECT 'Kolombo', 'Şri-Lanka', 6.9355, 79.8487, 'Asiya', 648034, 'tropic', 'coast' FROM dual UNION ALL
  SELECT 'Male', 'Maldiv adaları', 4.1752, 73.5092, 'Asiya', 103693, 'tropic', 'coast' FROM dual UNION ALL
  SELECT 'Pekin', 'Çin', 39.9075, 116.3972, 'Asiya', 11716620, 'asia', 'plain' FROM dual UNION ALL
  SELECT 'Şanxay', 'Çin', 31.2222, 121.4581, 'Asiya', 22315474, 'asia', 'river' FROM dual UNION ALL
  SELECT 'Quançjou', 'Çin', 23.1167, 113.25, 'Asiya', 11071424, 'asia', 'river' FROM dual UNION ALL
  SELECT 'Şençjen', 'Çin', 22.5455, 114.0683, 'Asiya', 10358381, 'asia', 'coast' FROM dual UNION ALL
  SELECT 'Sian', 'Çin', 34.2583, 108.9286, 'Asiya', 6501190, 'asia', 'plain' FROM dual UNION ALL
  SELECT 'Çendu', 'Çin', 30.6667, 104.0667, 'Asiya', 7415590, 'asia', 'plain' FROM dual UNION ALL
  SELECT 'Uhan', 'Çin', 30.5833, 114.2667, 'Asiya', 9785388, 'asia', 'river' FROM dual UNION ALL
  SELECT 'Hançjou', 'Çin', 30.2936, 120.1614, 'Asiya', 6241971, 'asia', 'river' FROM dual UNION ALL
  SELECT 'Çuntsin', 'Çin', 29.5628, 106.5528, 'Asiya', 7457600, 'asia', 'river' FROM dual UNION ALL
  SELECT 'Nankin', 'Çin', 32.0617, 118.7778, 'Asiya', 7165292, 'asia', 'river' FROM dual UNION ALL
  SELECT 'Harbin', 'Çin', 45.75, 126.65, 'Asiya', 5878939, 'asia', 'river' FROM dual UNION ALL
  SELECT 'Urumçi', 'Çin', 43.801, 87.6005, 'Asiya', 3029372, 'asia', 'mountain' FROM dual UNION ALL
  SELECT 'Lhasa', 'Çin', 29.65, 91.1, 'Asiya', 118721, 'asia', 'mountain' FROM dual UNION ALL
  SELECT 'Honkonq', 'Çin', 22.2783, 114.1747, 'Asiya', 7012738, 'modern', 'coast' FROM dual UNION ALL
  SELECT 'Makao', 'Çin', 22.2006, 113.5461, 'Asiya', 520400, 'modern', 'coast' FROM dual UNION ALL
  SELECT 'Ulan-Bator', 'Monqolustan', 47.9077, 106.8832, 'Asiya', 844818, 'asia', 'mountain' FROM dual UNION ALL
  SELECT 'Seul', 'Cənubi Koreya', 37.566, 126.9784, 'Asiya', 10349312, 'asia', 'river' FROM dual UNION ALL
  SELECT 'Pusan', 'Cənubi Koreya', 35.1017, 129.03, 'Asiya', 3678555, 'asia', 'coast' FROM dual UNION ALL
  SELECT 'İnçxon', 'Cənubi Koreya', 37.4565, 126.7052, 'Asiya', 2628000, 'asia', 'coast' FROM dual UNION ALL
  SELECT 'Tokio', 'Yaponiya', 35.6895, 139.6917, 'Asiya', 8336599, 'asia', 'coast' FROM dual UNION ALL
  SELECT 'Osaka', 'Yaponiya', 34.6937, 135.5022, 'Asiya', 2592413, 'asia', 'coast' FROM dual UNION ALL
  SELECT 'Kioto', 'Yaponiya', 35.0211, 135.7538, 'Asiya', 1459640, 'asia', 'mountain' FROM dual UNION ALL
  SELECT 'Naqoya', 'Yaponiya', 35.1815, 136.9064, 'Asiya', 2191279, 'asia', 'coast' FROM dual UNION ALL
  SELECT 'Sapporo', 'Yaponiya', 43.0667, 141.35, 'Asiya', 1883027, 'asia', 'mountain' FROM dual UNION ALL
  SELECT 'Fukuoka', 'Yaponiya', 33.6, 130.4167, 'Asiya', 1392289, 'asia', 'coast' FROM dual UNION ALL
  SELECT 'Xirosima', 'Yaponiya', 34.4, 132.45, 'Asiya', 1143841, 'asia', 'coast' FROM dual UNION ALL
  SELECT 'Yokohama', 'Yaponiya', 35.4333, 139.65, 'Asiya', 3574443, 'asia', 'coast' FROM dual UNION ALL
  SELECT 'Kobe', 'Yaponiya', 34.6913, 135.183, 'Asiya', 1528478, 'asia', 'coast' FROM dual UNION ALL
  SELECT 'Sinqapur', 'Sinqapur', 1.2897, 103.8501, 'Asiya', 3547809, 'modern', 'coast' FROM dual UNION ALL
  SELECT 'Kuala-Lumpur', 'Malayziya', 3.1412, 101.6865, 'Asiya', 1453975, 'modern', 'plain' FROM dual UNION ALL
  SELECT 'Corctaun', 'Malayziya', 5.4112, 100.3354, 'Asiya', 300000, 'modern', 'coast' FROM dual UNION ALL
  SELECT 'Cakarta', 'İndoneziya', -6.2146, 106.8451, 'Asiya', 8540121, 'tropic', 'coast' FROM dual UNION ALL
  SELECT 'Denpasar', 'İndoneziya', -8.65, 115.2167, 'Asiya', 834881, 'tropic', 'coast' FROM dual UNION ALL
  SELECT 'Cokyakarta', 'İndoneziya', -7.8014, 110.3647, 'Asiya', 636660, 'tropic', 'mountain' FROM dual UNION ALL
  SELECT 'Banqkok', 'Tailand', 13.754, 100.5014, 'Asiya', 5104476, 'asia', 'river' FROM dual UNION ALL
  SELECT 'Pxuket', 'Tailand', 7.8906, 98.3981, 'Asiya', 89072, 'asia', 'coast' FROM dual UNION ALL
  SELECT 'Çianqmay', 'Tailand', 18.7904, 98.9847, 'Asiya', 200952, 'asia', 'mountain' FROM dual UNION ALL
  SELECT 'Hanoy', 'Vyetnam', 21.0245, 105.8412, 'Asiya', 1431270, 'asia', 'river' FROM dual UNION ALL
  SELECT 'Hoşimin', 'Vyetnam', 10.823, 106.6296, 'Asiya', 3467331, 'asia', 'river' FROM dual UNION ALL
  SELECT 'Dananq', 'Vyetnam', 16.0678, 108.2208, 'Asiya', 752493, 'asia', 'coast' FROM dual UNION ALL
  SELECT 'Pnompen', 'Kamboca', 11.5625, 104.916, 'Asiya', 1573544, 'asia', 'river' FROM dual UNION ALL
  SELECT 'Siemreap', 'Kamboca', 13.3618, 103.8606, 'Asiya', 139458, 'asia', 'plain' FROM dual UNION ALL
  SELECT 'Vyentyan', 'Laos', 17.9667, 102.6, 'Asiya', 196731, 'asia', 'river' FROM dual UNION ALL
  SELECT 'Yanqon', 'Myanma', 16.8053, 96.1561, 'Asiya', 4477638, 'asia', 'river' FROM dual UNION ALL
  SELECT 'Manila', 'Filippin', 14.6042, 120.9822, 'Asiya', 1600000, 'tropic', 'coast' FROM dual UNION ALL
  SELECT 'Sebu', 'Filippin', 10.3167, 123.8907, 'Asiya', 798634, 'tropic', 'coast' FROM dual UNION ALL
  SELECT 'Bəndər-Səri-Bəqavan', 'Bruney', 4.8903, 114.9401, 'Asiya', 64409, 'tropic', 'river' FROM dual
) n
ON (LOWER(d.city) = LOWER(n.city) AND LOWER(d.country) = LOWER(n.country))
WHEN MATCHED THEN UPDATE SET d.continent = n.continent, d.population = n.population, d.scene_style = n.scene_style, d.terrain = n.terrain
WHEN NOT MATCHED THEN INSERT (city, country, latitude, longitude, continent, population, scene_style, terrain)
  VALUES (n.city, n.country, n.latitude, n.longitude, n.continent, n.population, n.scene_style, n.terrain);

-- Avropa
MERGE INTO cities d
USING (
  SELECT 'Berlin' AS city, 'Almaniya' AS country, 52.5244 AS latitude, 13.4105 AS longitude, 'Avropa' AS continent, 3426354 AS population, 'euro' AS scene_style, 'river' AS terrain FROM dual UNION ALL
  SELECT 'Münhen', 'Almaniya', 48.1374, 11.5755, 'Avropa', 1260391, 'euro', 'river' FROM dual UNION ALL
  SELECT 'Hamburq', 'Almaniya', 53.5507, 9.993, 'Avropa', 1739117, 'euro', 'coast' FROM dual UNION ALL
  SELECT 'Frankfurt', 'Almaniya', 50.1155, 8.6842, 'Avropa', 650000, 'euro', 'river' FROM dual UNION ALL
  SELECT 'Köln', 'Almaniya', 50.9333, 6.95, 'Avropa', 963395, 'euro', 'river' FROM dual UNION ALL
  SELECT 'Düsseldorf', 'Almaniya', 51.2217, 6.7762, 'Avropa', 573057, 'euro', 'river' FROM dual UNION ALL
  SELECT 'Ştutqart', 'Almaniya', 48.7823, 9.177, 'Avropa', 589793, 'euro', 'plain' FROM dual UNION ALL
  SELECT 'Drezden', 'Almaniya', 51.0509, 13.7383, 'Avropa', 486854, 'euro', 'river' FROM dual UNION ALL
  SELECT 'Leypsiq', 'Almaniya', 51.3396, 12.3713, 'Avropa', 504971, 'euro', 'plain' FROM dual UNION ALL
  SELECT 'Hannover', 'Almaniya', 52.3705, 9.7332, 'Avropa', 515140, 'euro', 'plain' FROM dual UNION ALL
  SELECT 'Nürnberq', 'Almaniya', 49.4542, 11.0775, 'Avropa', 499237, 'euro', 'plain' FROM dual UNION ALL
  SELECT 'Bremen', 'Almaniya', 53.0758, 8.8072, 'Avropa', 546501, 'euro', 'river' FROM dual UNION ALL
  SELECT 'London', 'Böyük Britaniya', 51.5085, -0.1257, 'Avropa', 7556900, 'euro', 'river' FROM dual UNION ALL
  SELECT 'Mançester', 'Böyük Britaniya', 53.4809, -2.2374, 'Avropa', 395515, 'euro', 'plain' FROM dual UNION ALL
  SELECT 'Birminqem', 'Böyük Britaniya', 52.4814, -1.8998, 'Avropa', 984333, 'euro', 'plain' FROM dual UNION ALL
  SELECT 'Liverpul', 'Böyük Britaniya', 53.4106, -2.9779, 'Avropa', 864122, 'euro', 'coast' FROM dual UNION ALL
  SELECT 'Edinburq', 'Böyük Britaniya', 55.9521, -3.1965, 'Avropa', 464990, 'euro', 'coast' FROM dual UNION ALL
  SELECT 'Qlazqo', 'Böyük Britaniya', 55.8651, -4.2576, 'Avropa', 591620, 'euro', 'river' FROM dual UNION ALL
  SELECT 'Kardiff', 'Böyük Britaniya', 51.48, -3.18, 'Avropa', 447287, 'euro', 'coast' FROM dual UNION ALL
  SELECT 'Belfast', 'Böyük Britaniya', 54.5968, -5.9254, 'Avropa', 274770, 'euro', 'coast' FROM dual UNION ALL
  SELECT 'Bristol', 'Böyük Britaniya', 51.4552, -2.5966, 'Avropa', 617280, 'euro', 'river' FROM dual UNION ALL
  SELECT 'Lids', 'Böyük Britaniya', 53.7965, -1.5478, 'Avropa', 455123, 'euro', 'plain' FROM dual UNION ALL
  SELECT 'Oksford', 'Böyük Britaniya', 51.7522, -1.256, 'Avropa', 171380, 'euro', 'river' FROM dual UNION ALL
  SELECT 'Kembric', 'Böyük Britaniya', 52.2, 0.1167, 'Avropa', 158434, 'euro', 'river' FROM dual UNION ALL
  SELECT 'Dublin', 'İrlandiya', 53.3331, -6.2489, 'Avropa', 1024027, 'euro', 'river' FROM dual UNION ALL
  SELECT 'Kork', 'İrlandiya', 51.898, -8.4706, 'Avropa', 190384, 'euro', 'river' FROM dual UNION ALL
  SELECT 'Paris', 'Fransa', 48.8534, 2.3488, 'Avropa', 2138551, 'euro', 'river' FROM dual UNION ALL
  SELECT 'Marsel', 'Fransa', 43.297, 5.3811, 'Avropa', 794811, 'euro', 'coast' FROM dual UNION ALL
  SELECT 'Lion', 'Fransa', 45.7485, 4.8467, 'Avropa', 472317, 'euro', 'river' FROM dual UNION ALL
  SELECT 'Nitsa', 'Fransa', 43.7031, 7.2661, 'Avropa', 338620, 'euro', 'coast' FROM dual UNION ALL
  SELECT 'Tuluza', 'Fransa', 43.6043, 1.4437, 'Avropa', 433055, 'euro', 'river' FROM dual UNION ALL
  SELECT 'Bordo', 'Fransa', 44.8404, -0.5805, 'Avropa', 231844, 'euro', 'river' FROM dual UNION ALL
  SELECT 'Lill', 'Fransa', 50.633, 3.0586, 'Avropa', 228328, 'euro', 'plain' FROM dual UNION ALL
  SELECT 'Strasburq', 'Fransa', 48.5839, 7.7455, 'Avropa', 274845, 'euro', 'river' FROM dual UNION ALL
  SELECT 'Nant', 'Fransa', 47.2172, -1.5534, 'Avropa', 277269, 'euro', 'river' FROM dual UNION ALL
  SELECT 'Monpelye', 'Fransa', 43.6109, 3.8772, 'Avropa', 248252, 'euro', 'plain' FROM dual UNION ALL
  SELECT 'Monako', 'Monako', 43.7333, 7.4167, 'Avropa', 32965, 'medit', 'coast' FROM dual UNION ALL
  SELECT 'Madrid', 'İspaniya', 40.4165, -3.7026, 'Avropa', 3255944, 'medit', 'plain' FROM dual UNION ALL
  SELECT 'Barselona', 'İspaniya', 41.3888, 2.159, 'Avropa', 1621537, 'medit', 'coast' FROM dual UNION ALL
  SELECT 'Valensiya', 'İspaniya', 39.4697, -0.3774, 'Avropa', 814208, 'medit', 'coast' FROM dual UNION ALL
  SELECT 'Sevilya', 'İspaniya', 37.3828, -5.9732, 'Avropa', 703206, 'medit', 'river' FROM dual UNION ALL
  SELECT 'Bilbao', 'İspaniya', 43.2627, -2.9253, 'Avropa', 354860, 'medit', 'river' FROM dual UNION ALL
  SELECT 'Malaqa', 'İspaniya', 36.7202, -4.4203, 'Avropa', 568305, 'medit', 'coast' FROM dual UNION ALL
  SELECT 'Saraqosa', 'İspaniya', 41.6561, -0.8773, 'Avropa', 674317, 'medit', 'river' FROM dual UNION ALL
  SELECT 'Qranada', 'İspaniya', 37.1882, -3.6067, 'Avropa', 234325, 'medit', 'mountain' FROM dual UNION ALL
  SELECT 'Palma', 'İspaniya', 39.5694, 2.6502, 'Avropa', 401270, 'medit', 'coast' FROM dual UNION ALL
  SELECT 'Lissabon', 'Portuqaliya', 38.7167, -9.1333, 'Avropa', 517802, 'medit', 'coast' FROM dual UNION ALL
  SELECT 'Portu', 'Portuqaliya', 41.1496, -8.611, 'Avropa', 249633, 'medit', 'river' FROM dual UNION ALL
  SELECT 'Roma', 'İtaliya', 41.8919, 12.5113, 'Avropa', 2318895, 'medit', 'river' FROM dual UNION ALL
  SELECT 'Milan', 'İtaliya', 45.4643, 9.1895, 'Avropa', 1236837, 'medit', 'plain' FROM dual UNION ALL
  SELECT 'Venesiya', 'İtaliya', 45.4371, 12.3326, 'Avropa', 51298, 'medit', 'coast' FROM dual UNION ALL
  SELECT 'Florensiya', 'İtaliya', 43.7792, 11.2463, 'Avropa', 349296, 'medit', 'river' FROM dual UNION ALL
  SELECT 'Neapol', 'İtaliya', 40.8522, 14.2681, 'Avropa', 959470, 'medit', 'coast' FROM dual UNION ALL
  SELECT 'Turin', 'İtaliya', 45.0705, 7.6868, 'Avropa', 870456, 'medit', 'river' FROM dual UNION ALL
  SELECT 'Bolonya', 'İtaliya', 44.4938, 11.3387, 'Avropa', 366133, 'medit', 'plain' FROM dual UNION ALL
  SELECT 'Genuya', 'İtaliya', 44.4048, 8.9444, 'Avropa', 580223, 'medit', 'coast' FROM dual UNION ALL
  SELECT 'Palermo', 'İtaliya', 38.132, 13.3356, 'Avropa', 648260, 'medit', 'coast' FROM dual UNION ALL
  SELECT 'Piza', 'İtaliya', 43.7085, 10.4036, 'Avropa', 77007, 'medit', 'river' FROM dual UNION ALL
  SELECT 'Verona', 'İtaliya', 45.4299, 10.9844, 'Avropa', 219103, 'medit', 'river' FROM dual UNION ALL
  SELECT 'Bari', 'İtaliya', 41.1207, 16.8698, 'Avropa', 277387, 'medit', 'coast' FROM dual UNION ALL
  SELECT 'San-Marino', 'San-Marino', 43.9367, 12.4464, 'Avropa', 4500, 'medit', 'mountain' FROM dual UNION ALL
  SELECT 'Valletta', 'Malta', 35.8997, 14.5148, 'Avropa', 6794, 'medit', 'coast' FROM dual UNION ALL
  SELECT 'Sürix', 'İsveçrə', 47.3667, 8.55, 'Avropa', 341730, 'euro', 'river' FROM dual UNION ALL
  SELECT 'Cenevrə', 'İsveçrə', 46.2022, 6.1457, 'Avropa', 183981, 'euro', 'river' FROM dual UNION ALL
  SELECT 'Bazel', 'İsveçrə', 47.5584, 7.5733, 'Avropa', 164488, 'euro', 'river' FROM dual UNION ALL
  SELECT 'Bern', 'İsveçrə', 46.9481, 7.4474, 'Avropa', 121631, 'euro', 'river' FROM dual UNION ALL
  SELECT 'Lozanna', 'İsveçrə', 46.516, 6.6328, 'Avropa', 116751, 'euro', 'mountain' FROM dual UNION ALL
  SELECT 'Vyana', 'Avstriya', 48.2085, 16.3721, 'Avropa', 1691468, 'euro', 'river' FROM dual UNION ALL
  SELECT 'Zalsburq', 'Avstriya', 47.7994, 13.044, 'Avropa', 153377, 'euro', 'mountain' FROM dual UNION ALL
  SELECT 'Qrats', 'Avstriya', 47.0667, 15.45, 'Avropa', 222326, 'euro', 'river' FROM dual UNION ALL
  SELECT 'İnsbruk', 'Avstriya', 47.2627, 11.3945, 'Avropa', 132493, 'euro', 'mountain' FROM dual UNION ALL
  SELECT 'Amsterdam', 'Niderland', 52.374, 4.8897, 'Avropa', 741636, 'euro', 'river' FROM dual UNION ALL
  SELECT 'Rotterdam', 'Niderland', 51.9225, 4.4792, 'Avropa', 598199, 'euro', 'river' FROM dual UNION ALL
  SELECT 'Haaqa', 'Niderland', 52.0767, 4.2986, 'Avropa', 474292, 'euro', 'coast' FROM dual UNION ALL
  SELECT 'Utrext', 'Niderland', 52.0908, 5.1222, 'Avropa', 290529, 'euro', 'river' FROM dual UNION ALL
  SELECT 'Eyndhoven', 'Niderland', 51.4408, 5.4778, 'Avropa', 209620, 'euro', 'plain' FROM dual UNION ALL
  SELECT 'Brüssel', 'Belçika', 50.8505, 4.3488, 'Avropa', 1019022, 'euro', 'plain' FROM dual UNION ALL
  SELECT 'Antverpen', 'Belçika', 51.2205, 4.4003, 'Avropa', 459805, 'euro', 'river' FROM dual UNION ALL
  SELECT 'Brügge', 'Belçika', 51.2089, 3.2242, 'Avropa', 116709, 'euro', 'river' FROM dual UNION ALL
  SELECT 'Gent', 'Belçika', 51.05, 3.7167, 'Avropa', 231493, 'euro', 'river' FROM dual
) n
ON (LOWER(d.city) = LOWER(n.city) AND LOWER(d.country) = LOWER(n.country))
WHEN MATCHED THEN UPDATE SET d.continent = n.continent, d.population = n.population, d.scene_style = n.scene_style, d.terrain = n.terrain
WHEN NOT MATCHED THEN INSERT (city, country, latitude, longitude, continent, population, scene_style, terrain)
  VALUES (n.city, n.country, n.latitude, n.longitude, n.continent, n.population, n.scene_style, n.terrain);

-- Avropa
MERGE INTO cities d
USING (
  SELECT 'Lüksemburq' AS city, 'Lüksemburq' AS country, 49.6117 AS latitude, 6.13 AS longitude, 'Avropa' AS continent, 76684 AS population, 'euro' AS scene_style, 'river' AS terrain FROM dual UNION ALL
  SELECT 'Kopenhagen', 'Danimarka', 55.6759, 12.5655, 'Avropa', 1153615, 'nordic', 'coast' FROM dual UNION ALL
  SELECT 'Orhus', 'Danimarka', 56.1567, 10.2108, 'Avropa', 237551, 'nordic', 'coast' FROM dual UNION ALL
  SELECT 'Stokholm', 'İsveç', 59.3294, 18.0687, 'Avropa', 1515017, 'nordic', 'coast' FROM dual UNION ALL
  SELECT 'Göteborq', 'İsveç', 57.7072, 11.9668, 'Avropa', 572799, 'nordic', 'coast' FROM dual UNION ALL
  SELECT 'Malmö', 'İsveç', 55.6059, 13.0007, 'Avropa', 301706, 'nordic', 'coast' FROM dual UNION ALL
  SELECT 'Oslo', 'Norveç', 59.9127, 10.7461, 'Avropa', 580000, 'nordic', 'coast' FROM dual UNION ALL
  SELECT 'Bergen', 'Norveç', 60.393, 5.3242, 'Avropa', 213585, 'nordic', 'coast' FROM dual UNION ALL
  SELECT 'Tronheym', 'Norveç', 63.4305, 10.3951, 'Avropa', 147139, 'nordic', 'coast' FROM dual UNION ALL
  SELECT 'Helsinki', 'Finlandiya', 60.1695, 24.9354, 'Avropa', 558457, 'nordic', 'coast' FROM dual UNION ALL
  SELECT 'Tampere', 'Finlandiya', 61.4991, 23.7871, 'Avropa', 202687, 'nordic', 'plain' FROM dual UNION ALL
  SELECT 'Turku', 'Finlandiya', 60.4515, 22.2687, 'Avropa', 175945, 'nordic', 'coast' FROM dual UNION ALL
  SELECT 'Reykyavik', 'İslandiya', 64.1355, -21.8954, 'Avropa', 118918, 'nordic', 'coast' FROM dual UNION ALL
  SELECT 'Varşava', 'Polşa', 52.2298, 21.0118, 'Avropa', 1702139, 'euro', 'river' FROM dual UNION ALL
  SELECT 'Krakov', 'Polşa', 50.0614, 19.9366, 'Avropa', 755050, 'euro', 'river' FROM dual UNION ALL
  SELECT 'Qdansk', 'Polşa', 54.3523, 18.6491, 'Avropa', 461865, 'euro', 'coast' FROM dual UNION ALL
  SELECT 'Vrotslav', 'Polşa', 51.1, 17.0333, 'Avropa', 634893, 'euro', 'river' FROM dual UNION ALL
  SELECT 'Poznan', 'Polşa', 52.4069, 16.9299, 'Avropa', 570352, 'euro', 'plain' FROM dual UNION ALL
  SELECT 'Lodz', 'Polşa', 51.7706, 19.4739, 'Avropa', 768755, 'euro', 'plain' FROM dual UNION ALL
  SELECT 'Praqa', 'Çexiya', 50.088, 14.4208, 'Avropa', 1165581, 'euro', 'river' FROM dual UNION ALL
  SELECT 'Brno', 'Çexiya', 49.1952, 16.608, 'Avropa', 369559, 'euro', 'plain' FROM dual UNION ALL
  SELECT 'Bratislava', 'Slovakiya', 48.1482, 17.1067, 'Avropa', 423737, 'euro', 'river' FROM dual UNION ALL
  SELECT 'Koşitse', 'Slovakiya', 48.7139, 21.2581, 'Avropa', 236563, 'euro', 'plain' FROM dual UNION ALL
  SELECT 'Budapeşt', 'Macarıstan', 47.4984, 19.0404, 'Avropa', 1741041, 'euro', 'river' FROM dual UNION ALL
  SELECT 'Debretsen', 'Macarıstan', 47.5317, 21.6244, 'Avropa', 204124, 'euro', 'plain' FROM dual UNION ALL
  SELECT 'Buxarest', 'Rumıniya', 44.4323, 26.1063, 'Avropa', 1877155, 'euro', 'plain' FROM dual UNION ALL
  SELECT 'Kluj-Napoka', 'Rumıniya', 46.7667, 23.6, 'Avropa', 316748, 'euro', 'mountain' FROM dual UNION ALL
  SELECT 'Timişoara', 'Rumıniya', 45.7537, 21.2257, 'Avropa', 315053, 'euro', 'plain' FROM dual UNION ALL
  SELECT 'Braşov', 'Rumıniya', 45.6486, 25.6061, 'Avropa', 276088, 'euro', 'mountain' FROM dual UNION ALL
  SELECT 'Sofiya', 'Bolqarıstan', 42.6975, 23.3241, 'Avropa', 1152556, 'euro', 'mountain' FROM dual UNION ALL
  SELECT 'Varna', 'Bolqarıstan', 43.2167, 27.9167, 'Avropa', 312770, 'euro', 'coast' FROM dual UNION ALL
  SELECT 'Plovdiv', 'Bolqarıstan', 42.15, 24.75, 'Avropa', 340494, 'euro', 'river' FROM dual UNION ALL
  SELECT 'Belqrad', 'Serbiya', 44.804, 20.4651, 'Avropa', 1273651, 'euro', 'river' FROM dual UNION ALL
  SELECT 'Novi-Sad', 'Serbiya', 45.2517, 19.8369, 'Avropa', 215400, 'euro', 'river' FROM dual UNION ALL
  SELECT 'Zaqreb', 'Xorvatiya', 45.8144, 15.978, 'Avropa', 698966, 'medit', 'plain' FROM dual UNION ALL
  SELECT 'Split', 'Xorvatiya', 43.5089, 16.4392, 'Avropa', 176314, 'medit', 'coast' FROM dual UNION ALL
  SELECT 'Dubrovnik', 'Xorvatiya', 42.6412, 18.1091, 'Avropa', 28428, 'medit', 'coast' FROM dual UNION ALL
  SELECT 'Lyublyana', 'Sloveniya', 46.0511, 14.5051, 'Avropa', 272220, 'euro', 'river' FROM dual UNION ALL
  SELECT 'Sarayevo', 'Bosniya və Herseqovina', 43.8486, 18.3564, 'Avropa', 696731, 'medit', 'mountain' FROM dual UNION ALL
  SELECT 'Mostar', 'Bosniya və Herseqovina', 43.3433, 17.8081, 'Avropa', 104518, 'medit', 'river' FROM dual UNION ALL
  SELECT 'Skopye', 'Şimali Makedoniya', 41.9965, 21.4314, 'Avropa', 474889, 'medit', 'river' FROM dual UNION ALL
  SELECT 'Tirana', 'Albaniya', 41.3275, 19.8189, 'Avropa', 374801, 'medit', 'mountain' FROM dual UNION ALL
  SELECT 'Podqoritsa', 'Monteneqro', 42.4411, 19.2636, 'Avropa', 136473, 'medit', 'mountain' FROM dual UNION ALL
  SELECT 'Afina', 'Yunanıstan', 37.9838, 23.7278, 'Avropa', 664046, 'medit', 'coast' FROM dual UNION ALL
  SELECT 'Saloniki', 'Yunanıstan', 40.6436, 22.9309, 'Avropa', 354290, 'medit', 'coast' FROM dual UNION ALL
  SELECT 'İraklion', 'Yunanıstan', 35.3279, 25.1434, 'Avropa', 137154, 'medit', 'coast' FROM dual UNION ALL
  SELECT 'Rodos', 'Yunanıstan', 36.4356, 28.222, 'Avropa', 56128, 'medit', 'coast' FROM dual UNION ALL
  SELECT 'Kiyev', 'Ukrayna', 50.4547, 30.5238, 'Avropa', 2797553, 'euro', 'river' FROM dual UNION ALL
  SELECT 'Lvov', 'Ukrayna', 49.8383, 24.0232, 'Avropa', 717803, 'euro', 'plain' FROM dual UNION ALL
  SELECT 'Odessa', 'Ukrayna', 46.4775, 30.7326, 'Avropa', 1001558, 'euro', 'coast' FROM dual UNION ALL
  SELECT 'Xarkov', 'Ukrayna', 49.9808, 36.2527, 'Avropa', 1430885, 'euro', 'plain' FROM dual UNION ALL
  SELECT 'Kişinyov', 'Moldova', 47.0056, 28.8575, 'Avropa', 635994, 'euro', 'plain' FROM dual UNION ALL
  SELECT 'Minsk', 'Belarus', 53.9, 27.5667, 'Avropa', 1742124, 'euro', 'plain' FROM dual UNION ALL
  SELECT 'Brest', 'Belarus', 52.0975, 23.6878, 'Avropa', 300715, 'euro', 'river' FROM dual UNION ALL
  SELECT 'Riqa', 'Latviya', 56.946, 24.1059, 'Avropa', 742572, 'nordic', 'river' FROM dual UNION ALL
  SELECT 'Tallin', 'Estoniya', 59.437, 24.7535, 'Avropa', 394024, 'nordic', 'coast' FROM dual UNION ALL
  SELECT 'Tartu', 'Estoniya', 58.3806, 26.7251, 'Avropa', 101092, 'nordic', 'river' FROM dual UNION ALL
  SELECT 'Vilnüs', 'Litva', 54.6892, 25.2798, 'Avropa', 542366, 'nordic', 'river' FROM dual UNION ALL
  SELECT 'Kaunas', 'Litva', 54.9027, 23.9096, 'Avropa', 374643, 'nordic', 'river' FROM dual UNION ALL
  SELECT 'Moskva', 'Rusiya', 55.7522, 37.6156, 'Avropa', 10381222, 'euro', 'river' FROM dual UNION ALL
  SELECT 'Sankt-Peterburq', 'Rusiya', 59.9386, 30.3141, 'Avropa', 5028000, 'euro', 'river' FROM dual UNION ALL
  SELECT 'Kazan', 'Rusiya', 55.7887, 49.1221, 'Avropa', 1104738, 'euro', 'river' FROM dual UNION ALL
  SELECT 'Soçi', 'Rusiya', 43.5992, 39.7257, 'Avropa', 327608, 'euro', 'coast' FROM dual UNION ALL
  SELECT 'Həştərxan', 'Rusiya', 46.3497, 48.0408, 'Avropa', 502533, 'euro', 'river' FROM dual UNION ALL
  SELECT 'Mahaçqala', 'Rusiya', 42.9764, 47.5024, 'Avropa', 497959, 'euro', 'coast' FROM dual UNION ALL
  SELECT 'Dərbənd', 'Rusiya', 42.0678, 48.2899, 'Avropa', 105965, 'euro', 'coast' FROM dual UNION ALL
  SELECT 'Kalininqrad', 'Rusiya', 54.7065, 20.511, 'Avropa', 434954, 'euro', 'river' FROM dual UNION ALL
  SELECT 'Nijni-Novqorod', 'Rusiya', 56.3287, 44.002, 'Avropa', 1284164, 'euro', 'river' FROM dual UNION ALL
  SELECT 'Ufa', 'Rusiya', 54.7431, 55.9678, 'Avropa', 1033338, 'euro', 'plain' FROM dual UNION ALL
  SELECT 'Qroznı', 'Rusiya', 43.312, 45.6889, 'Avropa', 226100, 'euro', 'plain' FROM dual UNION ALL
  SELECT 'Volqoqrad', 'Rusiya', 48.7194, 44.5018, 'Avropa', 1011417, 'euro', 'river' FROM dual
) n
ON (LOWER(d.city) = LOWER(n.city) AND LOWER(d.country) = LOWER(n.country))
WHEN MATCHED THEN UPDATE SET d.continent = n.continent, d.population = n.population, d.scene_style = n.scene_style, d.terrain = n.terrain
WHEN NOT MATCHED THEN INSERT (city, country, latitude, longitude, continent, population, scene_style, terrain)
  VALUES (n.city, n.country, n.latitude, n.longitude, n.continent, n.population, n.scene_style, n.terrain);

-- Afrika
MERGE INTO cities d
USING (
  SELECT 'Qahirə' AS city, 'Misir' AS country, 30.0626 AS latitude, 31.2497 AS longitude, 'Afrika' AS continent, 7734614 AS population, 'east' AS scene_style, 'desert' AS terrain FROM dual UNION ALL
  SELECT 'İskəndəriyyə', 'Misir', 31.2018, 29.9158, 'Afrika', 3811516, 'east', 'coast' FROM dual UNION ALL
  SELECT 'Lüksor', 'Misir', 25.6989, 32.6421, 'Afrika', 422407, 'east', 'desert' FROM dual UNION ALL
  SELECT 'Şarm-əl-Şeyx', 'Misir', 27.9158, 34.3299, 'Afrika', 12000, 'east', 'coast' FROM dual UNION ALL
  SELECT 'Hurqada', 'Misir', 27.2574, 33.8129, 'Afrika', 95622, 'east', 'coast' FROM dual UNION ALL
  SELECT 'Əlcəzair', 'Əlcəzair', 36.7323, 3.0875, 'Afrika', 1977663, 'medit', 'coast' FROM dual UNION ALL
  SELECT 'Oran', 'Əlcəzair', 35.6991, -0.6359, 'Afrika', 645984, 'medit', 'coast' FROM dual UNION ALL
  SELECT 'Tunis', 'Tunis', 36.819, 10.1658, 'Afrika', 693210, 'medit', 'coast' FROM dual UNION ALL
  SELECT 'Tripoli', 'Liviya', 32.8874, 13.1873, 'Afrika', 1150989, 'east', 'coast' FROM dual UNION ALL
  SELECT 'Kasablanka', 'Mərakeş', 33.5883, -7.6114, 'Afrika', 3144909, 'east', 'coast' FROM dual UNION ALL
  SELECT 'Mərakeş', 'Mərakeş', 31.6342, -7.9999, 'Afrika', 839296, 'east', 'desert' FROM dual UNION ALL
  SELECT 'Rabat', 'Mərakeş', 34.0132, -6.8326, 'Afrika', 1655753, 'east', 'coast' FROM dual UNION ALL
  SELECT 'Fes', 'Mərakeş', 34.0331, -5.0003, 'Afrika', 964891, 'east', 'mountain' FROM dual UNION ALL
  SELECT 'Tanjer', 'Mərakeş', 35.7673, -5.7998, 'Afrika', 688356, 'east', 'coast' FROM dual UNION ALL
  SELECT 'Xartum', 'Sudan', 15.5518, 32.5324, 'Afrika', 1974647, 'east', 'river' FROM dual UNION ALL
  SELECT 'Əddis-Əbəbə', 'Efiopiya', 9.025, 38.7469, 'Afrika', 2757729, 'tropic', 'mountain' FROM dual UNION ALL
  SELECT 'Nayrobi', 'Keniya', -1.2833, 36.8167, 'Afrika', 2750547, 'tropic', 'plain' FROM dual UNION ALL
  SELECT 'Mombasa', 'Keniya', -4.0547, 39.6636, 'Afrika', 799668, 'tropic', 'coast' FROM dual UNION ALL
  SELECT 'Dar-əs-Salam', 'Tanzaniya', -6.8235, 39.2695, 'Afrika', 2698652, 'tropic', 'coast' FROM dual UNION ALL
  SELECT 'Zənzibar', 'Tanzaniya', -6.1639, 39.1979, 'Afrika', 403658, 'tropic', 'coast' FROM dual UNION ALL
  SELECT 'Kampala', 'Uqanda', 0.3163, 32.5822, 'Afrika', 1353189, 'tropic', 'mountain' FROM dual UNION ALL
  SELECT 'Kiqali', 'Ruanda', -1.95, 30.0588, 'Afrika', 745261, 'tropic', 'mountain' FROM dual UNION ALL
  SELECT 'Laqos', 'Nigeriya', 6.4541, 3.3947, 'Afrika', 9000000, 'tropic', 'coast' FROM dual UNION ALL
  SELECT 'Abuca', 'Nigeriya', 9.0579, 7.4951, 'Afrika', 590400, 'tropic', 'plain' FROM dual UNION ALL
  SELECT 'Akkra', 'Qana', 5.556, -0.1969, 'Afrika', 1963264, 'tropic', 'coast' FROM dual UNION ALL
  SELECT 'Dakar', 'Seneqal', 14.6937, -17.4441, 'Afrika', 2476400, 'tropic', 'coast' FROM dual UNION ALL
  SELECT 'Bamako', 'Mali', 12.65, -8, 'Afrika', 1297281, 'east', 'river' FROM dual UNION ALL
  SELECT 'Luanda', 'Anqola', -8.8368, 13.2343, 'Afrika', 2776168, 'tropic', 'coast' FROM dual UNION ALL
  SELECT 'Kinşasa', 'Konqo Demokratik Respublikası', -4.3276, 15.3136, 'Afrika', 7785965, 'tropic', 'river' FROM dual UNION ALL
  SELECT 'Yaunde', 'Kamerun', 3.8667, 11.5167, 'Afrika', 1299369, 'tropic', 'mountain' FROM dual UNION ALL
  SELECT 'Lusaka', 'Zambiya', -15.4067, 28.2871, 'Afrika', 1267440, 'tropic', 'plain' FROM dual UNION ALL
  SELECT 'Harare', 'Zimbabve', -17.8277, 31.0534, 'Afrika', 1542813, 'tropic', 'plain' FROM dual UNION ALL
  SELECT 'Vindhuk', 'Namibiya', -22.5594, 17.0832, 'Afrika', 268132, 'tropic', 'desert' FROM dual UNION ALL
  SELECT 'Qaborone', 'Botsvana', -24.6545, 25.9086, 'Afrika', 208411, 'tropic', 'desert' FROM dual UNION ALL
  SELECT 'Keyptaun', 'Cənubi Afrika', -33.9258, 18.4232, 'Afrika', 3433441, 'modern', 'coast' FROM dual UNION ALL
  SELECT 'Yohannesburq', 'Cənubi Afrika', -26.2023, 28.0436, 'Afrika', 2026469, 'modern', 'plain' FROM dual UNION ALL
  SELECT 'Durban', 'Cənubi Afrika', -29.8579, 31.0292, 'Afrika', 3120282, 'modern', 'coast' FROM dual UNION ALL
  SELECT 'Pretoriya', 'Cənubi Afrika', -25.7449, 28.1878, 'Afrika', 1619438, 'modern', 'plain' FROM dual UNION ALL
  SELECT 'Maputu', 'Mozambik', -25.9655, 32.5832, 'Afrika', 1191613, 'tropic', 'coast' FROM dual UNION ALL
  SELECT 'Antananarivu', 'Madaqaskar', -18.9137, 47.5361, 'Afrika', 1391433, 'tropic', 'mountain' FROM dual UNION ALL
  SELECT 'Port-Lui', 'Mavriki', -20.1619, 57.4989, 'Afrika', 155226, 'tropic', 'coast' FROM dual UNION ALL
  SELECT 'Viktoriya', 'Seyşel adaları', -4.62, 55.455, 'Afrika', 22881, 'tropic', 'coast' FROM dual
) n
ON (LOWER(d.city) = LOWER(n.city) AND LOWER(d.country) = LOWER(n.country))
WHEN MATCHED THEN UPDATE SET d.continent = n.continent, d.population = n.population, d.scene_style = n.scene_style, d.terrain = n.terrain
WHEN NOT MATCHED THEN INSERT (city, country, latitude, longitude, continent, population, scene_style, terrain)
  VALUES (n.city, n.country, n.latitude, n.longitude, n.continent, n.population, n.scene_style, n.terrain);

-- Şimali Amerika
MERGE INTO cities d
USING (
  SELECT 'Nyu-York' AS city, 'ABŞ' AS country, 40.7143 AS latitude, -74.006 AS longitude, 'Şimali Amerika' AS continent, 8175133 AS population, 'modern' AS scene_style, 'coast' AS terrain FROM dual UNION ALL
  SELECT 'Vaşinqton', 'ABŞ', 38.8951, -77.0364, 'Şimali Amerika', 601723, 'modern', 'river' FROM dual UNION ALL
  SELECT 'Los-Anceles', 'ABŞ', 34.0522, -118.2437, 'Şimali Amerika', 3971883, 'modern', 'coast' FROM dual UNION ALL
  SELECT 'San-Fransisko', 'ABŞ', 37.7749, -122.4194, 'Şimali Amerika', 864816, 'modern', 'coast' FROM dual UNION ALL
  SELECT 'Çikaqo', 'ABŞ', 41.85, -87.65, 'Şimali Amerika', 2720546, 'modern', 'coast' FROM dual UNION ALL
  SELECT 'Mayami', 'ABŞ', 25.7743, -80.1937, 'Şimali Amerika', 441003, 'modern', 'coast' FROM dual UNION ALL
  SELECT 'Boston', 'ABŞ', 42.3584, -71.0598, 'Şimali Amerika', 667137, 'modern', 'coast' FROM dual UNION ALL
  SELECT 'Las-Veqas', 'ABŞ', 36.175, -115.1372, 'Şimali Amerika', 623747, 'modern', 'desert' FROM dual UNION ALL
  SELECT 'Sietl', 'ABŞ', 47.6062, -122.3321, 'Şimali Amerika', 684451, 'modern', 'coast' FROM dual UNION ALL
  SELECT 'Hyuston', 'ABŞ', 29.7633, -95.3633, 'Şimali Amerika', 2296224, 'modern', 'plain' FROM dual UNION ALL
  SELECT 'Dallas', 'ABŞ', 32.7831, -96.8067, 'Şimali Amerika', 1300092, 'modern', 'plain' FROM dual UNION ALL
  SELECT 'Atlanta', 'ABŞ', 33.749, -84.388, 'Şimali Amerika', 463878, 'modern', 'plain' FROM dual UNION ALL
  SELECT 'Filadelfiya', 'ABŞ', 39.9523, -75.1638, 'Şimali Amerika', 1567442, 'modern', 'river' FROM dual UNION ALL
  SELECT 'Denver', 'ABŞ', 39.7392, -104.9847, 'Şimali Amerika', 682545, 'modern', 'mountain' FROM dual UNION ALL
  SELECT 'San-Dieqo', 'ABŞ', 32.7157, -117.1647, 'Şimali Amerika', 1394928, 'modern', 'coast' FROM dual UNION ALL
  SELECT 'Orlando', 'ABŞ', 28.5383, -81.3792, 'Şimali Amerika', 270934, 'modern', 'plain' FROM dual UNION ALL
  SELECT 'Yeni Orlean', 'ABŞ', 29.9547, -90.0751, 'Şimali Amerika', 389617, 'modern', 'river' FROM dual UNION ALL
  SELECT 'Detroyt', 'ABŞ', 42.3314, -83.0457, 'Şimali Amerika', 677116, 'modern', 'river' FROM dual UNION ALL
  SELECT 'Sent-Luis', 'ABŞ', 38.6273, -90.1979, 'Şimali Amerika', 315685, 'modern', 'river' FROM dual UNION ALL
  SELECT 'Neşvil', 'ABŞ', 36.1659, -86.7844, 'Şimali Amerika', 530852, 'modern', 'river' FROM dual UNION ALL
  SELECT 'Ostin', 'ABŞ', 30.2672, -97.7431, 'Şimali Amerika', 931830, 'modern', 'river' FROM dual UNION ALL
  SELECT 'Portlend', 'ABŞ', 45.5234, -122.6762, 'Şimali Amerika', 632309, 'modern', 'river' FROM dual UNION ALL
  SELECT 'Solt-Leyk-Siti', 'ABŞ', 40.7608, -111.8911, 'Şimali Amerika', 192672, 'modern', 'mountain' FROM dual UNION ALL
  SELECT 'Honolulu', 'ABŞ', 21.3069, -157.8583, 'Şimali Amerika', 371657, 'modern', 'coast' FROM dual UNION ALL
  SELECT 'Toronto', 'Kanada', 43.7001, -79.4163, 'Şimali Amerika', 2600000, 'modern', 'coast' FROM dual UNION ALL
  SELECT 'Monreal', 'Kanada', 45.5088, -73.5878, 'Şimali Amerika', 1600000, 'modern', 'river' FROM dual UNION ALL
  SELECT 'Vankuver', 'Kanada', 49.2497, -123.1193, 'Şimali Amerika', 600000, 'modern', 'coast' FROM dual UNION ALL
  SELECT 'Ottava', 'Kanada', 45.4112, -75.6981, 'Şimali Amerika', 812129, 'modern', 'river' FROM dual UNION ALL
  SELECT 'Kalqari', 'Kanada', 51.0501, -114.0853, 'Şimali Amerika', 1019942, 'modern', 'mountain' FROM dual UNION ALL
  SELECT 'Kvebek', 'Kanada', 46.8123, -71.2145, 'Şimali Amerika', 528595, 'modern', 'river' FROM dual UNION ALL
  SELECT 'Mexiko', 'Meksika', 19.4285, -99.1277, 'Şimali Amerika', 12294193, 'tropic', 'mountain' FROM dual UNION ALL
  SELECT 'Kankun', 'Meksika', 21.1743, -86.8466, 'Şimali Amerika', 628306, 'tropic', 'coast' FROM dual UNION ALL
  SELECT 'Qvadalaxara', 'Meksika', 20.6668, -103.3918, 'Şimali Amerika', 1495182, 'tropic', 'plain' FROM dual UNION ALL
  SELECT 'Monterrey', 'Meksika', 25.6751, -100.3185, 'Şimali Amerika', 1135512, 'tropic', 'mountain' FROM dual UNION ALL
  SELECT 'Merida', 'Meksika', 20.9754, -89.617, 'Şimali Amerika', 777615, 'tropic', 'plain' FROM dual UNION ALL
  SELECT 'Havana', 'Kuba', 23.133, -82.383, 'Şimali Amerika', 2163824, 'tropic', 'coast' FROM dual UNION ALL
  SELECT 'Kinqston', 'Yamayka', 17.997, -76.7936, 'Şimali Amerika', 937700, 'tropic', 'coast' FROM dual UNION ALL
  SELECT 'Santo-Dominqo', 'Dominikan Respublikası', 18.4719, -69.8923, 'Şimali Amerika', 2201941, 'tropic', 'coast' FROM dual UNION ALL
  SELECT 'San-Xuan', 'Puerto-Riko', 18.4663, -66.1057, 'Şimali Amerika', 418140, 'tropic', 'coast' FROM dual UNION ALL
  SELECT 'Panama', 'Panama', 8.9936, -79.5197, 'Şimali Amerika', 408168, 'tropic', 'coast' FROM dual UNION ALL
  SELECT 'San-Xose', 'Kosta-Rika', 9.9333, -84.0833, 'Şimali Amerika', 335007, 'tropic', 'mountain' FROM dual UNION ALL
  SELECT 'Qvatemala', 'Qvatemala', 14.6407, -90.5133, 'Şimali Amerika', 994938, 'tropic', 'mountain' FROM dual UNION ALL
  SELECT 'Nassau', 'Baham adaları', 25.0582, -77.3431, 'Şimali Amerika', 227940, 'tropic', 'coast' FROM dual
) n
ON (LOWER(d.city) = LOWER(n.city) AND LOWER(d.country) = LOWER(n.country))
WHEN MATCHED THEN UPDATE SET d.continent = n.continent, d.population = n.population, d.scene_style = n.scene_style, d.terrain = n.terrain
WHEN NOT MATCHED THEN INSERT (city, country, latitude, longitude, continent, population, scene_style, terrain)
  VALUES (n.city, n.country, n.latitude, n.longitude, n.continent, n.population, n.scene_style, n.terrain);

-- Cənubi Amerika
MERGE INTO cities d
USING (
  SELECT 'Rio-de-Janeyro' AS city, 'Braziliya' AS country, -22.9064 AS latitude, -43.1822 AS longitude, 'Cənubi Amerika' AS continent, 6023699 AS population, 'tropic' AS scene_style, 'coast' AS terrain FROM dual UNION ALL
  SELECT 'San-Paulu', 'Braziliya', -23.5475, -46.6361, 'Cənubi Amerika', 10021295, 'tropic', 'plain' FROM dual UNION ALL
  SELECT 'Brazilia', 'Braziliya', -15.7797, -47.9297, 'Cənubi Amerika', 2207718, 'tropic', 'plain' FROM dual UNION ALL
  SELECT 'Salvador', 'Braziliya', -12.9711, -38.5108, 'Cənubi Amerika', 2711840, 'tropic', 'coast' FROM dual UNION ALL
  SELECT 'Manaus', 'Braziliya', -3.1019, -60.025, 'Cənubi Amerika', 1598210, 'tropic', 'river' FROM dual UNION ALL
  SELECT 'Kuritiba', 'Braziliya', -25.4278, -49.2731, 'Cənubi Amerika', 1718421, 'tropic', 'plain' FROM dual UNION ALL
  SELECT 'Buenos-Ayres', 'Argentina', -34.6131, -58.3772, 'Cənubi Amerika', 13076300, 'tropic', 'river' FROM dual UNION ALL
  SELECT 'Kordova', 'Argentina', -31.4135, -64.181, 'Cənubi Amerika', 1428214, 'tropic', 'plain' FROM dual UNION ALL
  SELECT 'Uşuaya', 'Argentina', -54.8108, -68.3159, 'Cənubi Amerika', 58028, 'tropic', 'coast' FROM dual UNION ALL
  SELECT 'Santyaqo', 'Çili', -33.4569, -70.6483, 'Cənubi Amerika', 4837295, 'tropic', 'mountain' FROM dual UNION ALL
  SELECT 'Valparaiso', 'Çili', -33.036, -71.6296, 'Cənubi Amerika', 282448, 'tropic', 'coast' FROM dual UNION ALL
  SELECT 'Lima', 'Peru', -12.0432, -77.0282, 'Cənubi Amerika', 7737002, 'tropic', 'coast' FROM dual UNION ALL
  SELECT 'Kusko', 'Peru', -13.5226, -71.9673, 'Cənubi Amerika', 312140, 'tropic', 'mountain' FROM dual UNION ALL
  SELECT 'Boqota', 'Kolumbiya', 4.6097, -74.0817, 'Cənubi Amerika', 7674366, 'tropic', 'mountain' FROM dual UNION ALL
  SELECT 'Medelyin', 'Kolumbiya', 6.2518, -75.5636, 'Cənubi Amerika', 1999979, 'tropic', 'mountain' FROM dual UNION ALL
  SELECT 'Kartaxena', 'Kolumbiya', 10.3997, -75.5144, 'Cənubi Amerika', 952024, 'tropic', 'coast' FROM dual UNION ALL
  SELECT 'Karakas', 'Venesuela', 10.488, -66.8792, 'Cənubi Amerika', 3000000, 'tropic', 'mountain' FROM dual UNION ALL
  SELECT 'Kito', 'Ekvador', -0.2298, -78.525, 'Cənubi Amerika', 1399814, 'tropic', 'mountain' FROM dual UNION ALL
  SELECT 'Quayakil', 'Ekvador', -2.1962, -79.8862, 'Cənubi Amerika', 1952029, 'tropic', 'river' FROM dual UNION ALL
  SELECT 'La-Pas', 'Boliviya', -16.5, -68.15, 'Cənubi Amerika', 812799, 'tropic', 'mountain' FROM dual UNION ALL
  SELECT 'Montevideo', 'Uruqvay', -34.9033, -56.1882, 'Cənubi Amerika', 1270737, 'tropic', 'coast' FROM dual UNION ALL
  SELECT 'Asunson', 'Paraqvay', -25.2865, -57.647, 'Cənubi Amerika', 1482200, 'tropic', 'river' FROM dual
) n
ON (LOWER(d.city) = LOWER(n.city) AND LOWER(d.country) = LOWER(n.country))
WHEN MATCHED THEN UPDATE SET d.continent = n.continent, d.population = n.population, d.scene_style = n.scene_style, d.terrain = n.terrain
WHEN NOT MATCHED THEN INSERT (city, country, latitude, longitude, continent, population, scene_style, terrain)
  VALUES (n.city, n.country, n.latitude, n.longitude, n.continent, n.population, n.scene_style, n.terrain);

-- Okeaniya
MERGE INTO cities d
USING (
  SELECT 'Sidney' AS city, 'Avstraliya' AS country, -33.8678 AS latitude, 151.2073 AS longitude, 'Okeaniya' AS continent, 4627345 AS population, 'modern' AS scene_style, 'coast' AS terrain FROM dual UNION ALL
  SELECT 'Melburn', 'Avstraliya', -37.814, 144.9633, 'Okeaniya', 4246375, 'modern', 'river' FROM dual UNION ALL
  SELECT 'Brisben', 'Avstraliya', -27.4679, 153.0281, 'Okeaniya', 2189878, 'modern', 'river' FROM dual UNION ALL
  SELECT 'Pert', 'Avstraliya', -31.9522, 115.8614, 'Okeaniya', 1896548, 'modern', 'river' FROM dual UNION ALL
  SELECT 'Adelaida', 'Avstraliya', -34.9287, 138.5986, 'Okeaniya', 1225235, 'modern', 'coast' FROM dual UNION ALL
  SELECT 'Kanberra', 'Avstraliya', -35.2835, 149.1281, 'Okeaniya', 367752, 'modern', 'plain' FROM dual UNION ALL
  SELECT 'Qold-Kost', 'Avstraliya', -28.0003, 153.4309, 'Okeaniya', 591473, 'modern', 'coast' FROM dual UNION ALL
  SELECT 'Oklend', 'Yeni Zelandiya', -36.8485, 174.7635, 'Okeaniya', 417910, 'modern', 'coast' FROM dual UNION ALL
  SELECT 'Vellinqton', 'Yeni Zelandiya', -41.2866, 174.7756, 'Okeaniya', 381900, 'modern', 'coast' FROM dual UNION ALL
  SELECT 'Kraystçörç', 'Yeni Zelandiya', -43.5333, 172.6333, 'Okeaniya', 363926, 'modern', 'coast' FROM dual UNION ALL
  SELECT 'Suva', 'Fici', -18.1416, 178.4415, 'Okeaniya', 77366, 'tropic', 'coast' FROM dual UNION ALL
  SELECT 'Port-Morsbi', 'Papua-Yeni Qvineya', -9.4772, 147.1509, 'Okeaniya', 283733, 'tropic', 'coast' FROM dual UNION ALL
  SELECT 'Numea', 'Yeni Kaledoniya', -22.2741, 166.4488, 'Okeaniya', 93060, 'tropic', 'coast' FROM dual UNION ALL
  SELECT 'Papeete', 'Fransa Polineziyası', -17.5373, -149.5665, 'Okeaniya', 26357, 'tropic', 'coast' FROM dual
) n
ON (LOWER(d.city) = LOWER(n.city) AND LOWER(d.country) = LOWER(n.country))
WHEN MATCHED THEN UPDATE SET d.continent = n.continent, d.population = n.population, d.scene_style = n.scene_style, d.terrain = n.terrain
WHEN NOT MATCHED THEN INSERT (city, country, latitude, longitude, continent, population, scene_style, terrain)
  VALUES (n.city, n.country, n.latitude, n.longitude, n.continent, n.population, n.scene_style, n.terrain);

COMMIT;
