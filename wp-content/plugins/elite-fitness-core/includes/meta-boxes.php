<?php
/**
 * Custom post type meta alanları ve yönetim kutuları.
 */

if (!defined('ABSPATH')) {
    exit;
}

add_action('add_meta_boxes', 'ef_add_meta_boxes');
add_action('save_post', 'ef_save_post_meta');

/**
 * Gün listesi (antrenör uygunluğu ve ders programları için).
 */
function ef_days()
{
    return array(
        'Pazartesi', 'Salı', 'Çarşamba', 'Perşembe', 'Cuma', 'Cumartesi', 'Pazar',
    );
}

/**
 * Tüm meta alan tanımları — tek kaynak.
 */
function ef_get_meta_definitions()
{
    $days = ef_days();
    $day_options = array();
    foreach ($days as $day) {
        $day_options[$day] = $day;
    }

    return array(
        'ef_trainer' => array(
            'title'         => array('label' => 'Profesyonel Unvan', 'type' => 'text'),
            'bio'           => array('label' => 'Biyografi', 'type' => 'textarea'),
            'experience'    => array('label' => 'Deneyim (yıl)', 'type' => 'number', 'help' => 'Sadece rakam girin.'),
            'education'     => array('label' => 'Eğitim', 'type' => 'textarea'),
            'certificates'  => array('label' => 'Sertifikalar ve Yeterlilikler', 'type' => 'repeater', 'fields' => array(
                'name' => array('label' => 'Sertifika Adı', 'type' => 'text'),
                'issuer' => array('label' => 'Kurum', 'type' => 'text'),
                'year' => array('label' => 'Yıl', 'type' => 'text'),
            )),
            'specialties'   => array('label' => 'Uzmanlık Alanları (virgülle)', 'type' => 'text'),
            'training_types'=> array('label' => 'Antrenman Türleri (virgülle)', 'type' => 'text'),
            'availability'  => array('label' => 'Çalışma Günleri ve Saatleri', 'type' => 'repeater', 'fields' => array(
                'day' => array('label' => 'Gün', 'type' => 'select', 'options' => $day_options),
                'start' => array('label' => 'Başlangıç', 'type' => 'time'),
                'end' => array('label' => 'Bitiş', 'type' => 'time'),
            )),
            'photo_alt'     => array('label' => 'Fotoğraf Alt Metni', 'type' => 'text'),
            'gallery'       => array('label' => 'Galeri', 'type' => 'gallery', 'help' => 'Çoklu fotoğraf ekleyin, sürükleyerek sıralayın.'),
            'featured'      => array('label' => 'Öne çıkan antrenör', 'type' => 'checkbox'),
            'order'         => array('label' => 'Sıralama', 'type' => 'number'),
        ),
        'ef_package' => array(
            'price'     => array('label' => 'Fiyat (₺)', 'type' => 'number', 'help' => 'Sadece rakam girin, örn. 12000.'),
            'sessions'  => array('label' => 'Seans Sayısı', 'type' => 'number', 'help' => 'Tam sayı girin.'),
            'duration'  => array('label' => 'Seans Süresi (dk)', 'type' => 'number', 'help' => '30, 45, 60 veya 90 dakika girin.'),
            'validity'  => array('label' => 'Geçerlilik', 'type' => 'text'),
            'services'  => array('label' => 'Dahil Hizmetler', 'type' => 'repeater', 'fields' => array(
                'text' => array('label' => 'Hizmet', 'type' => 'text'),
            )),
            'suitable'  => array('label' => 'Uygun Antrenman Türü', 'type' => 'select', 'options' => array(
                'Bireysel Antrenman' => 'Bireysel Antrenman', 'Grup Antrenmanı' => 'Grup Antrenmanı', 'Her İkisi' => 'Her İkisi',
            )),
            'featured'  => array('label' => 'En popüler paket', 'type' => 'checkbox'),
            'gallery'   => array('label' => 'Galeri', 'type' => 'gallery', 'help' => 'Paket görselleri için çoklu fotoğraf ekleyin.'),
            'order'     => array('label' => 'Sıralama', 'type' => 'number'),
        ),
        'ef_program' => array(
            'description' => array('label' => 'Kısa Açıklama', 'type' => 'textarea'),
            'objectives'  => array('label' => 'Antrenman Hedefleri', 'type' => 'repeater', 'fields' => array(
                'text' => array('label' => 'Hedef', 'type' => 'text'),
            )),
            'content'     => array('label' => 'Program İçeriği', 'type' => 'repeater', 'fields' => array(
                'text' => array('label' => 'İçerik', 'type' => 'text'),
            )),
            'difficulty'  => array('label' => 'Zorluk Seviyesi', 'type' => 'select', 'options' => array(
                'Başlangıç' => 'Başlangıç', 'Orta' => 'Orta', 'İleri' => 'İleri',
            )),
            'equipment'   => array('label' => 'Gerekli Ekipman', 'type' => 'text'),
            'duration'    => array('label' => 'Süre (dk)', 'type' => 'number'),
            'days'        => array('label' => 'Antrenman Günleri', 'type' => 'text'),
            'weekly_schedule' => array('label' => 'Haftalık Program', 'type' => 'repeater', 'fields' => array(
                'day' => array('label' => 'Gün', 'type' => 'select', 'options' => $day_options),
                'topic' => array('label' => 'Konu / Çalışma', 'type' => 'text'),
                'duration' => array('label' => 'Süre (dk)', 'type' => 'number'),
            )),
            'suitable'    => array('label' => 'Uygun Katılımcılar', 'type' => 'text'),
            'trainer_id'  => array('label' => 'Atanan Antrenör', 'type' => 'trainer'),
            'image_alt'   => array('label' => 'Görsel Alt Metni', 'type' => 'text'),
            'gallery'     => array('label' => 'Galeri', 'type' => 'gallery', 'help' => 'Program fotoğrafları için çoklu görsel ekleyin.'),
        ),
        'ef_class' => array(
            'description' => array('label' => 'Açıklama', 'type' => 'textarea'),
            'focus'       => array('label' => 'Ders Odağı', 'type' => 'text', 'help' => 'Örn. kardiyo dayanıklılığı, core stabilite, kuvvet'),
            'suitable'    => array('label' => 'Uygun Katılımcılar', 'type' => 'text'),
            'equipment'   => array('label' => 'Gerekli Ekipman', 'type' => 'text'),
            'expect'      => array('label' => 'Ders İçeriği / Beklenenler', 'type' => 'textarea'),
            'objectives'  => array('label' => 'Kazanımlar', 'type' => 'repeater', 'fields' => array(
                'text' => array('label' => 'Kazanım', 'type' => 'text'),
            )),
            'benefits'    => array('label' => 'Dersin Faydaları', 'type' => 'repeater', 'fields' => array(
                'text' => array('label' => 'Fayda', 'type' => 'text'),
            )),
            'prepare'     => array('label' => 'Derse Hazırlık', 'type' => 'repeater', 'fields' => array(
                'text' => array('label' => 'Öneri', 'type' => 'text'),
            )),
            'session_parts' => array('label' => 'Seans Akışı', 'type' => 'repeater', 'fields' => array(
                'part' => array('label' => 'Bölüm', 'type' => 'text'),
                'duration' => array('label' => 'Süre', 'type' => 'text'),
            )),
            'difficulty'  => array('label' => 'Zorluk Seviyesi', 'type' => 'select', 'options' => array(
                'Başlangıç' => 'Başlangıç', 'Orta' => 'Orta', 'İleri' => 'İleri',
            )),
            'duration'    => array('label' => 'Ders Süresi (dk)', 'type' => 'number', 'help' => 'Dakika cinsinden tam sayı.'),
            'capacity'    => array('label' => 'Maksimum Katılımcı', 'type' => 'number', 'help' => 'Kapasite dolunca yeni kayıt otomatik reddedilir.'),
            'trainer_id'  => array('label' => 'Eğitmen', 'type' => 'trainer'),
            'schedule'    => array('label' => 'Haftalık Seanslar', 'type' => 'repeater', 'fields' => array(
                'day' => array('label' => 'Gün', 'type' => 'select', 'options' => $day_options),
                'time' => array('label' => 'Saat', 'type' => 'time'),
            )),
            'image_alt'   => array('label' => 'Görsel Alt Metni', 'type' => 'text'),
            'gallery'     => array('label' => 'Galeri', 'type' => 'gallery', 'help' => 'Ders fotoğrafları için çoklu görsel ekleyin.'),
        ),
        'ef_facility' => array(
            'description'   => array('label' => 'Açıklama', 'type' => 'textarea'),
            'location'      => array('label' => 'Konum', 'type' => 'text'),
            'equipment'     => array('label' => 'Ekipmanlar', 'type' => 'repeater', 'fields' => array(
                'text' => array('label' => 'Ekipman', 'type' => 'text'),
            )),
            'capacity'      => array('label' => 'Kapasite (kişi)', 'type' => 'number', 'help' => 'Kiralama formundaki katılımcı sayısı bu değerle karşılaştırılır.'),
            'hours'         => array('label' => 'Açılış Saatleri', 'type' => 'text', 'help' => 'Biçim: 06:00 – 23:00'),
            'rental_price'  => array('label' => 'Saatlik Kiralama (₺)', 'type' => 'number', 'help' => 'Sadece rakam girin.'),
            'gallery'       => array('label' => 'Galeri', 'type' => 'gallery', 'help' => 'Galeriyi Düzenle düğmesiyle medya kütüphanesinden fotoğraf seçin, sürükleyerek sıralayın.'),
            'type'          => array('label' => 'Tür', 'type' => 'select', 'options' => array(
                'Ana Salon' => 'Ana Salon', 'Pilates Stüdyosu' => 'Pilates Stüdyosu', 'Kardiyo Alanı' => 'Kardiyo Alanı', 'Tesis' => 'Tesis',
            )),
            'image_alt'     => array('label' => 'Görsel Alt Metni', 'type' => 'text'),
        ),
        'ef_amenity' => array(
            'subtitle'     => array('label' => 'Kısa Başlık', 'type' => 'text'),
            'location'     => array('label' => 'Konum / Kat', 'type' => 'text'),
            'hours'        => array('label' => 'Kullanım Saatleri', 'type' => 'text'),
            'capacity'     => array('label' => 'Kapasite', 'type' => 'text'),
            'price'        => array('label' => 'Ücret / Koşul', 'type' => 'text', 'help' => 'Örn. "Üyeler için ücretsiz"'),
            'features'     => array('label' => 'Detaylı Özellikler', 'type' => 'repeater', 'fields' => array(
                'text' => array('label' => 'Özellik', 'type' => 'text'),
            )),
            'rules'        => array('label' => 'Kullanım Kuralları', 'type' => 'repeater', 'fields' => array(
                'text' => array('label' => 'Kural', 'type' => 'text'),
            )),
            'accessibility'=> array('label' => 'Erişilebilirlik', 'type' => 'textarea'),
            'reservation'  => array('label' => 'Rezervasyon / Kullanım Bilgisi', 'type' => 'textarea'),
            'gallery'      => array('label' => 'Galeri', 'type' => 'gallery', 'help' => 'Galeriyi Düzenle düğmesiyle medya kütüphanesinden fotoğraf seçin, sürükleyerek sıralayın.'),
            'related_facility' => array('label' => 'İlgili Salon', 'type' => 'facility'),
            'image_alt'    => array('label' => 'Görsel Alt Metni', 'type' => 'text'),
        ),
        'ef_testimonial' => array(
            'role'      => array('label' => 'Ünvan / Meslek', 'type' => 'text'),
            'rating'    => array('label' => 'Puan (1-5)', 'type' => 'number'),
            'photo_alt' => array('label' => 'Fotoğraf Alt Metni', 'type' => 'text'),
            'gallery'   => array('label' => 'Galeri', 'type' => 'gallery', 'help' => 'Yorum fotoğrafları için çoklu görsel ekleyin.'),
        ),
        'ef_faq' => array(
            'category' => array('label' => 'Kategori', 'type' => 'text'),
        ),
        'ef_membership_plan' => array(
            'price'    => array('label' => 'Fiyat (₺)', 'type' => 'number'),
            'duration' => array('label' => 'Süre', 'type' => 'text'),
            'benefits' => array('label' => 'Avantajlar', 'type' => 'repeater', 'fields' => array(
                'text' => array('label' => 'Avantaj', 'type' => 'text'),
            )),
            'featured' => array('label' => 'En popüler plan', 'type' => 'checkbox'),
            'gallery'  => array('label' => 'Galeri', 'type' => 'gallery', 'help' => 'Plan fotoğrafları için çoklu görsel ekleyin.'),
            'order'    => array('label' => 'Sıralama', 'type' => 'number'),
        ),
    );
}

/**
 * Meta kutularını kaydeder.
 */
function ef_add_meta_boxes()
{
    foreach (array_keys(ef_get_meta_definitions()) as $post_type) {
        add_meta_box(
            'ef_meta_box',
            'Elite Fitness Bilgileri',
            'ef_render_meta_box',
            $post_type,
            'normal',
            'high'
        );
    }
}

/**
 * Meta kutusu içeriği.
 */
function ef_render_meta_box($post)
{
    wp_nonce_field('ef_meta_save', 'ef_meta_nonce');
    $definitions = ef_get_meta_definitions();
    $fields = isset($definitions[$post->post_type]) ? $definitions[$post->post_type] : array();

    echo '<div class="ef-meta-grid">';
    foreach ($fields as $key => $field) {
        ef_render_meta_field($key, $field, ef_get_meta($key, $post->ID), $post->ID);
    }
    echo '</div>';
}

/**
 * Tek bir meta alanını çıktılar.
 */
function ef_render_meta_field($key, $field, $value, $post_id)
{
    $name = 'ef_meta[' . $key . ']';
    $id = 'ef_field_' . $key;
    echo '<div class="ef-meta-field"><label for="' . esc_attr($id) . '"><strong>' . esc_html($field['label']) . '</strong></label><br>';

    switch ($field['type']) {
        case 'textarea':
            echo '<textarea id="' . esc_attr($id) . '" name="' . esc_attr($name) . '" rows="4" class="widefat">' . esc_textarea($value) . '</textarea>';
            break;
        case 'number':
            echo '<input type="number" id="' . esc_attr($id) . '" name="' . esc_attr($name) . '" value="' . esc_attr($value) . '" class="small-text">';
            break;
        case 'time':
            echo '<input type="time" id="' . esc_attr($id) . '" name="' . esc_attr($name) . '" value="' . esc_attr($value) . '">';
            break;
        case 'checkbox':
            echo '<input type="hidden" name="' . esc_attr($name) . '" value="0">';
            echo '<input type="checkbox" id="' . esc_attr($id) . '" name="' . esc_attr($name) . '" value="1"' . checked($value, '1', false) . '>';
            break;
        case 'select':
            echo '<select id="' . esc_attr($id) . '" name="' . esc_attr($name) . '">';
            foreach ($field['options'] as $val => $label) {
                echo '<option value="' . esc_attr($val) . '"' . selected($value, $val, false) . '>' . esc_html($label) . '</option>';
            }
            echo '</select>';
            break;
        case 'trainer':
            echo '<select id="' . esc_attr($id) . '" name="' . esc_attr($name) . '"><option value="">— Seçiniz —</option>';
            $trainers = get_posts(array('post_type' => 'ef_trainer', 'posts_per_page' => -1, 'orderby' => 'title', 'order' => 'ASC'));
            foreach ($trainers as $trainer) {
                echo '<option value="' . esc_attr($trainer->ID) . '"' . selected($value, $trainer->ID, false) . '>' . esc_html($trainer->post_title) . '</option>';
            }
            echo '</select>';
            break;
        case 'facility':
            echo '<select id="' . esc_attr($id) . '" name="' . esc_attr($name) . '"><option value="">— Seçiniz —</option>';
            $facilities = get_posts(array('post_type' => 'ef_facility', 'posts_per_page' => -1, 'orderby' => 'title', 'order' => 'ASC'));
            foreach ($facilities as $facility) {
                echo '<option value="' . esc_attr($facility->ID) . '"' . selected($value, $facility->ID, false) . '>' . esc_html($facility->post_title) . '</option>';
            }
            echo '</select>';
            break;
        case 'gallery':
            $ids = array_filter(array_map('absint', explode(',', (string) $value)));
            $ids = array_values(array_filter($ids, function ($attachment_id) {
                return wp_attachment_is_image($attachment_id);
            }));
            echo '<input type="hidden" id="' . esc_attr($id) . '" name="' . esc_attr($name) . '" class="ef-gallery-input" value="' . esc_attr(implode(',', $ids)) . '">';
            echo '<div class="ef-gallery-actions">';
            echo '<button type="button" class="button ef-gallery-picker">Galeriyi Düzenle</button>';
            echo '<label class="button" for="' . esc_attr($id) . '-files">Dosya Yükle (çoklu)</label>';
            echo '<input type="file" id="' . esc_attr($id) . '-files" class="ef-gallery-files" data-post="' . esc_attr($post_id) . '" accept="image/*" multiple>';
            echo '</div>';
            echo '<ul class="ef-gallery-previews">';
            foreach ($ids as $attachment_id) {
                echo '<li data-id="' . esc_attr($attachment_id) . '">'
                    . wp_get_attachment_image($attachment_id, 'thumbnail')
                    . '<button type="button" class="ef-gallery-remove" aria-label="Görseli kaldır">×</button></li>';
            }
            echo '</ul>';
            break;
        case 'image':
            echo '<input type="hidden" id="' . esc_attr($id) . '" name="' . esc_attr($name) . '" value="' . esc_attr($value) . '">';
            echo '<button type="button" class="button ef-media-picker">Medya Kütüphanesinden Seç</button>';
            if ($value) {
                echo '<span class="ef-media-preview">' . wp_get_attachment_image((int) $value, 'thumbnail') . '</span>';
            }
            break;
        case 'repeater':
            ef_render_repeater($key, $field, $value);
            break;
        default:
            echo '<input type="text" id="' . esc_attr($id) . '" name="' . esc_attr($name) . '" value="' . esc_attr($value) . '" class="widefat">';
    }
    if (!empty($field['help'])) {
        echo '<small class="ef-field-help">' . esc_html($field['help']) . '</small>';
    }
    echo '</div>';
}

/**
 * Tekrarlayan alan grubunu çıktılar.
 */
function ef_render_repeater($key, $field, $rows)
{
    if (!is_array($rows)) {
        $rows = array();
    }
    echo '<div class="ef-repeater" data-key="' . esc_attr($key) . '">';
    echo '<div class="ef-repeater-rows">';
    foreach ($rows as $index => $row) {
        ef_render_repeater_row($key, $field, $row, (int) $index);
    }
    echo '</div>';
    echo '<template class="ef-repeater-template">';
    ef_render_repeater_row($key, $field, array(), '__INDEX__');
    echo '</template>';
    echo '<button type="button" class="button ef-repeater-add">Satır Ekle</button>';
    echo '</div>';
}

/**
 * Tekrarlayan alanın bir satırı.
 */
function ef_render_repeater_row($key, $field, $row, $index)
{
    if (!is_array($row)) {
        $row = array();
    }
    echo '<div class="ef-repeater-row" data-index="' . esc_attr((string) $index) . '">';
    foreach ($field['fields'] as $sub_key => $sub_field) {
        $name = 'ef_repeater[' . $key . '][' . $index . '][' . $sub_key . ']';
        $value = isset($row[$sub_key]) ? $row[$sub_key] : '';
        echo '<label>' . esc_html($sub_field['label']) . '<br>';
        if ('select' === $sub_field['type']) {
            echo '<select name="' . esc_attr($name) . '">';
            foreach ($sub_field['options'] as $val => $label) {
                echo '<option value="' . esc_attr($val) . '"' . selected($value, $val, false) . '>' . esc_html($label) . '</option>';
            }
            echo '</select>';
        } else {
            $type = in_array($sub_field['type'], array('text', 'number', 'time'), true) ? $sub_field['type'] : 'text';
            echo '<input type="' . esc_attr($type) . '" name="' . esc_attr($name) . '" value="' . esc_attr($value) . '">';
        }
        echo '</label>';
    }
    echo '<div class="ef-repeater-controls">';
    echo '<button type="button" class="button ef-repeater-up" aria-label="Satırı yukarı taşı">↑</button>';
    echo '<button type="button" class="button ef-repeater-down" aria-label="Satırı aşağı taşı">↓</button>';
    echo '<button type="button" class="button ef-repeater-remove" aria-label="Satırı kaldır">×</button>';
    echo '</div>';
    echo '</div>';
}

/**
 * Yönetim paneli varlıkları (repeater, medya seçici, listeler).
 */
function ef_admin_assets($hook)
{
    wp_enqueue_style('ef-admin', EF_CORE_URL . 'assets/admin.css', array(), EF_CORE_VERSION);
    wp_enqueue_script('jquery-ui-sortable');
    wp_enqueue_script('ef-admin', EF_CORE_URL . 'assets/admin.js', array('jquery', 'jquery-ui-sortable'), EF_CORE_VERSION, true);
    wp_localize_script('ef-admin', 'efAdmin', array(
        'ajaxUrl' => admin_url('admin-ajax.php'),
        'nonce'   => wp_create_nonce('ef_gallery_upload'),
    ));
}

/**
 * Meta veriyi okur.
 */
function ef_get_meta($key, $post_id = null)
{
    $post_id = $post_id ? $post_id : get_the_ID();
    if (!$post_id) {
        return '';
    }
    $value = get_post_meta($post_id, '_ef_' . $key, true);
    return false === $value ? '' : $value;
}

/**
 * JSON olarak saklanan tekrarlayan alanı dizi olarak okur.
 */
function ef_get_repeater($key, $post_id = null)
{
    $raw = ef_get_meta($key, $post_id);
    if (!$raw) {
        return array();
    }
    $decoded = json_decode($raw, true);
    if (!is_array($decoded)) {
        return array();
    }
    foreach ($decoded as &$row) {
        if (!is_array($row)) { continue; }
        foreach ($row as &$value) {
            $value = ef_repair_unicode_string($value);
        }
        unset($value);
    }
    unset($row);
    return $decoded;
}

/**
 * Bozulmuş uXXXX dizilerini gerçek Türkçe karaktere çevirir (okuma savunması).
 */
function ef_repair_unicode_string($value)
{
    if (!is_string($value)) {
        return $value;
    }
    return preg_replace_callback('/(?<!\\\\)u([0-9a-f]{4})/i', function ($match) {
        $decoded = json_decode('"\\u' . $match[1] . '"');
        return is_string($decoded) ? $decoded : $match[0];
    }, $value);
}

/**
 * POST verisini doğrulayıp saklar.
 */
function ef_save_post_meta($post_id)
{
    if (!isset($_POST['ef_meta_nonce']) || !wp_verify_nonce(sanitize_text_field(wp_unslash($_POST['ef_meta_nonce'])), 'ef_meta_save')) {
        return;
    }
    if (defined('DOING_AUTOSAVE') && DOING_AUTOSAVE) {
        return;
    }
    if (!current_user_can('edit_post', $post_id)) {
        return;
    }

    $definitions = ef_get_meta_definitions();
    $post_type = get_post_type($post_id);
    if (!isset($definitions[$post_type])) {
        return;
    }

    foreach ($definitions[$post_type] as $key => $field) {
        if ('repeater' === $field['type']) {
            // Blok editörü bazı meta kutularını göndermeyebilir; eksik alanı sıfırlama.
            if (!isset($_POST['ef_repeater']) || !array_key_exists($key, $_POST['ef_repeater'])) {
                continue;
            }
            $rows = isset($_POST['ef_repeater'][$key]) && is_array($_POST['ef_repeater'][$key]) ? wp_unslash($_POST['ef_repeater'][$key]) : array();
            $clean = array();
            foreach ($rows as $row) {
                if (!is_array($row)) {
                    continue;
                }
                $clean_row = array();
                foreach ($field['fields'] as $sub_key => $sub_field) {
                    $raw = isset($row[$sub_key]) ? $row[$sub_key] : '';
                    if ('time' === $sub_field['type']) {
                        $value = sanitize_text_field($raw);
                        $clean_row[$sub_key] = preg_match('/^([01][0-9]|2[0-3]):[0-5][0-9]$/', $value) ? $value : '';
                    } elseif ('number' === $sub_field['type']) {
                        $clean_row[$sub_key] = absint($raw);
                    } else {
                        $clean_row[$sub_key] = sanitize_text_field($raw);
                    }
                }
                if (array_filter($clean_row)) {
                    $clean[] = $clean_row;
                }
            }
            update_post_meta($post_id, '_ef_' . $key, wp_json_encode($clean, JSON_UNESCAPED_UNICODE));
            continue;
        }

        if (!isset($_POST['ef_meta']) || !array_key_exists($key, $_POST['ef_meta'])) {
            continue;
        }
        $raw = wp_unslash($_POST['ef_meta'][$key]);
        if ('checkbox' === $field['type']) {
            $value = '1' === $raw ? '1' : '0';
        } elseif ('number' === $field['type']) {
            $value = absint($raw);
        } elseif ('textarea' === $field['type']) {
            $value = sanitize_textarea_field($raw);
        } elseif ('gallery' === $field['type']) {
            $value = function_exists('ef_sanitize_gallery_ids') ? ef_sanitize_gallery_ids($raw) : implode(',', array_filter(array_map('absint', explode(',', (string) $raw))));
        } elseif ('image' === $field['type']) {
            $value = absint($raw);
        } else {
            $value = sanitize_text_field($raw);
        }
        update_post_meta($post_id, '_ef_' . $key, $value);
    }
}
