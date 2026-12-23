# Müdafiəyə hazırlıq (çox şirkətli versiya)

Bu versiya slaydlardan bir addım qabaqdadır. Əsas fərq:

- 6-cı cədvəl: `companies (id, name, invite_code)`;
- `employees` və `trips` cədvəllərində `company_id` sütunu;
- `models.py`-də sorğular `WHERE company_id = :company_id` ilə məhdudlaşır;
- 8-ci cədvəl: `bookings`, səfər bronları (`bookings.py`, `sql/05_bookings.sql`);
- 7-ci cədvəl: `trip_plans`, səfər planı (hansı yer, hansı gün, neçə dəfə, neçə nəfər, qiymət);
- giriş səhifəsində **Hesab yarat** düyməsi (`web.py` → `company_new`).

## 1. Sistemi bir dəqiqədə izah et

> Şirkətin işçiləri ezamiyyətə gedir. Sistem dörd suala cavab verir: kim gedir, hara və nə vaxt gedir,
> nəyə xərcləyir, büdcə çatırmı. Məlumat Oracle bazasındadır. Python onu oxuyur, qaydaları yoxlayır və
> hesabat çıxarır. İstifadəçi sistemə saytdan və ya terminaldan daxil olur.

Bir klikin yolu (bunu mütləq öyrənin):

```
Brauzerdə forma → web.py → models.py (qaydanı yoxlayır) → database.py (SQL-i icra edir) → Oracle
```

Nümunə, xərc yazmaq: `expense_add` (web.py) → `add_expense` (models.py) → `insert_returning_id` (database.py) → `expenses` cədvəli.

## 2. Hər slayd kodda haradadır

| Slayd | Mövzu | Harada baxmalı |
|---|---|---|
| 2, 3 | Dörd sual, bir baza | Saytda istənilən ezamiyyətin səhifəsi |
| 4 | Backend | Bütün `.py` faylları |
| 5 | Faylların vəzifəsi | `web.py`, `app.py`, `models.py`, `database.py`, `visualize.py` |
| 6 | 5 cədvəl, üstəgəl `companies`, `trip_plans` və `bookings` | `database.py` → `TABLES` |
| 7 | Çox-çoxa əlaqə | `database.py` → `trip_employees`; nümunə `seed.py`-dədir |
| 8 | SQL parametrləri | `models.py` → `add_employee` |
| 9 | İki süzgəc | Python: `models.py` → `assign_employee`, `add_expense`. Oracle: `database.py` → `CHECK`, `FOREIGN KEY`, `UNIQUE` |
| 10 | Tarixlərin kəsişməsi | `models.py` → `assign_employee` |
| 11 | Rollar, dəvət linki | `web.py` → `check_access`, `admin_only`, `register`, `company_new`; `models.py` → `get_company_by_code` |
| 12 | Statuslar | `models.py` → `STATUSES`, `update_trip_status` |
| 13 | Dubay hesabatı | `models.py` → `budget_report`; saytda **Hesabat** |
| 14 | Növlər üzrə xərc | `models.py` → `expenses_by_category` |
| 15 | Sayt | `web.py`, `templates/` |
| 16 | 3 qrafik | `visualize.py`; saytda **Hesabat** |

## 3. Bilməli olduğunuz 8 anlayış

- **PRIMARY KEY**: sətrin təkrarlanmayan nömrəsi. İki işçinin `id`-si eyni ola bilməz.
- **FOREIGN KEY**: başqa cədvəldəki sətrə istinad. Bazada olmayan işçiyə xərc yazmaq olmur.
- **Çox-çoxa əlaqə**: bir işçi çox ezamiyyətə, bir ezamiyyətə çox işçi gedir. Ona görə aralıq cədvəl lazımdır: `trip_employees`.
- **JOIN**: iki cədvəli açara görə birləşdirir.
- **GROUP BY + SUM**: sətirləri növünə görə yığır və toplayır.
- **Bind parametr (`:ad`)**: dəyər SQL mətninə yapışdırılmır, ayrıca göndərilir.
- **COMMIT / ROLLBACK**: dəyişikliyi yadda saxla / geri qaytar.
- **Hash**: paroldan alınan mətn. Ondan parolu geri almaq praktiki olaraq mümkün deyil.

## 4. Tarix qaydası (slayd 10)

```sql
t2.start_date <= t1.end_date  AND  t2.end_date >= t1.start_date
```

İki tarix aralığı o vaxt kəsişir ki, hər biri digəri bitməmiş başlasın. Elvin 20–24 noyabrda İstanbuldadır:

- 23–26 noyabr: 20 ≤ 26 doğrudur, 24 ≥ 23 doğrudur → **kəsişir, təyinat rədd edilir**
- 25–27 noyabr: 20 ≤ 27 doğrudur, 24 ≥ 25 yanlışdır → **kəsişmir, qəbul olunur**

Ləğv edilmiş ezamiyyət nəzərə alınmır, çünki işçi ora getmir.

## 5. Müəllimə nümayiş (təxminən 3 dəqiqə)

1. `1_sayti_ac.bat` açın, admin kimi daxil olun. Qlobusda **Dubay**-ı axtarın.
2. Siyahıdan **Dubay**: büdcə 4 000, xərc 4 700, "700 AZN aşılıb".
3. **Yeni ezamiyyət**: Paris, 23–26.11.2026, büdcə 1000, Elvini seçin. Ezamiyyət yaranır, amma Elvinin təyinatı qırmızı mesajla rədd edilir.
4. Elə orada **Dəyiş**: tarixi 25–27.11.2026 edin. Sonra **İşçi əlavə et → Elvin**: qəbul olunur.
5. **Hesabat**: 117,5%, üç qrafik.
6. **Şəhərlər → Bakı**: 3D səhnə, bir binaya klikləyin.
7. `3_terminal_menyusu.bat` → 5: saytda yaratdığınız Paris burada da görünür. Bu, bazanın bir olduğunu sübut edir.
8. SQL Developer: `SELECT * FROM trips;`

Sonda Parisi silin ki, növbəti məşqdə rəqəmlər slaydla eyni qalsın.

## 6. Müəllimin verə biləcəyi suallar

**Niyə xərc birbaşa işçiyə bağlanmayıb?**
Xərc işçinin həmin ezamiyyətdəki təyinatına bağlıdır (`trip_id` + `employee_id`). Ona görə Oracle ezamiyyətdə olmayan işçiyə xərc yazmağa icazə vermir.

**SQL injection nədir, necə qorunursunuz?**
Kimsə formaya ad yerinə SQL əmri yazıb onu icra etdirməyə çalışır. Biz dəyərləri `:full_name` kimi parametrlə göndəririk: Oracle onu əmr yox, sadəcə mətn sayır.

**Qayda həm Python-da, həm Oracle-da niyə var?**
Python istifadəçiyə aydın mesaj verir və bir neçə cədvələ baxan qaydaları yoxlayır. Oracle son müdafiədir: məlumat SQL Developer-dən yazılsa da, `CHECK` və açarlar işləyir.

**Tarix kəsişməsini niyə `CHECK` ilə etmədiniz?**
`CHECK` yalnız bir sətrə baxır. Kəsişmə üçün başqa ezamiyyətlərin sətirləri lazımdır, ona görə `SELECT` ilə yoxlayırıq.

**Kimsə tarixi SQL Developer-də dəyişsə, kəsişmə yoxlanılırmı?**
Xeyr. Bu qayda Python-dadır. Oracle-da olması üçün trigger yazmaq lazım gələrdi.

**Parol harada saxlanılır?**
Saytın parolları `accounts.password_hash` sütununda hash kimi. Oracle-ın parolu `.env` faylında, koddan ayrı.

**Bir şirkət başqasının məlumatını görə bilərmi?**
Xeyr. Giriş edən adamın `company_id`-si bazadan oxunur və hər sorğuya ötürülür. Ünvanda başqa şirkətin ezamiyyət nömrəsini yazsa, 404 alır.

**`expenses` cədvəlində niyə `company_id` yoxdur?**
Xərc ezamiyyətə bağlıdır, ezamiyyət isə şirkətə. Eyni məlumatı iki yerdə saxlamırıq, `JOIN` ilə tapırıq.

**Bron necə işləyir?**
Bir bron üç cədvələ yazılır: `trips` (ezamiyyət), `trip_employees` (kim gedir) və `bookings` (otel, qiymət, status). Hamısı bir tranzaksiyadadır: biri alınmasa, `ROLLBACK` olunur.

**Bron realdırmı?**
Xeyr, demo-dur. Real otel sisteminə qoşulmur və pul alınmır. Saytda da belə yazılıb.

**Otelin qiyməti sonra dəyişsə, bron dəyişirmi?**
Xeyr. Otelin adı və qiyməti bron anında `bookings` cədvəlinə yazılır.

**İstifadəçi brauzerdə qiyməti dəyişib göndərsə?**
Alınmaz: server qiyməti bazadan özü oxuyur və formadakı ilə tutuşdurur.

**İki nəfər eyni anda eyni işçini bron etsə?**
`SELECT ... FOR UPDATE` işçinin sətrini kilidləyir. İkinci bron birincini gözləyir, sonra tarixin tutulduğunu görüb rədd edilir.

**Plan ilə xərcin fərqi nədir?**
Plan gələcəkdir: nə qədər xərcləyəcəyimizi göstərir (`trip_plans`). Xərc isə artıq ödənilən puldur (`expenses`). Hesabat yalnız real xərci göstərir.

**Planın cəmi necə hesablanır?**
`quantity * people * unit_price`. Məsələn, 6 dəfə × 3 nəfər × 30 AZN = 540 AZN. Cəmi ayrıca saxlamırıq, çünki sorğu onu özü hesablayır.

**Şirkət yarananda üç cədvələ yazılır. Biri alınmasa?**
Hamısı bir tranzaksiyadadır (`create_company`): ya üçü də yazılır, ya `ROLLBACK` olunur.

**İşçi başqasının ezamiyyətinin ünvanını əl ilə yazsa?**
404 alır. `get_trip_or_404` hər dəfə ezamiyyətin ona aid olub-olmadığını yoxlayır.

**`ON DELETE CASCADE` nə edir?**
Ezamiyyət silinəndə onun təyinatları və xərcləri də silinir, sahibsiz sətir qalmır.

**İşçi silinəndə nə olur?**
Hesabı, təyinatları və xərcləri də silinir. Sayt əvvəlcədən xəbərdarlıq edir.

**Saytı bağlayanda məlumat itirmi?**
Xeyr, Oracle-da qalır. Sayt yalnız onu göstərir.

**Şəhərlər haradan gəlir, slaydda niyə yoxdur?**
Sistemin özü 8 cədvəldir. `cities` və `places` xəritə və səfər planı üçündür. Ezamiyyət, xərc və hesabat qaydaları onlardan asılı deyil.

**3D-ni özünüz yazmısınız?**
Qlobusu `globe.gl`, 3D çəkilişi `three.js` kitabxanası göstərir. Binaların yeri `buildings.py`-də hesablanır: boş yer axtarılır ki, binalar üst-üstə düşməsin. Otel və qiymətlər uydurma nümunədir.

**AI-dən istifadə etmisiniz?**
Düzünü deyin: hansı hissədə kömək aldığınızı və hansı hissəni özünüz izah edə bildiyinizi.

**Çatışmayan nədir?**
Slayd 17: rəhbərin təsdiqi, Excel hesabatı, daimi server.

## 7. Bölgü (təklifdir, özünüz dəyişə bilərsiniz)

| Üzv | Slaydlar | Öyrənəcəyi fayl | Nümayişdə |
|---|---|---|---|
| Tofiq Rzazadə | 1–5 | faylların vəzifəsi, `app.py` | terminal menyusu |
| Vüsal Şirinov | 6–8, 15 | `database.py`, `sql/` | sayt, xəritə, SQL Developer |
| Ramal Qədirli | 9–12 | `models.py` (`assign_employee`, `add_expense`), `web.py` (`check_access`) | Elvinin tarixləri |
| Məhəmməd Sarıyev | 13, 14, 16–18 | hesabat funksiyaları, `visualize.py` | Hesabat səhifəsi |

Hər kəs 1-ci və 3-cü bölməni bilməlidir: müəllim istənilən üzvdən soruşa bilər.

## 8. Slaydlarda dəyişməli olanlar

- **Slayd 5 və 6**: "5 cədvəl" əvəzinə "8 cədvəl + xəritə üçün 2 cədvəl". Slayd 6-da `companies`, `trip_plans` və `bookings` cədvəllərini və `company_id` sütunlarını çəkin.
- **Slayd 8**: `add_employee` koduna `company_id` əlavə olunub.
- **Slayd 11**: admin "bütün ezamiyyətləri" yox, "öz şirkətinin ezamiyyətlərini" görür.
- **Slayd 14**: sorğuya `JOIN trips` və `WHERE company_id` əlavə olunub.
- **Slayd 15**: şəkli saytın yeni şəkli ilə əvəz edin.
- **Slayd 16**: "8 əlaqəli cədvəl + 2 xəritə cədvəli".

Qalan slaydlar olduğu kimi qalır.
