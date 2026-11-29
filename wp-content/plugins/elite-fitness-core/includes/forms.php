<?php
/**
 * Ön yüz formları, doğrulama ve flash mesajlar.
 */

if (!defined('ABSPATH')) {
    exit;
}

add_action('admin_post_ef_contact', 'ef_handle_contact');
add_action('admin_post_nopriv_ef_contact', 'ef_handle_contact');
add_action('admin_post_ef_class_registration', 'ef_handle_class_registration');
add_action('admin_post_nopriv_ef_class_registration', 'ef_handle_class_registration');
add_action('admin_post_ef_rental', 'ef_handle_rental');
add_action('admin_post_nopriv_ef_rental', 'ef_handle_rental');
add_action('admin_post_ef_membership', 'ef_handle_membership');
add_action('admin_post_nopriv_ef_membership', 'ef_handle_membership');

/**
 * Flash mesajlar için token döndürür (WP oturumu yerine cookie + transient).
 */
function ef_flash_token()
{
    if (!empty($_COOKIE['ef_flash_token']) && preg_match('/^[a-f0-9]{32}$/', $_COOKIE['ef_flash_token'])) {
        return sanitize_text_field(wp_unslash($_COOKIE['ef_flash_token']));
    }
    $token = function_exists('random_bytes') ? bin2hex(random_bytes(16)) : md5(uniqid('ef', true));
    setcookie('ef_flash_token', $token, time() + DAY_IN_SECONDS, '/', '', is_ssl(), false);
    return $token;
}

/**
 * Flash verisi yazar.
 */
function ef_set_flash($key, $data)
{
    set_transient('ef_flash_' . ef_flash_token() . '_' . $key, $data, 15 * MINUTE_IN_SECONDS);
}

/**
 * Flash verisini okur ve siler.
 */
function ef_get_flash($key)
{
    $token = !empty($_COOKIE['ef_flash_token']) ? sanitize_text_field(wp_unslash($_COOKIE['ef_flash_token'])) : '';
    if (!$token || !preg_match('/^[a-f0-9]{32}$/', $token)) {
        return null;
    }
    $name = 'ef_flash_' . $token . '_' . $key;
    $data = get_transient($name);
    delete_transient($name);
    return $data;
}

/**
 * Hata ve eski girdilerle birlikte geri yönlendirir.
 */
function ef_redirect_with_errors($url, $errors, $values = array())
{
    ef_set_flash('form', array('errors' => $errors, 'values' => $values));
    wp_safe_redirect($url);
    exit;
}

/**
 * Başvuru/randevu numarası üretir.
 */
function ef_generate_reference($prefix)
{
    return strtoupper($prefix) . '-' . gmdate('Ymd') . '-' . strtoupper(bin2hex(random_bytes(3)));
}

/**
 * Tarihin bugün + 60 gün aralığında olduğunu doğrular.
 */
function ef_is_valid_booking_date($date)
{
    $parsed = DateTime::createFromFormat('!Y-m-d', (string) $date, wp_timezone());
    if (!$parsed || $parsed->format('Y-m-d') !== (string) $date) {
        return false;
    }
    $today = new DateTime('today', wp_timezone());
    $max = (clone $today)->modify('+60 days');
    return $parsed >= $today && $parsed <= $max;
}

/**
 * Telefon doğrulaması.
 */
function ef_is_valid_phone($phone)
{
    $digits = preg_replace('/[^0-9]/', '', (string) $phone);
    return strlen($digits) >= 10 && strlen($digits) <= 15;
}

/**
 * İletişim formu.
 */
function ef_handle_contact()
{
    if (!isset($_POST['ef_contact_nonce']) || !wp_verify_nonce(sanitize_text_field(wp_unslash($_POST['ef_contact_nonce'])), 'ef_contact_action')) {
        wp_die('Güvenlik doğrulaması başarısız.', 'Hata', array('response' => 403));
    }

    $values = array(
        'name'    => sanitize_text_field(wp_unslash(isset($_POST['ef_name']) ? $_POST['ef_name'] : '')),
        'email'   => sanitize_email(wp_unslash(isset($_POST['ef_email']) ? $_POST['ef_email'] : '')),
        'subject' => sanitize_text_field(wp_unslash(isset($_POST['ef_subject']) ? $_POST['ef_subject'] : '')),
        'message' => sanitize_textarea_field(wp_unslash(isset($_POST['ef_message']) ? $_POST['ef_message'] : '')),
    );
    $consent = isset($_POST['ef_consent']) && '1' === $_POST['ef_consent'];
    $errors = array();

    if ($values['name'] === '') { $errors[] = 'Ad soyad zorunludur.'; }
    if (!is_email($values['email'])) { $errors[] = 'Geçerli bir e-posta adresi girin.'; }
    if (mb_strlen($values['message']) < 10) { $errors[] = 'Mesajınız en az 10 karakter olmalıdır.'; }
    if (!$consent) { $errors[] = 'Kişisel verilerin işlenmesine ilişkin açık rıza gereklidir.'; }

    $page = get_page_by_path('iletisim', OBJECT, 'page');
    $back = $page ? get_permalink($page) : home_url('/');
    if ($errors) {
        ef_redirect_with_errors($back, $errors, $values);
    }

    $reference = ef_generate_reference('EF-M');
    $post_id = wp_insert_post(array(
        'post_type'    => 'ef_message',
        'post_title'   => 'Mesaj — ' . $values['name'],
        'post_content' => $values['message'],
        'post_status'  => 'publish',
    ));
    if ($post_id && !is_wp_error($post_id)) {
        update_post_meta($post_id, '_ef_name', $values['name']);
        update_post_meta($post_id, '_ef_email', $values['email']);
        update_post_meta($post_id, '_ef_subject', $values['subject']);
        update_post_meta($post_id, '_ef_status', 'pending');
        update_post_meta($post_id, '_ef_reference', $reference);
        update_post_meta($post_id, '_ef_consent', current_time('mysql'));
    }

    $admin_email = get_option('admin_email');
    wp_mail($admin_email, 'Yeni İletişim Mesajı — ' . $reference, $values['name'] . ' (' . $values['email'] . ') mesaj gönderdi:' . "\n\n" . $values['message']);
    wp_mail($values['email'], 'Mesajınız Alındı — Elite Fitness Club', 'Merhaba ' . $values['name'] . ",\n\nMesajınızı aldık. En kısa sürede dönüş yapacağız.\n\nReferans: " . $reference);

    wp_safe_redirect(add_query_arg('ef_sent', '1', $back));
    exit;
}

/**
 * Belirli bir ders oturumundaki geçerli kayıt sayısı.
 */
function ef_count_class_registrations($class_id, $date, $time = '')
{
    $meta_query = array(
        array('key' => '_ef_class_id', 'value' => absint($class_id), 'compare' => '='),
        array('key' => '_ef_date', 'value' => sanitize_text_field($date), 'compare' => '='),
        array('key' => '_ef_status', 'value' => array('pending', 'confirmed'), 'compare' => 'IN'),
    );
    if ($time) {
        $meta_query[] = array('key' => '_ef_time', 'value' => sanitize_text_field($time), 'compare' => '=');
    }

    $query = new WP_Query(array(
        'post_type'      => 'ef_booking',
        'post_status'    => 'publish',
        'posts_per_page' => -1,
        'fields'         => 'ids',
        'meta_query'     => $meta_query,
    ));

    return count($query->posts);
}

/**
 * Grup dersi oturumunda yer var mı?
 */
function ef_is_class_slot_available($class_id, $date, $time)
{
    $capacity = (int) ef_get_meta('capacity', $class_id);
    if ($capacity <= 0) {
        return false;
    }
    return ef_count_class_registrations($class_id, $date, $time) < $capacity;
}

/**
 * Grup dersi kaydı.
 */
function ef_handle_class_registration()
{
    if (!isset($_POST['ef_class_nonce']) || !wp_verify_nonce(sanitize_text_field(wp_unslash($_POST['ef_class_nonce'])), 'ef_class_registration_action')) {
        wp_die('Güvenlik doğrulaması başarısız.', 'Hata', array('response' => 403));
    }

    $class_id = absint(isset($_POST['ef_class_id']) ? $_POST['ef_class_id'] : 0);
    $values = array(
        'name'  => sanitize_text_field(wp_unslash(isset($_POST['ef_name']) ? $_POST['ef_name'] : '')),
        'email' => sanitize_email(wp_unslash(isset($_POST['ef_email']) ? $_POST['ef_email'] : '')),
        'phone' => sanitize_text_field(wp_unslash(isset($_POST['ef_phone']) ? $_POST['ef_phone'] : '')),
        'date'  => sanitize_text_field(wp_unslash(isset($_POST['ef_date']) ? $_POST['ef_date'] : '')),
        'time'  => sanitize_text_field(wp_unslash(isset($_POST['ef_time']) ? $_POST['ef_time'] : '')),
    );
    $consent = isset($_POST['ef_consent']) && '1' === $_POST['ef_consent'];
    $back = $class_id ? get_permalink($class_id) : home_url('/');
    $errors = array();

    if ('ef_class' !== get_post_type($class_id)) {
        $errors[] = 'Ders bulunamadı.';
    }
    if ($values['name'] === '') { $errors[] = 'Ad soyad zorunludur.'; }
    if (!is_email($values['email'])) { $errors[] = 'Geçerli bir e-posta adresi girin.'; }
    if (!ef_is_valid_phone($values['phone'])) { $errors[] = 'Geçerli bir telefon numarası girin.'; }
    if (!$consent) { $errors[] = 'Açık rıza gereklidir.'; }

    $schedule = ef_get_repeater('schedule', $class_id);
    $valid_slot = false;
    $turkish_days = array(1 => 'Pazartesi', 2 => 'Salı', 3 => 'Çarşamba', 4 => 'Perşembe', 5 => 'Cuma', 6 => 'Cumartesi', 7 => 'Pazar');
    if (ef_is_valid_booking_date($values['date'])) {
        $parsed = new DateTime($values['date'], wp_timezone());
        $day = $turkish_days[(int) $parsed->format('N')];
        foreach ($schedule as $slot) {
            if (isset($slot['day'], $slot['time']) && $slot['day'] === $day && $slot['time'] === $values['time']) {
                $valid_slot = true;
                break;
            }
        }
    } else {
        $errors[] = 'Tarih bugünden itibaren 60 gün içinde olmalıdır.';
    }
    if (!$valid_slot) { $errors[] = 'Seçilen tarih ve saat bu dersin programında yer almıyor.'; }
    $lock_key = 'class|' . $class_id . '|' . $values['date'] . '|' . $values['time'];
    $locked = $errors ? false : ef_acquire_lock($lock_key, 10);
    if ($locked) {
        if (ef_has_class_registration($class_id, $values['date'], $values['time'], $values['email'])) {
            $errors[] = 'Bu derse zaten kayıtlısınız.';
        } elseif (!ef_is_class_slot_available($class_id, $values['date'], $values['time'])) {
            $errors[] = 'Bu oturumun kapasitesi dolmuş. Lütfen başka bir seans seçin.';
        }
    } elseif (!$errors) {
        $errors[] = 'Şu anda başka bir kayıt işlemi yapılıyor. Lütfen tekrar deneyin.';
    }

    if ($errors) {
        if ($locked) { ef_release_lock($lock_key); }
        ef_redirect_with_errors($back, $errors, $values);
    }

    $trainer_id = (int) ef_get_meta('trainer_id', $class_id);
    $reference = ef_generate_reference('EF-G');
    $post_id = wp_insert_post(array(
        'post_type'    => 'ef_booking',
        'post_title'   => 'Grup Kaydı — ' . $values['name'] . ' — ' . get_the_title($class_id),
        'post_content' => '',
        'post_status'  => 'publish',
    ));
    if ($post_id && !is_wp_error($post_id)) {
        $meta = array(
            'training_type' => 'group',
            'class_id'      => $class_id,
            'trainer_id'    => $trainer_id,
            'package_id'    => 0,
            'name'          => $values['name'],
            'email'         => $values['email'],
            'phone'         => $values['phone'],
            'date'          => $values['date'],
            'time'          => $values['time'],
            'duration'      => ef_get_meta('duration', $class_id),
            'status'        => 'pending',
            'reference'     => $reference,
            'consent'       => current_time('mysql'),
        );
        foreach ($meta as $key => $value) {
            update_post_meta($post_id, '_ef_' . $key, $value);
        }
    }
    ef_release_lock($lock_key);

    wp_mail(get_option('admin_email'), 'Yeni Grup Dersi Kaydı — ' . $reference, $values['name'] . ' (' . $values['email'] . ') ders için kayıt oluşturdu.');
    wp_safe_redirect(add_query_arg('ef_registered', $reference, $back));
    exit;
}

/**
 * Salon kiralamada zaman aralığı çakışması var mı?
 */
function ef_has_rental_conflict($facility_id, $date, $start, $end)
{
    $start_ts = strtotime($date . ' ' . $start);
    $end_ts = strtotime($date . ' ' . $end);
    if (!$start_ts || !$end_ts || $end_ts <= $start_ts) {
        return true;
    }

    $query = new WP_Query(array(
        'post_type'      => 'ef_rental',
        'post_status'    => 'publish',
        'posts_per_page' => -1,
        'fields'         => 'ids',
        'meta_query'     => array(
            array('key' => '_ef_facility_id', 'value' => absint($facility_id), 'compare' => '='),
            array('key' => '_ef_date', 'value' => sanitize_text_field($date), 'compare' => '='),
            array('key' => '_ef_status', 'value' => array('pending', 'confirmed'), 'compare' => 'IN'),
        ),
    ));

    foreach ($query->posts as $id) {
        $existing_start = strtotime(ef_get_meta('date', $id) . ' ' . ef_get_meta('start_time', $id));
        $existing_end = strtotime(ef_get_meta('date', $id) . ' ' . ef_get_meta('end_time', $id));
        if ($start_ts < $existing_end && $end_ts > $existing_start) {
            return true;
        }
    }
    return false;
}

/**
 * Salon kiralama formu.
 */
function ef_handle_rental()
{
    if (!isset($_POST['ef_rental_nonce']) || !wp_verify_nonce(sanitize_text_field(wp_unslash($_POST['ef_rental_nonce'])), 'ef_rental_action')) {
        wp_die('Güvenlik doğrulaması başarısız.', 'Hata', array('response' => 403));
    }

    $values = array(
        'name'         => sanitize_text_field(wp_unslash(isset($_POST['ef_name']) ? $_POST['ef_name'] : '')),
        'email'        => sanitize_email(wp_unslash(isset($_POST['ef_email']) ? $_POST['ef_email'] : '')),
        'phone'        => sanitize_text_field(wp_unslash(isset($_POST['ef_phone']) ? $_POST['ef_phone'] : '')),
        'facility_id'  => absint(isset($_POST['ef_facility_id']) ? $_POST['ef_facility_id'] : 0),
        'date'         => sanitize_text_field(wp_unslash(isset($_POST['ef_date']) ? $_POST['ef_date'] : '')),
        'start_time'   => sanitize_text_field(wp_unslash(isset($_POST['ef_start']) ? $_POST['ef_start'] : '')),
        'end_time'     => sanitize_text_field(wp_unslash(isset($_POST['ef_end']) ? $_POST['ef_end'] : '')),
        'participants' => absint(isset($_POST['ef_participants']) ? $_POST['ef_participants'] : 0),
        'requests'     => sanitize_textarea_field(wp_unslash(isset($_POST['ef_requests']) ? $_POST['ef_requests'] : '')),
    );
    $consent = isset($_POST['ef_consent']) && '1' === $_POST['ef_consent'];
    $back = ef_page_url_compat('salon-kiralama');
    $errors = array();

    if ($values['name'] === '') { $errors[] = 'Ad soyad zorunludur.'; }
    if (!is_email($values['email'])) { $errors[] = 'Geçerli bir e-posta adresi girin.'; }
    if (!ef_is_valid_phone($values['phone'])) { $errors[] = 'Geçerli bir telefon numarası girin.'; }
    if ('ef_facility' !== get_post_type($values['facility_id'])) { $errors[] = 'Geçerli bir salon seçin.'; }
    if (!ef_is_valid_booking_date($values['date'])) { $errors[] = 'Tarih bugünden itibaren 60 gün içinde olmalıdır.'; }
    if (!preg_match('/^([01][0-9]|2[0-3]):[0-5][0-9]$/', $values['start_time']) || !preg_match('/^([01][0-9]|2[0-3]):[0-5][0-9]$/', $values['end_time'])) {
        $errors[] = 'Geçerli başlangıç ve bitiş saati girin.';
    }
    if (strtotime($values['date'] . ' ' . $values['end_time']) <= strtotime($values['date'] . ' ' . $values['start_time'])) {
        $errors[] = 'Bitiş saati başlangıçtan sonra olmalıdır.';
    }
    if ($values['participants'] < 1) { $errors[] = 'Katılımcı sayısı en az 1 olmalıdır.'; }
    if (!$consent) { $errors[] = 'Açık rıza gereklidir.'; }

    $lock_key = 'rental|' . $values['facility_id'] . '|' . $values['date'] . '|' . $values['start_time'] . '-' . $values['end_time'];
    $locked = $errors ? false : ef_acquire_lock($lock_key, 10);
    if ($locked) {
        $capacity = absint(ef_get_meta('capacity', $values['facility_id']));
        if ($capacity && $values['participants'] > $capacity) {
            $errors[] = 'Katılımcı sayısı salon kapasitesini aşıyor.';
        } elseif (ef_has_rental_conflict($values['facility_id'], $values['date'], $values['start_time'], $values['end_time'])) {
            $errors[] = 'Bu tarih ve saat aralığında salon dolu. Lütfen başka bir saat seçin.';
        }
    } elseif (!$errors) {
        $errors[] = 'Şu anda başka bir rezervasyon işlemi yapılıyor. Lütfen tekrar deneyin.';
    }

    if ($errors) {
        if ($locked) { ef_release_lock($lock_key); }
        ef_redirect_with_errors($back, $errors, $values);
    }

    $reference = ef_generate_reference('EF-K');
    $post_id = wp_insert_post(array(
        'post_type'    => 'ef_rental',
        'post_title'   => 'Kiralama — ' . $values['name'] . ' — ' . get_the_title($values['facility_id']),
        'post_content' => $values['requests'],
        'post_status'  => 'publish',
    ));
    if ($post_id && !is_wp_error($post_id)) {
        foreach (array_merge($values, array('status' => 'pending', 'reference' => $reference, 'consent' => current_time('mysql'))) as $key => $value) {
            update_post_meta($post_id, '_ef_' . $key, $value);
        }
    }
    ef_release_lock($lock_key);
    wp_mail(get_option('admin_email'), 'Yeni Salon Kiralama — ' . $reference, $values['name'] . ' (' . $values['email'] . ') kiralama talebi oluşturdu.');
    wp_safe_redirect(add_query_arg('ef_rented', $reference, $back));
    exit;
}

/**
 * Üyelik başvurusu formu.
 */
function ef_handle_membership()
{
    if (!isset($_POST['ef_membership_nonce']) || !wp_verify_nonce(sanitize_text_field(wp_unslash($_POST['ef_membership_nonce'])), 'ef_membership_action')) {
        wp_die('Güvenlik doğrulaması başarısız.', 'Hata', array('response' => 403));
    }

    $values = array(
        'name'    => sanitize_text_field(wp_unslash(isset($_POST['ef_name']) ? $_POST['ef_name'] : '')),
        'email'   => sanitize_email(wp_unslash(isset($_POST['ef_email']) ? $_POST['ef_email'] : '')),
        'phone'   => sanitize_text_field(wp_unslash(isset($_POST['ef_phone']) ? $_POST['ef_phone'] : '')),
        'plan_id' => absint(isset($_POST['ef_plan_id']) ? $_POST['ef_plan_id'] : 0),
        'address' => sanitize_textarea_field(wp_unslash(isset($_POST['ef_address']) ? $_POST['ef_address'] : '')),
    );
    $consent = isset($_POST['ef_consent']) && '1' === $_POST['ef_consent'];
    $back = ef_page_url_compat('uyelik-islemleri');
    $errors = array();

    if ($values['name'] === '') { $errors[] = 'Ad soyad zorunludur.'; }
    if (!is_email($values['email'])) { $errors[] = 'Geçerli bir e-posta adresi girin.'; }
    if (!ef_is_valid_phone($values['phone'])) { $errors[] = 'Geçerli bir telefon numarası girin.'; }
    if ('ef_membership_plan' !== get_post_type($values['plan_id'])) { $errors[] = 'Geçerli bir üyelik planı seçin.'; }
    if (!$consent) { $errors[] = 'Açık rıza gereklidir.'; }

    if ($errors) {
        ef_redirect_with_errors($back, $errors, $values);
    }

    $reference = ef_generate_reference('EF-U');
    $post_id = wp_insert_post(array(
        'post_type'    => 'ef_membership',
        'post_title'   => 'Üyelik Başvurusu — ' . $values['name'],
        'post_content' => $values['address'],
        'post_status'  => 'publish',
    ));
    if ($post_id && !is_wp_error($post_id)) {
        foreach (array_merge($values, array('status' => 'pending', 'reference' => $reference, 'consent' => current_time('mysql'))) as $key => $value) {
            update_post_meta($post_id, '_ef_' . $key, $value);
        }
    }
    wp_mail(get_option('admin_email'), 'Yeni Üyelik Başvurusu — ' . $reference, $values['name'] . ' (' . $values['email'] . ') üyelik başvurusu oluşturdu.');
    wp_mail($values['email'], 'Üyelik Başvurunuz Alındı — Elite Fitness Club',
        "Merhaba " . $values['name'] . ",\n\nÜyelik başvurunuz alındı ve yönetici incelemesine gönderildi. Onaylanana kadar üyeliğiniz aktif değildir.\n\nBaşvuru No: " . $reference);
    wp_safe_redirect(add_query_arg('ef_applied', $reference, $back));
    exit;
}
