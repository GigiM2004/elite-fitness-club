<?php
/**
 * Gerçekçi Türkçe örnek içerik ve medya kayıtları.
 */

if (!defined('ABSPATH')) {
    exit;
}

/**
 * Türkçe karakterleri \uXXXX olarak kaçırmadan JSON üretir.
 * (update_post_meta() wp_unslash() uyguladığı için kaçırılmış diziler bozuluyordu.)
 */
function ef_json($data)
{
    return wp_json_encode($data, JSON_UNESCAPED_UNICODE);
}

/**
 * Grup derslerine detaylı açıklamalar ekler (bir kez).
 */
function ef_enrich_classes()
{
    if (get_option('ef_classes_enriched', 0)) {
        return;
    }
    $details = array(
        'HIIT' => array(
            'Kardiyo dayanıklılığı ve yağ yakımı', 'Orta-ileri seviye, tempolu çalışmaya alışkın kişiler',
            'Koşu bandı, dambıl, kettlebells',
            'Kısa süreli yüksek yoğunluklu aralıklarla kardiyo kapasiteni artırır, kalori yakımını hızlandırır ve dayanıklılığını geliştirir.',
            array('Kardiyo kapasitesinde artış', 'Yağ yakımında verimlilik', 'TOPS (hızlı toparlanma) gelişimi'),
            array('Kısa sürede yüksek verim', 'Eğitmen eşliğinde doğru tempo', 'Grup motivasyonu'),
            array('Rahat koşu ayakkabısı', 'Su şişesi', 'Derse 10 dakika önce ısınma'),
            array(array('Isınma ve mobilite', '8 dk'), array('Aralıklı HIIT blokları', '25 dk'), array('Soğuma ve esneme', '7 dk')),
        ),
        'Pilates' => array(
            'Core stabilite, postür ve esneklik', 'Her seviye; özellikle bel ağrısı ve duruş sorunu olanlar',
            'Mat, pilates topu, lastik bant',
            'Kontrollü nefes ve hareketlerle derin karın kaslarını güçlendirir, omurga hizasını iyileştirir ve vücut farkındalığını artırır.',
            array('Core kaslarında güçlenme', 'Postür düzeltme', 'Esneklik ve denge gelişimi'),
            array('Düşük etkili, eklem dostu', 'Bel ve boyun ağrısında rahatlama', 'Zihinsel odaklanma'),
            array('Rahat giyim ve mat', 'Su şişesi', 'Derse tok karnına gelmeyin'),
            array(array('Nefes ve aktivasyon', '10 dk'), array('Mat pilates akışı', '30 dk'), array('Soğuma ve germe', '10 dk')),
        ),
        'Yoga' => array(
            'Esneklik, denge ve zihinsel rahatlama', 'Her seviye; stres azaltmak isteyenler',
            'Yoga matı (varsa), blok',
            'Nefes eşliğinde yapılan akışlarla kas esnekliğini artırır, dengeyi geliştirir ve zihni sakinleştirir.',
            array('Esneklik artışı', 'Denge ve koordinasyon', 'Stres azaltma'),
            array('Zihin-beden bütünlüğü', 'Düşük tempolu iyileşme', 'Uyku kalitesinde iyileşme'),
            array('Rahat kıyafet', 'Mat (varsa getirin)', 'Derse açık karnına gelin'),
            array(array('Nefes farkındalığı', '10 dk'), array('Hatha/vinyasa akışı', '40 dk'), array('Savasana ve dinlenme', '10 dk')),
        ),
        'Functional Training' => array(
            'Fonksiyonel hareket, denge ve koordinasyon', 'Orta seviye; günlük hareket kalitesini artırmak isteyenler',
            'TRX, kettlebell, medicine ball',
            'Çoklu düzlemde yapılan hareketlerle günlük yaşam hareketlerini güçlendirir, denge ve koordinasyonu geliştirir.',
            array('Hareket verimliliği', 'Denge ve stabilite', 'Sakatlanma riskinde azalma'),
            array('Uygulamalı güç', 'Çeşitli ekipman deneyimi', 'Eğitmen geri bildirimi'),
            array('Antrenman ayakkabısı', 'Su ve havlu', 'Hareket alanı bırakacak kıyafet'),
            array(array('Mobilite ve aktivasyon', '10 dk'), array('Fonksiyonel devre', '35 dk'), array('Soğuma', '10 dk')),
        ),
        'Spinning' => array(
            'Kardiyo dayanıklılığı ve ritimli tempo', 'Her seviye; bisiklet antrenmanını sevenler',
            'Spinning bisikleti, su, havlu',
            'Müzik eşliğinde değişen direnç ve tempolarla kardiyo sistemini güçlendirir, bacak kaslarını dayanıklı hale getirir.',
            array('VO2 max gelişimi', 'Bacak dayanıklılığı', 'Kalori yakımı'),
            array('Enerjik grup atmosferi', 'Yoğunluk ayarlanabilir', 'Eklem dostu kardiyo'),
            array('Su şişesi ve havlu', 'Sıkı oturan antrenman ayakkabısı', 'Derse 10 dakika önce gelin'),
            array(array('Isınma sürüşü', '8 dk'), array('Tempolu aralıklar', '29 dk'), array('Soğuma sürüşü', '8 dk')),
        ),
        'Strength Training' => array(
            'Kuvvet ve kas kütlesi gelişimi', 'Orta-ileri seviye; ağırlık antrenmanına alışkınlar',
            'Barbell, dambıl, rack',
            'Bileşik hareketlerle kuvveti artırır, kas kütlesini geliştirir ve teknik doğruluğu eğitmen eşliğinde pekiştirir.',
            array('Maksimum kuvvet artışı', 'Kas kütlesi gelişimi', 'Teknik mükemmelliyet'),
            array('Bilimsel programlama', 'Eğitmen gözetiminde güvenlik', 'Ölçülebilir ilerleme'),
            array('Antrenman ayakkabısı ve kemer (varsa)', 'Su', 'Derse iyi ısınmış gelin'),
            array(array('Isınma ve bar mobilizasyonu', '10 dk'), array('Ana kuvvet bloğu', '40 dk'), array('Soğuma ve esneme', '10 dk')),
        ),
    );

    foreach (get_posts(array('post_type' => 'ef_class', 'posts_per_page' => -1)) as $class) {
        if (!isset($details[$class->post_title])) { continue; }
        list($focus, $suitable, $equipment, $expect, $objectives, $benefits, $prepare, $parts) = $details[$class->post_title];
        update_post_meta($class->ID, '_ef_focus', $focus);
        update_post_meta($class->ID, '_ef_suitable', $suitable);
        update_post_meta($class->ID, '_ef_equipment', $equipment);
        update_post_meta($class->ID, '_ef_expect', $expect);
        foreach (array('objectives' => $objectives, 'benefits' => $benefits, 'prepare' => $prepare) as $key => $lines) {
            update_post_meta($class->ID, '_ef_' . $key, ef_json(array_map(function ($text) {
                return array('text' => $text);
            }, $lines)));
        }
        update_post_meta($class->ID, '_ef_session_parts', ef_json(array_map(function ($part) {
            return array('part' => $part[0], 'duration' => $part[1]);
        }, $parts)));
    }
    update_option('ef_classes_enriched', 1);
}

/**
 * Tesis olanaklarına galeri, kurallar ve erişilebilirlik bilgileri ekler (bir kez).
 */
function ef_enrich_amenity_details()
{
    if (get_option('ef_amenities_detailed', 0)) {
        return;
    }
    $image_ids = get_option('ef_image_ids', array());
    $details = array(
        'Modern Soyunma Odaları' => array(array('amenity-locker-1.jpg', 'amenity-locker-2.jpg'), 'Dolap anahtarı resepsiyondan alınır; değerli eşyalarınızı yanınızda bulundurun.', 'Engelli erişimine uygun geniş kapı ve yer seviyesinde dolaplar mevcuttur.', 'Üyeler için ücretsiz — randevu gerekmez', 'Ana Salon'),
        'Duş ve Sauna' => array(array('amenity-shower-1.jpg', 'amenity-shower-2.jpg'), 'Duş süresi 15 dakika ile sınırlıdır; saunada havlu kullanımı zorunludur.', 'Duş alanlarında kaymaz zemin ve tutunma barları bulunur.', 'Üyeler için ücretsiz — yoğun saatlerde sırada bekleme olabilir', 'Ana Salon'),
        'Otopark' => array(array('amenity-parking-1.jpg', 'otopark.jpg'), 'Park alanı tesis kullanım süresince ücretsizdir; araç içinde değerli eşya bırakmayın.', 'Engelli park alanları girişe en yakın konumdadır; asansör erişimi mevcuttur.', 'Ücretsiz — randevu gerekmez', 'Sosyal Tesis ve Dinlenme Alanı'),
        'Fitness Ekipmanları' => array(array('amenity-equipment-1.jpg', 'gym-equipment.jpg', 'weights.jpg'), 'Ekipmanları kullanmadan önce temizleyin; setler arası 30 saniye uzay boş bırakın.', 'Kuvvet makinelerinde engelli kullanım için ayarlanabilir oturma yüksekliği vardır.', 'Üyelik paketine dahildir', 'Ana Salon'),
        'Kafe' => array(array('amenity-cafe-1.jpg', 'kafe.jpg'), 'Siparişler resepsiyondan veya kafe counterından verilir; antrenman öncesi hafif tercih edin.', 'Kafe girişi basamaksız, masalar arası geçiş geniştir.', 'Üyelere %10 indirim', 'Sosyal Tesis ve Dinlenme Alanı'),
        'Dinlenme Alanları' => array(array('amenity-lounge-1.jpg', 'amenity-lounge-2.jpg'), 'Alan sessiz çalışma düzeninde kullanılır; yiyecek ve içecekleri kafe alanında tüketin.', 'Oturma alanlarında engelli kullanıcı için uygun masa yüksekliği mevcuttur.', 'Ücretsiz — randevu gerekmez', 'Sosyal Tesis ve Dinlenme Alanı'),
        'Resepsiyon' => array(array('amenity-reception-1.jpg', 'tesis-resepsiyon.jpg'), 'Üyelik ve randevu işlemleri resepsiyondan yürütülür; kimlik veya başvuru numaranızı hazırlayın.', 'Resepsiyon masası yer seviyesinde ve tekerlekli sandalye ile erişilebilirdir.', 'Tüm saatlerde hizmet', 'Sosyal Tesis ve Dinlenme Alanı'),
        'Ana Antrenman Salonu' => array(array('hero-gym.jpg', 'gym-interior.jpg', 'weights.jpg'), 'Salona girişte ayakkabı değiştirin; ekipmanları kullan sonrası silin.', 'Salon zemininde engelsiz geçiş ve geniş hareket koridorları vardır.', 'Üyelik veya günlük geçiş ile kullanılır', 'Ana Salon'),
    );

    foreach (get_posts(array('post_type' => 'ef_amenity', 'posts_per_page' => -1)) as $amenity) {
        if (!isset($details[$amenity->post_title])) { continue; }
        list($files, $rule, $access, $price, $facility_title) = $details[$amenity->post_title];
        $gallery = array();
        foreach ($files as $file) {
            if (!empty($image_ids[$file])) { $gallery[] = (int) $image_ids[$file]; }
        }
        update_post_meta($amenity->ID, '_ef_gallery', implode(',', $gallery));
        update_post_meta($amenity->ID, '_ef_rules', ef_json(array(
            array('text' => $rule),
            array('text' => 'Alanı kullandıktan sonra temiz ve düzenli bırakın.'),
            array('text' => 'Kurallara uymayan kullanım tesis yetkilileri tarafından durdurulabilir.'),
        )));
        update_post_meta($amenity->ID, '_ef_accessibility', $access);
        update_post_meta($amenity->ID, '_ef_reservation', 'Kullanım için üyelik veya randevu yeterlidir; detaylar için resepsiyona başvurabilirsiniz.');
        update_post_meta($amenity->ID, '_ef_price', $price);
        $facility = get_page_by_title($facility_title, OBJECT, 'ef_facility');
        if ($facility) {
            update_post_meta($amenity->ID, '_ef_related_facility', $facility->ID);
        }
    }
    update_option('ef_amenities_detailed', 1);
}

/**
 * Bireysel ve grup antrenmanları için açıklayıcı SSS kayıtları.
 */
function ef_seed_training_faqs()
{
    if (get_option('ef_training_faqs_seeded', 0)) {
        return;
    }
    $faqs = array(
        array('Bireysel Antrenman', 'Bireysel antrenman ile grup antrenmanı arasındaki fark nedir?', 'Bireysel antrenmanda program tamamen size özel hazırlanır ve eğitmen yalnızca sizinle çalışır. Grup antrenmanında aynı dersi birden fazla kişi, eğitmen yönetiminde birlikte yapar.'),
        array('Bireysel Antrenman', 'Kaç seans almam gerekiyor?', 'Hedefinize göre değişir. Tek seansla başlayıp programı deneyebilir, düzenli ilerleme için 5, 10 veya 20 seanslık paketleri tercih edebilirsiniz.'),
        array('Bireysel Antrenman', 'Seans süresini değiştirebilir miyim?', 'Evet. 30, 45, 60 veya 90 dakikalık seçeneklerden size uygun olanı belirleyebilirsiniz; eğitmenin uygun saatleri takvimde görünür.'),
        array('Bireysel Antrenman', 'Randevumu iptal edebilir miyim?', 'Randevunuzu seanstan en az 2 saat önce iptal edebilir veya erteleyebilirsiniz. Aynı saat başka bir üyeye açılır.'),
        array('Grup Antrenmanı', 'Derse katılmak için üye olmam gerekiyor mu?', 'Hayır. Grup dersi kaydı ayrı bir işlemdir; ders detay sayfasından ad ve iletişim bilgilerinizle kayıt oluşturabilirsiniz.'),
        array('Grup Antrenmanı', 'Kapasite doluysa ne olur?', 'Kontenjan dolunca yeni kayıt otomatik reddedilir. Reddedilen veya iptal edilen kayıtlar yer bırakır; başka bir seans seçebilirsiniz.'),
        array('Grup Antrenmanı', 'Hangi seviyeye uygun bir ders seçmeliyim?', 'Ders kartlarında zorluk seviyesi ve açıklama bulunur. Başlangıç seviyesi temel hareketleri öğretir; orta ve ileri seviyeler tempo ve karmaşıklığı artırır.'),
        array('Grup Antrenmanı', 'Derse ne getirmeliyim?', 'Rahat spor kıyafeti, antrenman ayakkabısı, su ve havlu getirin. Pilates ve yoga için matınız varsa yanınızda bulundurmanız önerilir.'),
    );
    foreach ($faqs as $i => $faq) {
        list($category, $question, $answer) = $faq;
        ef_seed_post('ef_faq', $question, '<p>' . $answer . '</p>',
            array('category' => $category), '', array(), $i + 9);
    }
    update_option('ef_training_faqs_seeded', 1);
}

/**
 * Eski kayıtlarda wp_unslash() nedeniyle bozulan \uXXXX dizilerini onarır.
 */
function ef_repair_unicode_meta()
{
    if (get_option('ef_unicode_repaired', 0)) {
        return;
    }

    global $wpdb;
    $repeater_keys = array('certificates', 'availability', 'services', 'objectives', 'content', 'weekly_schedule', 'schedule', 'equipment', 'benefits', 'features');
    $rows = $wpdb->get_results("SELECT post_id, meta_key, meta_value FROM {$wpdb->postmeta} WHERE meta_key LIKE '\\_ef\\_%'");
    $fixed_count = 0;

    foreach ($rows as $row) {
        $key = substr($row->meta_key, 4);
        if (!in_array($key, $repeater_keys, true)) {
            continue;
        }
        $raw = $row->meta_value;
        if (!is_string($raw)) {
            continue;
        }
        $restored = preg_replace('/(?<!\\\\)u([0-9a-f]{4})/i', '\\\\u$1', $raw);
        if ($restored === $raw) {
            continue;
        }
        $decoded = json_decode($restored, true);
        if (is_array($decoded)) {
            update_post_meta($row->post_id, $row->meta_key, ef_json($decoded));
            $fixed_count++;
        }
    }

    update_option('ef_unicode_repaired', 1);
    update_option('ef_unicode_repaired_count', $fixed_count);
}

add_action('init', 'ef_enrich_classes', 23);
add_action('init', 'ef_enrich_amenity_details', 24);
add_action('init', 'ef_seed_training_faqs', 18);
add_action('init', 'ef_repair_unicode_meta', 19);
add_action('init', 'ef_seed_amenities', 20);
add_action('init', 'ef_enrich_amenities', 21);
add_action('init', 'ef_add_missing_pages', 22);

/**
 * Tesis olanaklarını bir kez oluşturur (admin'den düzenlenebilir).
 */
function ef_seed_amenities()
{
    if (get_option('ef_amenities_seeded', 0)) {
        return;
    }
    if ((int) wp_count_posts('ef_amenity')->publish >= 8) {
        update_option('ef_amenities_seeded', 1);
        return;
    }

    ef_register_seed_images();

    $items = array(
        array('Modern Soyunma Odaları', 'Konfor ve hijyen', 'Aydınlık, hijyenik ve kişisel dolaplarla donatılmış soyunma alanlarımız antrenman öncesi ve sonrası konforunu sağlar.', 'gym-interior.jpg'),
        array('Duş ve Sauna', 'Antrenman sonrası rahatlama', 'Temiz duş alanları ve sauna ile antrenman sonrası kaslarını rahatlat, günü yenilenmiş tamamla.', 'dus-sauna.jpg'),
        array('Otopark', 'Kolay ulaşım', 'Tesisimize ait ücretsiz otopark ile antrenmanına arabayla da rahatça gelebilirsin.', 'otopark.jpg'),
        array('Fitness Ekipmanları', 'Modern ve bakımlı', 'Kuvvet, kardiyo ve fonksiyonel antrenman için düzenli bakımı yapılan profesyonel ekipmanlar.', 'gym-equipment.jpg'),
        array('Kafe', 'Sağlıklı lezzetler', 'Antrenman öncesi ve sonrası sağlıklı atıştırmalıklar, kahve ve içeceklerle dolu kafe alanımız.', 'kafe.jpg'),
        array('Dinlenme Alanları', 'Mola ve sosyalleşme', 'Antrenmanlar arasında dinlenmek, arkadaşlarınla sohbet etmek için hazırlanmış rahat oturma alanları.', 'tesis-otopark.jpg'),
        array('Resepsiyon', 'Karşılamadan bilgilendirmeye', 'Deneyimli ekibimiz üyelik, randevu ve tesis kullanımı hakkında sana yardımcı olur.', 'tesis-resepsiyon.jpg'),
        array('Ana Antrenman Salonu', 'Geniş ve aydınlık', 'Doğal ışık alan, geniş ve modern tasarımıyla motive edici ana antrenman salonumuz.', 'weights.jpg'),
    );

    foreach ($items as $i => $item) {
        ef_seed_post('ef_amenity', $item[0], '<p>' . $item[2] . '</p>', array(
            'subtitle' => $item[1],
            'image_alt' => $item[0] . ' — Elite Fitness Club',
        ), $item[3], array(), $i + 1);
    }
    update_option('ef_amenities_seeded', 1);
}

/**
 * Mevcut tesis olanaklarına detaylı bilgi ekler (bir kez).
 */
function ef_enrich_amenities()
{
    if (get_option('ef_amenities_enriched', 0)) {
        return;
    }
    $details = array(
        'Modern Soyunma Odaları' => array('Zemin Kat', '06:00 – 23:00', '120 kişi', array('Kişisel dolaplar', 'Aynalı giyinme alanı', 'Düzenli temizlik ve hijyen', 'Sıcak su ve kurutma')),
        'Duş ve Sauna' => array('Zemin Kat', '06:00 – 23:00', '30 kişi', array('Bireysel duş kabinleri', 'Sauna', 'Sıcak su', 'Havlu ve bakım hizmeti')),
        'Otopark' => array('Tesis Otoparkı', '24 saat', '80 araç', array('Ücretsiz otopark', 'Kamera güvenliği', 'Engelli park alanları', 'Kolay giriş-çıkış')),
        'Fitness Ekipmanları' => array('Zemin Kat', '06:00 – 23:00', '60 kişi', array('Kuvvet makineleri', 'Serbest ağırlıklar', 'Kardiyo cihazları', 'Düzenli bakım')),
        'Kafe' => array('2. Kat', '07:00 – 22:00', '40 kişi', array('Sağlıklı atıştırmalıklar', 'Kahve ve içecekler', 'Oturma alanı', 'Üyelere özel indirim')),
        'Dinlenme Alanları' => array('2. Kat', '06:00 – 23:00', '40 kişi', array('Rahat oturma grupları', 'Sessiz alan', 'Sosyalleşme imkânı', 'Ücretsiz Wi-Fi')),
        'Resepsiyon' => array('Giriş', '06:00 – 23:00', '—', array('Üyelik işlemleri', 'Randevu yönetimi', 'Bilgilendirme', 'Misafir karşılama')),
        'Ana Antrenman Salonu' => array('Zemin Kat', '06:00 – 23:00', '60 kişi', array('Olimpik halter platformu', 'Dambıl seti', 'Ayna duvarı', 'Klima ve havalandırma')),
    );

    foreach (get_posts(array('post_type' => 'ef_amenity', 'posts_per_page' => -1)) as $amenity) {
        if (!isset($details[$amenity->post_title])) {
            continue;
        }
        list($location, $hours, $capacity, $features) = $details[$amenity->post_title];
        update_post_meta($amenity->ID, '_ef_location', $location);
        update_post_meta($amenity->ID, '_ef_hours', $hours);
        update_post_meta($amenity->ID, '_ef_capacity', $capacity);
        update_post_meta($amenity->ID, '_ef_features', ef_json(array_map(function ($text) {
            return array('text' => $text);
        }, $features)));
    }
    update_option('ef_amenities_enriched', 1);
}

/**
 * Eksik sayfaları ve menü öğelerini ekler (mevcut düzenlemeleri ezmez).
 */
function ef_add_missing_pages()
{
    if (get_option('ef_pages_v2', 0)) {
        return;
    }

    $page = get_page_by_path('tesis-olanaklari', OBJECT, 'page');
    if (!$page) {
        $page_id = wp_insert_post(array(
            'post_type'    => 'page',
            'post_title'   => 'Tesis Olanakları',
            'post_name'    => 'tesis-olanaklari',
            'post_status'  => 'publish',
            'post_content' => 'Modern soyunma odaları, duş ve sauna, otopark, fitness ekipmanları, kafe, dinlenme alanları ve resepsiyon ile antrenman deneyimini tamamlayan tesis olanaklarımızı keşfet.',
        ));
    } else {
        $page_id = $page->ID;
    }
    if ($page_id) {
        update_post_meta($page_id, '_wp_page_template', 'page-amenities.php');
    }

    $locations = get_theme_mod('nav_menu_locations', array());
    $menu_id = isset($locations['primary']) ? (int) $locations['primary'] : (int) get_option('ef_primary_menu_id', 0);
    if ($menu_id) {
        $existing = wp_get_nav_menu_items($menu_id);
        $urls = array();
        if (is_array($existing)) {
            foreach ($existing as $item) { $urls[] = rtrim($item->url, '/'); }
        }
        foreach (array('Üyelik İşlemleri' => 'uyelik-islemleri', 'Tesis Olanakları' => 'tesis-olanaklari') as $title => $slug) {
            $target = get_page_by_path($slug, OBJECT, 'page');
            if (!$target) { continue; }
            $url = rtrim(get_permalink($target->ID), '/');
            if (in_array($url, $urls, true)) { continue; }
            wp_update_nav_menu_item($menu_id, 0, array(
                'menu-item-title'  => $title,
                'menu-item-url'    => $url,
                'menu-item-status' => 'publish',
                'menu-item-type'   => 'custom',
            ));
        }
    }

    update_option('ef_pages_v2', 1);
}

/**
 * Örnek içeriği bir kez oluşturur.
 */
function ef_seed_content()
{
    if (get_option('ef_seeded', 0)) {
        return;
    }

    ef_register_seed_images();
    ef_seed_terms();

    ef_seed_trainers();
    ef_seed_packages();
    ef_seed_programs();
    ef_seed_classes();
    ef_seed_facilities();
    ef_seed_testimonials();
    ef_seed_faq();
    ef_seed_membership_plans();

    update_option('ef_seeded', 1);
}

/**
 * İndirilen görselleri WordPress medya kütüphanesine kaydeder.
 */
function ef_register_seed_images()
{
    require_once ABSPATH . 'wp-admin/includes/image.php';

    $manifest_path = dirname(__DIR__, 4) . '/tests/assets-manifest.json';
    $names = file_exists($manifest_path) ? json_decode(file_get_contents($manifest_path), true) : array();
    if (!is_array($names)) {
        $names = array();
    }

    $ids = array();
    foreach ($names as $name) {
        $path = ABSPATH . 'wp-content/uploads/elite-fitness/' . $name;
        if (!file_exists($path)) {
            continue;
        }
        $existing = ef_find_attachment_by_filename($name);
        if ($existing) {
            $ids[$name] = $existing;
            continue;
        }
        $url = content_url('/uploads/elite-fitness/' . $name);
        $attachment_id = wp_insert_attachment(array(
            'guid'           => $url,
            'post_title'     => ucfirst(str_replace(array('-', '.jpg'), array(' ', ''), $name)),
            'post_status'    => 'inherit',
            'post_mime_type' => 'image/jpeg',
        ), $path);
        if (!is_wp_error($attachment_id)) {
            $metadata = wp_generate_attachment_metadata($attachment_id, $path);
            wp_update_attachment_metadata($attachment_id, $metadata);
            $ids[$name] = (int) $attachment_id;
        }
    }
    update_option('ef_image_ids', $ids);
}

/**
 * Dosya adına göre medya kimliği bulur.
 */
function ef_find_attachment_by_filename($filename)
{
    global $wpdb;
    $id = $wpdb->get_var($wpdb->prepare(
        "SELECT ID FROM {$wpdb->posts} WHERE post_type = 'attachment' AND post_status = 'inherit' AND guid LIKE %s LIMIT 1",
        '%/' . $wpdb->esc_like($filename)
    ));
    return $id ? (int) $id : 0;
}

/**
 * Görsel kimliğini döndürür.
 */
function ef_image_id($filename)
{
    $ids = get_option('ef_image_ids', array());
    return isset($ids[$filename]) ? (int) $ids[$filename] : 0;
}

/**
 * Taksonomi terimlerini oluşturur.
 */
function ef_seed_terms()
{
    $terms = array(
        'ef_specialty' => array('Kaslendirme', 'Kilo Verme', 'Fonksiyonel Antrenman', 'Pilates', 'Yoga', 'Kardiyo', 'Rehabilitasyon', 'Yarışma Hazırlığı'),
        'ef_difficulty' => array('Başlangıç', 'Orta', 'İleri'),
        'ef_class_category' => array('HIIT', 'Pilates', 'Yoga', 'Functional Training', 'Spinning', 'Strength Training'),
    );
    foreach ($terms as $taxonomy => $names) {
        foreach ($names as $name) {
            if (!term_exists($name, $taxonomy)) {
                wp_insert_term($name, $taxonomy);
            }
        }
    }
}

/**
 * Ortak içerik ekleme yardımcısı.
 */
function ef_seed_post($post_type, $title, $content, $meta = array(), $image = '', $tax_terms = array(), $order = 0)
{
    $post_id = wp_insert_post(array(
        'post_type'    => $post_type,
        'post_title'   => $title,
        'post_content' => $content,
        'post_status'  => 'publish',
        'menu_order'   => (int) $order,
    ));

    if (is_wp_error($post_id) || !$post_id) {
        return 0;
    }

    foreach ($meta as $key => $value) {
        update_post_meta($post_id, '_ef_' . $key, $value);
    }
    if ($image) {
        $image_id = ef_image_id($image);
        if ($image_id) {
            set_post_thumbnail($post_id, $image_id);
        }
    }
    foreach ($tax_terms as $taxonomy => $terms) {
        wp_set_object_terms($post_id, $terms, $taxonomy);
    }
    return (int) $post_id;
}

/**
 * 6 antrenör profili.
 */
function ef_seed_trainers()
{
    $trainers = array(
        array('Burak Yılmaz', 'Kıdemli Kişisel Antrenör', 'gym-training.jpg', 'antrenor-1.jpg', 12,
            'Spor Bilimleri Fakültesi, Beden Eğitimi ve Spor Öğretmenliği (2012). Sertifikalı kuvvet antrenörü.',
            array(array('name' => 'NSCA-CSCS', 'issuer' => 'NSCA', 'year' => '2018'), array('name' => 'FMS Level 2', 'issuer' => 'Functional Movement Systems', 'year' => '2020')),
            array('Pazartesi' => array('07:00', '21:00'), 'Çarşamba' => array('07:00', '21:00'), 'Cuma' => array('07:00', '20:00'), 'Cumartesi' => array('09:00', '18:00')),
            'Kaslendirme, Fonksiyonel Antrenman, Yarışma Hazırlığı', 'Bireysel Antrenman, Kuvvet Antrenmanı', 1),
        array('Elif Demir', 'Pilates ve Core Uzmanı', 'pilates.jpg', 'antrenor-2.jpg', 9,
            'Hacettepe Üniversitesi Spor Bilimleri mezunu. Polestar Pilates ve yara bandajlama sertifikalı.',
            array(array('name' => 'Polestar Pilates', 'issuer' => 'Polestar Education', 'year' => '2019'), array('name' => 'Pre/Postnatal Fitness', 'issuer' => 'ACE', 'year' => '2021')),
            array('Salı' => array('08:00', '20:00'), 'Perşembe' => array('08:00', '20:00'), 'Cumartesi' => array('09:00', '17:00')),
            'Pilates, Rehabilitasyon, Kilo Verme', 'Bireysel Antrenman, Grup Antrenmanı', 2),
        array('Can Özkan', 'Fonksiyonel Antrenman Uzmanı', 'functional.jpg', 'antrenor-3.jpg', 8,
            'Ege Üniversitesi Spor Bilimleri. Functional Movement Screen ve TRX eğitmen belgelerine sahip.',
            array(array('name' => 'TRX Suspension Training', 'issuer' => 'TRX', 'year' => '2020'), array('name' => 'FMS Level 1', 'issuer' => 'FMS', 'year' => '2021')),
            array('Pazartesi' => array('09:00', '22:00'), 'Salı' => array('09:00', '22:00'), 'Perşembe' => array('09:00', '22:00')),
            'Fonksiyonel Antrenman, Kaslendirme', 'Bireysel Antrenman, Grup Antrenmanı', 3),
        array('Zeynep Arslan', 'Yoga ve Esneklik Eğitmeni', 'yoga.jpg', 'antrenor-4.jpg', 7,
            'RYT 500 yoga eğitmeni; nefes terapisi ve mindfulness alanında eğitim aldı.',
            array(array('name' => 'RYT 500', 'issuer' => 'Yoga Alliance', 'year' => '2019'), array('name' => 'Breathwork Specialist', 'issuer' => 'Oxygen Advantage', 'year' => '2022')),
            array('Pazartesi' => array('07:00', '19:00'), 'Çarşamba' => array('07:00', '19:00'), 'Cuma' => array('07:00', '18:00'), 'Pazar' => array('09:00', '15:00')),
            'Yoga, Rehabilitasyon', 'Grup Antrenmanı, Bireysel Antrenman', 4),
        array('Mert Kaya', 'Kardiyo ve Performans Antrenörü', 'spinning.jpg', 'antrenor-5.jpg', 10,
            'Marmara Üniversitesi Antrenörlük Eğitimi. UTCyi ve VO2 max testleri konusunda uzmanlaşmıştır.',
            array(array('name' => 'Schwinn Cycling', 'issuer' => 'Schwinn', 'year' => '2018'), array('name' => 'Precision Nutrition L1', 'issuer' => 'Precision Nutrition', 'year' => '2020')),
            array('Salı' => array('06:30', '21:00'), 'Çarşamba' => array('06:30', '21:00'), 'Cuma' => array('06:30', '20:00'), 'Cumartesi' => array('08:00', '16:00')),
            'Kardiyo, Kilo Verme, Yarışma Hazırlığı', 'Bireysel Antrenman, Grup Antrenmanı', 5),
        array('Deniz Aksoy', 'Kuvvet ve Kas Gelişimi Uzmanı', 'weights.jpg', 'antrenor-6.jpg', 11,
            'İstanbul Üniversitesi Spor Bilimleri mezunu; powerlifting ve olimpik halter alanlarında aktif eğitmen.',
            array(array('name' => 'IPF Powerlifting Coach', 'issuer' => 'IPF', 'year' => '2017'), array('name' => 'ACE-CPT', 'issuer' => 'ACE', 'year' => '2019')),
            array('Pazartesi' => array('07:00', '22:00'), 'Salı' => array('07:00', '22:00'), 'Perşembe' => array('07:00', '22:00'), 'Cuma' => array('07:00', '19:00')),
            'Kaslendirme, Fonksiyonel Antrenman', 'Bireysel Antrenman', 6),
    );

    foreach ($trainers as $i => $data) {
        list($name, $title, $content_image, $portrait, $years, $education, $certs, $availability, $specialties, $types, $order) = $data;
        $rows = array();
        foreach ($availability as $day => $times) {
            $rows[] = array('day' => $day, 'start' => $times[0], 'end' => $times[1]);
        }
        ef_seed_post('ef_trainer', $name,
            '<p>' . $name . ', Elite Fitness Club’ta ' . $years . ' yıllık deneyimiyle ' . mb_strtolower($title) . ' olarak çalışıyor. Her antrenmanı bilimsel temellere ve kişisel hedeflere göre planlıyor.</p>',
            array(
                'title' => $title,
                'bio' => $name . ', danışanlarının güç, dayanıklılık ve hareket kalitesini birlikte geliştirmeye odaklanır. Programlarını düzenli ölçümler ve geri bildirimlerle günceller; sürdürülebilir sonuçlar hedefler.',
                'experience' => $years,
                'education' => $education,
                'certificates' => ef_json($certs),
                'specialties' => $specialties,
                'training_types' => $types,
                'availability' => ef_json($rows),
                'photo_alt' => $name . ' — ' . $title,
                'featured' => $i < 3 ? '1' : '0',
                'order' => $order,
            ),
            $portrait,
            array('ef_specialty' => array_filter(array_map(function ($s) {
                $term = get_term_by('name', trim($s), 'ef_specialty');
                return $term ? $term->term_id : null;
            }, explode(',', $specialties)))),
            $order
        );
    }
}

/**
 * 6 PT paketi.
 */
function ef_seed_packages()
{
    $packages = array(
        array('Tek Seans', 1500, 1, 60, 'Tek kullanım', array('Isınma ve değerlendirme', 'Kişisel antrenman', 'Antrenman sonrası gerinme'), 'Bireysel Antrenman', 0, 1),
        array('5 Seans Paketi', 6500, 5, 60, '30 gün', array('Kişisel program', 'İlerleme takibi', 'Beslenme önerileri'), 'Bireysel Antrenman', 0, 2),
        array('10 Seans Paketi', 12000, 10, 60, '60 gün', array('Kişisel program', 'Haftalık ilerleme takibi', 'Beslenme planı', 'Ölçüm ve analiz'), 'Bireysel Antrenman', 1, 3),
        array('20 Seans Paketi', 22000, 20, 60, '120 gün', array('Tam kişisel program', 'Haftalık takip', 'Detaylı beslenme planı', 'Aylık ölçüm'), 'Bireysel Antrenman', 0, 4),
        array('Aylık PT Paketi', 18000, 20, 60, '30 gün', array('Sınırsız görüşme', 'Haftada 4-5 seans', 'Antrenman günlüğü', 'Öncelikli randevu'), 'Bireysel Antrenman', 0, 5),
        array('Grup Antrenmanı Paketi', 4500, 12, 45, '30 gün', array('12 grup dersi', 'Tüm ders kategorileri', 'Uzman eğitmen eşliği'), 'Grup Antrenmanı', 0, 6),
    );
    foreach ($packages as $p) {
        list($name, $price, $sessions, $duration, $validity, $services, $suitable, $featured, $order) = $p;
        ef_seed_post('ef_package', $name,
            '<p>' . $name . ' ile hedeflerine düzenli ve güvenli şekilde ilerle. Uzman antrenörün eşliğinde her seans senin ihtiyaçlarına göre uyarlanır.</p>',
            array(
                'price' => $price, 'sessions' => $sessions, 'duration' => $duration,
                'validity' => $validity,
                'services' => ef_json(array_map(function ($s) { return array('text' => $s); }, $services)),
                'suitable' => $suitable, 'featured' => $featured ? '1' : '0', 'order' => $order,
            ), '', array(), $order
        );
    }
}

/**
 * 6 antrenman programı.
 */
function ef_seed_programs()
{
    $programs = array(
        array('Güç ve Kas Gelişimi', 'Kuvvet.jpg', 'İleri', 'Barbell, dambıl, kettlebells', 75, 'Haftada 4 gün', 'Orta ve ileri seviye katılımcılar', 'Burak Yılmaz',
            array('Maksimum kuvveti artırmak', 'Kas kütlesini verimli şekilde geliştirmek', 'Hareket kalitesini güçlendirmek'),
            array('Bileşik hareketlerde kuvvet gelişimi', 'Hipertri antrenman blokları', 'Core stabilite ve yardımcı kas çalışmaları'),
            array(array('day' => 'Pazartesi', 'topic' => 'Göğüs ve triceps — bench press, incline press', 'duration' => 75), array('day' => 'Salı', 'topic' => 'Sırt ve biceps — deadlift, row', 'duration' => 75), array('day' => 'Perşembe', 'topic' => 'Bacak — squat, leg press', 'duration' => 80), array('day' => 'Cuma', 'topic' => 'Omuz ve core — overhead press, plank', 'duration' => 65))),
        array('Kilo Kontrolü ve Yaşam Dönüşümü', 'hiit.jpg', 'Başlangıç', 'Kondisyon bisikleti, dambıl, ip', 60, 'Haftada 3-4 gün', 'Kilo vermek isteyen her seviye', 'Mert Kaya',
            array('Sürdürülebilir yağ kaybı', 'Metabolik hızı artırmak', 'Alışkanlık kazandırmak'),
            array('Kardiyo aralıkları', 'Direnç antrenmanı', 'Beslenme ve yaşam tarzı danışmanlığı'),
            array(array('day' => 'Pazartesi', 'topic' => 'Düşük yoğunluklu kardiyo + direnç', 'duration' => 60), array('day' => 'Çarşamba', 'topic' => 'HIIT aralıkları', 'duration' => 45), array('day' => 'Cuma', 'topic' => 'Tüm vücut direnç antrenmanı', 'duration' => 60))),
        array('Fonksiyonel Hareket', 'functional.jpg', 'Orta', 'TRX, kettlebell, medicine ball', 60, 'Haftada 3 gün', 'Günlük yaşam performansını artırmak isteyenler', 'Can Özkan',
            array('Hareket verimliliğini artırmak', 'Dengeli kas gelişimi', 'Sakatlanma riskini azaltmak'),
            array('Mobilite ve stabilite', 'Çoklu düzlem hareketler', 'Kore ve denge antrenmanları'),
            array(array('day' => 'Salı', 'topic' => 'Mobilite + TRX', 'duration' => 60), array('day' => 'Perşembe', 'topic' => 'Kettlebell devre antrenmanı', 'duration' => 60), array('day' => 'Cumartesi', 'topic' => 'Fonksiyonel dayanıklılık testi', 'duration' => 70))),
        array('Core ve Stabilite', 'pilates.jpg', 'Başlangıç', 'Mat, pilates topu, lastik bant', 50, 'Haftada 3 gün', 'Bel ağrısı olanlar ve core geliştirmek isteyenler', 'Elif Demir',
            array('Derin karın kaslarını güçlendirmek', 'Postürü düzeltmek', 'Bel ve boyun ağrısını azaltmak'),
            array('Nefes ve aktivasyon', 'Pilates mat egzersizleri', 'Denge ve koordinasyon çalışmaları'),
            array(array('day' => 'Pazartesi', 'topic' => 'Nefes + derin core aktivasyonu', 'duration' => 50), array('day' => 'Çarşamba', 'topic' => 'Pilates mat serisi', 'duration' => 50), array('day' => 'Cuma', 'topic' => 'Denge ve stabilite devresi', 'duration' => 50))),
        array('Kardiyo Dayanıklılık', 'spinning.jpg', 'Orta', 'Koşu bandı, spinning bisikleti, rower', 60, 'Haftada 4 gün', 'Koşu ve bisiklet tutkunları', 'Mert Kaya',
            array('VO2 max kapasitesini artırmak', 'Dayanıklılığı geliştirmek', 'Kalp sağlığını desteklemek'),
            array('Tempolu koşu ve aralıklar', 'HRV takibi', 'Toparlanma ve esneklik'),
            array(array('day' => 'Salı', 'topic' => 'Aralıklı koşu', 'duration' => 60), array('day' => 'Çarşamba', 'topic' => 'Spinning dayanıklılık', 'duration' => 45), array('day' => 'Cuma', 'topic' => 'Rower + tempo', 'duration' => 60), array('day' => 'Pazar', 'topic' => 'Uzun düşük tempo', 'duration' => 75))),
        array('Postür ve Rehabilitasyon', 'yoga-2.jpg', 'Başlangıç', 'Mat, foam roller, lastik bant', 45, 'Haftada 2-3 gün', 'Sakatlık sonrası dönüş ve masa başı çalışanlar', 'Zeynep Arslan',
            array('Postürü düzeltmek', 'Esnekliği artırmak', 'Ağrıyı azaltmak ve hareketi geri kazandırmak'),
            array('Yumuşak doku çalışması', 'Yoga ve nefes egzersizleri', 'Bireysel rehabilitasyon protokolü'),
            array(array('day' => 'Pazartesi', 'topic' => 'Foam roller + mobilite', 'duration' => 45), array('day' => 'Perşembe', 'topic' => 'Yoga akışı ve nefes', 'duration' => 50), array('day' => 'Cumartesi', 'topic' => 'Bireysel değerlendirme', 'duration' => 45))),
    );

    foreach ($programs as $i => $program) {
        list($name, $image, $difficulty, $equipment, $duration, $days, $suitable, $trainer_name, $objectives, $content, $schedule) = $program;
        $trainer = get_page_by_title($trainer_name, OBJECT, 'ef_trainer');
        ef_seed_post('ef_program', $name,
            '<p>' . $name . ' programı, uzman eğitmenlerimiz eşliğinde hedeflerine ulaşman için yapılandırılmış bir antrenman yol haritasıdır.</p>',
            array(
                'description' => $name . ' — ' . $days . ', ' . $duration . ' dakika seanslarla sürdürülebilir gelişim.',
                'objectives' => ef_json(array_map(function ($o) { return array('text' => $o); }, $objectives)),
                'content' => ef_json(array_map(function ($c) { return array('text' => $c); }, $content)),
                'difficulty' => $difficulty, 'equipment' => $equipment, 'duration' => $duration,
                'days' => $days, 'weekly_schedule' => ef_json($schedule),
                'suitable' => $suitable, 'trainer_id' => $trainer ? $trainer->ID : 0,
                'image_alt' => $name . ' antrenman programı',
            ),
            $image === 'Kuvvet.jpg' ? 'weights.jpg' : $image,
            array('ef_difficulty' => array($difficulty)),
            $i + 1
        );
    }
}

/**
 * 6 grup dersi.
 */
function ef_seed_classes()
{
    $classes = array(
        array('HIIT', 'pilates.jpg', 'İleri', 45, 16, 'Burak Yılmaz', array(array('day' => 'Pazartesi', 'time' => '19:00'), array('day' => 'Çarşamba', 'time' => '19:00'), array('day' => 'Cuma', 'time' => '18:00')), 'Yüksek yoğunluklu aralıklı antrenmanlarla kalp kapasiteni ve yağ yakımını artırır.'),
        array('Pilates', 'pilates-2.jpg', 'Başlangıç', 50, 12, 'Elif Demir', array(array('day' => 'Salı', 'time' => '10:00'), array('day' => 'Perşembe', 'time' => '18:30'), array('day' => 'Cumartesi', 'time' => '11:00')), 'Kontrollü hareketlerle core gücünü, esnekliğini ve postürünü geliştirir.'),
        array('Yoga', 'yoga.jpg', 'Başlangıç', 60, 18, 'Zeynep Arslan', array(array('day' => 'Pazartesi', 'time' => '08:00'), array('day' => 'Çarşamba', 'time' => '18:00'), array('day' => 'Pazar', 'time' => '10:00')), 'Nefes, denge ve esneklik odaklı sakin bir akışla zihnini ve bedenini toparlar.'),
        array('Functional Training', 'hiit.jpg', 'Orta', 55, 14, 'Can Özkan', array(array('day' => 'Salı', 'time' => '19:30'), array('day' => 'Perşembe', 'time' => '07:30'), array('day' => 'Cumartesi', 'time' => '13:00')), 'Günlük yaşam hareketlerini güçlendiren çoklu düzlem ve denge çalışmaları.'),
        array('Spinning', 'spinning-class.jpg', 'Orta', 45, 20, 'Mert Kaya', array(array('day' => 'Pazartesi', 'time' => '07:00'), array('day' => 'Çarşamba', 'time' => '20:00'), array('day' => 'Cuma', 'time' => '19:00')), 'Ritimli müzik eşliğinde yüksek enerjili bisiklet antrenmanı.'),
        array('Strength Training', 'functional.jpg', 'İleri', 60, 12, 'Deniz Aksoy', array(array('day' => 'Salı', 'time' => '20:00'), array('day' => 'Perşembe', 'time' => '19:00'), array('day' => 'Cumartesi', 'time' => '10:00')), 'Barbell ve dambıl ile kuvvet ve kas gelişimine odaklanan yapılandırılmış seans.'),
    );
    foreach ($classes as $i => $class) {
        list($name, $image, $difficulty, $duration, $capacity, $trainer_name, $schedule, $description) = $class;
        $trainer = get_page_by_title($trainer_name, OBJECT, 'ef_trainer');
        ef_seed_post('ef_class', $name,
            '<p>' . $description . '</p>',
            array(
                'description' => $description, 'difficulty' => $difficulty, 'duration' => $duration,
                'capacity' => $capacity, 'trainer_id' => $trainer ? $trainer->ID : 0,
                'schedule' => ef_json($schedule), 'image_alt' => $name . ' grup antrenmanı',
            ),
            $image,
            array('ef_difficulty' => array($difficulty), 'ef_class_category' => array($name)),
            $i + 1
        );
    }
}

/**
 * 4 salon / tesis.
 */
function ef_seed_facilities()
{
    $facilities = array(
        array('Ana Antrenman Salonu', 'gym-interior.jpg', 'Kadıköy / İstanbul — Zemin Kat', array('Olimpik halter platformu', 'Dambıl seti (2–50 kg)', 'Kuvvet istasyonları', 'Ayna duvarı', 'Klima ve havalandırma'), 60, '06:00 – 23:00', 850, 'Ana Salon', array('gym-interior.jpg', 'weights.jpg', 'gym-equipment.jpg')),
        array('Pilates ve Yoga Stüdyosu', 'pilates.jpg', 'Kadıköy / İstanbul — 1. Kat', array('Pilates reformer', 'Mat ve yardımcı ekipman', 'Yoga blokları', 'Ses sistemi', 'Doğal ışık'), 16, '07:00 – 22:00', 650, 'Pilates Stüdyosu', array('pilates.jpg', 'yoga-2.jpg')),
        array('Kardiyo Alanı', 'gym-equipment.jpg', 'Kadıköy / İstanbul — Zemin Kat', array('Koşu bandı', 'Spinning bisikleti', 'Rower', 'Ekipman bisikleti', 'Kalp hızı takibi'), 30, '06:00 – 23:00', 600, 'Kardiyo Alanı', array('gym-equipment.jpg', 'spinning.jpg')),
        array('Sosyal Tesis ve Dinlenme Alanı', 'tesis-salon.jpg', 'Kadıköy / İstanbul — 2. Kat', array('Soyunma odaları', 'Duş ve sauna', 'Kafe', 'Otopark', 'Resepsiyon'), 80, '06:00 – 23:00', 1200, 'Tesis', array('tesis-salon.jpg', 'tesis-soyunma.jpg', 'tesis-kafe.jpg', 'tesis-resepsiyon.jpg', 'tesis-otopark.jpg')),
    );
    foreach ($facilities as $i => $facility) {
        list($name, $image, $location, $equipment, $capacity, $hours, $price, $type, $gallery) = $facility;
        $gallery_ids = array();
        foreach ($gallery as $file) {
            $id = ef_image_id($file);
            if ($id) { $gallery_ids[] = $id; }
        }
        ef_seed_post('ef_facility', $name,
            '<p>' . $name . ' — ' . $location . '. ' . $capacity . ' kişi kapasiteli, modern ekipmanlarla donatılmış alanımız.</p>',
            array(
                'description' => $name . ', üyelerimize konforlu ve güvenli bir antrenman deneyimi sunar.',
                'location' => $location,
                'equipment' => ef_json(array_map(function ($e) { return array('text' => $e); }, $equipment)),
                'capacity' => $capacity, 'hours' => $hours, 'rental_price' => $price,
                'gallery' => implode(',', $gallery_ids), 'type' => $type,
                'image_alt' => $name,
            ),
            $image, array(), $i + 1
        );
    }
}

/**
 * 8 müşteri yorumu.
 */
function ef_seed_testimonials()
{
    $testimonials = array(
        array('Ayşe K.', 'Üye — Kilo Verme Programı', 5, 'antrenor-4.jpg', 'Elite Fitness Club’ta 8 ayda 18 kilo verdim. Antrenörüm programı her hafta benimle birlikte güncelledi; kendimi hiç yalnız hissetmedim.'),
        array('Mehmet T.', 'Üye — Güç Antrenmanı', 5, 'antrenor-3.jpg', 'Bench press derecem 6 ayda 40 kg arttı. Programın bilimsel yaklaşımı ve tesisin ekipman kalitesi fark yaratıyor.'),
        array('Selin A.', 'Üye — Pilates', 5, 'antrenor-10.jpg', 'Bel ağrım azaldı, duruşum düzeldi. Haftada iki pilates seansı hayatımı değiştirdi.'),
        array('Emre D.', 'Üye — Fonksiyonel Antrenman', 4, 'antrenor-5.jpg', 'Grup antrenmanlarının enerjisi muhteşem. TRX ve kettlebell çalışmaları benim için en verimli seanslar.'),
        array('Gizem S.', 'Üye — Yoga', 5, 'antrenor-11.jpg', 'Sabah yoga sınıfı güne çok iyi başlamamı sağlıyor. Eğitmenimize ve atmosfere bayılıyorum.'),
        array('Onur B.', 'Üye — Aylık PT', 5, 'antrenor-7.jpg', 'Aylık PT paketiyle haftada 4 seans yapıyorum. Ölçüm raporlarını görmek motivasyonumu sürekli yüksek tutuyor.'),
        array('Burcu Y.', 'Üye — Spinning', 4, 'antrenor-8.jpg', 'Müzik, ışık ve eğitmen enerjisi spinningi alışkanlık haline getirdi. Kondisyonum gözle görülür arttı.'),
        array('Kerem L.', 'Üye — Rehabilitasyon', 5, 'antrenor-9.jpg', 'Sakatlık sonrası dönüşümde çok destek oldular. Program bireysel olarak düzenlendi, şimdi tamamen iyiyim.'),
    );
    foreach ($testimonials as $i => $t) {
        ef_seed_post('ef_testimonial', $t[0], '<p>' . $t[4] . '</p>',
            array('role' => $t[1], 'rating' => $t[2], 'photo_alt' => $t[0] . ' — üye yorumu'),
            $t[3], array(), $i + 1
        );
    }
}

/**
 * 8 SSS.
 */
function ef_seed_faq()
{
    $faqs = array(
        array('Randevumu nasıl oluşturabilirim?', 'Online Randevu sayfasından antrenman türünü, eğitmenini, paketini ve uygun tarih-saatini seçerek randevunu oluşturabilirsin. Talebin yönetici onayına düştüğünde sana e-posta ile bilgi verilir.'),
        array('Aynı saate ikinci bir randevu alabilir miyim?', 'Hayır. Aynı eğitmen için aynı tarih ve saat aralığında yalnızca bir randevu oluşturulabilir. Bekleyen ve onaylanmış randevular yer tutar; reddedilenler yer bırakır.'),
        array('İlk seansta ne yapılır?', 'İlk seansta sağlık geçmişin, hedeflerin ve mevcut fitness seviyen değerlendirilir. Ölçümler alınır ve sana özel antrenman planının ilk adımları belirlenir.'),
        array('Paketlerimi istediğim zaman kullanabilir miyim?', 'Paketler belirtilen geçerlilik süresi içinde kullanılabilir. Randevuları takvimdeki müsait saatlere göre planlayabilirsin.'),
        array('Grup dersine kayıt olmak için üye olmam gerekiyor mu?', 'Grup derslerine katılmak için üyelik gerekmez. Ders detay sayfasından kayıt oluşturabilir, yerini onaylatabilirsin.'),
        array('Salon kiralamak için hangi bilgiler gerekiyor?', 'Salon kiralama formunda ad soyad, iletişim bilgileri, tesis, tarih, başlangıç-bitiş saati ve katılımcı sayısı gerekir. Talebin onaylandığında bilgilendirilirsin.'),
        array('Üyelik başvurum ne zaman aktif olur?', 'Üyelik başvuruları yönetici tarafından incelenir. Onaylanana kadar üyeliğin “başvuru aldı” durumundadır; onay sonrası e-posta ile bilgilendirilirsin.'),
        array('İptal ve erteleme politikası nasıl?', 'Randevunu seanstan en az 2 saat önce iptal edebilir veya erteleyebilirsin. Aynı gün iptallerinde eğitmen uygunluğu çerçevesinde yeniden planlama yapılır.'),
    );
    foreach ($faqs as $i => $faq) {
        ef_seed_post('ef_faq', $faq[0], '<p>' . $faq[1] . '</p>',
            array('category' => 'Genel'), '', array(), $i + 1
        );
    }
}

/**
 * 4 üyelik planı.
 */
function ef_seed_membership_plans()
{
    $plans = array(
        array('Aylık Üyelik', 1990, '1 ay', array('Tüm salon alanları', 'Hafta içi 06:00–23:00', '2 grup dersi', 'Soyunma ve duş'), 0, 1),
        array('3 Aylık Üyelik', 5290, '3 ay', array('Tüm salon alanları', 'Haftada 4 grup dersi', 'Ücretsiz ölçüm', 'Misafir geçişi'), 0, 2),
        array('6 Aylık Üyelik', 9490, '6 ay', array('Tüm salon alanları', 'Sınırsız grup dersi', 'Aylık ölçüm raporu', 'Kafe indirimi', 'Öncelikli randevu'), 1, 3),
        array('Yıllık Üyelik', 16990, '12 ay', array('Tüm salon alanları', 'Sınırsız grup dersi', '2 kişisel antrenman seansı', 'Sauna ve kafe', 'Dondurma hakkı'), 0, 4),
    );
    foreach ($plans as $plan) {
        list($name, $price, $duration, $benefits, $featured, $order) = $plan;
        ef_seed_post('ef_membership_plan', $name,
            '<p>' . $name . ' avantajlarını keşfet ve başvurunu oluştur. Başvurun yönetici onayına alınır.</p>',
            array(
                'price' => $price, 'duration' => $duration,
                'benefits' => ef_json(array_map(function ($b) { return array('text' => $b); }, $benefits)),
                'featured' => $featured ? '1' : '0', 'order' => $order,
            ), '', array(), $order
        );
    }
}
