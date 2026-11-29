# ELITE FITNESS CLUB — Sistem Kullanım Kılavuzu

**Site:** http://localhost/PROJE  
**Yönetim paneli:** http://localhost/PROJE/wp-admin  
**GitHub:** https://github.com/GigiM2004/elite-fitness-club  
**Sürümler:** Tema 1.1.8 · Eklenti 1.1.4 · WordPress 7.1.5 · PHP 8.3.37

Bu kılavuz, sitenin kurulumunu ve **bütün içeriklerin WordPress yönetim panelinden nasıl yönetileceğini** anlatır. Site tamamen Türkçedir; içeriklerin hiçbiri kod içine gömülü değildir.

---

## 1. Kurulum

1. Proje klasörünü `C:\xampp\htdocs\proje` altına kopyalayın.
2. XAMPP Control Panel'den **Apache** ve **MySQL**'i başlatın.
3. `http://localhost/phpmyadmin` → **proje** veritabanını oluşturun (varsa kullanın).
4. **İçe Aktar (Import)** sekmesinden `database/proje-elite-fitness.sql` dosyasını seçin ve içe aktarın.
5. `wp-config.php` ayarlarını kontrol edin: `DB_NAME = proje`, `DB_USER = root`, `DB_HOST = localhost`.
6. Siteyi açın: **http://localhost/PROJE**

> Zaten kurulu bir kopyada çalışıyorsanız veritabanını içe aktarmanıza gerek yoktur; dosyaları kopyalayıp siteyi açın.

### Yönetim paneline giriş
`http://localhost/PROJE/wp-admin` → kullanıcı adı/şifrenizle giriş yapın (kurulumda oluşturulan yönetici hesabı). Şifreyi unuttuysanız "Şifremi unuttum" bağlantısını kullanın.

---

## 2. Site Yapısı

Ana menüde 9 sayfa vardır: Ana Sayfa, Hakkımızda, PT Antrenörlerimiz, Bireysel Antrenman, Grup Antrenmanları, PT Paketleri, Online Randevu, Üyelik İşlemleri, Tesis Olanakları.

Diğer sayfalar: Antrenör Detayları, Antrenman Programları, Salonlarımız, Salon Kiralama, İletişim, Sıkça Sorulan Sorular, Gizlilik Politikası. Toplam 17 sayfa.

**İçerik sayıları (örnek kurulum):** 6 antrenör, 6 paket, 6 program, 6 grup dersi, 4 salon, 8 tesis olanağı, 8 yorum, 16 SSS, 4 üyelik planı.

---

## 3. Yönetim Panelindeki Menüler

**Elite Fitness** ana menüsü:
- Genel Bakış (son randevular widget'i)
- Randevular / Grup Kayıtları / Salon Kiralamaları / Üyelik Başvuruları / Mesajlar
- Yedekleme
- Site Ayarları (Özelleştirici'ye kısayol)

Ayrıca WordPress'in sol menüsünde ayrı başlıklar vardır: **Antrenörler, PT Paketleri, Antrenman Programları, Grup Dersleri, Salonlar, Tesis Olanakları, Yorumlar, Sıkça Sorulan Sorular, Üyelik Planları**.

Her başlıkta **Yeni Ekle**, **Düzenle**, **Çöp Kutusuna Taşı** işlemleri standart WordPress şeklinde çalışır.

---

## 4. İçerik Türlerini Yönetme

### 4.1 Antrenörler
**Antrenörler → Yeni Ekle**
- Başlık: ad soyad
- Öne çıkan görsel: antrenör fotoğrafı
- **Elite Fitness Bilgileri** kutusu: unvan, biyografi, deneyim (yıl), eğitim, sertifikalar (Satır Ekle), uzmanlıklar, antrenman türleri, çalışma günleri/saatleri (Satır Ekle), fotoğraf alt metni, öne çıkan işareti, sıra
- Sağdaki **Uzmanlıklar** kutusundan filtre için terim seçin

Çalışma günleri/saatleri doğrudan randevu takvimini ve müsait saatleri belirler.

### 4.2 PT Paketleri
**PT Paketleri → Yeni Ekle**
Paket adı, fiyat (₺), seans sayısı, seans süresi (30/45/60/90), geçerlilik, dahil hizmetler, uygun antrenman türü, "en popüler" işareti, sıra. Fiyatlar otomatik `12.000 ₺` biçiminde gösterilir.

### 4.3 Antrenman Programları
Program adı, kısa açıklama, hedefler, program içeriği, zorluk, ekipman, süre, günler, haftalık program (gün/konu/süre), uygun katılımcılar, atanan antrenör, görsel.

### 4.4 Grup Dersleri
Ders adı, açıklama, zorluk, süre, kapasite, eğitmen, haftalık seanslar, ders odağı, uygun katılımcılar, ekipman, ders içeriği, kazanımlar, faydalar, derse hazırlık, seans akışı.

Grup Antrenmanları sayfasındaki **karşılaştırma tablosu**, zorluk filtresi ve ders kartları bu alanlardan üretilir.

### 4.5 Salonlar
Salon adı, açıklama, konum, kapasite, açılış saatleri, saatlik kiralama fiyatı, tür, ekipmanlar, galeri. Salon kiralama formu bu kayıtlardan beslenir.

### 4.6 Tesis Olanakları
Bir olanak kaydında: başlık, kısa başlık, açıklama, konum/kat, kullanım saatleri, kapasite, ücret/koşul, detaylı özellikler, kullanım kuralları, erişilebilirlik, rezervasyon bilgisi, galeri, ilgili salon, öne çıkan görsel.

Kartlara tıklayınca olanağın kendi detay sayfası açılır (galeri, kurallar, erişilebilirlik, rezervasyon).

### 4.7 Yorumlar, SSS, Üyelik Planları
- **Yorumlar:** ad, rol/meslek, puan (1–5), fotoğraf.
- **SSS:** soru, cevap, kategori. `Bireysel Antrenman` veya `Grup Antrenmanı` kategorisini yazarsanız soru ilgili sayfada da gösterilir.
- **Üyelik Planları:** plan adı, fiyat, süre, avantajlar, popüler işareti, sıra.

---

## 5. Görselleri Yönetme

| İşlem | Yer |
|---|---|
| Antrenör/paket/program/ders/salon/olanak/yorum fotoğrafı | Kaydı düzenle → **Öne çıkan görsel** → Medya Kütüphanesi |
| **Çoklu galeri (tüm içerikler)** | Kaydı düzenle → **Galeriyi Düzenle** veya **Dosya Yükle (çoklu)** |
| Ana sayfa hero görseli | Özelleştir → Hero Bölümü |
| Hakkımızda görseli | Özelleştir → Hakkımızda |
| Bireysel antrenman görseli | Özelleştir → Bireysel Antrenman |
| Yeni fotoğraf yükleme | **Medya → Ekle** veya galeri alanındaki çoklu yükleme |

**Galeri alanı şu kayıtların hepsinde vardır:** antrenör, PT paketi, antrenman programı, grup dersi, salon, tesis olanağı, yorum ve üyelik planı.

**En kolay yol — çoklu yükleme:** Kaydı düzenleyin → **Dosya Yükle (çoklu)** düğmesine basın → bilgisayarınızdan birden fazla dosya seçin. Görseller anında galeriye eklenir; küçük resimleri sürükleyerek sıralayın, × düğmesiyle kaldırın. **Güncelle / Kaydet**'e basın.

**Alternatif yol — medya kütüphanesi:** **Galeriyi Düzenle** → medya penceresinde birden fazla fotoğraf seçin → **Seç**. Pencerede **Dosya yükle** sekmesiyle de yeni fotoğraf ekleyebilirsiniz.

Medya kimliği yazmanız gerekmez. Silinmiş bir görselin kimliği kalmışsa kutu boş görünmez; sistem onu otomatik atlar. Değişiklikten sonra mutlaka **Yayınla / Güncelle / Kaydet**'e basın.

Galerideki ilk görsel kapak olarak kullanılır; eklenen görseller içerik detay sayfasında galeri olarak gösterilir. Bir içeriğe görsel eklemezseniz kartlarda otomatik yedek görsel gösterilir; site boş kalmaz.

---

## 6. Ana Sayfa Düzeni

**Görünüm → Özelleştir → Elite Fitness Ayarları → Ana Sayfa Düzeni**

- **Bölüm Sırası (sürükle-bırak):** satırları ⠿ tutamacından sürükleyerek sıralayın.
- Her bölüm için **göster/gizle** kutuları.
- Her bölümün başlık ve açıklaması aynı panelde düzenlenir.

Bölümler: Hero, Bireysel Antrenman, Grup Antrenmanları, PT Paketleri, Antrenörler, Tesisler, İstatistikler, Yorumlar, CTA.

---

## 7. Özelleştirici Bölümleri (Tüm Site Ayarları)

`Görünüm → Özelleştir → Elite Fitness Ayarları`

| Bölüm | Düzenlenenler |
|---|---|
| Hero | Başlık, açıklama, buton metinleri/bağlantıları, arka plan görseli |
| Hakkımızda | Görsel, hikâye, misyon, vizyon, değerler, "Nasıl Çalışıyoruz?" |
| Bireysel Antrenman | Görsel, tanıtım, hedefler, seans akışı, "Nedir?", "Kimler için?" |
| Grup Antrenmanları | "Nedir?", seviyeler, hazırlık, akış, faydalar |
| İstatistikler | 4 sayı ve etiket |
| Çağrı Merkezi (CTA) | Başlık, açıklama, buton |
| İletişim | Adres, telefon, e-posta, çalışma saatleri, harita |
| Sosyal Medya | Instagram, YouTube, Facebook URL'leri |
| Alt Bilgi | Açıklama ve telif |
| Mağaza / Ödeme | Ödeme bağlantısı, buton etiketi, açıklama |
| SEO | Meta açıklama |
| Renkler | Vurgu rengi (`#E50935`) |
| Ana Sayfa Düzeni | Bölüm sırası, görünürlük, başlıklar |

Değişiklikleri kaydetmek için üstteki **Kaydet / Yayınla** düğmesine basın.

---

## 8. Randevu ve Rezervasyon

### Kullanıcı tarafı
1. **Online Randevu** sayfasında ad, e-posta, telefon, eğitmen, paket, tarih, saat, mesaj ve KVKK onayı doldurulur.
2. Eğitmen detayındaki **etkileşimli takvimden** çalışılan gün seçilir; o günün müsait saatleri listelenir. Saate tıklayınca randevu formu ön dolu açılır.
3. Kayıt oluşunca ekranda referans numarası gösterilir ve e-posta gönderilir.

**Kurallar:** 30 dakikalık temel slot; seans süresi 30/45/60/90 olabilir; randevu en az **2 saat** önceden, en fazla **60 gün** ileriye alınabilir; aynı eğitmen + tarih + saate ikinci randevu alınamaz; 90 dakikalık seans ardışık slotları da kaplar; KVKK onayı zorunludur.

### Yönetici tarafı
**Elite Fitness → Randevular / Grup Kayıtları**

- Durum filtresi: Tümü / Bekliyor / Onaylandı / Reddedildi / Yanıtlandı.
- Satır başına **Onayla / Reddet / Beklemeye Al** bağlantıları.
- **Toplu işlem:** satırları işaretleyin → "Seçilenleri Onayla / Reddet / Beklemeye Al" → **Uygula**. "Tümünü seç" kutusu da vardır.
- Durumlar renkli rozetlerle gösterilir: sarı=Bekliyor, yeşil=Onaylandı, kırmızı=Reddedildi, mavi=Yanıtlandı.
- Durum değişince başvuru sahibine otomatik e-posta gönderilir.
- Onaylanan randevu saati dolu sayılır; **reddedilirse slot yeniden açılır**.

---

## 9. Üyelik ve Salon Kiralama

- **Üyelik İşlemleri:** 4 plan, başvuru formu, yönetici onayı. Başvuru onaylanana kadar "Bekliyor" durumundadır; **aktif üyelik iddia edilmez**.
- **Salon Kiralama:** tesis, tarih, başlangıç/bitiş saati, katılımcı sayısı, ek istekler. Aynı tesis + tarih + zaman aralığı çakışması ve kapasite aşımı otomatik reddedilir.
- Talepler **Elite Fitness → Üyelik Başvuruları / Salon Kiralamaları** sayfalarından onaylanır veya reddedilir.

---

## 10. İletişim ve Mesajlar

İletişim sayfasında Customizer bilgileri, harita ve mesaj formu vardır. Gelen mesajlar **Elite Fitness → Mesajlar** altında listelenir; burada **Yanıtlandı / Kapat / Beklemeye Al** yapılabilir. Yöneticiye yeni mesaj bildirimi e-postası gönderilir.

---

## 11. Ödeme ve Mağaza

- PT Paketleri ve Üyelik İşlemleri sayfalarında **Ödeme ve Mağaza** kutusu bulunur. Mağaza URL'si Customizer → Mağaza / Ödeme alanından girilir.
- Proje kaynak kodu bağlantısı site arayüzünde gösterilmez; teslim belgelerinde (`README.md`) yer alır.

---

## 12. Erişilebilirlik

- Sağ alttaki **♿** düğmesi paneli açar.
- **A+ / A−**: yazı boyutunu büyütür/küçültür.
- **Yüksek Kontrast**, **Gri Ton**, **Ayarları Sıfırla**.
- Tercihler tarayıcıda saklanır; sayfalar arasında korunur. `Escape` paneli kapatır.
- "İçeriğe geç" bağlantısı, görünür odak çerçevesi, alternatif metinler, doğru başlık hiyerarşisi ve `prefers-reduced-motion` desteği vardır.
- Lighthouse sonuçları: Erişilebilirlik **1.00**, En İyi Uygulamalar **1.00**, SEO **1.00** (uyarı yok). Raporlar `docs/lighthouse/` altındadır.

---

## 13. Güvenli Düzenleme, Yedekleme ve Geri Yükleme

**Serbestçe değiştirebilirsiniz:** metinler, fotoğraflar, fiyatlar, sıralamalar, görünürlük, menüler, randevu/kayıt durumları.

**Değiştirilmemeli:** tema/eklenti dosyaları, `wp-config.php`, veritabanı tablo yapısı, form doğrulama kuralları.

**Yedek alma:** Elite Fitness → **Yedekleme → Şimdi Yedek Al**. Dosya `database/backups/` altına kaydedilir (dış erişim `.htaccess` ile kapalıdır) ve sayfadan indirilebilir.

**Geri yükleme:** phpMyAdmin → `proje` veritabanı → **İçe Aktar** → yedek dosyasını seçin. Mevcut verilerin yerine geçeceği için önce başka bir yedek alın.

**Revizyonlar:** antrenör, paket, program, ders, salon, olanak, yorum, SSS ve üyelik planı kayıtlarında **Revizyonlar** bölümü vardır; yanlış değişikliği geri alabilirsiniz.

**Önizleme:** düzenleme ekranındaki **Güvenli Önizleme** kutusuyla değişikliği yayınlamadan görün.

**Kritik sayfaları silmeyin:** Ana Sayfa, Online Randevu, PT Paketleri, Üyelik İşlemleri. Silinirse bağlantılar 404 olur; yedeften geri yükleyin.

---

## 14. Dışa Aktarma ve Teslim

| Dosya | Açıklama |
|---|---|
| `database/proje-elite-fitness.sql` | MySQL yedeği (mysqldump) |
| `exports/elite-fitness-wordpress.xml` | WordPress WXR içe aktarma dosyası |
| `docs/KULLANIM-KILAVUZU.md` | Bu kılavuz |
| `docs/lighthouse/rapor-lighthouse.json` / `.html` | Denetim raporları |
| `README.md` | Proje özeti ve GitHub bilgisi |

**Yeni SQL almak için:**
```cmd
"C:\xampp\mysql\bin\mysqldump.exe" -u root --default-character-set=utf8mb4 --single-transaction proje > database\proje-elite-fitness.sql
```

**WordPress içe aktarma dosyası:** Yönetim → **Araçlar → Dışa Aktar → Tüm içerik**. Hazır dosyayı geri yüklemek için **Araçlar → İçe Aktar → WordPress Importer** kullanın.

**GitHub:** Proje `https://github.com/GigiM2004/elite-fitness-club` adresindedir. Yerel değişiklikleri göndermek için:
```cmd
git add .
git commit -m "Güncelleme"
git push origin main
```

---

## 15. Testler

Proje kökünde (`C:\xampp\htdocs\proje`) çalıştırın:

```powershell
powershell -File tests\php-lint.ps1
C:\xampp\php\php.exe tests\smoke.php
C:\xampp\php\php.exe tests\review-regressions.php
powershell -File tests\http-smoke.ps1
```

Son çalışma: lint **56/0**, smoke **203/203**, regression **19/19**, HTTP **138/138**.

---

## 16. Sık Karşılaşılan Sorunlar

| Sorun | Çözüm |
|---|---|
| Sayfalar 404 veriyor | Ayarlar → Kalıcı Bağlantılar → **Değişiklikleri Kaydet** |
| Görseller görünmüyor | Medya kütüphanesinden dosyayı kontrol edin; kartlarda yedek görsel otomatik devreye girer |
| Randevu saati listelenmiyor | Antrenörün çalışma günü/saatini ve 60 gün aralığını kontrol edin |
| Aynı saate randevu alınamıyor | Bu davranış kasıtlıdır; çakışma engellenir |
| Üyelik aktif mi? | Yönetici onaylayana kadar "Bekliyor"dur |
| Değişiklik kayboluyor | Meta kutusu alanlarından sonra **Yayınla / Güncelle / Kaydet**'e basın |
| Menü taşıyor | 1200px altında otomatik hamburger menüye geçer |
| Erişilebilirlik ayarları sıfırlanıyor | Panelde **Ayarları Sıfırla**'ya basın; tercihler tarayıcıda saklanır |
