<?php
/**
 * WordPress smoke test harness.
 * Usage: php tests/smoke.php [task_number ...]   (no args = all tasks)
 */
require dirname(__DIR__) . '/wp-load.php';

if (!class_exists('WP_Customize_Manager')) {
    require_once ABSPATH . 'wp-includes/class-wp-customize-manager.php';
}

$selected = array_slice($argv, 1);
if (empty($selected)) {
    $selected = range(1, 14);
}
$selected = array_map('intval', $selected);

$pass = 0;
$fail = 0;

function t($task, $name, $condition)
{
    global $selected, $pass, $fail;
    if (!in_array($task, $selected, true)) {
        return;
    }
    if ($condition) {
        $pass++;
        echo "PASS [$task] $name\n";
    } else {
        $fail++;
        echo "FAIL [$task] $name\n";
    }
}

// ---------- Task 1: CPT, taxonomy, pages, menus ----------
$expected_cpts = array(
    'ef_trainer', 'ef_package', 'ef_program', 'ef_class', 'ef_facility',
    'ef_testimonial', 'ef_faq', 'ef_membership_plan', 'ef_amenity',
    'ef_booking', 'ef_rental', 'ef_membership', 'ef_message',
);
foreach ($expected_cpts as $slug) {
    t(1, "CPT kayitli: $slug", post_type_exists($slug));
}

t(1, 'CPT revizyon destekli', post_type_supports('ef_trainer', 'revisions'));
$expected_tax = array('ef_specialty', 'ef_difficulty', 'ef_class_category');
foreach ($expected_tax as $slug) {
    t(1, "Taksonomi kayitli: $slug", taxonomy_exists($slug));
}

$expected_pages = array(
    'ana-sayfa' => 'front-page.php',
    'hakkimizda' => 'page-about.php',
    'pt-antrenorlerimiz' => 'archive-ef_trainer.php',
    'bireysel-antrenman' => 'page-individual.php',
    'grup-antrenmanlari' => 'archive-ef_class.php',
    'pt-paketleri-ve-fiyatlar' => 'archive-ef_package.php',
    'antrenman-programlari' => 'archive-ef_program.php',
    'antrenor-detaylari' => 'page-trainer-detail.php',
    'online-randevu' => 'page-booking.php',
    'salonlarimiz' => 'archive-ef_facility.php',
    'salon-kiralama' => 'page-rental.php',
    'uyelik-islemleri' => 'page-membership.php',
    'iletisim' => 'page-contact.php',
    'sss' => 'archive-ef_faq.php',
    'gizlilik-politikasi' => 'page.php',
    'tesis-olanaklari' => 'page-amenities.php',
);
foreach ($expected_pages as $slug => $template) {
    $page = get_page_by_path($slug, OBJECT, 'page');
    t(1, "Sayfa var: $slug", $page && $page->post_status === 'publish');
    if ($page) {
        t(1, "Sayfa sablonu: $slug", get_post_meta($page->ID, '_wp_page_template', true) === $template);
    }
}
t(1, 'Ana sayfa ayari front page', get_option('show_on_front') === 'page' && (int) get_option('page_on_front') === (int) (get_page_by_path('ana-sayfa', OBJECT, 'page') ? get_page_by_path('ana-sayfa', OBJECT, 'page')->ID : -1));

$primary_menu = wp_get_nav_menu_object('Elite Ana Menü');
$footer_menu = wp_get_nav_menu_object('Elite Alt Menü');
t(1, 'Ana menu olusturuldu', (bool) $primary_menu);
t(1, 'Alt menu olusturuldu', (bool) $footer_menu);
if ($primary_menu) {
    $primary_items = wp_get_nav_menu_items($primary_menu->term_id);
    t(1, 'Ana menu 7+ öğe', count($primary_items) >= 7);
    $primary_titles = wp_list_pluck($primary_items, 'title');
    t(1, 'Ana menüde Tesis Olanakları', in_array('Tesis Olanakları', $primary_titles, true));
    t(1, 'Ana menüde Üyelik İşlemleri', in_array('Üyelik İşlemleri', $primary_titles, true));
}

// ---------- Task 2: tema, tasarım sistemi, Customizer ----------
t(2, 'Tema aktif: elite-fitness', get_option('stylesheet') === 'elite-fitness');
t(2, 'Tema yardimcisi ef_theme_option', function_exists('ef_theme_option'));
$locations = get_theme_mod('nav_menu_locations', array());
t(2, 'Birincil menü konumu atandi', !empty($locations['primary']));
t(2, 'Alt menü konumu atandi', !empty($locations['footer']));
t(2, 'Mobil menü konumu kayitli', function_exists('ef_register_nav_menus'));

if (function_exists('ef_customize_register')) {
    $manager = new WP_Customize_Manager();
    ef_customize_register($manager);
    t(2, 'Customizer paneli ef_settings', $manager->get_panel('ef_settings') !== null);
    foreach (array('ef_hero', 'ef_stats', 'ef_cta', 'ef_contact', 'ef_social', 'ef_footer', 'ef_colors', 'ef_home_layout') as $section) {
        t(2, "Customizer bölümü: $section", $manager->get_section($section) !== null);
    }
    foreach (array('ef_hero_title', 'ef_hero_button_1', 'contact_phone', 'ef_accent_color', 'ef_home_sections', 'market_payment_url', 'ef_individual_image', 'ef_individual_objectives', 'ef_individual_plan_steps') as $control) {
        t(2, "Customizer kontrolü: $control", $manager->get_control($control) !== null);
    }
    t(2, 'Sürüklenebilir bölüm kontrolü', class_exists('EF_Customize_Sortable_Control'));
    $sortable = $manager->get_control('ef_home_sections');
    t(2, 'Bölüm kontrolü sortable tipi', $sortable && 'ef_sortable' === $sortable->type);
    if ($sortable) {
        ob_start();
        $sortable->render_content();
        $sortable_html = ob_get_clean();
        t(2, 'Sortable kontrol HTML üretti', strpos($sortable_html, 'ef-sortable-list') !== false);
    foreach (array('ef_about_image', 'ef_about_story', 'ef_about_mission', 'ef_about_vision', 'ef_about_values', 'ef_about_process') as $control) {
        t(2, "Hakkımızda kontrolü: $control", $manager->get_control($control) !== null);
    }
    foreach (array('github_url', 'envato_url') as $control) {
        t(2, "Proje bağlantı kontrolü kaldırıldı: $control", $manager->get_control($control) === null);
    }
    t(2, 'SEO meta açıklama kontrolü', $manager->get_control('ef_meta_description') !== null);
    foreach (array('ef_individual_what', 'ef_individual_who', 'ef_individual_first', 'ef_individual_flow',
        'ef_group_what', 'ef_group_levels', 'ef_group_prepare', 'ef_group_flow', 'ef_group_benefits') as $control) {
        t(2, "Eğitim bilgi kontrolü: $control", $manager->get_control($control) !== null);
    }
    }
}

// ---------- Task 14: güvenlik ----------
if (function_exists('ef_render_records_page')) {
    wp_set_current_user(1);
    $xss_id = wp_insert_post(array('post_type' => 'ef_booking', 'post_title' => 'XSS testi', 'post_status' => 'publish'));
    update_post_meta($xss_id, '_ef_name', '<script>alert(1)</script>');
    update_post_meta($xss_id, '_ef_status', 'pending');
    update_post_meta($xss_id, '_ef_reference', 'EF-XSS-TEST');
    ob_start();
    ef_render_records_page('ef_booking');
    $xss_html = ob_get_clean();
    t(14, 'XSS çıktıda kaçışlı', strpos($xss_html, '<script>alert(1)</script>') === false);
    t(14, 'XSS metin olarak görünüyor', strpos($xss_html, '&lt;script&gt;') !== false);
    wp_delete_post($xss_id, true);
    wp_set_current_user(0);
}

// ---------- Task 13: export dosyaları ----------
$sql_file = dirname(__DIR__) . '/database/proje-elite-fitness.sql';
t(13, 'SQL dump var', file_exists($sql_file) && filesize($sql_file) > 1000);
if (file_exists($sql_file)) {
    $sql_text = file_get_contents($sql_file);
    t(13, 'SQL wp_posts tablosu', strpos($sql_text, 'CREATE TABLE `wp_posts`') !== false);
    t(13, 'SQL randevu görünümü', strpos($sql_text, 'ef_randevular') !== false);
}
$backups = glob(dirname(__DIR__) . '/database/backups/ef-*.sql');
t(13, 'Yedek dosyası mevcut', is_array($backups) && count($backups) >= 1);
$xml_file = dirname(__DIR__) . '/exports/elite-fitness-wordpress.xml';
t(13, 'WXR export var', file_exists($xml_file) && filesize($xml_file) > 1000);
if (file_exists($xml_file)) {
    $xml = @simplexml_load_file($xml_file);
    t(13, 'WXR geçerli XML', $xml !== false);
    if ($xml !== false) {
        t(13, 'WXR 50+ içerik', isset($xml->channel->item) && count($xml->channel->item) >= 50);
        t(13, 'WXR CPT tipleri', strpos(file_get_contents($xml_file), '<wp:post_type>ef_trainer</wp:post_type>') !== false);
    }
}

// ---------- Task 11: kiralama ve üyelik ----------
foreach (array('ef_handle_rental', 'ef_handle_membership', 'ef_has_rental_conflict') as $fn) {
    t(11, "Fonksiyon var: $fn", function_exists($fn));
}

if (function_exists('ef_has_rental_conflict')) {
    $facilities = ef_get_facilities(array('posts_per_page' => 1));
    if ($facilities) {
        $facility_id = $facilities[0]->ID;
        $date = gmdate('Y-m-d', strtotime('+10 days'));
        $t1 = wp_insert_post(array('post_type' => 'ef_rental', 'post_title' => 'Test kiralama', 'post_status' => 'publish'));
        foreach (array('facility_id' => $facility_id, 'date' => $date, 'start_time' => '10:00', 'end_time' => '12:00', 'status' => 'pending') as $k => $v) {
            update_post_meta($t1, '_ef_' . $k, $v);
        }
        t(11, 'Çakışan aralık reddedildi', ef_has_rental_conflict($facility_id, $date, '11:00', '13:00'));
        t(11, 'Çakışmayan aralık serbest', !ef_has_rental_conflict($facility_id, $date, '13:00', '14:00'));
        update_post_meta($t1, '_ef_status', 'rejected');
        t(11, 'Reddedilen kiralama yer bıraktı', !ef_has_rental_conflict($facility_id, $date, '11:00', '13:00'));
        wp_delete_post($t1, true);
    }
}

// ---------- Task 10: yönetim paneli ----------
foreach (array('ef_admin_menu', 'ef_update_record_status', 'ef_render_records_page', 'ef_add_admin_columns', 'ef_render_dashboard_widget', 'ef_render_backup_page', 'ef_backup_database', 'ef_render_preview_meta_box', 'ef_handle_bulk_status', 'ef_send_status_notification') as $fn) {
    t(10, "Fonksiyon var: $fn", function_exists($fn));
}
if (function_exists('ef_update_record_status')) {
    $test_id = wp_insert_post(array('post_type' => 'ef_booking', 'post_title' => 'Test durum', 'post_status' => 'publish'));
    update_post_meta($test_id, '_ef_status', 'pending');
    ef_update_record_status($test_id, 'confirmed');
    t(10, 'Durum onaylandı olarak güncellendi', ef_get_meta('status', $test_id) === 'confirmed');
    ef_update_record_status($test_id, 'rejected');
    t(10, 'Durum reddedildi olarak güncellendi', ef_get_meta('status', $test_id) === 'rejected');
    ef_update_record_status($test_id, 'replied');
    t(10, 'Mesaj yanıtlandı durumu', ef_get_meta('status', $test_id) === 'replied');
    $sent = array();
    $capture = function ($pre, $args) use (&$sent) {
        $sent[] = $args['subject'];
        return true;
    };
    add_filter('pre_wp_mail', $capture, 10, 2);
    update_post_meta($test_id, '_ef_email', 'test@example.com');
    ef_update_record_status($test_id, 'confirmed');
    remove_filter('pre_wp_mail', $capture, 10);
    t(10, 'Durum değişince e-posta bildirimi', count($sent) >= 1 && strpos(implode(' ', $sent), 'Onaylandı') !== false);
    wp_delete_post($test_id, true);
}

if (function_exists('ef_render_records_page')) {
    wp_set_current_user(1);
    $tmp = wp_insert_post(array('post_type' => 'ef_booking', 'post_title' => 'Test admin listesi', 'post_status' => 'publish'));
    update_post_meta($tmp, '_ef_status', 'pending');
    update_post_meta($tmp, '_ef_reference', 'EF-TEST-ADMIN');
    ob_start();
    ef_render_records_page('ef_booking');
    $admin_html = ob_get_clean();
    t(10, 'Admin listesi tablo üretti', strpos($admin_html, 'widefat') !== false);
    t(10, 'Admin onay/red bağlantıları', strpos($admin_html, 'Onayla') !== false && strpos($admin_html, 'Reddet') !== false);
    t(10, 'Admin referans görünüyor', strpos($admin_html, 'EF-TEST-ADMIN') !== false);
    t(10, 'Toplu işlem alanı', strpos($admin_html, 'ef_bulk_action') !== false && strpos($admin_html, 'ef_record_ids') !== false);
    t(10, 'Durum rozetleri', strpos($admin_html, 'ef-status-badge') !== false);
    ob_start();
    ef_render_dashboard_widget();
    $widget_html = ob_get_clean();
    t(10, 'Dashboard widget randevu gösteriyor', strpos($widget_html, 'ef-dashboard-list') !== false || strpos($widget_html, 'Randevular sayfasını aç') !== false);
    ob_start();
    ef_render_backup_page();
    $backup_html = ob_get_clean();
    t(10, 'Yedekleme sayfası butonu', strpos($backup_html, 'Şimdi Yedek Al') !== false);
    wp_delete_post($tmp, true);
    wp_set_current_user(0);
}

// ---------- Task 9: randevu sistemi ----------
foreach (array('ef_get_booking_slots', 'ef_is_slot_available', 'ef_handle_booking', 'ef_ajax_get_slots') as $fn) {
    t(9, "Fonksiyon var: $fn", function_exists($fn));
}

if (function_exists('ef_get_booking_slots')) {
    $trainers = ef_get_trainers(array('posts_per_page' => 1));
    if ($trainers) {
        $trainer_id = $trainers[0]->ID;
        $availability = ef_get_repeater('availability', $trainer_id);
        $first_day = isset($availability[0]['day']) ? $availability[0]['day'] : 'Pazartesi';
        $target = new DateTime('+3 days', wp_timezone());
        $wanted = function_exists('ef_day_number') ? ef_day_number($first_day) : 1;
        $target->modify('+' . (($wanted - (int) $target->format('N') + 7) % 7) . ' days');
        $date = $target->format('Y-m-d');
        $slots = ef_get_booking_slots($trainer_id, $date, 30);
        t(9, 'Müsait slotlar üretildi', count($slots) > 4);
        t(9, 'Slotlar 30 dk aralıklı', count($slots) > 1 && (int) substr($slots[1], 3, 2) - (int) substr($slots[0], 3, 2) === 30);
        t(9, 'Çalışma saati dışı slot yok', !in_array('23:30', $slots, true));

        $booking_id = wp_insert_post(array('post_type' => 'ef_booking', 'post_title' => 'Test çakışma', 'post_status' => 'publish'));
        update_post_meta($booking_id, '_ef_trainer_id', $trainer_id);
        update_post_meta($booking_id, '_ef_date', $date);
        update_post_meta($booking_id, '_ef_time', $slots[0]);
        update_post_meta($booking_id, '_ef_duration', 60);
        update_post_meta($booking_id, '_ef_status', 'pending');
        $later = gmdate('H:i', strtotime($slots[0]) + 1800);
        t(9, 'Aynı eğitmen/saat reddedildi', !ef_is_slot_available($trainer_id, $date, $slots[0], 30));
        t(9, 'Ardışık slot çakışması engellendi', !ef_is_slot_available($trainer_id, $date, $later, 30));
        $after = ef_get_booking_slots($trainer_id, $date, 30);
        t(9, 'Dolu slot takvimden çıkarıldı', !in_array($slots[0], $after, true));
        wp_delete_post($booking_id, true);
        t(9, 'Silinen rezervasyon slotu geri açtı', ef_is_slot_available($trainer_id, $date, $slots[0], 30));
    }
}

// ---------- Task 8: grup dersi kaydı ----------
foreach (array('ef_set_flash', 'ef_get_flash', 'ef_handle_class_registration', 'ef_count_class_registrations', 'ef_is_class_slot_available', 'ef_handle_contact') as $fn) {
    t(8, "Fonksiyon var: $fn", function_exists($fn));
}

if (function_exists('ef_is_class_slot_available')) {
    $class = ef_get_classes(array('posts_per_page' => 1));
    if ($class) {
        $schedule = ef_get_repeater('schedule', $class[0]->ID);
        $slot = isset($schedule[0]) ? $schedule[0] : array('day' => 'Pazartesi', 'time' => '10:00');
        $day_map = array('Pazar' => 0, 'Pazartesi' => 1, 'Salı' => 2, 'Çarşamba' => 3, 'Perşembe' => 4, 'Cuma' => 5, 'Cumartesi' => 6);
        $target = new DateTime('+7 days', wp_timezone());
        $target->modify('+' . ((isset($day_map[$slot['day']]) ? $day_map[$slot['day']] : 1) - (int) $target->format('N') + 7) % 7 . ' days');
        $date = $target->format('Y-m-d');
        $time = isset($slot['time']) ? $slot['time'] : '10:00';
        $before = ef_is_class_slot_available($class[0]->ID, $date, $time);
        $capacity = (int) ef_get_meta('capacity', $class[0]->ID);
        $created = array();
        for ($i = 0; $i < $capacity; $i++) {
            $id = wp_insert_post(array('post_type' => 'ef_booking', 'post_title' => 'Test kapasite ' . $i, 'post_status' => 'publish'));
            update_post_meta($id, '_ef_class_id', $class[0]->ID);
            update_post_meta($id, '_ef_date', $date);
            update_post_meta($id, '_ef_time', $time);
            update_post_meta($id, '_ef_status', 'pending');
            $created[] = $id;
        }
        $full = ef_is_class_slot_available($class[0]->ID, $date, $time);
        t(8, 'Kapasite dolmadan yer var', $before);
        t(8, 'Kapasite dolunca yer yok', !$full);
        t(8, 'Kayıt sayısı kapasiteye eşit', ef_count_class_registrations($class[0]->ID, $date, $time) === $capacity);
        foreach ($created as $id) { wp_delete_post($id, true); }
        t(8, 'Test kayıtları temizlendi', ef_count_class_registrations($class[0]->ID, $date, $time) === 0);
    }
}

// ---------- Task 6: antrenörler ve paketler ----------
t(6, 'AJAX trainer filtresi var', function_exists('ef_ajax_filter_trainers'));
if (function_exists('ef_card_image')) {
    $sample_trainer = ef_get_trainers(array('posts_per_page' => 1));
    if ($sample_trainer) {
        ob_start();
        ef_card_image($sample_trainer[0], 'ef-portrait');
        $card_image_html = ob_get_clean();
        t(6, 'ef_card_image görsel üretiyor', strpos($card_image_html, '<img') !== false);
    }
}
t(6, 'İstatistik varsayılanları ef_ anahtarlı', (string) ef_get_option('ef_stat_1_number', '') !== '');

// ---------- Task 3: meta alanları, görseller, örnek içerik ----------
foreach (array('ef_get_meta', 'ef_get_repeater', 'ef_save_post_meta', 'ef_get_trainers', 'ef_get_packages', 'ef_get_classes', 'ef_get_facilities', 'ef_format_price', 'ef_seed_content') as $fn) {
    t(3, "Fonksiyon var: $fn", function_exists($fn));
}
if (function_exists('ef_format_price')) {
    t(3, 'Fiyat formati 1250 TL', ef_format_price(1250) === '1.250 ₺');
}
$expected_counts = array(
    'ef_trainer' => 6, 'ef_package' => 6, 'ef_program' => 6, 'ef_class' => 6,
    'ef_facility' => 4, 'ef_testimonial' => 8, 'ef_faq' => 16, 'ef_membership_plan' => 4,
    'ef_amenity' => 8,
);
foreach ($expected_counts as $type => $count) {
    $published = wp_count_posts($type);
    t(3, "Örnek içerik: $type ($count)", isset($published->publish) && (int) $published->publish === $count);
}
$manifest_path = dirname(__DIR__) . '/tests/assets-manifest.json';
t(3, 'Görsel manifesti var', file_exists($manifest_path));
if (file_exists($manifest_path)) {
    $manifest = json_decode(file_get_contents($manifest_path), true);
    $available = glob(dirname(__DIR__) . '/wp-content/uploads/elite-fitness/*.{jpg,jpeg,png,webp}', GLOB_BRACE);
    t(3, '25+ görsel diskte mevcut', is_array($available) && count($available) >= 25);
}
if (function_exists('ef_get_trainers')) {
    $trainers = ef_get_trainers(array('posts_per_page' => 20));
    $with_meta = 0;
    foreach ($trainers as $tr) {
        if (ef_get_meta('title', $tr->ID) && ef_get_meta('experience', $tr->ID)) {
            $with_meta++;
        }
    }
    t(3, 'Antrenör meta alanlari dolu (6)', $with_meta === 6);
}
foreach (array('ef_trainer' => 6, 'ef_class' => 6, 'ef_amenity' => 8, 'ef_package' => 6) as $type => $count) {
    $items = get_posts(array('post_type' => $type, 'posts_per_page' => -1));
    $with_thumb = 0;
    foreach ($items as $item) {
        if (get_post_thumbnail_id($item->ID)) {
            $with_thumb++;
        }
    }
    t(3, "Gorseller CPT'lere bagli: $type", $with_thumb === $count);
}
global $wpdb;
$corrupted = (int) $wpdb->get_var(
    "SELECT COUNT(*) FROM {$wpdb->postmeta} WHERE meta_key LIKE '\\_ef\\_%' AND (meta_value LIKE '%u0131%' OR meta_value LIKE '%u015f%' OR meta_value LIKE '%u00c7%')"
);
t(3, 'Meta verilerde bozuk Unicode yok', $corrupted === 0);
$class_images = array(
    'HIIT' => 'pilates.jpg', 'Pilates' => 'pilates-2.jpg', 'Yoga' => 'yoga.jpg',
    'Functional Training' => 'hiit.jpg', 'Spinning' => 'spinning-class.jpg', 'Strength Training' => 'functional.jpg',
);
$image_ok = 0;
foreach (get_posts(array('post_type' => 'ef_class', 'posts_per_page' => -1)) as $class) {
    $file = isset($class_images[$class->post_title]) ? $class_images[$class->post_title] : '';
    $thumb = get_post_thumbnail_id($class->ID);
    if ($thumb && $file && basename(get_attached_file($thumb)) === $file) { $image_ok++; }
}
t(3, 'Ders görselleri içerikle eşleşiyor (6)', $image_ok === 6);

$amenities = get_posts(array('post_type' => 'ef_amenity', 'posts_per_page' => -1));
$with_features = 0;
foreach ($amenities as $amenity) {
    if (count(ef_get_repeater('features', $amenity->ID)) >= 3) { $with_features++; }
}
$facility_sample = ef_get_facilities(array('posts_per_page' => 1));
if ($facility_sample) {
    ob_start();
    ef_card_image($facility_sample[0]);
    $facility_img = ob_get_clean();
    t(3, 'Salon kartı görsel üretiyor (yedek dahil)', strpos($facility_img, '<img') !== false);
}
t(3, 'Olanak detay özellikleri dolu (8)', $with_features === 8);
$faq_counts = array();
foreach (get_posts(array('post_type' => 'ef_faq', 'posts_per_page' => -1)) as $faq) {
    $cat = ef_get_meta('category', $faq->ID);
    $faq_counts[$cat] = isset($faq_counts[$cat]) ? $faq_counts[$cat] + 1 : 1;
}
t(3, 'Bireysel antrenman SSS (4)', isset($faq_counts['Bireysel Antrenman']) && $faq_counts['Bireysel Antrenman'] === 4);
t(3, 'Grup antrenmanı SSS (4)', isset($faq_counts['Grup Antrenmanı']) && $faq_counts['Grup Antrenmanı'] === 4);

$classes_full = 0;
foreach (get_posts(array('post_type' => 'ef_class', 'posts_per_page' => -1)) as $class) {
    $ok = ef_get_meta('expect', $class->ID) !== ''
        && ef_get_meta('suitable', $class->ID) !== ''
        && ef_get_meta('equipment', $class->ID) !== ''
        && count(ef_get_repeater('objectives', $class->ID)) >= 3
        && count(ef_get_repeater('benefits', $class->ID)) >= 3
        && count(ef_get_repeater('session_parts', $class->ID)) >= 3;
    if ($ok) { $classes_full++; }
}
t(3, 'Ders detay alanları dolu (6)', $classes_full === 6);

$amenities_full = 0;
foreach (get_posts(array('post_type' => 'ef_amenity', 'posts_per_page' => -1)) as $amenity) {
    $ok = ef_get_meta('gallery', $amenity->ID) !== ''
        && ef_get_meta('accessibility', $amenity->ID) !== ''
        && ef_get_meta('reservation', $amenity->ID) !== ''
        && count(ef_get_repeater('rules', $amenity->ID)) >= 3;
    if ($ok) { $amenities_full++; }
}
t(3, 'Olanak detay alanları dolu (8)', $amenities_full === 8);
// Kullanıcı galerileri admin'den özgürce düzenleyebildiği için sabit dosya adı yerine
// geçerli görsel sayısı doğrulanır.
$gallery_ok = 0;
foreach (get_posts(array('post_type' => 'ef_amenity', 'posts_per_page' => -1)) as $amenity) {
    $ids = array_filter(array_map('absint', explode(',', (string) ef_get_meta('gallery', $amenity->ID))));
    if (count($ids) < 2) { continue; }
    $valid = array_filter($ids, function ($id) { return wp_attachment_is_image($id); });
    if (count($valid) >= 2) { $gallery_ok++; }
}
t(3, 'Olanak galerilerinde en az 2 geçerli görsel (8)', $gallery_ok === 8);
$definitions = ef_get_meta_definitions();
foreach (array('ef_trainer', 'ef_package', 'ef_program', 'ef_class', 'ef_facility', 'ef_amenity', 'ef_testimonial', 'ef_membership_plan') as $type) {
    t(3, "$type galeri alanı görsel seçici", isset($definitions[$type]['gallery']) && 'gallery' === $definitions[$type]['gallery']['type']);
}
t(3, 'Galerik yükleme endpointi', function_exists('ef_ajax_upload_gallery'));
t(3, 'Ön yüz galeri yardımcısı', function_exists('ef_render_post_gallery'));
if (function_exists('ef_sanitize_gallery_ids')) {
    $image_posts = get_posts(array('post_type' => 'attachment', 'post_mime_type' => 'image', 'posts_per_page' => 2, 'fields' => 'ids'));
    $keep = implode(',', $image_posts);
    t(3, 'Galeri kimlikleri temizleniyor', $keep !== '' && ef_sanitize_gallery_ids($keep . ',abc,999999') === $keep);
}
if (function_exists('ef_render_meta_box')) {
    wp_set_current_user(1);
    $sample_facility = ef_get_facilities(array('posts_per_page' => 1));
    if ($sample_facility) {
        ob_start();
        ef_render_meta_box($sample_facility[0]);
        $facility_meta_html = ob_get_clean();
        t(3, 'Galeri seçici UI mevcut', strpos($facility_meta_html, 'ef-gallery-picker') !== false && strpos($facility_meta_html, 'ef-gallery-previews') !== false);
        t(3, 'Meta alan wrapper div (blok eleman hatası yok)', strpos($facility_meta_html, '<p class="ef-meta-field">') === false);
    }
    wp_set_current_user(0);
}
if (function_exists('ef_render_meta_box')) {
    wp_set_current_user(1);
    $sample = ef_get_trainers(array('posts_per_page' => 1));
    if ($sample) {
        ob_start();
        ef_render_meta_box($sample[0]);
        $meta_html = ob_get_clean();
        t(3, 'Tekrarlayan satır taşıma kontrolleri', strpos($meta_html, 'ef-repeater-up') !== false && strpos($meta_html, 'ef-repeater-down') !== false);
    }
    wp_set_current_user(0);
}
$specialties = get_terms(array('taxonomy' => 'ef_specialty', 'hide_empty' => false));
t(3, 'Uzmanlik terimleri var', !is_wp_error($specialties) && count($specialties) >= 6);

echo "\n=== Task filter: " . implode(',', $selected) . " | PASS: $pass | FAIL: $fail ===\n";
exit($fail > 0 ? 1 : 0);
