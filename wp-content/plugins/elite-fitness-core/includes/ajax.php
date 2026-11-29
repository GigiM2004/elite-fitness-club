<?php
/**
 * AJAX endpoint'leri.
 */

if (!defined('ABSPATH')) {
    exit;
}

add_action('wp_ajax_ef_filter_trainers', 'ef_ajax_filter_trainers');
add_action('wp_ajax_nopriv_ef_filter_trainers', 'ef_ajax_filter_trainers');
add_action('wp_ajax_ef_get_slots', 'ef_ajax_get_slots');
add_action('wp_ajax_nopriv_ef_get_slots', 'ef_ajax_get_slots');
add_action('wp_ajax_ef_upload_gallery', 'ef_ajax_upload_gallery');

/**
 * Galeriye çoklu fotoğraf yükler (yönetici).
 */
function ef_ajax_upload_gallery()
{
    if (!current_user_can('manage_options')) {
        wp_send_json_error(array('message' => 'Yetkiniz yok.'), 403);
    }
    check_ajax_referer('ef_gallery_upload', 'nonce');

    $post_id = absint(isset($_POST['post_id']) ? $_POST['post_id'] : 0);
    if (!$post_id || !current_user_can('edit_post', $post_id)) {
        wp_send_json_error(array('message' => 'Geçersiz kayıt.'), 400);
    }
    if (empty($_FILES['files']) || !isset($_FILES['files']['name']) || !is_array($_FILES['files']['name'])) {
        wp_send_json_error(array('message' => 'Dosya seçilmedi.'), 400);
    }

    require_once ABSPATH . 'wp-admin/includes/file.php';
    require_once ABSPATH . 'wp-admin/includes/image.php';
    require_once ABSPATH . 'wp-admin/includes/media.php';

    $ids = array();
    $errors = array();
    $count = count($_FILES['files']['name']);

    for ($i = 0; $i < $count; $i++) {
        if (empty($_FILES['files']['name'][$i])) { continue; }
        $file = array(
            'name'     => $_FILES['files']['name'][$i],
            'type'     => $_FILES['files']['type'][$i],
            'tmp_name' => $_FILES['files']['tmp_name'][$i],
            'error'    => $_FILES['files']['error'][$i],
            'size'     => $_FILES['files']['size'][$i],
        );
        $uploaded = wp_handle_upload($file, array('test_form' => false, 'mimes' => array(
            'jpg|jpeg' => 'image/jpeg', 'png' => 'image/png', 'webp' => 'image/webp', 'gif' => 'image/gif',
        )));
        if (isset($uploaded['error'])) {
            $errors[] = $file['name'] . ': ' . $uploaded['error'];
            continue;
        }
        $attachment_id = wp_insert_attachment(array(
            'guid'           => $uploaded['url'],
            'post_mime_type' => $uploaded['type'],
            'post_title'     => sanitize_file_name(pathinfo($file['name'], PATHINFO_FILENAME)),
            'post_status'    => 'inherit',
            'post_parent'    => $post_id,
        ), $uploaded['file']);
        if (!is_wp_error($attachment_id)) {
            wp_update_attachment_metadata($attachment_id, wp_generate_attachment_metadata($attachment_id, $uploaded['file']));
            $ids[] = (int) $attachment_id;
        }
    }

    if (!$ids) {
        wp_send_json_error(array('message' => implode(' | ', $errors) ?: 'Yükleme başarısız.'), 400);
    }
    wp_send_json_success(array(
        'ids'   => $ids,
        'items' => array_map(function ($attachment_id) {
            return array(
                'id'  => $attachment_id,
                'url' => wp_get_attachment_image_url($attachment_id, 'thumbnail'),
            );
        }, $ids),
        'errors' => $errors,
    ));
}

/**
 * Seçilen eğitmen/tarih/süre için müsait saatleri döndürür.
 */
function ef_ajax_get_slots()
{
    check_ajax_referer('ef_ajax_nonce', 'nonce');
    $trainer_id = absint(isset($_POST['trainer_id']) ? $_POST['trainer_id'] : 0);
    $date = sanitize_text_field(wp_unslash(isset($_POST['date']) ? $_POST['date'] : ''));
    $duration = absint(isset($_POST['duration']) ? $_POST['duration'] : 60);
    wp_send_json_success(array(
        'slots' => ef_get_booking_slots($trainer_id, $date, $duration),
    ));
}

/**
 * Uzmanlığa göre antrenörleri filtreler.
 */
function ef_ajax_filter_trainers()
{
    check_ajax_referer('ef_ajax_nonce', 'nonce');

    $specialty = isset($_POST['specialty']) ? sanitize_text_field(wp_unslash($_POST['specialty'])) : '';
    $args = array('posts_per_page' => -1);
    if ($specialty) {
        $args['tax_query'] = array(array(
            'taxonomy' => 'ef_specialty',
            'field'    => 'slug',
            'terms'    => $specialty,
        ));
    }

    $trainers = ef_get_trainers($args);
    $items = array();
    foreach ($trainers as $trainer) {
        $items[] = array(
            'id'          => (int) $trainer->ID,
            'name'        => get_the_title($trainer),
            'title'       => ef_get_meta('title', $trainer->ID),
            'experience'  => ef_get_meta('experience', $trainer->ID),
            'specialties' => ef_get_meta('specialties', $trainer->ID),
            'image'       => get_the_post_thumbnail_url($trainer->ID, 'ef-portrait'),
            'url'         => get_permalink($trainer),
            'booking_url' => ef_page_url_compat('online-randevu') . '?trainer=' . $trainer->ID,
        );
    }

    wp_send_json_success(array('trainers' => $items));
}

/**
 * Eklenti içinden sayfa URL'si (tema yüklenmemişken de çalışır).
 */
function ef_page_url_compat($slug)
{
    $page = get_page_by_path($slug, OBJECT, 'page');
    return $page ? get_permalink($page) : home_url('/');
}
