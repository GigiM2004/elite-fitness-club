# Veritabanı Yapısı ve Randevuların Görüntülenmesi

## 1. Gördüğünüz tablolar nedir?

phpMyAdmin'de gördüğünüz `wp_posts`, `wp_postmeta`, `wp_options`, `wp_users` vb. tablolar **WordPress'in standart tablolarıdır**. Proje bu tabloları bozmadan kullanır; ek bir veritabanı veya eklenti tablosu açmaz. Bu, WordPress geliştirme standardıdır.

| Tablo | İçerik |
|---|---|
| `wp_posts` | Tüm içerik kayıtları (sayfalar, antrenörler, randevular, kiralama talepleri, üyelik başvuruları, mesajlar, medya) |
| `wp_postmeta` | Her kaydın detay alanları (`_ef_` önekli anahtarlar) |
| `wp_term_*` | Uzmanlık, zorluk, ders kategorileri |
| `wp_options` | Customizer ayarları, varsayılan metinler, menü kimlikleri |
| `wp_users`, `wp_usermeta` | Yönetici kullanıcıları |

## 2. Randevular nerede?

Randevular `wp_posts` tablosunda **`post_type = 'ef_booking'`** olarak saklanır. Detaylar (ad, e-posta, eğitmen, tarih, saat, durum, KVKK onayı) aynı kaydın `wp_postmeta` satırlarında `_ef_name`, `_ef_email`, `_ef_trainer_id`, `_ef_date`, `_ef_time`, `_ef_status`, `_ef_consent` anahtarlarıyla tutulur.

**phpMyAdmin'de görmek için:**

```sql
SELECT * FROM wp_posts WHERE post_type = 'ef_booking';
SELECT * FROM wp_postmeta WHERE post_id = 667;
```

**Daha kolay okumak için** veritabanına 5 görünüm (view) eklendi:

| Görünüm | İçerik |
|---|---|
| `ef_randevular` | Bireysel randevular: referans, ad, e-posta, eğitmen, tarih/saat, süre, durum |
| `ef_grup_kayitlari` | Grup dersi kayıtları |
| `ef_salon_kiralama` | Salon kiralama talepleri |
| `ef_uyelik_basvurulari` | Üyelik başvuruları |
| `ef_mesajlar` | İletişim formu mesajları |

phpMyAdmin'de sol listede `proje` veritabanını açın → **Görünümler (Views)** sekmesinde bu isimleri göreceksiniz.

## 3. Yönetim panelinde nerede?

- **WordPress Yönetimi → Elite Fitness → Randevular**
  `http://localhost/PROJE/wp-admin/admin.php?page=ef-bookings`
- **Elite Fitness → Grup Kayıtları / Salon Kiralamaları / Üyelik Başvuruları / Mesajlar**
- Yönetici ana panelinde **"Elite Fitness — Son Randevular"** widget'i.

Durumlar: `pending` = Bekliyor, `confirmed` = Onaylandı, `rejected` = Reddedildi. Yeni kayıtlar her zaman **Bekliyor** açılır; yönetici onaylayana kadar kesinleşmiş sayılmaz.

## 4. Kayıt türleri (post_type)

| post_type | Açıklama |
|---|---|
| `ef_trainer` | Antrenör profilleri |
| `ef_package` | PT paketleri ve fiyatları |
| `ef_program` | Antrenman programları |
| `ef_class` | Grup dersleri |
| `ef_facility` | Salonlar |
| `ef_amenity` | Tesis olanakları |
| `ef_testimonial` | Üye yorumları |
| `ef_faq` | SSS |
| `ef_membership_plan` | Üyelik planları |
| `ef_booking` | Randevu ve grup dersi kaydı |
| `ef_rental` | Salon kiralama talebi |
| `ef_membership` | Üyelik başvurusu |
| `ef_message` | İletişim mesajı |

## 5. Görünümleri yeniden kurmak

```cmd
"C:\xampp\mysql\bin\mysql.exe" -u root proje < database\veritabani-gorunumleri.sql
```

Ana yedek dosyası `database/proje-elite-fitness.sql` bu görünümleri de içerir.

## 6. Örnek: mevcut randevunuz

Sizin oluşturduğunuz kayıt:

- Referans: `EF-R-20261126-CCFE51`
- Ad: GHADIR
- E-posta: ghadirmardini2004@gmail.com
- Eğitmen: Zeynep Arslan
- Tarih/Saat: 2026-11-27 11:30 (45 dk)
- Durum: **Bekliyor (pending)**

Bu kayıt yönetici panelindeki Randevular listesinde ve `ef_randevular` görünümünde görünür.
