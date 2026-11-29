# ELITE FITNESS CLUB — Tasarım Dokümanı

Tarih: 2026-11-26
Durum: Yaklaşım onaylandı, builder kontrolü tamamlandı → doküman kullanıcı incelemesinde → onay sonrası uygulama planı.

## 1. Amaç ve neden

Üniversite projesi olarak, gerçekten çalışan, premium görünümlü, tamamen Türkçe bir kişisel antrenörlük (PT) ve fitness kulübü web sitesi kurmak. Sahip isteği: site **yalnızca hazır sayfalar değil**; yazılar, görseller, menüler, paketler, antrenörler, randevular ve ana sayfa içerikleri **tamamen WordPress yönetim panelinden düzenlenebilir** olmalı. Hiçbir içerik PHP/HTML içine gömülü kalmayacak.

Başarı ölçütü: ziyaretçi antrenörü inceleyebilir, uygun saati görüp randevu alabilir, grup dersine kayıt olabilir, salon kiralayabilir ve üyelik başvurusu yapabilir; her kayıt veritabanına düşer ve yönetici panelinden onaylanabilir. Aynı zamanda site erişilebilir, responsive ve görsel olarak uluslararası bir fitness markası seviyesindedir.

## 2. Hedefler / hedef dışı / kaçınılacaklar

**Hedefler**
- 15 sayfa + detay sayfaları, tutarlı navigasyon ve tasarım.
- 8+ özel içerik türü, yönetilebilir meta alanları.
- 3 gerçek form (randevu, salon kiralama, üyelik) + grup dersi kaydı; hepsi veritabanına kayıt.
- Çakışan randevu engelleme, alan bazlı doğrulama, nonce + sanitization + escaping.
- Erişilebilirlik paneli (yazı boyutu, yüksek kontrast, gri ton, sıfırlama) gerçekten çalışır.
- Tüm içerik Türkçe; görseller yerel, ilgili ve tekrar etmeyen.
- Yönetici için randevu/kiralama/üyelik onaylama arayüzü.
- Teslim: SQL dump, WXR export, Türkçe kullanım kılavuzu, repo hazırlığı.

**Hedef dışı**
- Front-end üye girişi / hesap sayfası (şartname "eğer uygulanırsa" diyor; kapsamı şişirmemek için uygulanmayacak, başvuru numarası ile sorgulama opsiyonu değerlendirilebilir).
- Ödeme tahsilatı (paketler "başvuru/seç" akışı; gerçek ödeme entegrasyonu yok).
- Çok dillilik.

**Kaçınılacaklar (anti-goal)**
- Sadece başarı mesajı gösterip kayıt tutmayan sahte formlar.
- Boş sayfalar, kırık linkler, placeholder görseller, işlevsiz butonlar.
- Eleştirilen diğer WordPress klasörlerine dokunmak.

## 3. Kısıtlar ve mevcut ortam

- `C:\xampp\htdocs\proje` → WordPress **7.1.5**, PHP **8.3.37**, MySQL veritabanı `proje` (erişim OK), 12 tablo, admin `ben`.
- Site URL: `http://localhost/PROJE` (büyük/küçük harf duyarlı değil, Windows).
- Varsayılan temalar + akismet/hello dışında eklenti yok; `uploads` boş.
- `mysqldump` mevcut; **git/gh kurulu değil** → GitHub repo linki kullanıcı Git kurup hesabını vermedikçe oluşturulamaz. Yerel repo yapısı ve push talimatları hazırlanır.
- Unsplash HTTPS erişimi çalışıyor → görseller indirilip `wp-content/uploads/elite-fitness/` altına konur, harici hotlink kullanılmaz.
- Eklenti bağımlılığı yok: sayfa builder'ı, ACF, randevu eklentisi kurulmayacak.

## 4. Yaklaşımlar ve seçim

1. **Özel tema + hafif özel eklenti (SEÇİLDİ).** Tema görsel katmanı (`elite-fitness`), eklenti veri katmanı (`elite-fitness-core`: CPT, meta box, form handler, admin sayfaları). Avantaj: tam kontrol, lisans/yok, temiz kod, XAMPP'te tek başına çalışır, kullanıcının "her şeyi düzenleyebilirim" isteği doğrudan karşılanır. Dezavantaj: başlangıç kodu daha fazla.
2. **Elementor + hazır randevu eklentisi.** Hızlı görsel sonuç ama lisans/eklenti bağımlılığı, sürüm çakışması ve kirli kod riski; "gereksiz eklentiden kaçın" ile çelişir.
3. **Headless React + REST API.** Üniversite projesi için ek sunucu, CORS, build adımı; gereksiz karmaşıklık.

Kullanıcı 1. yaklaşımı onayladı ve ek şart getirdi: yazılar, resimler, menüler ve tüm site içerikleri tamamen kendi kontrolünde olmalı.

## 5. Mimari ve dosya düzeni

```
wp-content/themes/elite-fitness/
  style.css, functions.php, front-page.php, page.php, single.php, archive.php
  header.php, footer.php, sidebar.php
  template-parts/ (hero, stats, trainers, packages, cta, etc.)
  single-ef_trainer.php, archive-ef_trainer.php, archive-ef_class.php,
  archive-ef_package.php, archive-ef_program.php, archive-ef_facility.php,
  page-booking.php, page-rental.php, page-membership.php, page-contact.php,
  page-about.php, page-faq.php
  assets/css/main.css, assets/js/main.js, assets/fonts/ (yerel woff2)
  inc/customizer.php, inc/enqueue.php, inc/helpers.php

wp-content/plugins/elite-fitness-core/
  elite-fitness-core.php
  includes/cpt.php, meta-boxes.php, taxonomies.php, admin-pages.php,
  forms.php, ajax.php, shortcodes.php, helpers.php, install.php
  assets/admin.css, assets/admin.js
```

Tema ve eklenti birbirini `class_exists` / `function_exists` ile algılar; eklenti devre dışı kalırsa site yine açılır (içerik uyarısı gösterilir).

## 6. "Her şey düzenlenebilir" uygulaması

- **Site geneli metin/ayarlar:** WordPress Customizer → panel `Elite Fitness Ayarları`. Bölümler: Hero (başlık, açıklama, buton etiketleri, görsel, video?), İstatistikler (4 istatistik: sayı + etiket), CTA, İletişim (adres, telefon, e-posta, çalışma saatleri, harita embed), Sosyal medya, Footer (kısa açıklama, telif), Renkler (accent rengi, arka planlar), Tipografi.
- **Ana sayfa düzeni:** Customizer'da bölüm aç/kapat + sürükle-bırak sıralama (jQuery UI sortable, admin tarafında). Bölümler: hero, bireysel antrenman, grup antrenmanları, öne çıkan paketler, antrenörler, tesisler, istatistikler, yorumlar, CTA. Sıralama/görünürlük bir options değeri olarak saklanır; `front-page.php` bu listeyi okur ve `template-parts` dosyalarını `get_template_part` ile render eder.
- **Tekrarlayan içerik:** CPT'ler ve repeating meta alanları (aşağıda). Yorumlar, SSS, slider görselleri de CPT.
- **Menüler:** Standart `wp_nav_menu()` (Görünüm > Menüler). Tema, birincil/footer/mobil menü konumları kaydeder; menü oluşturulmazsa otomatik örnek menü kurulumda oluşturulur.
- **Görseller:** Customizer `WP_Customize_Image_Control` (hero/CTA) + CPT meta kutusunda "Medya Kütüphanesinden Seç" (`wp.media`). Tüm görseller `wp_get_attachment_image` ile, açıklayıcı alt metin meta alanıyla çıktılanır.
- **Sayfa metinleri:** Standart WP sayfaları (Hakkımızda, İletişim, Gizlilik Politikası, Bireysel Antrenman, Üyelik açıklamaları) Gutenberg editöründe düzenlenebilir; şablonlarda `the_content()` kullanılır.
- **Paket/fiyat ve antrenör bilgileri:** CPT meta kutuları; admin listesine fiyat, seans, durum, sıra kolonları eklenir; hızlı düzenleme mümkün.

## 7. İçerik türleri (CPT) ve alanlar

| CPT | Temel alanlar | Taxonomy / ilişki |
|---|---|---|
| `ef_trainer` | Ad soyad, unvan, biyografi, deneyim (yıl), eğitim, sertifikalar (tekrarlayan), uzmanlıklar, antrenman türleri, çalışma günleri ve saatleri (tekrarlayan), fotoğraf, öne çıkan, sıra | `ef_specialty` |
| `ef_package` | Ad, fiyat (₺), seans sayısı, seans süresi, geçerlilik, dahil hizmetler (tekrarlayan), uygun antrenman türü, popüler flag, sıra | — |
| `ef_program` | Ad, açıklama, hedefler, içerik, zorluk, ekipman, süre, antrenman günleri, haftalık program (tekrarlayan), uygun katılımcı, görsel | `ef_difficulty`, atanan `ef_trainer` |
| `ef_class` | Ad, açıklama, zorluk, süre, kapasite, eğitmen, görsel, haftalık seanslar (gün/saat/tekrarlayan) | `ef_class_category` |
| `ef_facility` | Ad, açıklama, konum, ekipmanlar (tekrarlayan), kapasite, açılış saatleri, kiralama fiyatı/saat, galeri, tür (salon/tesis) | — |
| `ef_testimonial` | Ad, rol, yorum, puan, fotoğraf | — |
| `ef_faq` | Soru, cevap, kategori, sıra | — |
| `ef_membership_plan` | Ad, fiyat, süre, avantajlar (tekrarlayan), popüler flag, sıra | — |
| `ef_booking` (gizli) | Ad, e-posta, telefon, antrenman türü, eğitmen, paket, tarih, saat, mesaj, durum (bekliyor/onaylandı/reddedildi), oluşturulma, admin notu | — |
| `ef_rental` (gizli) | Ad, iletişim, tesis, tarih, başlangıç/bitiş, katılımcı, istek, durum, not | — |
| `ef_membership` (gizli) | Ad, e-posta, telefon, plan, doğum tariği?, adres, durum, başvuru no, not | — |

Gizli CPT'ler `public => false`, `show_in_ui => true` (yönetici listesi için), `exclude_from_search => true`.

**Builder kontrolü kararları (uygulayıcı kararı):**
- **Grup dersi kaydı:** ayrı CPT açılmaz; `ef_booking` kullanılır, `training_type = 'group'` ve `class_id` meta alanı ile ayırt edilir. Böylece randevu ve grup kaydı aynı onay akışını, listeyi ve çakışma altyapısını paylaşır.
- **İletişim formu mesajları:** yeni gizli CPT `ef_message` (ad, e-posta, konu, mesaj, durum, tarih, not) eklenir; `wp_mail` ile de bildirim gönderilir. Yönetici menüsündeki "Mesajlar" sayfası bunu listeler.
- **Kapasite sayımı:** `pending` ve `confirmed` kayıtlar yer tutar; `rejected` yer tutmaz. Haftalık ders şablonu, seçilen tarih için bir oturum örneği üretir; kapasite bu tarih oturumu başına uygulanır (`class_id + date`).
- **KVKK:** tüm formlarda zorunlu açık rıza kutusu + Gizlilik Politikası linki olur. Onay, `ef_consent` meta alanında tarih/saat ve politika sürümüyle saklanır; Gizlilik Politikası sayfası buna göre yazılır.
- **Başvuru/randevu numarası ile ön yüzden sorgulama:** kapsam dışı (numara tahmini güvenlik riski). Kayıtlar yönetici panelinden görüntülenir; kullanıcıya onay sayfasında numara ve e-posta ile bilgi verilir.

**Örnek içerik adetleri (varsayılan):** 6 antrenör, 6 PT paketi, 6 antrenman programı, 6 grup dersi, 4 salon/tesis, 8 yorum, 8 SSS, 4 üyelik planı. İçeriklerin tamamı örnektir ve admin'den düzenlenebilir. Kulüp logusu, tema rengi ve iletişim bilgileri Customizer'dan değiştirilebilir alanlardır.

## 8. Sayfalar ve şablonlar

1. Ana Sayfa (front page) — 9 bölüm, Customizer sıralaması.
2. Hakkımızda — düzenlenebilir sayfa + öne çıkan istatistikler.
3. PT Antrenörlerimiz — `archive-ef_trainer.php`, uzmanlık filtresi (AJAX).
4. Bireysel Antrenman — açıklama + faydalar + hedefler + eğitmen seçimi + randevu akışı.
5. Grup Antrenmanları — `archive-ef_class.php`, kategori/zorluk filtresi, sınıf kartları, "Kayıt Ol".
6. PT Paketleri ve Fiyatlar — `archive-ef_package.php`, popüler vurgusu, "Paketi Seç" → randevu formuna ön seçim.
7. Antrenman Programları — `archive-ef_program.php` + `single-ef_program.php`, haftalık tablo.
8. Antrenör Detayları — `single-ef_trainer.php`, biyografi, sertifikalar, takvim, randevu butonu.
9. Online Randevu — `page-booking.php`: adım adım form (tür → eğitmen → paket → tarih/saat → iletişim → onay).
10. Salonlarımız — `archive-ef_facility.php`.
11. Salon Kiralama — `page-rental.php`, rezervasyon formu.
12. Üyelik İşlemleri — `page-membership.php`, planlar + başvuru formu.
13. İletişim — `page-contact.php`, iletişim bilgileri + harita + form (mesajı `ef_message` olarak saklar / e-posta gönderir).
14. SSS — `archive-ef_faq.php`, akordeon.
15. Gizlilik Politikası — standart sayfa, yayına alınır.
Ek: randevu/kiralama/üyelik onay sayfaları (sonuç ekranı), 404 sayfası.

Kurulumda bu sayfalar programatik oluşturulur (`wp_insert_post`), doğru şablon atanır (`_wp_page_template`), ana sayfa `front page` olarak ayarlanır, örnek menü oluşturulur. Mevcut "Örnek sayfa" korunur; "Gizlilik Politikası" taslağı yayına alınır.

## 9. Formlar, güvenlik ve veri akışı

- Handler'lar `admin_post_ef_{form}` + `admin_post_nopriv_ef_{form}` ile POST; nonce (`wp_nonce_field` / `check_admin_referer`).
- Doğrulama: zorunlu alanlar, e-posta (`is_email`), telefon regex, tarih (`DateTime::createFromFormat`), saat aralığı, kapasite, seçilen eğitmenin o gün çalışıp çalışmadığı, paket-tür uyumu.
- **Çakışma engelleme:** aynı eğitmen + tarih + saat için `status IN ('pending','confirmed')` kayıt sorgulanır; varsa hata döner. Salon kiralamada aynı tesis + tarih ve zaman aralığı çakışması kontrol edilir (aralık örtüşmesi).
- Hata mesajları ve girdi değerleri, cookie ile taşınan token + `WP transient` ile saklanıp geri yönlendirmede gösterilir (WP oturumuna güvenilmez). Başarıda benzersiz başvuru/randevu numarası üretilir ve onay sayfasında gösterilir.
- `wp_mail` ile yöneticiye ve kullanıcıya bilgilendirme (ayarlanabilir; gönderim hata mesajı sayfaya yansımaz).
- Tüm çıktı `esc_html`, `esc_attr`, `esc_url`, `wp_kses_post`; tüm girdi `sanitize_*` ile işlenir. SQL doğrudan yazılmaz, `$wpdb->prepare` kullanılır.
- AJAX: eğitmen/paket filtreleme, müsait saat slotları, grup dersi kaydı. Tüm AJAX endpoint'leri nonce korumalı.

## 10. Görsel tasarım sistemi

- Palet: `#0B0B0D` (background), `#17171C` (card), `#E50935` (accent), `#FFFFFF`, `#B5B5B5`. Accent Customizer'dan değiştirilebilir; CSS değişkenleri (`--ef-accent` vb.) kullanılır.
- Tipografi: yerel woff2 (ör. Manrope başlık + Inter gövde), responsive `clamp()` ölçek; fallback sistem fontları.
- Bileşenler: hero (tam genişlik, overlay gradient), kart grid, fiyat kartları (popüler rozet), eğitmen kartları, takvim/select stilleri, accordion, CTA bandı, footer 4 kolon.
- Hareket: IntersectionObserver ile reveal, hover transform, `prefers-reduced-motion` desteği; smooth scroll.
- Mobile-first: 3 kırılım (≤640, ≤1024, >1024), sticky/mobil menü (erişilebilir, Escape ile kapanır).
- Erişilebilirlik: skip link, `:focus-visible`, ARIA label/expanded, form `<label for>`, hiyerarşik başlıklar, renk kontrastı AA, alt metinler, panel: A+/A−, yüksek kontrast, grayscale, sıfırlama (localStorage).

## 11. Görseller

Unsplash'tan ~25-30 gerçek fotoğraf indirilir: gym interior, ağırlık antrenmanı, HIIT, pilates, yoga, spinning, functional, koşu, eğitmen portreleri (farklı kişiler), tesis detayları (soyunma, duş, kafe, otopark, resepsiyon). Dosya adları Türkçe/anlamlı, `wp-content/uploads/elite-fitness/` altında; her görselin alt metni CPT/customizer alanında düzenlenebilir. Aynı fotoğraf farklı yerde tekrar kullanılmaz (en az 2-3 varyant).

## 12. Yönetim paneli

- CPT'lerde özel list kolonları (fiyat, seans, durum, tarih), sıralama filtreleri.
- Yönetici menüsü: `Elite Fitness` → Randevular, Salon Kiralamaları, Üyelik Başvuruları, Mesajlar, Ayarlar (Customizer linki).
- Randevu/kiralama/üyelik listelerinde durum filtresi, "Onayla / Reddet" row action'ları, toplu işlem, detay meta kutusu, not alanı.
- Kullanıcı rolleri: yönetici tam yetki; ek rol eklenmez (kapsam).

## 13. Test planı (kısa)

1. Ana sayfa + tüm linkler (her sayfa 200, doğru şablon).
2. Antrenör detay + filtre + takvim.
3. Bireysel antrenman seçimi → form ön dolumu.
4. Grup dersi kaydı (kapasite kontrolü).
5. Paket seçimi → form.
6. Randevu gönderimi + veritabanı kaydı + onay sayfası.
7. Aynı eğitmen/saat ikinci denemesi → hata (duplicate prevention).
8. Salon kiralama, üyelik formu, iletişim formu kayıtları.
9. Admin: onay/red, meta düzenleme, menü ve sayfa düzenleme.
10. Erişilebilirlik kontrolleri, klavye navigasyonu, form hataları.
11. Mobil/tablet/desktop görünüm, WP_DEBUG log temizliği.
12. SQL dump + WXR export + kılavuz doğrulaması.

## 14. Teslim

- `docs/KULLANIM-KILAVUZU.md` (Türkçe: kurulum, admin girişi, antrenör/paket/randevu/üyelik/kiralama yönetimi, içerik güncelleme, export).
- `database/proje-elite-fitness.sql` (mysqldump).
- `exports/elite-fitness-wordpress.xml` (WXR; WP export API veya yönetici aracı).
- GitHub: Git kurulu olmadığı için yerel repo yapısı + `README.md` + push talimatları; kullanıcı Git kurup repo verirse remote eklenir.

## 15. Uygulayıcıya bırakılanlar

Dosya isimlendirme, hook/priority seçimleri, CSS organizasyonu, JS modülerleştirme, klavye kısayolları, seçilen fontların lisansı (ücretsiz/Apache/OFL) gibi uygulama detayları uygulayıcının kararındadır; bunlar ürün davranışını değiştirmez.

## 16. Kullanıcı tarafından onaylanan kararlar

1. **Randevu takvimi (kullanıcı: "Önerilen varsayılan"):** rezervasyon **bugün + 60 gün** aralığına açık; **en az 2 saat önceden** alınabilir; temel slot **30 dakika**. Paketin seans süresi 30/45/60/90 dakika olduğunda ardışık slotlar birlikte kaplanır. Müsait saatler eğitmenin çalışma günleri/saatlerinden üretilir; dolu slotlar takvimde gösterilmez.
2. **İletişim bilgileri (kullanıcı: "Örnek veri"):** adres, telefon, e-posta ve harita konumu gerçekçi **örnek veri** olarak yazılır; Customizer üzerinden tamamen değiştirilebilir. Gerçek bilgi kullanıcı tarafından sonradan girilir.

## 17. Onay durumu

Kullanıcı tasarım dokümanını **incelemek istedi**; onay verilene kadar uygulama başlatılmaz. Onay sonrası sıra: `writing-plans` → uygulama → test → teslim belgeleri.
