<?php
/**
 * Bağımsız kod incelemesi sonrası regression testleri.
 */
require dirname(__DIR__) . '/wp-load.php';

$pass = 0;
$fail = 0;
function rcheck($name, $condition)
{
    global $pass, $fail;
    if ($condition) { $pass++; echo "PASS $name\n"; }
    else { $fail++; echo "FAIL $name\n"; }
}

foreach (array('ef_site_datetime', 'ef_is_slot_too_soon', 'ef_resolve_booking_duration', 'ef_acquire_lock', 'ef_release_lock', 'ef_has_class_registration') as $fn) {
    rcheck("Fonksiyon: $fn", function_exists($fn));
}

if (function_exists('ef_is_valid_booking_date')) {
    $last_day = (new DateTime('today', wp_timezone()))->modify('+60 days')->format('Y-m-d');
    rcheck('60. gün geçerli (site saati)', ef_is_valid_booking_date($last_day));
    rcheck('61. gün geçersiz', !ef_is_valid_booking_date((new DateTime('today', wp_timezone()))->modify('+61 days')->format('Y-m-d')));
}

if (function_exists('ef_is_slot_too_soon')) {
    $soon = (new DateTime('now', wp_timezone()))->modify('+30 minutes');
    $later = (new DateTime('now', wp_timezone()))->modify('+3 hours');
    rcheck('30 dk sonraki slot çok yakın', ef_is_slot_too_soon($soon->format('Y-m-d'), $soon->format('H:i')));
    rcheck('3 saat sonraki slot uygun', !ef_is_slot_too_soon($later->format('Y-m-d'), $later->format('H:i')));
}

if (function_exists('ef_resolve_booking_duration')) {
    rcheck('Paket süresi uygulandı (90)', ef_resolve_booking_duration(30, 1, 90) === 90);
    rcheck('Geçersiz paket süresi reddedildi', is_wp_error(ef_resolve_booking_duration(30, 1, 75)));
    rcheck('POST süresi whitelist dışı reddedildi', is_wp_error(ef_resolve_booking_duration(75, 0, 0)));
}

if (function_exists('ef_acquire_lock')) {
    $key = 'test-review-lock-' . wp_generate_password(6, false);
    $first = ef_acquire_lock($key, 5);
    $second = ef_acquire_lock($key, 5);
    rcheck('Kilit ilk istekte alındı', $first);
    rcheck('Kilit ikinci istekte reddedildi', !$second);
    ef_release_lock($key);
    rcheck('Kilit bırakıldıktan sonra alınabiliyor', ef_acquire_lock($key, 5));
    ef_release_lock($key);
}

if (function_exists('ef_has_class_registration')) {
    $class = ef_get_classes(array('posts_per_page' => 1));
    if ($class) {
        $date = gmdate('Y-m-d', strtotime('+12 days'));
        $id = wp_insert_post(array('post_type' => 'ef_booking', 'post_title' => 'Test duplicate', 'post_status' => 'publish'));
        foreach (array('class_id' => $class[0]->ID, 'date' => $date, 'time' => '10:00', 'status' => 'pending', 'email' => 'dup@ornek.com') as $k => $v) {
            update_post_meta($id, '_ef_' . $k, $v);
        }
        rcheck('Aynı e-posta + ders + saat tespit edildi', ef_has_class_registration($class[0]->ID, $date, '10:00', 'dup@ornek.com'));
        rcheck('Farklı e-posta serbest', !ef_has_class_registration($class[0]->ID, $date, '10:00', 'baska@ornek.com'));
        wp_delete_post($id, true);
    }
}

rcheck('Kurulum bayrağı var', (int) get_option('ef_installed', 0) === 1);

echo "\n=== PASS: $pass | FAIL: $fail ===\n";
exit($fail > 0 ? 1 : 0);
