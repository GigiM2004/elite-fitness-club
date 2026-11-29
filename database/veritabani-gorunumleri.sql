-- ELITE FITNESS CLUB — phpMyAdmin için okunabilir veritabanı görünümleri
-- WordPress özel içerik türleri wp_posts (post_type) + wp_postmeta (_ef_*) içinde saklanır.
-- Bu görünümler kayıtları düz tablo gibi gösterir; veriyi değiştirmez.

CREATE OR REPLACE VIEW ef_randevular AS
SELECT
    p.ID AS randevu_id,
    MAX(CASE WHEN m.meta_key = '_ef_reference' THEN m.meta_value END) AS referans_no,
    MAX(CASE WHEN m.meta_key = '_ef_name' THEN m.meta_value END) AS ad_soyad,
    MAX(CASE WHEN m.meta_key = '_ef_email' THEN m.meta_value END) AS e_posta,
    MAX(CASE WHEN m.meta_key = '_ef_phone' THEN m.meta_value END) AS telefon,
    MAX(CASE WHEN m.meta_key = '_ef_trainer_id' THEN m.meta_value END) AS antrenor_id,
    MAX(CASE WHEN m.meta_key = '_ef_package_id' THEN m.meta_value END) AS paket_id,
    MAX(CASE WHEN m.meta_key = '_ef_date' THEN m.meta_value END) AS tarih,
    MAX(CASE WHEN m.meta_key = '_ef_time' THEN m.meta_value END) AS saat,
    MAX(CASE WHEN m.meta_key = '_ef_duration' THEN m.meta_value END) AS sure_dk,
    MAX(CASE WHEN m.meta_key = '_ef_status' THEN m.meta_value END) AS durum,
    MAX(CASE WHEN m.meta_key = '_ef_consent' THEN m.meta_value END) AS kvkk_onay_zamani,
    p.post_date AS olusturulma
FROM wp_posts p
LEFT JOIN wp_postmeta m ON m.post_id = p.ID
WHERE p.post_type = 'ef_booking' AND p.post_status = 'publish'
GROUP BY p.ID, p.post_date;

CREATE OR REPLACE VIEW ef_grup_kayitlari AS
SELECT
    p.ID AS kayit_id,
    MAX(CASE WHEN m.meta_key = '_ef_reference' THEN m.meta_value END) AS referans_no,
    MAX(CASE WHEN m.meta_key = '_ef_name' THEN m.meta_value END) AS ad_soyad,
    MAX(CASE WHEN m.meta_key = '_ef_email' THEN m.meta_value END) AS e_posta,
    MAX(CASE WHEN m.meta_key = '_ef_class_id' THEN m.meta_value END) AS ders_id,
    MAX(CASE WHEN m.meta_key = '_ef_date' THEN m.meta_value END) AS tarih,
    MAX(CASE WHEN m.meta_key = '_ef_time' THEN m.meta_value END) AS saat,
    MAX(CASE WHEN m.meta_key = '_ef_status' THEN m.meta_value END) AS durum,
    p.post_date AS olusturulma
FROM wp_posts p
LEFT JOIN wp_postmeta m ON m.post_id = p.ID
WHERE p.post_type = 'ef_booking'
  AND p.post_status = 'publish'
  AND EXISTS (SELECT 1 FROM wp_postmeta x WHERE x.post_id = p.ID AND x.meta_key = '_ef_class_id')
GROUP BY p.ID, p.post_date;

CREATE OR REPLACE VIEW ef_salon_kiralama AS
SELECT
    p.ID AS kiralama_id,
    MAX(CASE WHEN m.meta_key = '_ef_reference' THEN m.meta_value END) AS referans_no,
    MAX(CASE WHEN m.meta_key = '_ef_name' THEN m.meta_value END) AS ad_soyad,
    MAX(CASE WHEN m.meta_key = '_ef_email' THEN m.meta_value END) AS e_posta,
    MAX(CASE WHEN m.meta_key = '_ef_facility_id' THEN m.meta_value END) AS salon_id,
    MAX(CASE WHEN m.meta_key = '_ef_date' THEN m.meta_value END) AS tarih,
    MAX(CASE WHEN m.meta_key = '_ef_start_time' THEN m.meta_value END) AS baslangic,
    MAX(CASE WHEN m.meta_key = '_ef_end_time' THEN m.meta_value END) AS bitis,
    MAX(CASE WHEN m.meta_key = '_ef_participants' THEN m.meta_value END) AS katilimci,
    MAX(CASE WHEN m.meta_key = '_ef_status' THEN m.meta_value END) AS durum,
    p.post_date AS olusturulma
FROM wp_posts p
LEFT JOIN wp_postmeta m ON m.post_id = p.ID
WHERE p.post_type = 'ef_rental' AND p.post_status = 'publish'
GROUP BY p.ID, p.post_date;

CREATE OR REPLACE VIEW ef_uyelik_basvurulari AS
SELECT
    p.ID AS basvuru_id,
    MAX(CASE WHEN m.meta_key = '_ef_reference' THEN m.meta_value END) AS referans_no,
    MAX(CASE WHEN m.meta_key = '_ef_name' THEN m.meta_value END) AS ad_soyad,
    MAX(CASE WHEN m.meta_key = '_ef_email' THEN m.meta_value END) AS e_posta,
    MAX(CASE WHEN m.meta_key = '_ef_plan_id' THEN m.meta_value END) AS plan_id,
    MAX(CASE WHEN m.meta_key = '_ef_phone' THEN m.meta_value END) AS telefon,
    MAX(CASE WHEN m.meta_key = '_ef_status' THEN m.meta_value END) AS durum,
    p.post_date AS olusturulma
FROM wp_posts p
LEFT JOIN wp_postmeta m ON m.post_id = p.ID
WHERE p.post_type = 'ef_membership' AND p.post_status = 'publish'
GROUP BY p.ID, p.post_date;

CREATE OR REPLACE VIEW ef_mesajlar AS
SELECT
    p.ID AS mesaj_id,
    MAX(CASE WHEN m.meta_key = '_ef_name' THEN m.meta_value END) AS ad_soyad,
    MAX(CASE WHEN m.meta_key = '_ef_email' THEN m.meta_value END) AS e_posta,
    MAX(CASE WHEN m.meta_key = '_ef_subject' THEN m.meta_value END) AS konu,
    p.post_content AS mesaj,
    MAX(CASE WHEN m.meta_key = '_ef_status' THEN m.meta_value END) AS durum,
    p.post_date AS olusturulma
FROM wp_posts p
LEFT JOIN wp_postmeta m ON m.post_id = p.ID
WHERE p.post_type = 'ef_message' AND p.post_status = 'publish'
GROUP BY p.ID, p.post_date, p.post_content;
