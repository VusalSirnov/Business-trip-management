# Ezamiyyət İdarəetmə Sistemi (çox şirkətli)

Bir saytda bir neçə şirkət işləyir. Şirkət sahibi **Hesab yarat** düyməsi ilə özü qeydiyyatdan keçir,
işçilərini dəvət linki ilə qoşur. Şirkətlər bir-birinin məlumatını görmür.

Python, Flask və Oracle. Eyni backend iki cür işləyir: sayt (`web.py`) və terminal menyusu (`app.py`).
Müdafiəyə hazırlaşmaq üçün `OYREN.md` faylını oxuyun.

## İlk dəfə

1. SQL Developer-də **SYSTEM** ilə `ORCLPDB`-yə qoşulun.
2. `sql/00_create_user.sql` faylını açın, `SIZIN_PAROLUNUZ` yerinə öz parolunuzu yazın, **F5** basın.
3. `1_sayti_ac.bat` faylına iki dəfə klikləyin. O soruşacaq:
   - 2-ci addımdakı Oracle parolunu (yazanda ekranda görünmür);
   - ilk şirkətin admini üçün e-poçt, yeni parol, şirkətin adı və öz adınızı;
   - nümunə məlumat istəyib-istəmədiyinizi.
4. Brauzer özü açılır: http://localhost:5000

Növbəti dəfə yalnız `1_sayti_ac.bat` kifayətdir. Admin parolunu unutsanız:
`.venv\Scripts\python create_admin.py` işlədin və eyni e-poçtu yazın.

## Səfər bronu

1. **Səfər bron et** basın: haradan, hara, gediş, qayıdış, neçə nəfər. Şəhəri qlobusdan, oteli 3D səhnədən də seçmək olar.
2. Oteli seçin. Cəmi özü hesablanır: qiymət × gecə × otaq.
3. İstəsəniz, bir neçə restoran və gəzməli yer seçin: hansı gün və neçə dəfə. Onlar səfər planına düşür.
4. Məqsədi yazıb təsdiqləyin. Bron nömrəsi (məsələn, `TF-7KQ2MB`) olan səhifə açılır.

Adminin bronu dərhal təsdiqlənir, işçininki admin təsdiqini gözləyir. Bronlar **Səfərlərim** bölməsindədir: orada baxmaq,
dəyişmək və ləğv etmək olur. İşçi bronu dəyişsə, o yenidən təsdiqə gedir. Xərc yalnız təsdiqlənmiş brona yazılır.

Bron **demo**-dur: real otelə sorğu getmir, ödəniş alınmır.
Cədvəl ayrıca miqrasiyadadır: `sql/05_bookings.sql`. Sayt açılanda onu özü icra edir, mövcud məlumata toxunmur.

Gediş yeri standart olaraq Bakıdır, istənilən şəhəri yazmaq olar. **Mövcud yerimi istifadə et** düyməsi brauzerdən icazə
istəyir və ən yaxın şəhəri seçir. Koordinat serverə göndərilmir, icazə verilməsə, seçilmiş şəhər qalır.

## Səfər planı

Ezamiyyətin səhifəsində **3D şəhərdə yer seç** basın, binaya klikləyin, sonra **Plana əlavə et**.
Oteldə neçə gecə və neçə otaq, restoranda neçə dəfə və neçə nəfər olduğunu yazırsınız, cəmi özü hesablanır.
Plan gözlənilən məbləğdir: xərc kimi yazılmır və hesabatı dəyişmir. Qiymətlər nümunədir, real bron edilmir.

## Bir şirkətli köhnə versiyadan keçid

`1_sayti_ac.bat` həmin Oracle parolunu soruşur, köhnə bazanı tanıyır və icazə istəyir. Razı olsanız,
mövcud işçilər, ezamiyyətlər və hesablar sizin birinci şirkətinizə bağlanır, heç nə silinmir.
Bundan sonra köhnə qovluqdakı sayt bu baza ilə işləmir. Əvvəl köhnə sayt pəncərəsini bağlayın.

## Fayllar

| Fayl | Vəzifəsi |
|---|---|
| `web.py` | Sayt: formaları qəbul edir, səhifələri göstərir |
| `app.py` | Terminal menyusu |
| `models.py` | SQL sorğuları, biznes qaydaları, hesabatlar |
| `bookings.py` | Bronların yazılması, dəyişməsi, təsdiqi və ləğvi |
| `database.py` | Oracle-a qoşulma, cədvəllərin yaradılması, sorğunun icrası |
| `visualize.py` | 3 matplotlib qrafiki |
| `map3d.py`, `buildings.py`, `az_map.py` | Yalnız xəritə: qlobus, 3D şəhər, giriş səhifəsinin xəritəsi |
| `setup.py`, `upgrade.py`, `seed.py`, `create_admin.py` | İlk quraşdırma, köhnə bazanın yenilənməsi, nümunə məlumat, şirkət və admin |
| `templates/`, `static/` | HTML səhifələr, CSS və JavaScript |

## Məlumat harada saxlanılır

Oracle-da, `EZAMIYYET` istifadəçisinin cədvəllərində.

- Sistem: `companies`, `employees`, `trips`, `trip_employees`, `expenses`, `accounts`
- Bron: `bookings`
- Səfər planı: `trip_plans`
- Xəritə: `cities`, `places`

Saytı bağlayanda məlumat itmir. SQL Developer-də dəyişiklik edəndə `COMMIT` yazmaq lazımdır.
Şəhərə bina əlavə etmək nümunəsi: `sql/03_add_place.sql`.

## Kim nə edə bilir

Admin yalnız **öz şirkətinin** adminidir.

| | İşçi | Admin |
|---|---|---|
| Ezamiyyətləri görmək | yalnız özününkü | şirkətin hamısı |
| Ezamiyyət yaratmaq | özü üçün | istənilən işçi üçün |
| Ezamiyyəti dəyişmək | tək gedirsə və hələ başlamayıbsa | hamısını |
| Xərc yazmaq və silmək | yalnız öz xərci | hamısı |
| Status, işçilər, hesabat, silmək | xeyr | bəli |
| Şəhərə məkan əlavə etmək | xeyr | bəli |

## Başqasına link göndərmək

1. Bir dəfə: `winget install Cloudflare.cloudflared`
2. `1_sayti_ac.bat` açıq qalsın, sonra `2_internet_linki.bat` faylını açın.
3. Görünən `https://....trycloudflare.com` ünvanına admin kimi girin, **İşçilər** səhifəsindən dəvət linkini kopyalayıb göndərin.

Kompüter və iki pəncərə açıq olduqca işləyir. Dəvət linkinin kodu şirkətə aiddir və **Linki yenilə** basılana qədər keçərlidir.

## Xətalar

- **5000 portu tutulub**: köhnə TripFlow pəncərəsi açıqdır, onu bağlayın.
- **ORA-01017**: parol səhvdir. `.env` faylını silib `1_sayti_ac.bat`-ı yenidən açın.
- **ORA-01109**: baza bağlıdır. `sqlplus / as sysdba` yazıb bunları icra edin:

```sql
ALTER PLUGGABLE DATABASE ORCLPDB OPEN;
ALTER PLUGGABLE DATABASE ORCLPDB SAVE STATE;
```

`.env` faylında parol var: onu heç kimə göndərməyin.
