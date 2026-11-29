param(
    [int[]]$Tasks = @(1..14)
)

$base = 'http://localhost/PROJE'
$pass = 0
$fail = 0

function Check([int]$task, [string]$name, [bool]$condition) {
    if ($Tasks -notcontains $task) { return }
    if ($condition) {
        $script:pass++
        Write-Output "PASS [$task] $name"
    } else {
        $script:fail++
        Write-Output "FAIL [$task] $name"
    }
}

$homePage = $null
try {
    $homePage = Invoke-WebRequest -Uri "$base/" -TimeoutSec 20 -UseBasicParsing
} catch {
    Write-Output "FAIL [http] ana sayfa erisilemedi: $($_.Exception.Message)"
    exit 1
}
$html = [string]$homePage.Content

# ---------- Task 4: ana sayfa ----------
Check 4 'Ana sayfa HTTP 200' ($homePage.StatusCode -eq 200)
$sections = @('hero','individual','group','packages','trainers','facilities','stats','testimonials','cta')
foreach ($s in $sections) {
    Check 4 "Bolum var: $s" ($html -match "data-ef-section=`"$s`"")
}
Check 4 'Hero basligi' ($html -match 'Gücünü Keşfet, Sınırlarını Aş\.')
Check 4 'Hero buton 1' ($html -match 'Antrenörlerimizi Keşfet')
Check 4 'Hero buton 2' ($html -match 'Hemen Randevu Al')
$imageMatches = [regex]::Matches($html, 'src="([^"]*wp-content/uploads/elite-fitness/[^"]+)"')
Check 4 'Ana sayfa yerel gorseller' ($imageMatches.Count -ge 6)
Check 4 'Tema CSS yuklendi' ($html -match 'themes/elite-fitness/assets/css/main.css')
Check 4 'Proje baglantisi sitede yok' ($html -notmatch 'ef-project-links' -and $html -notmatch 'Kaynak Kodu Görüntüle' -and $html -notmatch 'github\.com/GigiM2004')

# ---------- Task 5: sayfalar, menüler, SSS, gizlilik ----------
$slugs = @('ana-sayfa','hakkimizda','pt-antrenorlerimiz','bireysel-antrenman','grup-antrenmanlari',
           'pt-paketleri-ve-fiyatlar','antrenman-programlari','antrenor-detaylari','online-randevu',
           'salonlarimiz','salon-kiralama','uyelik-islemleri','iletisim','sss','gizlilik-politikasi','tesis-olanaklari')
foreach ($slug in $slugs) {
    try {
        $response = Invoke-WebRequest -Uri "$base/$slug/" -TimeoutSec 15 -UseBasicParsing
        Check 5 "Sayfa 200: $slug" ($response.StatusCode -eq 200)
    } catch {
        Check 5 "Sayfa 200: $slug" $false
    }
}
try {
    $faq = Invoke-WebRequest -Uri "$base/sss/" -TimeoutSec 15 -UseBasicParsing
    $details = [regex]::Matches([string]$faq.Content, '<details')
    Check 5 'SSS akordeon 8 soru' ($details.Count -ge 8)
} catch { Check 5 'SSS akordeon 8 soru' $false }
try {
    $privacy = Invoke-WebRequest -Uri "$base/gizlilik-politikasi/" -TimeoutSec 15 -UseBasicParsing
    Check 5 'Gizlilik KVKK metni' ([string]$privacy.Content -match 'KVKK|Aydınlatma')
} catch { Check 5 'Gizlilik KVKK metni' $false }

# ---------- Task 6: antrenörler ve paketler ----------
try {
    $trainerArchive = Invoke-WebRequest -Uri "$base/pt-antrenorlerimiz/" -TimeoutSec 15 -UseBasicParsing
    $th = [string]$trainerArchive.Content
    Check 6 'Antrenör listesi 200' ($trainerArchive.StatusCode -eq 200)
    Check 6 '6 antrenör kartı' (($th -split 'ef-trainer-card' ).Count -ge 7)
    Check 6 'Uzmanlık filtresi' ($th -match 'ef-specialty-filter')
    Check 6 'Randevu butonu' ($th -match 'trainer=\d+')
} catch { Check 6 'Antrenör listesi 200' $false }
try {
    $trainer = @(Invoke-WebRequest -Uri "$base/antrenor/burak-yilmaz/" -TimeoutSec 15 -UseBasicParsing)[0]
    $td = [string]$trainer.Content
    Check 6 'Antrenör detay 200' ($trainer.StatusCode -eq 200)
    Check 6 'Detay: biyografi' ($td -match 'Biyografi|Eğitim')
    Check 6 'Detay: sertifika' ($td -match 'NSCA|Sertifika')
    Check 6 'Detay: çalışma saatleri' ($td -match 'Pazartesi')
    Check 6 'Detay: randevu takvimi' ($td -match 'ef-booking-calendar')
} catch { Check 6 'Antrenör detay 200' $false }
try {
    $packages = Invoke-WebRequest -Uri "$base/pt-paketleri-ve-fiyatlar/" -TimeoutSec 15 -UseBasicParsing
    $ph = [string]$packages.Content
    Check 6 'Paket sayfası 200' ($packages.StatusCode -eq 200)
    Check 6 '6 fiyat kartı' (($ph -split 'ef-price-card' ).Count -ge 7)
    Check 6 'TL fiyat formatı' ($ph -match '₺')
    Check 6 'Popüler rozet' ($ph -match 'En Populer|En Popüler')
} catch { Check 6 'Paket sayfası 200' $false }

# ---------- Task 7: bireysel antrenman ve programlar ----------
try {
    $individual = Invoke-WebRequest -Uri "$base/bireysel-antrenman/" -TimeoutSec 15 -UseBasicParsing
    $ih = [string]$individual.Content
    Check 7 'Bireysel sayfa 200' ($individual.StatusCode -eq 200)
    Check 7 "4 seans süresi seçeneği" (([regex]::Matches($ih, '<option value="(30|45|60|90)"')).Count -ge 4)
    Check 7 'Eğitmen seçimi' ($ih -match 'ef-trainer')
    Check 7 'Randevuya yönlendirme' ($ih -match 'online-randevu')
} catch { Check 7 'Bireysel sayfa 200' $false }
try {
    $programs = Invoke-WebRequest -Uri "$base/antrenman-programlari/" -TimeoutSec 15 -UseBasicParsing
    $prh = [string]$programs.Content
    Check 7 'Program listesi 200' ($programs.StatusCode -eq 200)
    $programLinks = [regex]::Matches($prh, 'href="([^"]*/program/[^"]+)"')
    Check 7 '6 program kartı' ($programLinks.Count -ge 6)
    if ($programLinks.Count -gt 0) {
        $firstLink = $programLinks[0].Groups[1].Value
        $detail = Invoke-WebRequest -Uri $firstLink -TimeoutSec 15 -UseBasicParsing
        $dh = [string]$detail.Content
        Check 7 'Program detay 200' ($detail.StatusCode -eq 200)
        Check 7 'Haftalık program tablosu' ($dh -match 'Haftalık Program')
        Check 7 'Hedefler ve ekipman' ($dh -match 'Antrenman Hedefleri' -and $dh -match 'Ekipman')
        Check 7 'Atanan antrenör' ($dh -match 'Atanan Antrenör')
    }
} catch { Check 7 'Program listesi 200' $false }

# ---------- Task 8: grup antrenmanları ----------
try {
    $classes = Invoke-WebRequest -Uri "$base/grup-antrenmanlari/" -TimeoutSec 15 -UseBasicParsing
    $ch = [string]$classes.Content
    Check 8 'Grup ders listesi 200' ($classes.StatusCode -eq 200)
    Check 8 '6 ders kartı' ((($ch -split 'ef-class-card').Count -ge 7))
    Check 8 'Ders filtresi' ($ch -match 'ef-class-filter')
    $filterRows = [regex]::Matches($ch, '<tr[^>]*data-category="[^"]+"[^>]*data-difficulty="[^"]+"')
    Check 8 'Karsilastirma satirlari filtre verisi tasıyor' ($filterRows.Count -ge 6)
    $classLinks = [regex]::Matches($ch, 'href="([^"]*/grup-dersi/[^"]+)"')
    Check 8 'Ders detay linkleri' ($classLinks.Count -ge 6)
    if ($classLinks.Count -gt 0) {
        $detail = Invoke-WebRequest -Uri $classLinks[0].Groups[1].Value -TimeoutSec 15 -UseBasicParsing
        $cdh = [string]$detail.Content
        Check 8 'Ders detay 200' ($detail.StatusCode -eq 200)
        Check 8 'Seans çizelgesi' ($cdh -match 'Haftalık Seans')
        Check 8 'Kayıt formu' ($cdh -match 'ef_class_registration' -and $cdh -match 'ef_class_nonce')
    }
} catch { Check 8 'Grup ders listesi 200' $false }

# ---------- Task 9: randevu uçtan uca ----------
$php = 'C:\xampp\php\php.exe'
$counter = 'C:\xampp\htdocs\proje\tests\count-test-bookings.php'
& $php $counter cleanup | Out-Null
try {
    $session = $null
    $bookingPage = Invoke-WebRequest -Uri "$base/online-randevu/" -TimeoutSec 20 -UseBasicParsing -WebSession $session
    $bh = [string]$bookingPage.Content
    Check 9 'Randevu sayfası 200' ($bookingPage.StatusCode -eq 200)
    Check 9 '10 form alanı' (($bh -match 'ef_training_type') -and ($bh -match 'ef_trainer_id') -and ($bh -match 'ef_package_id') -and ($bh -match 'ef_date') -and ($bh -match 'ef_time') -and ($bh -match 'ef_message') -and ($bh -match 'ef_consent'))
    $nonceMatch = [regex]::Match($bh, 'name="ef_booking_nonce" value="([a-f0-9]+)"')
    $ajaxMatch = [regex]::Match($bh, '"nonce":"([a-f0-9]+)"')
    $trainerMatch = [regex]::Match($bh, 'id="ef-booking-trainer"[\s\S]*?<option value="(\d+)"')
    Check 9 'Nonce ve eğitmen seçenekleri' ($nonceMatch.Success -and $ajaxMatch.Success -and $trainerMatch.Success)

    if ($nonceMatch.Success -and $ajaxMatch.Success -and $trainerMatch.Success) {
        $trainerId = $trainerMatch.Groups[1].Value
        $slotTime = ''
        $slotDate = ''
        for ($i = 7; $i -le 13 -and -not $slotTime; $i++) {
            $candidate = (Get-Date).AddDays($i).ToString('yyyy-MM-dd')
            $slotBody = @{ action='ef_get_slots'; nonce=$ajaxMatch.Groups[1].Value; trainer_id=$trainerId; date=$candidate; duration='60' }
            $slotResponse = Invoke-WebRequest -Uri "$base/wp-admin/admin-ajax.php" -Method Post -Body $slotBody -TimeoutSec 15 -UseBasicParsing -WebSession $session
            $json = [string]$slotResponse.Content | ConvertFrom-Json
            if ($json.success -and $json.data.slots.Count -gt 0) {
                $slotTime = [string]$json.data.slots[0]
                $slotDate = $candidate
            }
        }
        Check 9 'AJAX müsait saat döndü' ($slotTime -ne '')

        if ($slotTime) {
            $postBody = @{
                action='ef_booking'; ef_booking_nonce=$nonceMatch.Groups[1].Value
                ef_name='Test Randevu Kullanici'; ef_email='test.randevu@ornek.com'
                ef_phone='05551234567'; ef_training_type='individual'
                ef_trainer_id=$trainerId; ef_package_id=''; ef_duration='60'
                ef_date=$slotDate; ef_time=$slotTime; ef_message='Otomatik test'; ef_consent='1'
            }
            $first = Invoke-WebRequest -Uri "$base/wp-admin/admin-post.php" -Method Post -Body $postBody -TimeoutSec 20 -UseBasicParsing -WebSession $session
            $fh = [string]$first.Content
            Check 9 'Randevu onayı gösterildi' ($fh -match 'Randevun Olu')
            $count1 = [int]((& $php $counter) | Select-Object -Last 1)
            Check 9 'Randevu DB yazıldı' ($count1 -eq 1)

            $postBody['ef_email'] = 'test.randevu2@ornek.com'
            $second = Invoke-WebRequest -Uri "$base/wp-admin/admin-post.php" -Method Post -Body $postBody -TimeoutSec 20 -UseBasicParsing -WebSession $session
            $sh = [string]$second.Content
            Check 9 'Aynı saat ikinci randevu reddedildi' ($sh -match 'dolmu|başka bir saat')
            $count2 = [int]((& $php $counter) | Select-Object -Last 1)
            Check 9 'Duplicate DB kaydı yok' ($count2 -eq 1)
        }
    }
} catch {
    Check 9 'Randevu uçtan uca' $false
    Write-Output "HATA: $($_.Exception.Message)"
}
& $php $counter cleanup | Out-Null

# ---------- Task 11: kiralama ve üyelik uçtan uca ----------
$extra = 'C:\xampp\htdocs\proje\tests\count-extra.php'
& $php $extra ef_rental cleanup | Out-Null
& $php $extra ef_membership cleanup | Out-Null
try {
    $facilitiesPage = Invoke-WebRequest -Uri "$base/salonlarimiz/" -TimeoutSec 15 -UseBasicParsing
    Check 11 'Salon listesi 200' ($facilitiesPage.StatusCode -eq 200)
    Check 11 '4 salon kartı' ((([string]$facilitiesPage.Content) -split 'ef-card-body').Count -ge 5)

    $rentalSession = $null
    $rentalPage = Invoke-WebRequest -Uri "$base/salon-kiralama/" -TimeoutSec 15 -UseBasicParsing -WebSession $rentalSession
    $rh = [string]$rentalPage.Content
    Check 11 'Kiralama formu 200' ($rentalPage.StatusCode -eq 200)
    $rNonce = [regex]::Match($rh, 'name="ef_rental_nonce" value="([a-f0-9]+)"')
    $rFacility = [regex]::Match($rh, 'id="ef-rental-facility"[\s\S]*?<option value="(\d+)"')
    Check 11 'Kiralama nonce ve tesis' ($rNonce.Success -and $rFacility.Success)
    if ($rNonce.Success -and $rFacility.Success) {
        $rDate = (Get-Date).AddDays(11).ToString('yyyy-MM-dd')
        $rentalBody = @{
            action='ef_rental'; ef_rental_nonce=$rNonce.Groups[1].Value
            ef_name='Test Kiralama'; ef_email='test.kiralama@ornek.com'; ef_phone='05551112233'
            ef_facility_id=$rFacility.Groups[1].Value; ef_date=$rDate
            ef_start='14:00'; ef_end='16:00'; ef_participants='10'; ef_requests='Test'; ef_consent='1'
        }
        $rentalResult = Invoke-WebRequest -Uri "$base/wp-admin/admin-post.php" -Method Post -Body $rentalBody -TimeoutSec 20 -UseBasicParsing -WebSession $rentalSession
        Check 11 'Kiralama onayı' (([string]$rentalResult.Content) -match 'Kiralama talebin')
        Check 11 'Kiralama DB kaydı' (([int]((& $php $extra ef_rental) | Select-Object -Last 1)) -eq 1)
        $rentalBody['ef_email'] = 'test.kiralama2@ornek.com'
        $rentalConflict = Invoke-WebRequest -Uri "$base/wp-admin/admin-post.php" -Method Post -Body $rentalBody -TimeoutSec 20 -UseBasicParsing -WebSession $rentalSession
        Check 11 'Çakışan kiralama reddedildi' (([string]$rentalConflict.Content) -match 'dolu|başka bir saat')
    }

    $memberSession = $null
    $memberPage = Invoke-WebRequest -Uri "$base/uyelik-islemleri/" -TimeoutSec 15 -UseBasicParsing -WebSession $memberSession
    $mh = [string]$memberPage.Content
    Check 11 'Üyelik sayfası 200' ($memberPage.StatusCode -eq 200)
    Check 11 '4 üyelik planı' ((([regex]::Matches($mh, 'ef-price-card')).Count) -ge 4)
    $mNonce = [regex]::Match($mh, 'name="ef_membership_nonce" value="([a-f0-9]+)"')
    $mPlan = [regex]::Match($mh, 'id="ef-member-plan"[\s\S]*?<option value="(\d+)"')
    Check 11 'Üyelik nonce ve plan' ($mNonce.Success -and $mPlan.Success)
    if ($mNonce.Success -and $mPlan.Success) {
        $memberBody = @{
            action='ef_membership'; ef_membership_nonce=$mNonce.Groups[1].Value
            ef_name='Test Uye'; ef_email='test.uye@ornek.com'; ef_phone='05553334455'
            ef_plan_id=$mPlan.Groups[1].Value; ef_address='Test adres'; ef_consent='1'
        }
        $memberResult = Invoke-WebRequest -Uri "$base/wp-admin/admin-post.php" -Method Post -Body $memberBody -TimeoutSec 20 -UseBasicParsing -WebSession $memberSession
        Check 11 'Üyelik başvurusu onayı' (([string]$memberResult.Content) -match 'Başvurun alındı')
        Check 11 'Üyelik DB kaydı' (([int]((& $php $extra ef_membership) | Select-Object -Last 1)) -eq 1)
    }
} catch {
    Check 11 'Kiralama/üyelik uçtan uca' $false
    Write-Output "HATA: $($_.Exception.Message)"
}
& $php $extra ef_rental cleanup | Out-Null
& $php $extra ef_membership cleanup | Out-Null

# ---------- Task 12: erişilebilirlik ----------
Check 12 'Skip link' ($html -match 'ef-skip-link')
Check 12 'Erişilebilirlik açma düğmesi' ($html -match 'ef-a11y-toggle')
Check 12 'Erişilebilirlik paneli' ($html -match 'ef-a11y-panel')
foreach ($action in @('font-up','font-down','contrast','grayscale','reset')) {
    Check 12 "Panel kontrolü: $action" ($html -match "data-a11y=`"$action`"")
}
Check 12 'JS erişilebilirlik kodu' ($html -match 'main.js')

# ---------- Task 14: güvenlik ----------
try {
    $nonceBody = @{ action='ef_booking'; ef_name='Kotu Niyetli'; ef_email='kotu@ornek.com'; ef_consent='1' }
    $nonceResponse = Invoke-WebRequest -Uri "$base/wp-admin/admin-post.php" -Method Post -Body $nonceBody -TimeoutSec 15 -UseBasicParsing
    $nh = [string]$nonceResponse.Content
    Check 14 "Noncesuz POST reddedildi" ($nh -match 'Güvenlik doğrulaması başarısız')
} catch {
    Check 14 "Noncesuz POST reddedildi" $true
}
Check 14 'Gizlilik sayfası erişilebilir' ((Invoke-WebRequest -Uri "$base/gizlilik-politikasi/" -TimeoutSec 15 -UseBasicParsing).StatusCode -eq 200)

try {
    $amenities = Invoke-WebRequest -Uri "$base/tesis-olanaklari/" -TimeoutSec 15 -UseBasicParsing
    $ah = [string]$amenities.Content
    Check 5 'Tesis olanakları 200' ($amenities.StatusCode -eq 200)
    Check 5 '8 tesis olanağı kartı' ((([regex]::Matches($ah, 'ef-amenity-card')).Count) -ge 8)
    Check 5 'Olanak görselleri' ((([regex]::Matches($ah, 'uploads/elite-fitness/')).Count) -ge 8)
    Check 5 'Ana menü: Üyelik İşlemleri' ($html -match 'Üyelik İşlemleri' -and $html -match 'uyelik-islemleri')
    Check 5 'Ana menü: Tesis Olanakları' ($html -match 'Tesis Olanakları' -and $html -match 'tesis-olanaklari')
} catch { Check 5 'Tesis olanakları 200' $false }

Check 5 'Olanak kartları tıklanabilir' ($ah -match 'href="[^"]*/tesis-olanagi/')
Check 5 'Ödeme/mağaza bağlantı alanı' (($ph -match 'ef-payment') -or ($mh -match 'ef-payment'))
Check 6 'Paket kartlarında görsel' (($ph -split 'wp-content/uploads/elite-fitness/').Count -ge 7)
Check 7 'Program kartlarında hedef/ekipman' ($prh -match 'Hedef|Ekipman')

Check 4 'İstatistik sayıları görünüyor' ($html -match '15\+' -and $html -match '6\.500\+')
Check 6 'Antrenör kartlarında görsel' ((([regex]::Matches([string](Invoke-WebRequest -Uri "$base/pt-antrenorlerimiz/" -UseBasicParsing -TimeoutSec 15).Content, '<img')).Count) -ge 6)

try {
    $classDetail = @(Invoke-WebRequest -Uri "$base/grup-dersi/functional-training/" -TimeoutSec 15 -UseBasicParsing)[0]
    $cd = [string]$classDetail.Content
    Check 8 "Çizelgede Türkçe günler" ($cd -match 'Perşembe' -and $cd -match 'Salı' -and $cd -notmatch 'u015f')
} catch { Check 8 'Çizelgede Türkçe günler' $false }

Check 7 'Bireysel antrenman görseli' (($ih -match 'uploads/elite-fitness/') -and ($ih -match '<img'))
Check 7 'Bireysel: hedefler' ($ih -match 'Antrenman Hedefleri')
Check 7 'Bireysel: program adımları' ($ih -match 'Nasıl Hazırlanır')
Check 7 'Bireysel: uygun gün ve saatler' ($ih -match 'Uygun Günler' -and $ih -match 'Pazartesi')
Check 7 'Bireysel: fiyat bilgisi' ($ih -match '₺')
Check 7 'Bireysel: eğitmen kartları' ((([regex]::Matches($ih, 'ef-trainer-mini')).Count) -ge 6)

Check 4 'Hero güç görseli' ($html -match 'ef-hero-image" src="[^"]*gym-training\.jpg')
Check 4 'Meta description' ($html -match '<meta name="description"')
Check 4 'Hero animasyon katmanı' ($html -match 'ef-hero-media' -and $html -match 'ef-hero-anim')
Check 4 'Hero kaydırma göstergesi' ($html -match 'ef-scroll-cue')

Check 7 'Bireysel: nedir / kimler için' ($ih -match 'Bireysel Antrenman Nedir' -and $ih -match 'Kimler İçin Uygundur')
Check 7 'Bireysel: ilk seans ve akış' ($ih -match 'İlk Seansta Ne Olur' -and $ih -match 'Seans Akışı')
Check 7 'Bireysel: SSS' ($ih -match 'ef-faq-item')
Check 8 'Grup: nedir / seviyeler' ($ch -match 'Grup Antrenmanı Nedir' -and $ch -match 'Seviye Açıklamaları')
Check 8 'Grup: hazırlık / akış / faydalar' ($ch -match 'Derse Hazırlık' -and $ch -match 'Ders Akışı' -and $ch -match 'Grup Antrenmanının Faydaları')
Check 8 'Grup: SSS' ($ch -match 'ef-faq-item')

try {
    $cdetail = [string](Invoke-WebRequest -Uri "$base/grup-dersi/functional-training/" -UseBasicParsing -TimeoutSec 15).Content
    Check 8 'Ders: kazanımlar ve içerik' ($cdetail -match 'Kazanımlar' -and $cdetail -match 'Ders İçeriği')
    Check 8 'Ders: hazırlık ve seans akışı' ($cdetail -match 'Derse Hazırlık' -and $cdetail -match 'Seans Akışı')
    Check 8 'Ders: uygun katılımcı ve ekipman' ($cdetail -match 'Uygun Katılımcılar' -and $cdetail -match 'Ekipman')
    Check 8 'Ders karşılaştırma tablosu' ($ch -match 'ef-class-compare')
    Check 8 'Zorluk filtresi' ($ch -match 'ef-difficulty-filter')
} catch { Check 8 'Ders detayları' $false }
try {
    $adetail = [string](Invoke-WebRequest -Uri "$base/tesis-olanagi/otopark/" -UseBasicParsing -TimeoutSec 15).Content
    Check 5 'Olanak: kullanım kuralları' ($adetail -match 'Kullanım Kuralları')
    Check 5 'Olanak: erişilebilirlik ve rezervasyon' ($adetail -match 'Erişilebilirlik' -and $adetail -match 'Rezervasyon')
    Check 5 'Olanak: galeri' ($adetail -match 'ef-amenity-gallery' -and $adetail -match 'amenity-parking-1.jpg')
Check 5 'Olanak: ilgili fotoğraflar' (($html -match 'amenity-locker-1.jpg') -or ([string](Invoke-WebRequest -Uri "$base/tesis-olanagi/modern-soyunma-odalari/" -UseBasicParsing -TimeoutSec 15).Content -match 'amenity-locker-1.jpg'))
} catch { Check 5 'Olanak detayları' $false }

try {
    $about = [string](Invoke-WebRequest -Uri "$base/hakkimizda/" -UseBasicParsing -TimeoutSec 15).Content
    Check 5 'Hakkımızda: hikâye' ($about -match 'Hikâyemiz' -and $about -match 'Misyonumuz')
    Check 5 'Hakkımızda: vizyon ve değerler' ($about -match 'Vizyonumuz' -and $about -match 'Değerlerimiz')
    Check 5 'Hakkımızda: nasıl çalışıyoruz' ($about -match 'Nasıl Çalışıyoruz')
    Check 5 'Hakkımızda: görseller' (([regex]::Matches($about, 'uploads/elite-fitness/')).Count -ge 5)
    Check 5 'Hakkımızda: ekip' ($about -match 'ef-trainer-mini')
} catch { Check 5 'Hakkımızda detayları' $false }

try {
    $cal = [string](Invoke-WebRequest -Uri "$base/antrenor/burak-yilmaz/" -UseBasicParsing -TimeoutSec 15).Content
    Check 6 'Etkileşimli takvim ızgarası' ($cal -match 'ef-calendar-grid' -and $cal -match 'data-date=')
    Check 6 'Takvim gün sayısı' (([regex]::Matches($cal, 'data-date="[0-9]{4}-[0-9]{2}-[0-9]{2}"')).Count -ge 7)
} catch { Check 6 'Etkileşimli takvim' $false }

Write-Output "=== PASS: $pass | FAIL: $fail ==="
if ($fail -gt 0) { exit 1 }
