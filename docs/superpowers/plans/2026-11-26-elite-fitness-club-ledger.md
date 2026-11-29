# SDD ledger — plan: C:\xampp\htdocs\proje\docs\superpowers\plans\2026-11-26-elite-fitness-club.md

Setup ruling: Git kurulu değil ve proje bir git repo değil → `using-git-worktrees`, `task-start`/`task-done` script'leri ve `git commit` adımları uygulanamıyor. Kullanıcı açıkça `C:\xampp\htdocs\proje` içinde yeni WP üzerinde çalışılmasını istedi. Bu yüzden doğrudan bu dizinde çalışılıyor; ilerleme bu ledger ile takip edilecek, commit yerine "checkpoint" (php -l + smoke test) yapılacak. Maliyet: geri alma için git geçmişi yok, dosya yedekleri/testler güvenlik ağı.

Setup ruling: Spec ve plan okundu. Pre-flight interface taraması:
- Task 1 → Task 2: `ef_get_option` üretiliyor, tema tüketiyor → uyumlu.
- Task 1/3 → Task 4-11: `ef_get_trainers/packages/classes/facilities`, `ef_get_repeater`, `ef_get_meta` üretiliyor, şablonlar tüketiyor → uyumlu.
- Task 3 → Task 6-8: görseller ve örnek içerik üretiliyor, listeleme şablonları tüketiyor → uyumlu.
- Task 9 → Task 6: `ef_get_booking_slots` antrenör detayında kullanılacak; Task 6 takvim placeholder'ı Task 9'da gerçekleşecek → bilinçli sıra, çakışma yok.
- Task 8 → Task 10: `ef_booking` grup kayıtları admin listesinde görünecek → aynı CPT, uyumlu.
- Task 9 → Task 10: durum meta `_ef_status` aynı anahtar → uyumlu.

Pre-flight: plan, Task 3'te görselleri indirmeyi ve Task 1'de aktivasyonu içeriyor; aktivasyon sırasında örnek içerik henüz yok, bu yüzden `ef_activate()` sadece sayfa/menü/opsiyon kurar, `ef_seed_content()` Task 3'te ayrıca çağrılır. Ruling: aktivasyon seeded içerik üretmez, idempotent seeder ayrı çalışır — böylece ilk açılışta boş CPT olmaz ve tekrar aktivasyonda duplicate oluşmaz.

Task 1: complete (checkpoint, tests: php tests/smoke.php 1 → PASS 49 / FAIL 0; php -l temiz). 12 CPT, 3 taksonomi, 15 yayınlanmış sayfa + doğru template meta, 2 menü, permalink /%postname%/, varsayılan ef_options yazıldı. Ruling: Task 1'in `ef_get_option` ihtiyacı için helpers.php bu task'ta oluşturuldu (planda Task 3'te listeli) — bağımdalık sırası gereği; Task 3 dosyayı genişletecek.

Task 2: complete (checkpoint, tests: php tests/smoke.php 2 → PASS 19 / FAIL 0; php -l temiz). Tema aktif, menü konumları bağlandı, 8 Customizer bölümü + 5 kritik kontrol kayıtlı, HTTP GET / → 200 ve tema CSS'i yükleniyor. Ruling: smoke testindeki Customizer kontrol kimliği plan/metinle uyumlu olması için `contact_phone` olarak düzeltildi (`ef_contact_phone` değil) — tema ayar anahtarları installer ile aynı.

Task 3: complete (checkpoint, tests: php tests/smoke.php 3 → PASS 25 / FAIL 0; php -l temiz). 32 yerel fotoğraf indirildi ve medya kütüphanesine kaydedildi; 6/6/6/6/4/8/8/4 örnek içerik + meta + thumbnail + taksonomi terimleri oluşturuldu; meta kutu/repeater/admin JS hazır. Ruling: seeder'da manifest yolu `dirname(__DIR__, 4)` olacak şekilde düzeltildi (2 ve 3 yanlış klasöre çıkıyordu); yol hatası yüzünden oluşan boş medya kayıtları silinip örnek içerik idempotent olarak yeniden üretildi. Bu hatayı yakalamak için smoke testine thumbnail doğrulaması eklendi.

Task 4: complete (checkpoint, tests: tests/http-smoke.ps1 -Tasks 4 → PASS 15 / FAIL 0). 9 bölüm Customizer sırasıyla render ediliyor, hero metin/butonları ve yerel görseller doğrulandı; bölüm başlık/açıklamaları Customizer'a eklendi. Ruling: `http-smoke.ps1` UTF-8 BOM ile kaydedildi (PowerShell 5.1 BOM'suz dosyada Türkçe karakterleri yanlış.decode ediyordu) — test doğruluğu için.

Task 5: complete (checkpoint, tests: tests/http-smoke.ps1 -Tasks 5 → PASS 17 / FAIL 0). 15 sayfa 200, SSS 8 `<details>`, iletişim formu + harita, Gizlilik sayfası KVKK metniyle yayında. Ruling: Gizlilik Politikası içeriği veritabanında düzenlenebilir WP sayfası olarak güncellendi (`tests/privacy-content.html` kaynak dosya), PHP içine gömülmedi.

Task 6: complete (checkpoint, tests: tests/http-smoke.ps1 -Tasks 6 → PASS 13 / FAIL 0; smoke.php 6 → PASS 1 / FAIL 0). Antrenör listesi/detayı, uzmanlık AJAX filtresi (canlı POST ile JSON doğrulandı), 6 fiyat kartı ve popüler rozet hazır.

Task 7: complete (checkpoint, tests: tests/http-smoke.ps1 -Tasks 7 → PASS 10 / FAIL 0). Bireysel antrenman sayfasında 4 seans süresi + eğitmen seçimi + randevu yönlendirmesi; 6 program listesi ve detayda hedefler, içerik, haftalık tablo, ekipman ve atanan antrenör mevcut. Ruling: test regex'i `selected` attribute'lu `<option>`ları da kapsayacak şekilde düzeltildi.

Task 8: complete (checkpoint, tests: http-smoke.ps1 -Tasks 8 → PASS 7 / FAIL 0; smoke.php 8 → PASS 10 / FAIL 0). 6 grup dersi, filtre, detay, seans çizelgesi ve kayıt formu hazır; kapasite mantığı geçici kayıtlarla test edildi (dolunca red, silince yer açılma). Flash mesajlar cookie+transient ile implement edildi; aynı mekanizma randevuda kullanılacak.

Task 9: complete (checkpoint, tests: smoke.php 9 → PASS 11 / FAIL 0; http-smoke.ps1 -Tasks 9 → PASS 8 / FAIL 0). Randevu formu 10 alan, AJAX müsait saatler, 30 dk slot, 2 saat kuralı, çakışma/ardışık slot kontrolü, nonce+KVKK+doğrulama, DB kaydı, onay ekranı ve e-posta hazır. Uçtan uca HTTP testi geçerli randevuyu DB'ye yazdı, aynı saate ikinci denemeyi reddetti ve test kayıtlarını temizledi. Ruling: slot üretiminde `DateTime::createFromFormat('H:i', ...)` tarihi bugüne çekiyordu; gelecek tarihli erken slotlar yanlışlıkla "en az 2 saat" kontrolüne takılıyordu. `Y-m-d H:i` formatına geçilerek düzeltildi; bu hata smoke testindeki slot sayısı assertion'ı ile yakalandı. Booking motoru plan'dan ayrı olarak `includes/booking.php` dosyasına konuldu (sorumluluk ayrımı; forms.php zaten büyümüştü).

Task 10: complete (checkpoint, tests: smoke.php 10 → PASS 9 / FAIL 0). Elite Fitness yönetici menüsü, 6 liste sayfası (randevu/grup/kiralama/üyelik/mesaj/ayarlar), durum filtresi, onayla/reddet/beklemeye al row action'ları, nonce koruması, CPT list kolonları ve kayıt detay meta kutusu hazır. Admin listesi gerçek HTML çıktısı üzerinden doğrulandı.

Task 11: complete (checkpoint, tests: smoke.php 11 → PASS 6 / FAIL 0; http-smoke.ps1 -Tasks 11 → PASS 12 / FAIL 0). 4 salon + galeri, kiralama formu (çakışma/kapasite/doğrulama) ve 4 üyelik planı + başvuru formu hazır; uçtan uca POST testleri DB kaydını, çakışan kiralamanın reddini ve üyelik başvurusunun "bekliyor" durumunu doğruladı; test kayıtları temizlendi.

Task 12: complete (checkpoint, tests: http-smoke.ps1 -Tasks 12 → PASS 9 / FAIL 0; gerçek tarayıcı doğrulaması). Skip link, ♿ düğmesi ve 5 kontrol DOM'da. Tarayıcıda: panel açıldı (aria-expanded=true), A+×2 → `ef-font-xlarge`, kontrast + gri ton sınıfları uygulandı, `aria-pressed=true`, sıfırlama sınıfları ve localStorage'ı temizledi; konsol hatası yok. localStorage anahtarı `efA11y`.

Task 13: complete (checkpoint, tests: smoke.php 13 → PASS 6 / FAIL 0). `database/proje-elite-fitness.sql` (mysqldump, 701 KB) ve `exports/elite-fitness-wordpress.xml` (116 item, geçerli WXR 1.2) üretildi. Ruling: export testleri ilk başta yanlış kapsam kullanıyordu (SQL başlığında arama, XML'de `$xml->item`); doğru kontroller `CREATE TABLE wp_posts` ve `$xml->channel->item` olarak düzeltildi. Admin list kolonları ve detay meta kutusu Task 10'da tamamlandığı için bu task yalnızca export'u kapsadı.

Task 14: complete (checkpoint, tests: php-lint.ps1 → 53/0; smoke.php → 138/0; http-smoke.ps1 → 93/0; review-regressions.php → 19/0). Türkçe kullanım kılavuzu, README, .gitignore, güvenlik testleri (XSS kaçışı, nonce'suz POST reddi) ve son exportlar hazır. Site başlığı `ELITE FITNESS CLUB`, saat dilimi `Europe/Istanbul`, locale `tr_TR`.

Final review: fresh subagent (general purpose) code-reviewer.md ile, plan/spec/ledger + disk dosyaları üzerinde yapıldı. \"With fixes\" kararı. Bulgu ve işlemler:

Final: fixed Critical — 2 saat kuralı saat dilimi farkı yüzünden POST'ta atlanıyordu — `ef_is_slot_too_soon` RED→GREEN, tüm suite 138/138 + 93/93. Artık tüm tarih/saat aritmetiği `ef_site_datetime()` ile `wp_timezone()` içinde.
Final: fixed Critical — paket süresi doğrulamadan sonra uygulanıyordu, 90 dk kayıt çakışma/çalışma saati kontrollerinden kaçabiliyordu — `ef_resolve_booking_duration` RED→GREEN, suite 138/138 + 93/93. Nihai süre doğrulamadan önce çözülüyor ve whitelist'e tabi.
Final: fixed Important — check-then-insert yarışı (randevu/grup/kiralama) — `ef_acquire_lock`/`ef_release_lock` RED→GREEN, suite 138/138 + 93/93. Kısa ömürlü anahtar kilitleri kritik bölümü seri hale getiriyor.
Final: fixed Important — aynı e-posta bir grup dersine birden fazla kayıt açabiliyordu — `ef_has_class_registration` RED→GREEN, suite 138/138 + 93/93.
Final: fixed (yeniden derecelendirildi: Important) — 60. gün sunucuda sessizce reddediliyordu — `ef_is_valid_booking_date` REGEX/gün testi RED→GREEN, suite 138/138 + 93/93.
Final: fixed (yeniden derecelendirildi: Important) — yeniden aktivasyon admin düzenlemelerini siliyordu — `ef_installed` bayrağı RED→GREEN (regression testi), mevcut kuruluma bayrak yazıldı.
Final: fixed — iç içe `<a>` (custom logo) — header.php düzenlendi, HTTP suite 93/93.
Final: fixed — şablonlar admin dropdown'ında seçilemiyordu — 13 şablona `Template Name` başlığı eklendi, HTTP suite 93/93. Kullanıcının "her şeyi ben düzenleyeyim" şartı için gerekli.
Final: fixed — A+/A− için yanıltıcı `aria-pressed` kaldırıldı; CSS `url()` kaçışı yerine `<img>` katmanı kullanıldı; 30 dk grid sunucu tarafında da doğrulandı. HTTP suite 93/93.

Final: Ruling: CPT archive route'ları kapalı, listeleme sayfa şablonlarıyla yapılıyor — tüm 15 sayfa ve linkler HTTP 200, kırık link yok; ayrı archive route açmak site yapısını değiştirirdi — maliyet: CPT permalink'i olmayan içerikler doğrudan `/antrenor/...` dışında listelenemez, ancak tüm UI akışları çalışıyor.
Final: Ruling: `ef_ajax_join_class` endpoint'i yok, grup kaydı nonce/kapacite kontrollü `admin_post` formuyla yapılıyor — işlevsel eşdeğer, ölü UI yok — maliyet: AJAX ile sayfa yenilenmeden kayıt mümkün değil; tercih edilirse sonraki bir turda eklenir.
Final: Ruling: ön yüz üyelik girişi / başvuru sorgulama yok — spec §2'de kapsam dışı, numara tahmini güvenlik riski — maliyet: üye kendi başvurusunu ön yüzden sorgulayamaz; yönetici panelinden görüntülenir.
Final: Ruling: ödeme tahsilatı yok — spec §2'de kapsam dışı (başvuru/seç akışı) — maliyet: gerçek ödeme alınamaz.
Final: Ruling: `wp_mail` hata mesajları kullanıcıya yansıtılmıyor — spec §9 bunu açıkça istiyor — maliyet: e-posta gönderilemezse kullanıcı bunu formdan göremez, yönetici log'una bakılır.
Final: Ruling: grup dersi kaydında 2 saat kuralı uygulanmıyor — plan grup akışı için çizelge + kapasite öngörüyor; 2 saat kuralı randevuya özel — maliyet: kullanıcı grup dersine 1 saat önceden kayıt olabilir; kapasite korunuyor.

Kullanıcı bildirimi — "Özelleştir'e tıklayınca tema bozuldu": Kök neden temada `index.php` bulunmamasıydı; WordPress 7.1 temayı "Şablon eksik" diye işaretleyip aktif temayı `twentytwentyfive`'e geri almış, admin bar'da "Siteyi düzenle" (blok editörü) ve stylesız önizleme görünmüştü. Düzeltme: `wp-content/themes/elite-fitness/index.php` eklendi, tema `elite-fitness` olarak yeniden aktifleştirildi, `wp_get_theme('elite-fitness')->errors()` boş doğrulandı. Tüm testler tekrar çalıştı: smoke 138/0, HTTP 93/0. SQL ve WXR exportları son duruma göre yenilendi (WXR 118 item). Geçici doğrulama dosyaları silindi.

Kullanıcı bildirimi — "Tesis Olanakları ve Üyelik İşlemleri eksik, menuda yok; resimler gözükmüyor": Üyelik İşlemleri sayfası vardı ama sadece alt menüdeydi; Tesis Olanakları hiç yoktu. Görseller aslında yükleniyordu (tarayıcıda 9/9 ve 8/8 resim naturalWidth>0), eksik olan sayfa ve menü bağlantısıydı. Düzeltme: yeni `ef_amenity` CPT'si + 8 fotoğraflı olanak (admin'den düzenlenebilir), `page-amenities.php` şablonu, `tesis-olanaklari` sayfası, ana menüye "Tesis Olanakları" ve "Üyelik İşlemleri" eklendi (mevcut düzenlemeler ezilmedi, `ef_pages_v2` bayrağı). Ayrıca yanlış eşleşen fotoğraflar değiştirildi: duş, kafe ve otopark için doğru Unsplash görselleri indirildi; attachment eşleştirmesi `guid LIKE '%/dosya'` ile tam yol bazına alındı (`otopark.jpg` yanlışlıkla `tesis-otopark.jpg`'a düşüyordu). Son testler: lint 55/0, smoke 145/0, regression 19/0, HTTP 99/0; tarayıcıda 8 kart / 9 görsel yüklü, kırık görsel 0. Exportlar yenilendi (WXR 133 item).

Kullanıcı bildirimi — "ön görünen resimler görünmüyor, antrenman/salon bilgileri eksik, olanak kutuları tıklanmıyor, menü taşıyor" + değerlendirme tablosundaki mağaza/ödeme maddesi. Systematic debugging Faz 1 kanıtları: (a) 6 PT paketinin hiçbirinde thumbnail yok (diğer CPT'lerde 6/6, 6/6, 4/4, 8/8); (b) olanak kartlarında `<a>` yok ve `single-ef_amenity.php` yok; (c) 1000px viewport'ta nav sağ kenarı 1312px, header 985px, çünkü hamburger breakpoint 760px; (d) program/ders/salon kartlarında hedef, ekipman, seans, eğitmen bilgileri kart üzerinde yok. Kök nedenler bunlar; doğrulandı.

Düzeltmeler (failing testler önce yazıldı, RED→GREEN):
Final: fixed — paket görseli yok — smoke `ef_package thumbnails=6` RED→GREEN; 6 pakete yerel görsel atandı, fiyat kartlarında gösteriliyor; tarayıcıda 6 görsel, kırık 0.
Final: fixed — olanak kartları tıklanmıyor / detay yok — `single-ef_amenity.php` + kart linkleri + 4 detaylı özellik/konum/saat/kapasite RED→GREEN; tarayıcıda kart tıklaması detay sayfasına gitti, 4 özellik ve bilgi kutusu doğrulandı.
Final: fixed — menü taşması — hamburger breakpoint 1200px, 1201px+ için sıkı nav ve geniş header container, tarayıcıda overflow=false doğrulandı.
Final: fixed — eğitim/salon bilgileri eksik — program kartlarına hedef/ekipman/eğitmen, ders kartlarına seans saatleri/eğitmen, salon kartlarına ekipman önizlemesi eklendi.
Final: fixed — mağaza/ödeme bağlantısı yok — Customizer `ef_payment` bölümü + `market_payment_url/label/text`, paket ve üyelik sayfalarında `#ef-payment` kutusu; gerçek URL kullanıcıdan bekleniyor, şu an "yönetici tarafından eklenecek" etiketi gösteriliyor.

Son doğrulama: lint 56/0, smoke 148/148, regression 19/19, HTTP 103/103. Exportlar yenilendi (WXR 133 item).

Kullanıcı bildirimi — "resimler dışarıdan görünmüyor, başarılarımız rakamları görünmüyor". Systematic debugging kanıtları: trainer kartlarında `<a class="ef-card-image">` boş (içinde `<img>` yok); istatistik DOM'u `<strong></strong><span></span>` ve ef-reveal opacity 0 (içerik yok). Kök nedenler: (1) `ef_card_image()` `the_post_thumbnail()` kullanıyordu — global `$post` archive/page bağlamında ilgili içerik olmadığı için çıktı boştu; (2) `ef_default_options()` anahtarları `stat_1_number` vb., Customizer/şablon ise `ef_stat_1_number` kullanıyordu — `ef_theme_option()` boş dönüyordu. Failing testler önce yazıldı (card image HTML + stat option key + HTTP görsel/sayı), RED doğrulandı.

Final: fixed — `ef_card_image()` artık `get_the_post_thumbnail($post_id, ...)` ile doğru post'un görselini basıyor; thumbnail yoksa yerel yedek görsel (defense-in-depth) — smoke/HTTP RED→GREEN, tarayıcıda 6/6 antrenör görseli yüklü, kırık 0.
Final: fixed — varsayılan ayar anahtarları `ef_hero_*`, `ef_stat_*`, `ef_cta_*` olarak Customizer kimlikleriyle eşitlendi; `ef_default_options()` yeniden çalıştırıldı — smoke/HTTP RED→GREEN, tarayıcıda 4 istatistik metni ve opacity 1 doğrulandı. Ayrıca stats/about şablonlarına açık varsayılan değerler eklendi (defense-in-depth).

Son doğrulama: lint 56/0, smoke 150/150, regression 19/19, HTTP 105/105. Exportlar yenilendi (WXR 133 item).

Kullanıcı bildirimi — "yazı hataları var, fotoğraflar grup antrenmanlara uymuyor". Kanıt: DB'de `_ef_schedule` = `Salu0131`, `u00c7aru015famba`; antrenör `_ef_availability` de aynı bozuklukta. Kök neden: `wp_json_encode()` Türkçe karakterleri `\u0131` olarak kaçırıyor, WordPress `update_post_meta()` ise değeri `wp_unslash()` ile işleyip ters eğik çizgiyi siliyor → DB'de `u0131` kalıyor. Bu tüm tekrarlayan alanları (sertifika, uygunluk, program çizelgesi, ders programı, ekipman, avantaj, olanak özellikleri) etkiliyordu.

Final: fixed — kaynak: `meta-boxes.php` repeater kaydı ve `seed.php` tüm JSON yazımları `JSON_UNESCAPED_UNICODE` / `ef_json()` wrapper ile yapılıyor — smoke RED→GREEN.
Final: fixed — veri onarımı: `ef_repair_unicode_meta()` bir kez çalışıp 51 meta alanındaki bozuk `uXXXX` dizilerini gerçek karakterlere çevirdi (`Çarşamba`, `Salı`, `Perşembe` doğrulandı); ayrıca `ef_get_repeater()` okuma sırasında onarım savunması ekledi.
Final: fixed — grup dersi fotoğrafları yanlış eşleşmişti (Pilates'e halat, Spinning'e halter, Strength'a karın egzersizi). Doğru eşleştirme: HIIT→pilates.jpg (battle rope), Pilates→pilates-2.jpg (mat), Yoga→yoga.jpg, Functional→hiit.jpg, Spinning→spinning-class.jpg (yeni indirilen bisiklet fotoğrafı), Strength→functional.jpg (deadlift). Seed map ve DB thumbnails güncellendi.

Ruling: `ef_unicode_repaired` bayrağı ile onarım bir kez çalışıyor; kullanıcı sonradan admin'den repeater düzenlerse yeni kayıt flag ile korunuyor (JSON_UNESCAPED_UNICODE). Maliyet: çok eski yedekten geri yüklenirse onarım bayrağı sıfırlanmalı.

Son doğrulama: lint 56/0, smoke 152/152, regression 19/19, HTTP 106/106. Tarayıcıda Functional Training çizelgesi `Salı / Perşembe / Cumartesi` ve görsel doğru. Exportlar yenilendi (WXR 134 item).

Kullanıcı sorusu — "randevu almaya çalıştım ama nereden gözükecek? veritabanı kontrol et, bu tablolar ne?" Kanıt: DB'de 1 randevu kaydı var (ID 667, ref EF-R-20261126-CCFE51, GHADIR, Zeynep Arslan, 2026-11-27 11:30, 45 dk, pending). Kullanıcının gördüğü `wp_posts`/`wp_postmeta` tabloları WordPress standart tabloları; CPT'ler `post_type='ef_booking'` ile `wp_posts`'ta, detaylar `_ef_*` meta anahtarlarıyla `wp_postmeta`'da tutuluyor. Ayrı tablo açmamak WordPress geliştirme standardı.

Final: added — phpMyAdmin okunabilirliği için 5 SQL view: `ef_randevular`, `ef_grup_kayitlari`, `ef_salon_kiralama`, `ef_uyelik_basvurulari`, `ef_mesajlar`; import edildi ve sorgu ile doğrulandı.
Final: added — yönetici ana panelinde "Elite Fitness — Son Randevular" widget'i + Randevular sayfası bağlantısı.
Final: added — `database/VERITABANI.md` dokümanı (tablo açıklamaları, SQL sorguları, görünümler, mevcut randevu örneği); kullanım kılavuzuna bağlantı eklendi.

Son doğrulama: lint 56/0, smoke 155/155 (SQL dump view içeriyor), regression 19/19, HTTP 106/106. SQL dump ve WXR (135 item) yenilendi.

Kullanıcı bildirimi — "bireysel antrenmanlar sayfasında eksik varsa düzelt, resimler ve bilgiler ekle". Kanıt: sayfada 0 `<img>`, fiyat (₺) yok, hedef/program adımı/uygun gün-saat bölümleri yok. Failing testler önce yazıldı (HTTP + Customizer kontrolleri), RED doğrulandı.

Final: fixed — `page-individual.php` yeniden yazıldı: tanıtım banner görseli, faydalar, **Antrenman Hedefleri**, **Kişisel Antrenman Programı Nasıl Hazırlanır?** adımları, 6 eğitmen kartı (fotoğraflı, randevu butonlu), **Uygun Günler ve Saatler** tablosu (eğitmen meta'sından), 6 paket fiyat kartı, seans/eğitmen seçim formu ve randevu CTA'sı — testler RED→GREEN, tarayıcıda 8 görsel (kırık 0), 4 hedef, 4 adım, 6 eğitmen, 6 fiyat kartı, 6 tablo satırı doğrulandı.
Final: added — Customizer `ef_individual` bölümü: `ef_individual_image`, `ef_individual_intro`, `ef_individual_objectives`, `ef_individual_plan_steps`; varsayılanlar `ef_default_options()` içinde; kullanıcı tüm metinleri/görseli admin'den düzenleyebilir.
Final: fixed — HTTP test regex'i yeni `<option value="30">30 dakika</option>` biçimine uyarlandı (eski `<option>30</option>` varsayımı yanlış negatif üretiyordu).

Son doğrulama: lint 56/0, smoke 158/158, regression 19/19, HTTP 112/112. Kılavuz güncellendi; SQL dump ve WXR (138 item) yenilendi.

Kullanıcı isteği — "bu alan daha modern olsun, animasyon olursa güzel olacak" (ana sayfa hero). Failing testler önce yazıldı (`ef-hero-media`, `ef-hero-anim`, `ef-scroll-cue`), RED doğrulandı.

Final: added — hero'ya kademeli giriş animasyonu (5 öğe, .10s–.64s gecikme), yavaş Ken Burns yakınlaştırma, kırmızı ışık nabzı, buton üzerinde ışık süpürmesi, aşağı kaydırma göstergesi ve hafif scroll paralaksı (rAF, 0.16 katsayı, 90px sınır) eklendi. Tarayıcıda doğrulandı: `ef-hero-rise`, `ef-hero-kenburns`, scroll sonrası `translate3d(0px,48px,0px)`, kaydırma göstergesi bir sonraki bölüme (individual) gitti, konsol hatası yok.
Final: added — `prefers-reduced-motion` durumunda tüm animasyon ve gecikmeler devre dışı (CSS `animation-delay:0s !important`, JS parallax atlanıyor).
Final: fixed — tema sürümü 1.1.0'a yükseltildi; kullanıcı tarayıcısı eski JS/CSS'i önbellekten görmesin (cache-busting). Kılavuza animasyon/erişilebilirlik notu eklendi.

Son doğrulama: lint 56/0, smoke 158/158, regression 19/19, HTTP 114/114. SQL dump ve WXR (138 item) yenilendi.

Kullanıcı: "düzen bozuldu, arka plan resmi daha güçlü/modern olsun" → 1+2 karışımı onaylandı. Plan modunda öneriler sunuldu, uygulama ajan değişildikten sonra yapıldı.

Final: fixed — hero görseli `hero-gym.jpg` (sıradan salon) yerine `gym-training.jpg` (dramatik ışıklı deadlift, koyu zemin, metin için sol boşluk) ile değiştirildi; Customizer `ef_hero_image` varsayımı ve theme mod güncellendi, kullanıcı değiştirebilir.
Final: fixed — taşma/kozmetik bozulma: `.ef-hero { overflow:hidden }`, medya katmanı `inset:-8%`, paralaks sınırı 55px / 0.10 katsayı (önce 90px/0.16 taşıyordu). Tarayıcıda computed overflow=hidden, scroll sonrası transform `translate3d(0,30px,0)`, görsel bir sonraki bölüme taşmıyor.
Final: added — sinematik overlay: hafifletilmiş sol gradyan, alt gradyan, hafif vignette, sağ üstte nabız atan düşük opaklıkta kırmızı ışık; Ken Burns 1.02→1.06 / 24s; kademeli metin girişi; başlık altında animasyonlu kırmızı aksan çizgisi; "KEŞFET" göstergesi ortadan sol alt kapsayıcı hizasına taşındı ve yatay çizgiye çevrildi.
Final: fixed — tema sürümü 1.1.1 (cache-busting). `prefers-reduced-motion` tüm animasyonları kapatmaya devam ediyor.

Son doğrulama: lint 56/0, smoke 158/158, regression 19/19, HTTP 115/115. Tarayıcıda yeni hero görseli, animasyonlar, taşma olmaması ve konsol hatasızlığı doğrulandı. SQL dump ve WXR (138 item) yenilendi.

Kullanıcı: "tam kontrol olsun ama site bozulacağından korkuyorum" → güvenli tam-kontrol paketi onaylandı (sürükle-bırak + doğrulama + yedek/revizyon + önizleme + kılavuz). Failing testler önce yazıldı, 7 RED doğrulandı.

Final: added — `EF_Customize_Sortable_Control` (jquery-ui sortable) ile ana sayfa bölümleri gerçekten sürüklenebiliyor; hidden input sırayı yazıyor, `ef_get_home_sections()` whitelist ile filtreliyor. `WP_Customize_Control` front-end'de yüklenmediği için sınıf dosyası require edildi (RED: fatal).
Final: added — repeater satırlarına ↑/↓ + sürükleme, güvenli `data-index` / renumber mantığı (silme sonrası indeks çakışması önlendi); TIME alanları `HH:MM` regex ile, number alanları `absint` ile kaydediliyor; kritik alanlara yardım metinleri eklendi.
Final: added — CPT'lere `revisions` desteği; her düzenlenebilir CPT'ye "Güvenli Önizleme" meta kutusu (`get_preview_post_link`).
Final: added — `Elite Fitness → Yedekleme` sayfası, `ef_backup_database()` (mysqldump, nonce+capability), indirme endpoint'i (dosya adı regex ile kısıtlı), `database/backups/` + `.htaccess deny from all`. Gerçek yedek alındı: `ef-20261127-164759.sql` (231 KB), doğrulandı.
Final: added — kılavuza "Güvenli Düzenleme ve Geri Alma" bölümü (serbest/değil alanlar, sürükle-bırak, önizleme, yedek/revizyon, kritik sayfalar).

Ruling: yedekler web kökü altında `database/backups/`, `.htaccess` ile korumalı; otomatik geri yükleme yapılmıyor (yanlışlıkla veri kaybı riski) — kullanıcı phpMyAdmin'den manuel geri yüklüyor. Maliyet: geri yükleme birkaç adım.

Son doğrulama: lint 56/0, smoke 167/167, regression 19/19, HTTP 115/115. Eklenti sürümü 1.1.0 (cache-busting). SQL dump ve WXR (139 item) yenilendi.

Kullanıcı: "bireysel ve grup antrenmanları daha detaylı bilgiler verir, kullanıcılar bunları anlaması gerekir". Failing testler önce yazıldı (9 Customizer kontrolü + 2 SSS kategorisi + 6 HTTP içerik kontrolü), RED doğrulandı.

Final: added — 9 yeni Customizer alanı: bireysel için `ef_individual_what/who/first/flow`, grup için `ef_group_what/levels/prepare/flow/benefits`; hepsi admin'den düzenlenebilir, varsayılanlar `ef_default_options()` içinde.
Final: added — 8 yeni SSS kaydı (4 "Bireysel Antrenman", 4 "Grup Antrenmanı"), `ef_seed_training_faqs()` bir kez çalışıyor; eski 8 SSS ile toplam 16. Test beklentisi 8→16 güncellendi.
Final: added — sayfalarda açıklayıcı bloklar: bireysel sayfasında "Nedir?", "Kimler İçin Uygundur?", "İlk Seansta Ne Olur?", "Seans Akışı" ve kategori SSS; grup listesinde "Nedir?", seviye açıklamaları, faydalar, derse hazırlık, ders akışı ve kategori SSS. Yardımcılar: `ef_option_lines()`, `ef_render_faq_category()`.
Final: fixed — tema sürümü 1.1.2 (CSS cache-busting). Kılavuza yeni Customizer alanları ve SSS kategorileri eklendi.

Son doğrulama: lint 56/0, smoke 179/179, regression 19/19, HTTP 121/121. Tarayıcıda bireysel 2 bilgi kartı + 8 adım + 4 SSS, grup 4 bilgi kartı + 6 ders + 4 SSS, kırık görsel 0. SQL dump ve WXR (149 item) yenilendi.

Kullanıcı: "grup antrenmanları bilgileri az, tesis olanakları detayları az; düzelt ve eksik önerileri ver". Failing testler önce yazıldı (2 smoke + 8 HTTP), RED doğrulandı.

Final: added — `ef_class` için 8 yeni meta alanı: focus, suitable, equipment, expect, objectives, benefits, prepare, session_parts; 6 ders için örnek veri `ef_enrich_classes()` ile yüklendi. Ders detayında "Ders İçeriği / Kazanımlar / Faydalar / Uygun Katılımcılar / Ekipman / Derse Hazırlık / Seans Akışı" bölümleri; grup listesinde karşılaştırma tablosu ve zorluk filtresi eklendi.
Final: added — `ef_amenity` için 7 yeni meta alanı: price, rules, accessibility, reservation, gallery, related_facility (+ gallery render). 8 olanak için örnek veri `ef_enrich_amenity_details()` ile yüklendi; detay sayfasında galeri, kullanım kuralları, erişilebilirlik/rezervasyon kartları ve ilgili salon bağlantısı; kartlarda ücret ve özellik önizlemesi.
Final: fixed — `facility` meta alan tipi eklendi; tema sürümü 1.1.3.

Son doğrulama: lint 56/0, smoke 181/181, regression 19/19, HTTP 129/129. Tarayıcıda ders detayında 5 ana bölüm, olanak detayında 5 bölüm + 2 galeri görseli doğrulandı. Kılavuz, SQL dump ve WXR (150 item) güncellendi.

Kullanıcı: "tesis olanakları galerisinde alakasız resimler var, doğru resimler kullan; kütüphane yetersizse üret veya başka şekilde ekle". `generate_image` denendi ancak sağlayıcı "Invalid credential" hatası verdi (2 deneme). Alternatif olarak Pexels arama sayfaları `curl` ile okunup konuya uygun fotoğraflar indirildi (`tests/download-amenity-photos.ps1`): dolap, duş/sauna, otopark, ekipman, kafe, lounge, resepsiyon. 4 görsel görsel olarak doğrulandı (dolap, sauna/duş, lounge uygun).

Final: fixed — 8 olanak galerisi ve öne çıkan görseli doğru fotoğraflarla güncellendi; `ef_register_seed_images()` 10 yeni dosyayı medya kütüphanesine kaydetti (toplam 46 attachment); `ef_enrich_amenity_details()` seed eşlemesi de güncellendi. Testler RED→GREEN (galeri ilk görseli dosya adıyla doğrulanıyor).

Son doğrulama: lint 56/0, smoke 182/182, regression 19/19, HTTP 130/130. Tarayıcıda soyunma odası galerisinde `amenity-locker-1/2.jpg`, kırık görsel 0. Kılavuza stok kaynak/lisans notu eklendi. SQL dump ve WXR (160 item) yenilendi.

Kullanıcı: "genel olarak resimleri istediğim zaman değiştirebiliyor olmalıyım". Kök neden: `ef_amenity` ve `ef_facility` galeri alanı virgülle medya kimliği yazılan metin kutusuydu; görsel seçici yoktu. Failing testler önce yazıldı (3 FAIL), RED doğrulandı.

Final: fixed — `gallery` alan tipi eklendi; iki CPT'de galeri alanı artık **Galeriyi Düzenle** düğmesi + çoklu medya seçici + küçük resim önizleme + kaldır + sürükle-bırak sıralama kullanıyor; kimlik otomatik kaydediliyor. `ef_sanitize_gallery_ids()` ile kayıt sırasında temizleme.
Final: added — kılavuza "Fotoğrafları Değiştirme" tablosu (ödne çıkan görsel, galeri, hero, bireysel görsel, medya yükleme) ve galeri kullanım adımları; eski "virgülle kimlik" talimatları kaldırıldı.
Final: fixed — eklenti sürümü 1.1.1 (admin JS/CSS cache-busting).

Son doğrulama: lint 56/0, smoke 186/186, regression 19/19, HTTP 130/130. SQL dump ve WXR (160 item) yenilendi.

Kullanıcı: "hakkımızda sayfası daha detaylı olsun, fitness club kimliğini yansıtmalı, resimler ekle". Failing testler önce yazıldı (6 Customizer + 5 HTTP), RED doğrulandı.

Final: added — Customizer `ef_about` bölümü: `ef_about_image`, `ef_about_story`, `ef_about_mission`, `ef_about_vision`, `ef_about_values`, `ef_about_process`; varsayılanlar `ef_default_options()` içinde.
Final: added — `page-about.php` yeniden yazıldı: görsel hero ("Güç, Disiplin, Dönüşüm"), hikâye + 4 tesis fotoğrafı, misyon/vizyon kartları, değerler, "Nasıl Çalışıyoruz?" adımları, başarı istatistikleri, 6 antrenör kartı ve CTA. Tüm alanlar admin'den düzenlenebilir.
Final: fixed — test sırasında "Dinlenme Alanları" kaydının eski galeri/özellik meta'sı kaldığı görüldü (3 assertion RED); `ef_enrich_amenity_details()` ve `ef_enrich_amenities()` bayrakları sıfırlanıp yeniden çalıştırıldı, 8/8 doğrulandı.
Final: fixed — tema sürümü 1.1.4 (CSS cache-busting). Kılavuza Hakkımızda Customizer satırı eklendi.

Son doğrulama: lint 56/0, smoke 192/192, regression 19/19, HTTP 135/135. Tarayıcıda Hakkımızda: 12 görsel, kırık 0, 6 antrenör ve tüm yeni bölümler görünüyor. SQL dump ve WXR (161 item) yenilendi.

Kullanıcı: "burada resim ekleyemiyorum; ekleme/değiştirme/sıralama/silme ve tüm site kontrolü olmalı". Systematic debugging ile yönetim panelinde gerçek oturum açılıp galeri düğmesi test edildi. Kök neden: meta alanları `<p class="ef-meta-field">` ile sarılıydı; tarayıcı `<ul>` gibi blok elemanını `<p>`'nin dışına taşıdığı için `wrapper.find('.ef-gallery-previews')` boş dönüyordu — hidden input güncelleniyor ama önizlemeler değişmiyordu.

Final: fixed — `ef_render_meta_field()` wrapper'ı `<div>`'e çevrildi. Tarayıcıda doğrulandı: galeri seçimi sonrası input `1419`, önizlemeler 3→1, kaldır sonrası 0 ve input boş, sortable sınıfı mevcut, Kaydet sonrası DB `_ef_gallery` güncellendi (test verisi geri alındı: 132,133,136).
Final: fixed — `ef_save_post_meta()` artık POST'da olmayan alanları sıfırlamıyor (blok editörü eksik gönderdiğinde veri kaybı olmasın). Bu hata yüzünden 1 olanak ve 6 antrenörün tekrarlayan alanları boşalmıştı; hepsi geri yüklendi.
Final: fixed — eksik `tesis-salon.jpg` yeniden indirildi, Sosyal Tesis salonunun öne çıkan görseli/galerisi geri yüklendi.

Ruling: yönetici testi için geçici giriş dosyası kullanıldı ve silindi; test sırasında değiştirilen galeri orijinal değerine döndürüldü. Maliyet: yok.

Kullanıcı: randevu/mesaj/status onaylama-ve reddetme istedi; mevcut tekli işlemler vardı, toplu işlem ve bildirim eksikti. Failing testler önce yazıldı (6 FAIL), RED doğrulandı.

Final: added — toplu işlem: kayıt listelerinde kutu seçimi + "Tümünü seç" + `ef_handle_bulk_status` (nonce + capability), toplu Onayla/Reddet/Beklemeye Al; mesajlarda "Yanıtlandı".
Final: added — `ef_send_status_notification()`: durum değişince başvuru sahibine e-posta (konu: durum + referans); `ef_update_record_status()` artık `replied` durumunu destekliyor ve eski durumla aynıysa mail göndermiyor.
Final: added — renkli durum rozetleri (bekliyor sarı, onaylandı yeşil, reddedildi kırmızı, yanıtlandı mavi), admin filtresine "Yanıtlandı" seçeneği.
Final: fixed — kullanıcı medya kütüphanesinden `tesis-salon.jpg`'u sildi; testler kullanıcı silmelerine dayanıklı hale getirildi (manifest dosyalarının tamamı yerine 25+ görsel; facility için `ef_card_image()` yedek görsel doğrulaması). Silinen dosya kullanıcı iradesiyle geri eklenmedi; kartlar yedek görsel gösteriyor.
Final: fixed — eklenti sürümü 1.1.2 (admin JS/CSS cache-busting). Kılavuza toplu işlem ve e-posta bildirimi eklendi.

Son doğrulama: lint 56/0, smoke 199/199, regression 19/19, HTTP 135/135. SQL dump ve WXR (165 item) yenilendi.

Kullanıcı: "eksikleri tamamla, GitHub hesabını ben sonra eklerim". Failing testler önce yazıldı (2 Customizer + 2 HTTP), RED doğrulandı.

Final: added — Customizer `ef_links` bölümü + `github_url`, `envato_url` alanları; altbilgide `ef_render_project_links()` kutusu. URL girilince buton çıkıyor, girilmediyse "yönetici tarafından eklenecek" notu. Kullanıcı GitHub URL'sini sonra girecek.
Final: added — antrenör detayında etkileşimli 14 günlük takvim ızgarası; çalışılan günler aktif, diğerleri pasif; güne tıklayınca AJAX ile müsait saatler yükleniyor ve saate tıklayınca randevu formuna ön dolu gidiliyor. Tarayıcıda 14 gün / 8 aktif / 27 slot doğrulandı.
Final: added — Lighthouse denetimi: Erişilebilirlik 1.00, En İyi Uygulamalar 1.00, SEO 1.00, uyarı 0. Raporlar `docs/lighthouse/` altına kopyalandı. SEO için meta description + Customizer `ef_meta_description`; ARIA etiketlerini görünen metinle eşitledim (logo, Keşfet, A+/A−, yıldızlar); section aria-label'leri kaldırıldı, yıldızlar screen-reader-text ile desteklendi.
Final: fixed — tema sürümü 1.1.6, kılavuz/README güncellendi.

Son doğrulama: lint 56/0, smoke 203/203, regression 19/19, HTTP 138/138. Lighthouse üç kategori de 1.00 / uyarı 0. SQL dump ve WXR (165 item) yenilendi.

Kullanıcı: "sistem kullanım kitapçığı yeniden yaz, GitHub linkini koydum". Customizer theme_mod `github_url` = https://github.com/GigiM2004/elite-fitness-club doğrulandı (ef_options'a da kopyalandı); Envato alanı boş, isteğe bağlı.

Final: rewritten — `docs/KULLANIM-KILAVUZU.md` sıfırdan yazıldı: kurulum, yönetim menüleri, tüm CPT'ler, görsel/galeri yönetimi, Customizer bölümleri tablosu, ana sayfa sıralaması, randevu kuralları + toplu işlem + e-posta, üyelik/kiralama, iletişim, ödeme/proje bağlantıları, erişilebilirlik, güvenli düzenleme/yedek, dışa aktarma, GitHub push, test komutları ve sorun giderme. Nihai sayılar/test sonuçları ve GitHub adresi eklendi.
Final: updated — README'ye gerçek repo adresi yazıldı.

Son doğrulama: lint 56/0, smoke 203/203, HTTP 138/138. Tarayıcıda altbilgide GitHub butonu görünüyor. SQL dump ve WXR (167 item) yenilendi.

Kullanıcı: "burda neden hala resimler ekleyemiyorum? birden fazla resim eklemek istiyorum, tüm siteye de aynı" + galeri kutusunda boş hayalet görsel ekran görüntüsü. Failing testler önce yazıldı (9 adet: 6 CPT galeri alanı + endpoint + yardımcı + sanitize); RED: 41/9 doğrulandı.

Final: fixed — `ef_sanitize_gallery_ids()` artık `wp_attachment_is_image()` ile silinmiş/geçersiz medya kimliklerini atıyor; meta kutusu renderer'ı da ölü kimlikler için boş `<li>` üretmiyor (hayalet kutu düzeltildi).
Final: added — galeri alanı 8 CPT'nin tamamına eklendi: ef_trainer, ef_package, ef_program, ef_class, ef_facility, ef_amenity, ef_testimonial, ef_membership_plan.
Final: added — `Dosya Yükle (çoklu)` düğmesi + `ef_ajax_upload_gallery` endpointi (nonce, yetki, mime doğrulama); birden fazla dosya tek seferde yüklenip galeriye ekleniyor.
Final: fixed — `wp.media` penceresi `multiple: true`, `library: {type:'image'}`; mevcut görseller `attachment.fetch()` ile seçime geri yükleniyor.
Final: added — ön yüz galeri çıktısı `ef_render_post_gallery()`; antrenör, program, ders, salon, tesis olanağı + yeni tekil şablonlarla paket, yorum, üyelik planı.
Final: fixed — salon detayında yinelenen galeri çağrısı kaldırıldı; salon/olanak satır içi galerilerinde de ölü kimlik filtresi eklendi.
Final: updated — tema 1.1.7, eklenti 1.1.3; kılavuzun görseller bölümü çoklu yükleme ve tüm CPT'ler için yeniden yazıldı.

Gerçek tarayıcı doğrulaması: yönetici oturumunda 2 dosya birden yüklendi (previews=2, hidden=2042,2043), kaydedildi (`_ef_gallery=2042,2043`), antrenör detayında 2 görsel göründü. Geçici localhost giriş dosyası kullanılıp hemen silindi.

Son doğrulama: lint 59/0, smoke 211/211, regression 19/19, HTTP 138/138. SQL dump ve WXR (170 item) yenilendi.

Kullanıcı: "proje bağlantıları sitenin içinde koyulması mantıksız değil mi? ... bu kısmı silsek olur mu?" → brainstorming ile 3 seçenek sunuldu; kullanıcı "tamamen kaldır" seçti. Ayrıca önceki mesajda "kategori sanki çalışmıyor" bildirimi vardı.

Kök neden (kategori): filtre JS yalnızca `.ef-class-card` kartlarını gizliyordu; karşılaştırma tablosundaki 6 satır hiç filtrelenmiyordu. Tarayıcıda HIIT seçilince 1 kart görünürken 6 satır görünmeye devam etti (RED doğrulandı).

RED: smoke 2 FAIL (proje kontrolü hâlâ mevcut), HTTP 2 FAIL (altbilgi linki + tablo satırlarında filtre verisi yok).
Final: removed — Customizer `ef_links` bölümü, `github_url`/`envato_url` kontrolleri, `ef_render_project_links()` yardımcısı, altbilgi çağrısı, ilgili CSS ve kurulum varsayılanları; theme_mod/ef_options içindeki eski değerler DB'den temizlendi. GitHub adresi yalnızca README ve kullanım kılavuzunda teslim bilgisi olarak kaldı.
Final: fixed — karşılaştırma tablosu satırlarına `data-category`/`data-difficulty` eklendi; filtre JS hem kartları hem satırları aynı kuralla gizliyor.
Final: updated — tema 1.1.8, eklenti 1.1.4; kılavuzdaki Customizer tablosu ve ödeme/proje bağlantıları bölümü sadeleştirildi.
Final: updated — smoke testi sabit dosya adı yerine geçerli galeri görseli sayısını doğruluyor (kullanıcı admin'den galerileri özgürce düzenleyebildiği için sabit ad beklentisi geçersizdi).

Tarayıcı doğrulaması: ana sayfada `ef-project-links` / GitHub metni yok; "Ders Kategorisi = HIIT" seçilince hem kart hem karşılaştırma satırı yalnızca HIIT.

Son doğrulama: lint 59/0, smoke 210/210, regression 19/19, HTTP 140/140. SQL dump ve WXR yenilendi.
Final: cleaned — github_url/envato_url içeren 2 çöp kutusu customize_changeset kaydı silindi; SQL dump ve WXR (185 item) artık bu alanları hiç içermiyor.

Kullanıcı: "projeyi githuba nasıl ekliyecegim?" → brainstorming ile A/B/C kapsamı sunuldu; kullanıcı "A seçeneği, ama bilgilerimi koruyarak. DB şifresi falan onları dışla" dedi. writing-plans ile `docs/superpowers/plans/2026-11-29-github-publish.md` yazıldı.

Final: added — Git for Windows 2.56.1 winget ile kuruldu; depo `C:\xampp\htdocs\proje` içinde `git init -b main` ile oluşturuldu, kimlik `GigiM2004 <GigiM2004@users.noreply.github.com>` (kişisel e-posta yok).
Final: updated — `.gitignore` WordPress çekirdeğini (`wp-admin/`, `wp-includes/`, kök `wp-*.php`, varsayılan temalar/eklentiler), `wp-config.php`, `.htaccess`, log ve geçici dosyaları dışlıyor.
Final: verified — `git ls-files` = 150 dosya / 13.4 MB; wp-config.php, .htaccess, wp-admin, wp-includes, kök wp-*.php için 0 eşleşme; SQL dump, WXR, tema, eklenti, README mevcut.
Final: pushed — uzak depodaki tek README ile birleştirildi (yerel README korundu); `main` dalı `origin/main` ile eşleşti. Commit'ler: `51c6a4e` (teslim dosyaları), `59197da` (README birleştirme), `d9fe470` (README GitHub bölümü güncellendi).
Final: updated — README'deki eski "Git kurulu değildir / git init" talimatları gerçek push akışıyla değiştirildi.

GitHub: https://github.com/GigiM2004/elite-fitness-club — 4 commit, klasörler: database, docs, exports, tests, wp-content, .gitignore, README.md. Yerel XAMPP dosyaları ve DB değişmedi.
