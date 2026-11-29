# ELITE FITNESS CLUB

Türkçe, premium görünümlü ve tamamen işlevsel bir kişisel antrenörlük (PT) & fitness kulübü WordPress sitesi.

## Özellikler

- 16 sayfa + antrenör, program, ders ve salon detay sayfaları (Tesis Olanakları dahil)
- 12 özel içerik türü (antrenör, paket, program, grup dersi, salon, yorum, SSS, üyelik planı + randevu, kiralama, üyelik, mesaj)
- Online randevu: müsait saat takvimi, 30 dakikalık slotlar, çakışma ve kapasite kontrolü
- Grup dersi kaydı, salon kiralama ve üyelik başvurusu — hepsi veritabanına kaydedilir
- WordPress yöneticisinden onayla/reddet akışı
- Tüm site içeriği Customizer, menüler, medya kütüphanesi ve standart sayfalardan düzenlenebilir
- Erişilebilirlik paneli (yazı boyutu, yüksek kontrast, gri ton, sıfırlama)
- Sürükle-bırak bölüm/satır sıralama, önizleme, revizyonlar ve tek tıkla yedekleme
- Etkileşimli antrenör randevu takvimi; Lighthouse raporu (`docs/lighthouse/`) — erişilebilirlik 1.00, SEO 1.00
- Vanilla JS/CSS, harici eklenti veya page builder yok

## Kurulum

1. Klasörü `C:\xampp\htdocs\proje` altına kopyalayın.
2. `proje` veritabanını oluşturun ve `database/proje-elite-fitness.sql` dosyasını içe aktarın.
3. Siteyi açın: `http://localhost/PROJE`
4. Yönetim paneli: `http://localhost/PROJE/wp-admin`

Ayrıntılı Türkçe kılavuz: [`docs/KULLANIM-KILAVUZU.md`](docs/KULLANIM-KILAVUZU.md)

## Testler

```powershell
powershell -File tests\php-lint.ps1
C:\xampp\php\php.exe tests\smoke.php
powershell -File tests\http-smoke.ps1
```

## Dizin yapısı

| Dizin | İçerik |
|---|---|
| `wp-content/themes/elite-fitness/` | Tema, şablonlar, tasarım sistemi, Customizer |
| `wp-content/plugins/elite-fitness-core/` | CPT'ler, meta kutular, formlar, randevu motoru, admin sayfaları |
| `database/` | SQL dump |
| `exports/` | WordPress WXR export |
| `docs/` | Tasarım dokümanı, uygulama planı, kullanım kılavuzu |
| `tests/` | Smoke ve uçtan uca testler |
| `wp-content/uploads/elite-fitness/` | Yerel fitness fotoğrafları |

## GitHub

**Repo:** https://github.com/GigiM2004/elite-fitness-club

Bu makinede Git kurulu değildir. Kurulum sonrası:

```cmd
git init
git add .
git commit -m "Initial commit: Elite Fitness Club WordPress project"
git remote add origin https://github.com/GigiM2004/elite-fitness-club.git
git branch -M main
git push -u origin main
```

Lisans: GNU GPL v2 veya üzeri (WordPress uyumu).
