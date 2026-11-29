<?php
/**
 * Ortak yardımcı fonksiyonlar.
 */

if (!defined('ABSPATH')) {
    exit;
}

/**
 * Text domain için çeviri hazır etiket üretir.
 */
function ef_cpt_labels($singular, $plural)
{
    return array(
        'name'               => $plural,
        'singular_name'      => $singular,
        'add_new'            => 'Yeni Ekle',
        'add_new_item'       => 'Yeni ' . $singular . ' Ekle',
        'edit_item'          => $singular . ' Düzenle',
        'new_item'           => 'Yeni ' . $singular,
        'all_items'          => 'Tüm ' . $plural,
        'view_item'          => $singular . ' Görüntüle',
        'search_items'       => $plural . ' Ara',
        'not_found'          => $singular . ' bulunamadı.',
        'not_found_in_trash' => 'Çöp kutusunda ' . $singular . ' bulunamadı.',
        'menu_name'          => $plural,
    );
}

/**
 * Site geneli ayarları okur (Customizer / varsayılanlar).
 */
function ef_get_option($key, $default = '')
{
    $options = get_option('ef_options', array());
    if (!is_array($options)) {
        return $default;
    }
    return array_key_exists($key, $options) ? $options[$key] : $default;
}

/**
 * Virgülle yazılmış medya kimliklerini temizler.
 */
function ef_sanitize_gallery_ids($raw)
{
    $ids = array_filter(array_map('absint', explode(',', (string) $raw)));
    $ids = array_values(array_filter($ids, function ($id) {
        return wp_attachment_is_image($id);
    }));
    return implode(',', $ids);
}

/**
 * Site saat diliminde tarih + saatten DateTime üretir.
 */
function ef_site_datetime($date, $time)
{
    return DateTime::createFromFormat('!Y-m-d H:i', (string) $date . ' ' . (string) $time, wp_timezone());
}

/**
 * Kritik bölümler için kısa ömürlü kilit alır (yarış koşullarını azaltır).
 */
function ef_acquire_lock($key, $ttl = 10)
{
    $name = 'ef_lock_' . md5((string) $key);
    $expires = (int) get_option($name, 0);
    if ($expires > time()) {
        return false;
    }
    delete_option($name);
    return (bool) add_option($name, time() + (int) $ttl, '', 'no');
}

/**
 * Kilitleri bırakır; çağrı sonrası çağrılmalı.
 */
function ef_release_lock($key)
{
    delete_option('ef_lock_' . md5((string) $key));
}

/**
 * Nihai seans süresini paket + POST değerinden çözer ve doğrular.
 */
function ef_resolve_booking_duration($posted_duration, $package_id = 0, $package_duration = 0)
{
    $allowed = array(30, 45, 60, 90);
    $duration = $package_id && $package_duration ? absint($package_duration) : absint($posted_duration);
    if (!in_array($duration, $allowed, true)) {
        return new WP_Error('ef_invalid_duration', 'Seans süresi 30, 45, 60 veya 90 dakika olmalıdır.');
    }
    return $duration;
}

/**
 * Slot en az 2 saat ileride mi?
 */
function ef_is_slot_too_soon($date, $time)
{
    $slot = ef_site_datetime($date, $time);
    if (!$slot) {
        return true;
    }
    $minimum = (new DateTime('now', wp_timezone()))->modify('+2 hours');
    return $slot < $minimum;
}

/**
 * Aynı e-posta bu ders oturumuna daha önce kayıt oldu mu?
 */
function ef_has_class_registration($class_id, $date, $time, $email)
{
    $query = new WP_Query(array(
        'post_type'      => 'ef_booking',
        'post_status'    => 'publish',
        'posts_per_page' => 1,
        'fields'         => 'ids',
        'meta_query'     => array(
            array('key' => '_ef_class_id', 'value' => absint($class_id), 'compare' => '='),
            array('key' => '_ef_date', 'value' => sanitize_text_field($date), 'compare' => '='),
            array('key' => '_ef_time', 'value' => sanitize_text_field($time), 'compare' => '='),
            array('key' => '_ef_email', 'value' => sanitize_email($email), 'compare' => '='),
            array('key' => '_ef_status', 'value' => array('pending', 'confirmed'), 'compare' => 'IN'),
        ),
    ));
    return !empty($query->posts);
}

/**
 * Fiyatı Türk Lirası biçiminde çıktılar.
 */
function ef_format_price($amount)
{
    return number_format((float) $amount, 0, ',', '.') . ' ₺';
}

/**
 * İçerik türü sorgusu (ortak varsayılanlarla).
 */
function ef_query_posts($post_type, $args = array())
{
    $defaults = array(
        'post_type'      => $post_type,
        'posts_per_page' => -1,
        'orderby'        => array('menu_order' => 'ASC', 'title' => 'ASC'),
        'order'          => 'ASC',
    );
    return get_posts(wp_parse_args($args, $defaults));
}

/**
 * Antrenörleri döndürür.
 */
function ef_get_trainers($args = array())
{
    return ef_query_posts('ef_trainer', $args);
}

/**
 * PT paketlerini döndürür.
 */
function ef_get_packages($args = array())
{
    return ef_query_posts('ef_package', $args);
}

/**
 * Antrenman programlarını döndürür.
 */
function ef_get_programs($args = array())
{
    return ef_query_posts('ef_program', $args);
}

/**
 * Grup derslerini döndürür.
 */
function ef_get_classes($args = array())
{
    return ef_query_posts('ef_class', $args);
}

/**
 * Salonları döndürür.
 */
function ef_get_facilities($args = array())
{
    return ef_query_posts('ef_facility', $args);
}

/**
 * Site geneli ayarları günceller.
 */
function ef_update_option($key, $value)
{
    $options = get_option('ef_options', array());
    if (!is_array($options)) {
        $options = array();
    }
    $options[$key] = $value;
    return update_option('ef_options', $options);
}
