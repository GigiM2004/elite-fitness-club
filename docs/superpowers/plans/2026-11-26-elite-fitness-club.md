# ELITE FITNESS CLUB Implementation Plan

> **For agentic workers:** REQUIRED SUB-SKILL: Use superpowers:subagent-driven-development (recommended) or superpowers:executing-plans to implement this plan task-by-task. Steps use checkbox (`- [ ]`) syntax for tracking.

**Goal:** `C:\xampp\htdocs\proje` içindeki temiz WordPress 7.1.5 kurulumunu, tamamen Türkçe, tüm içeriği admin'den düzenlenebilen, gerçek randevu/kiralama/üyelik kaydı tutan premium bir PT & fitness sitesine dönüştürmek.

**Architecture:** Görsel katman `wp-content/themes/elite-fitness` teması; veri, form ve admin katmanı `wp-content/plugins/elite-fitness-core` eklentisi. Tüm tekrarlayan içerik custom post type + meta kutu, site geneli ayarlar Customizer, menüler standart WP menüleri, ana sayfa bölümleri Customizer sıralamasıyla render edilir. Harici eklenti/page builder kullanılmaz; görseller yerel `uploads/elite-fitness/` altına indirilir.

**Tech Stack:** WordPress 7.1.5, PHP 8.3.37, MySQL (`proje`), vanilla JS + CSS (jQuery sadece admin sortable), yerel woff2 fontlar, Unsplash fotoğrafları, PHP CLI test harness.

**Spec:** `docs/superpowers/specs/2026-11-26-elite-fitness-club-design.md`

## Global Constraints

- WordPress **7.1.5**, PHP **8.3.37**, DB `proje` (`root`, `localhost`), site URL `http://localhost/PROJE`.
- Tüm kullanıcıya görünen metin **Türkçe**; hiçbir içerik PHP içine gömülmez.
- Renkler: `#0B0B0D`, `#17171C`, `#E50935`, `#FFFFFF`, `#B5B5B5` (accent Customizer'dan değişebilir).
- Ek eklenti kurulmaz; sadece `elite-fitness-core` + `elite-fitness` teması.
- Tüm formlar: nonce + `sanitize_*` + `esc_*`; KVKK onayı zorunlu;duplicate ve kapasite kontrolü.
- Takvim: bugün + 60 gün, en az 2 saat önce, 30 dk temel slot, seans süresi ardışık slot kaplar.
- Kapasite: `pending` + `confirmed` yer tutar, `rejected` tutmaz; `class_id + tarih` başına.
- Git kurulu değil → commit adımları "checkpoint" olarak yapılır; gerçek `git commit` atlanır.
- Mevcut WP kurulumu bozulmaz; diğer WordPress klasörlerine dokunulmaz.

## Review Focus

1. **Aynı eğitmen + tarih + saate ikinci randevu** → ikinci kayıt reddedilmeli, DB'de 1 kayıt kalmalı. Test: Task 9 Step 4 (HTTP POST + DB sayımı).
2. **Eğitmenin çalışma saati dışındaki slot** → AJAX slot listesinde görünmemeli ve POST reddedilmeli. Test: Task 9 Step 3.
3. **Kapasite dolu grup dersi** → kayıt reddedilmeli; `rejected` kayıt kapasiteyi geri bırakmalı. Test: Task 8 + Task 10.
4. **XSS / SQL injection denemesi** (ör. `<script>` içeren ad, tırnaklı slot) → çıktı kaçışı ve `$wpdb->prepare` ile güvenli işlem. Test: Task 14 Step 3.
5. **Kırık link / eksik görsel / klavye tuzağı** → tüm sayfalar 200, tüm görseller yerel ve var, mobil menü Escape ile kapanır. Test: Task 14 Step 4.

---

## File Structure (kilitlenen dosyalar)

```
wp-content/plugins/elite-fitness-core/
  elite-fitness-core.php
  includes/{cpt.php,taxonomies.php,meta-boxes.php,helpers.php,forms.php,ajax.php,admin-pages.php,install.php}
  assets/{admin.css,admin.js}
wp-content/themes/elite-fitness/
  style.css, functions.php, front-page.php, page.php, single.php, archive.php, 404.php,
  header.php, footer.php,
  archive-ef_trainer.php, single-ef_trainer.php, archive-ef_class.php, single-ef_class.php,
  archive-ef_package.php, archive-ef_program.php, single-ef_program.php, archive-ef_facility.php,
  archive-ef_faq.php,
  page-booking.php, page-rental.php, page-membership.php, page-contact.php,
  page-about.php, page-individual.php,
  template-parts/{hero.php,individual.php,group.php,packages.php,trainers.php,facilities.php,stats.php,testimonials.php,cta.php},
  inc/{customizer.php,enqueue.php,helpers.php},
  assets/css/main.css, assets/js/main.js, assets/fonts/
tests/{php-lint.ps1,smoke.php,http-smoke.ps1}
docs/KULLANIM-KILAVUZU.md
database/proje-elite-fitness.sql
exports/elite-fitness-wordpress.xml
```

---

## Task 1 — Çekirdek eklenti: CPT'ler, taxonomiler, kurulum

**Files:**
- Create: `wp-content/plugins/elite-fitness-core/elite-fitness-core.php`
- Create: `.../includes/cpt.php`, `.../includes/taxonomies.php`, `.../includes/install.php`
- Test: `tests/smoke.php`

**Interfaces:**
- Produces: `ef_register_post_types()`, `ef_register_taxonomies()`, `ef_activate()`, `ef_get_option($key, $default = '')`, `ef_update_option($key, $value)`, `ef_create_pages()`, `ef_create_menu()`.

- [ ] **Step 1: Eklenti bootstrapping** — `elite-fitness-core.php` içinde `EF_CORE_VERSION`, `EF_CORE_PATH`, `EF_CORE_URL` sabitleri; `includes/*.php` require; `register_activation_hook(__FILE__, 'ef_activate')`; `add_action('init', 'ef_register_post_types')`, `add_action('init', 'ef_register_taxonomies')`.
- [ ] **Step 2: CPT tanımları** — `ef_register_post_types()` şu slug'ları kaydeder: `ef_trainer`, `ef_package`, `ef_program`, `ef_class`, `ef_facility`, `ef_testimonial`, `ef_faq`, `ef_membership_plan` (public), `ef_booking`, `ef_rental`, `ef_membership`, `ef_message` (`public => false`, `show_in_menu => true`, `supports => ['title','editor']`). Her biri için Türkçe `labels`, `menu_icon`, `has_archive => true` (public olanlar).
- [ ] **Step 3: Taksonomiler** — `ef_register_taxonomies()`: `ef_specialty` (ef_trainer), `ef_difficulty` (ef_program, ef_class), `ef_class_category` (ef_class). `hierarchical => true`, Türkçe etiketler.
- [ ] **Step 4: Aktivasyon kurulumu** — `ef_activate()` → `ef_create_pages()` (15 sayfa, `wp_insert_post`, `_wp_page_template` atamaları, ana sayfa `show_on_front=page`), `ef_create_menu()` ("Elite Ana Menü", 7 ana öğe + footer menüsü), varsayılan `ef_options` değerleri, `flush_rewrite_rules()`.
- [ ] **Step 5: Doğrulama** — `php -l` tüm eklenti dosyaları; `php tests/smoke.php` çıktısında 12 CPT + 3 taksonomi + 15 sayfa + 2 menü doğrulanmalı.
- [ ] **Step 6: Checkpoint** — dosyaları kaydet, `WP_DEBUG` logunda hata olmadığını kontrol et (commit yok, git kurulu değil).

## Task 2 — Tema iskeleti, tasarım sistemi, Customizer

**Files:**
- Create: `wp-content/themes/elite-fitness/{style.css,functions.php,header.php,footer.php,page.php,single.php,archive.php,404.php}`
- Create: `.../inc/{customizer.php,enqueue.php,helpers.php}`, `.../assets/css/main.css`, `.../assets/js/main.js`
- Test: `tests/smoke.php`

**Interfaces:**
- Consumes: `ef_get_option()` (Task 1).
- Produces: `ef_theme_option($key, $default = '')`, `ef_customize_register($wp_customize)`, `ef_get_home_sections()`, `ef_render_section($slug)`, `ef_enqueue_assets()`.

- [ ] **Step 1: Tema bootstrap** — `style.css` header (Theme Name: Elite Fitness), `functions.php`: `after_setup_theme` (destekler, image sizes `ef-hero 1920x900`, `ef-card 800x600`), `ef_register_nav_menus()` (`primary`, `footer`, `mobile`), `require inc/*`.
- [ ] **Step 2: Tasarım token'ları** — `main.css` içinde `:root` değişkenleri (`--ef-bg:#0B0B0D`, `--ef-surface:#17171C`, `--ef-accent:#E50935`, `--ef-text:#FFF`, `--ef-muted:#B5B5B5`), mobile-first grid/card/button/typography (`clamp()`), hover/focus/reduced-motion stilleri.
- [ ] **Step 3: Customizer paneli** — `ef_customize_register()`: panel `ef_settings`; bölümler `hero`, `stats`, `cta`, `contact`, `social`, `footer`, `colors`, `home_layout`. Alanlar: metinler, `WP_Customize_Image_Control`, renk seçici, 4 istatistik (sayı+etiket), iletişim (adres/telefon/e-posta/harita/saatler), sosyal linkler, ana sayfa bölüm sıralaması (sortable hidden input + checkbox'lar).
- [ ] **Step 4: Header/footer** — `header.php`: skip link, logo (Customizer), `wp_nav_menu(primary)`, mobil menü toggle (`aria-expanded`), arama?). `footer.php`: 4 kolon, `wp_nav_menu(footer)`, iletişim ve sosyal alanlar, telif.
- [ ] **Step 5: Temel şablonlar** — `page.php`, `single.php`, `archive.php`, `404.php` → `get_header()`, `the_content()`, `get_footer()`; `body_class()` ve `_wp_page_template` uyumu.
- [ ] **Step 6: Doğrulama** — `php -l`; `php tests/smoke.php`: tema aktif, 3 menü konumu, Customizer section ID'leri mevcut, `main.css` içinde 5 renk token'ı.
- [ ] **Step 7: Checkpoint**.

## Task 3 — Meta kutuları ve örnek içerik (görsellerle)

**Files:**
- Create: `.../includes/meta-boxes.php`, `.../includes/helpers.php`
- Modify: `.../includes/install.php`, `.../elite-fitness-core.php`
- Create: `wp-content/uploads/elite-fitness/*.jpg`, `tests/assets-manifest.json`

**Interfaces:**
- Produces: `ef_get_meta($key, $post_id = null)`, `ef_get_repeater($key, $post_id = null)`, `ef_save_post_meta($post_id)`, `ef_get_trainers($args = [])`, `ef_get_packages($args = [])`, `ef_get_classes($args = [])`, `ef_get_facilities($args = [])`, `ef_format_price($amount)`, `ef_seed_content()`.

- [ ] **Step 1: Meta alanları** — `meta-boxes.php`: her CPT için `add_meta_box`; alan tipleri text/textarea/number/date/select/image/repeater. `ef_save_post_meta()` nonce + `sanitize_*` ile kayıt. Repeater alanlar JSON olarak saklanır (`wp_json_encode`), okuma `ef_get_repeater()` ile dizi döner.
- [ ] **Step 2: Ortak yardımcılar** — `helpers.php`: yukarıdaki `ef_get_*` fonksiyonları `WP_Query` ile; `ef_format_price()` `number_format($n, 0, ',', '.') . ' ₺'`.
- [ ] **Step 3: Görselleri indir** — Unsplash'tan 25–30 fotoğraf `Invoke-WebRequest` ile `uploads/elite-fitness/` altına indirilir; isimler anlamlı (`antrenor-1.jpg`, `hiit.jpg`, `salon-ana.jpg` ...); `tests/assets-manifest.json` dosya listesini tutar. Aynı görsel iki farklı içerikte kullanılmaz.
- [ ] **Step 4: Örnek içerik** — `ef_seed_content()`: 6 antrenör (farklı uzmanlık, gün/saat, sertifika), 6 paket, 6 program, 6 ders, 4 tesis, 8 yorum, 8 SSS, 4 üyelik planı; her biri ilgili görsellerle ve Türkçe metinle. 4 popüler paket/plan "önecik" flag. Idempotent: `ef_seeded` option'u varsa tekrar eklemez.
- [ ] **Step 5: Doğrulama** — `php tests/smoke.php`: CPT sayıları (6/6/6/6/4/8/8/4), her CPT'nin `_thumbnail_id` veya görsel meta'sı dolu, tüm manifest dosyaları diskte mevcut, `php -l` temiz.
- [ ] **Step 6: Checkpoint**.

## Task 4 — Ana sayfa ve bölüm sıralaması

**Files:**
- Create: `front-page.php`, `template-parts/*.php`, `assets/js/main.js` (sortable/reveal)
- Modify: `inc/customizer.php`, `inc/helpers.php`
- Test: `tests/http-smoke.ps1`

**Interfaces:**
- Consumes: `ef_get_home_sections()`, `ef_render_section($slug)`.
- Produces: `ef_home_section_defaults()`.

- [ ] **Step 1: Bölüm varsayılanları** — `ef_home_section_defaults()` = `['hero','individual','group','packages','trainers','facilities','stats','testimonials','cta']`; `ef_get_home_sections()` Customizer'dan sıra+görünürlüğü okur, geçersiz slug'ları filtreler.
- [ ] **Step 2: Template part'lar** — 9 dosya; her biri CPT/ Customizer verisinden veri çeker, `esc_html`/`esc_url` ile çıktılar, görseller `wp_get_attachment_image` ile gelir. Hero başlığı **"Gücünü Keşfet, Sınırlarını Aş."** ve iki buton: "Antrenörlerimizi Keşfet", "Hemen Randevu Al".
- [ ] **Step 3: front-page.php** — `ef_get_home_sections()` döngüsüyle `get_template_part('template-parts/'.$slug)`; bölüm başlıkları `h2`, kartlar `article`.
- [ ] **Step 4: JS** — IntersectionObserver reveal, sticky header, mobil menü (Escape/outside click), `prefers-reduced-motion`, smooth scroll, Customizer sortable için admin JS'en ayrı upload.
- [ ] **Step 5: Doğrulama** — `http-smoke.ps1` ana sayfa 200, 9 bölüm DOM'da sırayla, hero başlığı metni, 9 görsel `src` yerel ve HTTP 200.
- [ ] **Step 6: Checkpoint**.

## Task 5 — Standart sayfalar, menüler, SSS

**Files:**
- Create: `page-about.php`, `page-contact.php`, `page-individual.php`, `archive-ef_faq.php`
- Modify: `includes/install.php` (Gizlilik taslağını yayına alma)
- Test: `tests/http-smoke.ps1`

**Interfaces:**
- Consumes: `ef_get_option()`.

- [ ] **Step 1: Hakkımızda / Bireysel Antrenman** — `the_content()` + CPT'lerden fayda/hedef listeleri; "Antrenmanı Seç" butonu `?training=individual` ile randevuya yönlenir.
- [ ] **Step 2: İletişim** — Customizer adres/telefon/e-posta/harita + iletişim formu (`ef_handle_contact` action'una POST, nonce + KVKK).
- [ ] **Step 3: SSS akordeonu** — `archive-ef_faq.php`: `<details>`/`<summary>` + ARIA; kategori filtresi.
- [ ] **Step 4: Gizlilik Politikası** — mevcut draft sayfa yayına alınır, KVKK aydınlatma metni Türkçe yazılır.
- [ ] **Step 5: Doğrulama** — tüm 15 sayfa HTTP 200 ve doğru `_wp_page_template`; menü linkleri 200; Gizlilik sayfası publish.
- [ ] **Step 6: Checkpoint**.

## Task 6 — Antrenörler ve PT paketleri

**Files:**
- Create: `archive-ef_trainer.php`, `single-ef_trainer.php`, `archive-ef_package.php`
- Modify: `includes/ajax.php` (trainer filter AJAX)
- Test: `tests/smoke.php`, `tests/http-smoke.ps1`

**Interfaces:**
- Consumes: `ef_get_trainers()`, `ef_get_packages()`, `ef_get_repeater()`.
- Produces: `ef_ajax_filter_trainers()`.

- [ ] **Step 1: Antrenör listesi** — uzmanlık filtresi (`ef_specialty`) AJAX ile, kartlar fotoğraf/unvan/deneyim/uzmanlık + "Profili Gör" ve "Randevu Al" (`?trainer={ID}`).
- [ ] **Step 2: Antrenör detayı** — fotoğraf, biyografi, eğitim, sertifikalar, uzmanlıklar, çalışma günleri/saatleri tablosu, haftalık takvim (AJAX slot endpoint'i Task 9'da), randevu butonu.
- [ ] **Step 3: Paketler** — `archive-ef_package.php`: fiyat kartları, seans/süre/geçerlilik/dahil hizmetler, popüler rozet, "Paketi Seç" → `?package={ID}&training=individual`.
- [ ] **Step 4: AJAX filtre** — `wp_ajax_` + `wp_ajax_nopriv_ef_filter_trainers`, nonce kontrolü, sanitized taxonomy slug, JSON yanıt.
- [ ] **Step 5: Doğrulama** — 6 antrenör detay sayfası 200, filtre AJAX 200 + JSON, 6 paket kartı ve fiyat formatı `₺` ile.
- [ ] **Step 6: Checkpoint**.

## Task 7 — Bireysel antrenman ve antrenman programları

**Files:**
- Create: `archive-ef_program.php`, `single-ef_program.php`
- Modify: `page-individual.php`
- Test: `tests/http-smoke.ps1`

**Interfaces:**
- Consumes: `ef_get_repeater()`, `ef_get_meta()`.

- [ ] **Step 1: Program listesi** — zorluk filtresi, kartlar süre/ekipman/atanan eğitmen ile.
- [ ] **Step 2: Program detayı** — hedefler, içerik, zorluk, ekipman, süre, uygun katılımcı, haftalık program tablosu (`ef_get_repeater('weekly_schedule')`), atanan eğitmen kartı, "Bu Programla Randevu Al".
- [ ] **Step 3: Bireysel sayfa zenginleştirme** — seans süresi seçimi (30/45/60/90), eğitmen seçimi, paket özeti, randevu butonu (seçimleri query string ile taşır).
- [ ] **Step 4: Doğrulama** — 6 program detayı 200, haftalık tablo satırları > 0, individual sayfasında 4 süre seçeneği.
- [ ] **Step 5: Checkpoint**.

## Task 8 — Grup antrenmanları ve kayıt akışı

**Files:**
- Create: `archive-ef_class.php`, `single-ef_class.php`
- Modify: `includes/forms.php`, `includes/ajax.php`
- Test: `tests/smoke.php`

**Interfaces:**
- Consumes: `ef_get_classes()`, `ef_get_repeater()`.
- Produces: `ef_handle_class_registration()`, `ef_ajax_join_class()`.

- [ ] **Step 1: Ders listesi/detay** — kategori + zorluk filtresi, fotoğraf, süre, kapasite, eğitmen, haftalık seans çizelgesi.
- [ ] **Step 2: Kayıt formu** — ders detayında tarih + seans seçimi, ad/soyad/e-posta/telefon + KVKK; POST `admin_post_ef_class_registration`.
- [ ] **Step 3: Kapasite mantığı** — `ef_count_class_registrations($class_id, $date)` → pending+confirmed sayar; capacity'den küçükse `ef_booking` kaydı (`training_type='group'`, `class_id`, `date`, `time`), aksi halde hata.
- [ ] **Step 4: AJAX kayıt** — `ef_ajax_join_class()` nonce + aynı kapasite kontrolü, JSON `{success, message}`.
- [ ] **Step 5: Doğrulama** — smoke testi: kapasite 12 iken 12 kayıt başarılı, 13. kayıt hata; bir kayıt rejected yapılınca yer açılır.
- [ ] **Step 6: Checkpoint**.

## Task 9 — Online randevu sistemi (kritik)

**Files:**
- Create: `page-booking.php`
- Modify: `includes/helpers.php`, `includes/forms.php`, `includes/ajax.php`
- Test: `tests/smoke.php`, `tests/http-smoke.ps1`

**Interfaces:**
- Consumes: `ef_get_trainers()`, `ef_get_packages()`, `ef_get_repeater()`.
- Produces: `ef_get_booking_slots($trainer_id, $date)`, `ef_is_slot_available($trainer_id, $date, $time, $duration, $exclude_id = 0)`, `ef_handle_booking()`, `ef_set_flash($key, $data)`, `ef_get_flash($key)`.

- [ ] **Step 1: Form sayfası** — 10 alan: ad soyad, e-posta, telefon, antrenman türü, eğitmen, paket, tarih, saat, mesaj, KVKK. Query string ön seçimleri (`trainer`, `package`, `training`, `date`) doldurur. Tarih input min=today max=+60d.
- [ ] **Step 2: Slot üretimi** — `ef_get_booking_slots()` eğitmenin çalışma günleri/saatlerinden 30 dk'lık slotlar üretir; bugün için `now+2saat` öncesini atar; dolu slotları `ef_is_slot_available()` ile filtreler. AJAX endpoint `ef_ajax_get_slots`.
- [ ] **Step 3: Çakışma kontrolü** — `ef_is_slot_available()`: aynı eğitmen + tarih + slot aralığı `status IN ('pending','confirmed')` sorgusu (`$wpdb->prepare`), seans süresi kadar ardışık slot kontrolü.
- [ ] **Step 4: Handler** — `ef_handle_booking()`: nonce, tüm alan doğrulama (is_email, telefon regex, tarih/saat formatı, eğitmen çalışma saati, paket-tür uyumu, KVKK), çakışma, `wp_insert_post` (`ef_booking`, `post_status=publish`), tüm meta kaydı, referans no `EF-YYYYMMDD-XXXX`, flash + `wp_safe_redirect` onay sayfasına.
- [ ] **Step 5: Flash mesajlar** — cookie token + transient ile hata/eski girdi taşıma; onay sayfasında randevu no, eğitmen, tarih/saat, paket gösterimi.
- [ ] **Step 6: Doğrulama** — HTTP POST geçerli randevu → DB'de 1 kayıt + onay sayfasında no; aynı eğitmen/saat ikinci POST → hata mesajı ve DB hâlâ 1 kayıt; çalışma saati dışı saat reddedilir.
- [ ] **Step 7: Checkpoint**.

## Task 10 — Yönetici: randevu/kayıt onayları ve e-posta

**Files:**
- Create: `includes/admin-pages.php`, `assets/admin.css`, `assets/admin.js`
- Modify: `includes/forms.php` (wp_mail bildirimleri)
- Test: `tests/smoke.php`

**Interfaces:**
- Produces: `ef_admin_menu()`, `ef_render_records_page($type)`, `ef_update_record_status($id, $status)`.

- [ ] **Step 1: Admin menüsü** — `Elite Fitness` → Randevular, Grup Kayıtları, Salon Kiralamaları, Üyelikler, Mesajlar, Ayarlar (Customizer linki).
- [ ] **Step 2: Liste tabloları** — her kayıt türü için `WP_List_Table` alt sınıfı: durum filtresi, arama, kolonlar (ad, tarih, eğitmen/tesis, durum, referans), row action "Onayla / Reddet", toplu işlem.
- [ ] **Step 3: Durum güncelleme** — `ef_update_record_status()`: nonce + capability (`manage_options`), meta `_ef_status`, red yapan kayıt kapasiteyi bırakır.
- [ ] **Step 4: Meta kutusu** — kayıt detayında tüm alanlar, admin notu, durum; e-posta bildirimi `wp_mail` (yönetici + kullanıcı).
- [ ] **Step 5: Doğrulama** — smoke: admin sayfaları render edilir, durum değişimi DB'ye yansır, rejected kayıt kapasiteyi geri bırakır, nonce'suz istek reddedilir.
- [ ] **Step 6: Checkpoint**.

## Task 11 — Salonlar, kiralama ve üyelik

**Files:**
- Create: `archive-ef_facility.php`, `single-ef_facility.php` (varsa), `page-rental.php`, `page-membership.php`
- Modify: `includes/forms.php`, `includes/helpers.php`, `includes/admin-pages.php`
- Test: `tests/http-smoke.ps1`, `tests/smoke.php`

**Interfaces:**
- Produces: `ef_handle_rental()`, `ef_handle_membership()`, `ef_has_rental_conflict($facility_id, $date, $start, $end)`.

- [ ] **Step 1: Salon sayfaları** — galeri, ekipmanlar, kapasite, açılış saatleri, kiralama fiyatı, "Kiralama Talebi Oluştur" butonu (`?facility={ID}`).
- [ ] **Step 2: Kiralama formu** — ad, iletişim, tesis, tarih, başlangıç/bitiş, katılımcı, ek istek, KVKK; çakışma kontrolü (`ef_has_rental_conflict`, aralık örtüşmesi), `ef_rental` kaydı, referans no, onay sayfası.
- [ ] **Step 3: Üyelik sayfası** — 4 üyelik planı (fiyat/süre/avantajlar, popüler vurgusu), başvuru formu (ad, e-posta, telefon, plan, adres, KVKK), `ef_membership` kaydı, "onay bekliyor" durumu (asla aktif denmez).
- [ ] **Step 4: Doğrulama** — form POST'ları DB'ye kayıt, çakışan kiralama reddi, üyelik başvurusu durum `pending`, admin listelerinde görünür.
- [ ] **Step 5: Checkpoint**.

## Task 12 — Erişilebilirlik paneli

**Files:**
- Modify: `header.php`, `assets/css/main.css`, `assets/js/main.js`
- Test: `tests/http-smoke.ps1`

**Interfaces:**
- Produces: `ef-a11y-panel` DOM, `localStorage.efA11y` state.

- [ ] **Step 1: Panel DOM** — header'da `<button id="ef-a11y-toggle" aria-expanded="false">`, panel içinde A+, A−, yüksek kontrast, gri ton, sıfırlama; her biri `aria-pressed` ve klavye ile erişilebilir.
- [ ] **Step 2: CSS** — `html.ef-large` font ölçeği, `html.ef-contrast` yüksek kontrast token'ları, `html.ef-grayscale` filter, `prefers-reduced-motion`, görünür `:focus-visible`, skip link.
- [ ] **Step 3: JS** — `localStorage.efA11y` ile kalıcılık, toggle/aria state, Escape ile kapanma, sıfırlama tüm sınıfları kaldırır.
- [ ] **Step 4: Doğrulama** — panel DOM'da, JS konsol hatası yok, sınıflar localStorage ile doğru uygulanıyor (tarayıcı testi), tüm formlarda `<label for>` ve alt metin kontrolü.
- [ ] **Step 5: Checkpoint**.

## Task 13 — Veritabanı export ve yönetim cilası

**Files:**
- Create: `database/proje-elite-fitness.sql`, `exports/elite-fitness-wordpress.xml`
- Modify: `includes/admin-pages.php`
- Test: `tests/smoke.php`

**Interfaces:**
- Consumes: tüm CPT'ler.

- [ ] **Step 1: SQL dump** — `mysqldump -u root proje > database/proje-elite-fitness.sql`; dosya boyutu > 0 ve `CREATE TABLE wp_posts` içerir.
- [ ] **Step 2: WXR export** — WP export API (`wp_export` / `WXR_Exporter`) ile tüm içerik `exports/elite-fitness-wordpress.xml`'e yazılır; XML `wp:post_type` etiketleri içerir.
- [ ] **Step 3: Admin cilası** — CPT list kolonları (fiyat, seans, durum, tarih), hızlı düzenleme, "Ayarlar" bağlantısı, Türkçe admin notları.
- [ ] **Step 4: Doğrulama** — SQL dosyası `mysql` ile geri yüklenebilir (ayrı test DB'sinde), XML geçerli, admin sayfaları fatal-free.
- [ ] **Step 5: Checkpoint**.

## Task 14 — Tam test, hata düzeltme, teslim belgeleri

**Files:**
- Create: `docs/KULLANIM-KILAVUZU.md`, `README.md`
- Modify: `tests/*.ps1`, gerekli tüm dosyalar
- Test: tüm test dosyaları

**Interfaces:**
- Consumes: tüm sistem.

- [ ] **Step 1: Statik test** — `php-lint.ps1` tüm PHP dosyalarında `No syntax errors detected`; `WP_DEBUG` log boş.
- [ ] **Step 2: Smoke test** — `tests/smoke.php` tüm CPT/sayfaları/opsiyonları doğrular, 0 başarısızlık.
- [ ] **Step 3: Güvenlik testi** — `<script>alert(1)</script>` içeren randevu adı kaçışlı çıktı; SQL injection denemesi `$wpdb->prepare` ile güvenli; nonce'suz POST 403/hatalı yönlendirme.
- [ ] **Step 4: HTTP + tarayıcı testi** — 15 sayfa + detay sayfaları 200; tüm görsel URL'leri 200; mobile/tablet/desktop; randevu/grup/kiralama/üyelik formları uçtan uca; erişilebilirlik paneli; klavye ile menü gezinme.
- [ ] **Step 5: Hata düzeltme** — bulunan hatalar düzeltilir, testler tekrarlanır.
- [ ] **Step 6: Teslim belgeleri** — Türkçe kullanım kılavuzu (kurulum, admin, antrenör/paket/randevu/üyelik/kiralama yönetimi, içerik güncelleme, export), README (GitHub için), yerel repo hazırlığı + push talimatları (Git kurulu değil).
- [ ] **Step 7: Final checkpoint** — tüm kontroller yeşil, dosya listesi teslime hazır.
