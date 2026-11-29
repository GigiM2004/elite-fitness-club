<?php
/**
 * Online randevu: müsait slot üretimi, çakışma kontrolü ve kayıt.
 */

if (!defined('ABSPATH')) {
    exit;
}

add_action('admin_post_ef_booking', 'ef_handle_booking');
add_action('admin_post_nopriv_ef_booking', 'ef_handle_booking');

/**
 * Türkçe gün adı -> haftanın günü numarası (1 = Pazartesi).
 */
function ef_day_number($day)
{
    $map = array('Pazartesi' => 1, 'Salı' => 2, 'Çarşamba' => 3, 'Perşembe' => 4, 'Cuma' => 5, 'Cumartesi' => 6, 'Pazar' => 7);
    return isset($map[$day]) ? (int) $map[$day] : 0;
}

/**
 * Tarihin Türkçe gün adı.
 */
function ef_day_name($date)
{
    $map = array(1 => 'Pazartesi', 2 => 'Salı', 3 => 'Çarşamba', 4 => 'Perşembe', 5 => 'Cuma', 6 => 'Cumartesi', 7 => 'Pazar');
    $dt = DateTime::createFromFormat('Y-m-d', (string) $date, wp_timezone());
    return $dt ? $map[(int) $dt->format('N')] : '';
}

/**
 * Antrenörün haftalık uygunluk satırları (gün => [start, end]).
 */
function ef_trainer_availability($trainer_id)
{
    $rows = ef_get_repeater('availability', $trainer_id);
    $result = array();
    foreach ($rows as $row) {
        if (isset($row['day'], $row['start'], $row['end'])) {
            $result[$row['day']] = array($row['start'], $row['end']);
        }
    }
    return $result;
}

/**
 * Eğitmenin o gün çalışma saati var mı?
 */
function ef_trainer_works_on($trainer_id, $date)
{
    $availability = ef_trainer_availability($trainer_id);
    $day = ef_day_name($date);
    return isset($availability[$day]) ? $availability[$day] : null;
}

/**
 * Belirli tarihte eğitmenin boş saatlerini döndürür (30 dk temel slot).
 */
function ef_get_booking_slots($trainer_id, $date, $duration = 30)
{
    $trainer_id = absint($trainer_id);
    $duration = in_array((int) $duration, array(30, 45, 60, 90), true) ? (int) $duration : 30;
    if (!ef_is_valid_booking_date($date) || 'ef_trainer' !== get_post_type($trainer_id)) {
        return array();
    }

    $working = ef_trainer_works_on($trainer_id, $date);
    if (!$working) {
        return array();
    }

    $start = DateTime::createFromFormat('Y-m-d H:i', $date . ' ' . $working[0], wp_timezone());
    $end = DateTime::createFromFormat('Y-m-d H:i', $date . ' ' . $working[1], wp_timezone());
    if (!$start || !$end || $end <= $start) {
        return array();
    }

    $now = new DateTime('now', wp_timezone());
    $min_time = (clone $now)->modify('+2 hours');
    $slots = array();
    $cursor = clone $start;

    while ($cursor < $end) {
        $slot_time = $cursor->format('H:i');
        $slot_end = (clone $cursor)->modify('+' . $duration . ' minutes');
        if ($slot_end <= $end) {
            $too_soon = ($cursor->format('Y-m-d') === $min_time->format('Y-m-d')) && $cursor < $min_time;
            if (!$too_soon && ef_is_slot_available($trainer_id, $date, $slot_time, $duration)) {
                $slots[] = $slot_time;
            }
        }
        $cursor->modify('+30 minutes');
    }

    return $slots;
}

/**
 * Eğitmen + tarih + saat çakışması kontrolü (ardışık slotları da kaplar).
 */
function ef_is_slot_available($trainer_id, $date, $time, $duration = 30, $exclude_id = 0)
{
    $trainer_id = absint($trainer_id);
    $duration = absint($duration) ? absint($duration) : 30;
    $start_dt = ef_site_datetime($date, $time);
    if (!$start_dt) {
        return false;
    }
    $start = $start_dt->getTimestamp();
    $end = (clone $start_dt)->modify('+' . $duration . ' minutes')->getTimestamp();

    $query = new WP_Query(array(
        'post_type'      => 'ef_booking',
        'post_status'    => 'publish',
        'posts_per_page' => -1,
        'fields'         => 'ids',
        'post__not_in'   => $exclude_id ? array(absint($exclude_id)) : array(),
        'meta_query'     => array(
            array('key' => '_ef_trainer_id', 'value' => $trainer_id, 'compare' => '='),
            array('key' => '_ef_date', 'value' => sanitize_text_field($date), 'compare' => '='),
            array('key' => '_ef_status', 'value' => array('pending', 'confirmed'), 'compare' => 'IN'),
        ),
    ));

    foreach ($query->posts as $id) {
        $existing_time = ef_get_meta('time', $id);
        $existing_duration = absint(ef_get_meta('duration', $id)) ? absint(ef_get_meta('duration', $id)) : 60;
        $existing_dt = ef_site_datetime(ef_get_meta('date', $id), $existing_time);
        if (!$existing_dt) { continue; }
        $existing_start = $existing_dt->getTimestamp();
        $existing_end = (clone $existing_dt)->modify('+' . $existing_duration . ' minutes')->getTimestamp();
        if ($start < $existing_end && $end > $existing_start) {
            return false;
        }
    }

    return true;
}

/**
 * Randevu formu handler'ı.
 */
function ef_handle_booking()
{
    if (!isset($_POST['ef_booking_nonce']) || !wp_verify_nonce(sanitize_text_field(wp_unslash($_POST['ef_booking_nonce'])), 'ef_booking_action')) {
        wp_die('Güvenlik doğrulaması başarısız.', 'Hata', array('response' => 403));
    }

    $values = array(
        'name'          => sanitize_text_field(wp_unslash(isset($_POST['ef_name']) ? $_POST['ef_name'] : '')),
        'email'         => sanitize_email(wp_unslash(isset($_POST['ef_email']) ? $_POST['ef_email'] : '')),
        'phone'         => sanitize_text_field(wp_unslash(isset($_POST['ef_phone']) ? $_POST['ef_phone'] : '')),
        'training_type' => sanitize_text_field(wp_unslash(isset($_POST['ef_training_type']) ? $_POST['ef_training_type'] : 'individual')),
        'trainer_id'    => absint(isset($_POST['ef_trainer_id']) ? $_POST['ef_trainer_id'] : 0),
        'package_id'    => absint(isset($_POST['ef_package_id']) ? $_POST['ef_package_id'] : 0),
        'date'          => sanitize_text_field(wp_unslash(isset($_POST['ef_date']) ? $_POST['ef_date'] : '')),
        'time'          => sanitize_text_field(wp_unslash(isset($_POST['ef_time']) ? $_POST['ef_time'] : '')),
        'duration'      => absint(isset($_POST['ef_duration']) ? $_POST['ef_duration'] : 60),
        'message'       => sanitize_textarea_field(wp_unslash(isset($_POST['ef_message']) ? $_POST['ef_message'] : '')),
    );
    $consent = isset($_POST['ef_consent']) && '1' === $_POST['ef_consent'];
    $back = ef_page_url_compat('online-randevu');
    $errors = array();

    if ($values['name'] === '') { $errors[] = 'Ad soyad zorunludur.'; }
    if (!is_email($values['email'])) { $errors[] = 'Geçerli bir e-posta adresi girin.'; }
    if (!ef_is_valid_phone($values['phone'])) { $errors[] = 'Geçerli bir telefon numarası girin.'; }
    if (!in_array($values['training_type'], array('individual', 'group'), true)) { $errors[] = 'Geçersiz antrenman türü.'; }
    if ('ef_trainer' !== get_post_type($values['trainer_id'])) { $errors[] = 'Lütfen geçerli bir antrenör seçin.'; }
    if ($values['package_id'] && 'ef_package' !== get_post_type($values['package_id'])) { $errors[] = 'Geçersiz paket seçimi.'; }
    if (!$consent) { $errors[] = 'Açık rıza gereklidir.'; }

    // Nihai süre paket seçiminden önce çözülür; tüm kontroller bu süreyle yapılır.
    $package_duration = $values['package_id'] ? absint(ef_get_meta('duration', $values['package_id'])) : 0;
    $resolved = ef_resolve_booking_duration($values['duration'], $values['package_id'], $package_duration);
    if (is_wp_error($resolved)) {
        $errors[] = $resolved->get_error_message();
    } else {
        $values['duration'] = $resolved;
    }

    if ($values['package_id']) {
        $suitable = ef_get_meta('suitable', $values['package_id']);
        if ('Bireysel Antrenman' === $suitable && 'group' === $values['training_type']) {
            $errors[] = 'Seçilen paket grup antrenmanları için uygun değil.';
        }
    }

    if (!ef_is_valid_booking_date($values['date'])) {
        $errors[] = 'Tarih bugünden itibaren 60 gün içinde olmalıdır.';
    }
    if (!preg_match('/^([01][0-9]|2[0-3]):[0-5][0-9]$/', $values['time'])) {
        $errors[] = 'Geçerli bir saat seçin.';
    }
    if ((int) substr($values['time'], 3, 2) % 30 !== 0) {
        $errors[] = 'Randevu saatleri 30 dakikalık aralıklarla verilir.';
    }

    if (!$errors) {
        $working = ef_trainer_works_on($values['trainer_id'], $values['date']);
        $slot_start_dt = ef_site_datetime($values['date'], $values['time']);
        if (!$working || !$slot_start_dt) {
            $errors[] = 'Seçilen antrenör bu tarihte çalışmıyor.';
        } else {
            $working_start = ef_site_datetime($values['date'], $working[0]);
            $working_end = ef_site_datetime($values['date'], $working[1]);
            $slot_end_dt = (clone $slot_start_dt)->modify('+' . $values['duration'] . ' minutes');
            if ($slot_start_dt < $working_start || $slot_end_dt > $working_end) {
                $errors[] = 'Seçilen saat antrenörün çalışma aralığında değil.';
            }
            if (ef_is_slot_too_soon($values['date'], $values['time'])) {
                $errors[] = 'Randevu en az 2 saat önceden alınmalıdır.';
            }
        }
    }

    $lock_key = 'booking|' . $values['trainer_id'] . '|' . $values['date'] . '|' . $values['time'];
    $locked = $errors ? false : ef_acquire_lock($lock_key, 10);
    if ($locked && !$errors && !ef_is_slot_available($values['trainer_id'], $values['date'], $values['time'], $values['duration'])) {
        $errors[] = 'Bu saat dolmuş. Lütfen başka bir saat seçin.';
    } elseif (!$errors && !$locked) {
        $errors[] = 'Şu anda başka bir randevu işlemi yapılıyor. Lütfen tekrar deneyin.';
    }

    if ($errors) {
        if ($locked) { ef_release_lock($lock_key); }
        ef_redirect_with_errors($back, $errors, $values);
    }

    $reference = ef_generate_reference('EF-R');
    $post_id = wp_insert_post(array(
        'post_type'    => 'ef_booking',
        'post_title'   => 'Randevu — ' . $values['name'] . ' — ' . get_the_title($values['trainer_id']),
        'post_content' => $values['message'],
        'post_status'  => 'publish',
    ));
    if ($post_id && !is_wp_error($post_id)) {
        $meta = array(
            'training_type' => $values['training_type'],
            'trainer_id'    => $values['trainer_id'],
            'package_id'    => $values['package_id'],
            'name'          => $values['name'],
            'email'         => $values['email'],
            'phone'         => $values['phone'],
            'date'          => $values['date'],
            'time'          => $values['time'],
            'duration'      => $values['duration'],
            'message'       => $values['message'],
            'status'        => 'pending',
            'reference'     => $reference,
            'consent'       => current_time('mysql'),
        );
        foreach ($meta as $key => $value) {
            update_post_meta($post_id, '_ef_' . $key, $value);
        }
    }
    ef_release_lock($lock_key);

    wp_mail(get_option('admin_email'), 'Yeni Randevu — ' . $reference,
        $values['name'] . ' (' . $values['email'] . ') randevu oluşturdu: ' . $values['date'] . ' ' . $values['time']);
    wp_mail($values['email'], 'Randevu Talebiniz Alındı — Elite Fitness Club',
        "Merhaba " . $values['name'] . ",\n\nRandevu talebiniz alındı. Yönetici onayına alındığında bilgilendirileceksiniz.\n\nReferans: " . $reference);

    wp_safe_redirect(add_query_arg('ef_booked', $reference, $back));
    exit;
}
