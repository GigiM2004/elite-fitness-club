<?php
/**
 * Tema yardımcı fonksiyonları.
 */

if (!defined('ABSPATH')) {
    exit;
}

/**
 * Customizer değerini okur; yoksa eklentinin varsayılan ayarlarına düşer.
 */
function ef_theme_option($key, $default = '')
{
    $value = get_theme_mod($key, null);
    if (null !== $value && '' !== $value) {
        return $value;
    }
    if (function_exists('ef_get_option')) {
        return ef_get_option($key, $default);
    }
    return $default;
}

/**
 * Güvenli metin çıktısı.
 */
function ef_esc($value)
{
    return esc_html((string) $value);
}

/**
 * Slug'a göre sayfa URL'si döndürür.
 */
function ef_page_url($slug)
{
    $page = get_page_by_path($slug, OBJECT, 'page');
    return $page ? get_permalink($page) : home_url('/');
}

/**
 * İçerik görselini doğru alt metinle çıktılar.
 */
function ef_card_image($post, $size = 'ef-card')
{
    $post_id = is_object($post) ? (int) $post->ID : absint($post);
    if (!$post_id || !has_post_thumbnail($post_id)) {
        // Yeni içerikte öne çıkan görsel unutulursa kart boş kalmasın.
        $fallback = content_url('/uploads/elite-fitness/gym-interior.jpg');
        echo '<img src="' . esc_url($fallback) . '" alt="' . esc_attr(is_object($post) ? get_the_title($post) : get_the_title($post_id)) . '" loading="lazy">';
        return;
    }
    $alt = function_exists('ef_get_meta') ? ef_get_meta('image_alt', $post_id) : '';
    if (!$alt) {
        $alt = function_exists('ef_get_meta') ? ef_get_meta('photo_alt', $post_id) : '';
    }
    if (!$alt) {
        $alt = get_the_title($post_id);
    }
    echo get_the_post_thumbnail($post_id, $size, array('alt' => $alt, 'loading' => 'lazy'));
}

/**
 * Flash hata mesajlarını çıktılar (form sayfalarında çağrılır).
 */
function ef_form_flash()
{
    static $flash = null;
    if (null === $flash) {
        $flash = function_exists('ef_get_flash') ? ef_get_flash('form') : null;
    }
    return $flash;
}

function ef_render_form_messages()
{
    $flash = ef_form_flash();
    if (!$flash || empty($flash['errors'])) {
        return;
    }
    echo '<div class="ef-form-error" role="alert"><ul>';
    foreach ($flash['errors'] as $error) {
        echo '<li>' . esc_html($error) . '</li>';
    }
    echo '</ul></div>';
}

/**
 * Flash verisindeki eski girdiyi döndürür.
 */
function ef_old_value($key, $default = '')
{
    $flash = ef_form_flash();
    $values = isset($flash['values']) && is_array($flash['values']) ? $flash['values'] : array();
    return isset($values[$key]) ? $values[$key] : $default;
}

/**
 * Bölüm başlığını Customizer'dan okur.
 */
function ef_section_text($slug, $part = 'title')
{
    $defaults = array(
        'hero' => array('Gücünü Keşfet, Sınırlarını Aş.', 'Uzman eğitmenler ve modern tesislerle hedeflerine ulaş.'),
    );
    $default = isset($defaults[$slug][$part === 'title' ? 0 : 1]) ? $defaults[$slug][$part === 'title' ? 0 : 1] : '';
    return ef_theme_option('ef_section_' . $slug . '_' . $part, $default);
}

/**
 * Customizer textarea değerini satırlara böler.
 */
function ef_option_lines($key, $default = '')
{
    $raw = (string) ef_theme_option($key, $default);
    return array_values(array_filter(array_map('trim', explode("\n", $raw))));
}

/**
 * Belirli kategorideki SSS kayıtlarını akordeon olarak çıktılar.
 */
function ef_render_faq_category($category)
{
    $query = new WP_Query(array(
        'post_type'      => 'ef_faq',
        'posts_per_page' => 20,
        'orderby'        => 'menu_order',
        'order'          => 'ASC',
        'meta_query'     => array(array('key' => '_ef_category', 'value' => $category, 'compare' => '=')),
    ));
    if (!$query->have_posts()) {
        return;
    }
    echo '<div class="ef-faq-list">';
    while ($query->have_posts()) {
        $query->the_post();
        echo '<details class="ef-faq-item"><summary>' . esc_html(get_the_title()) . '<span aria-hidden="true">+</span></summary>'
            . '<div class="ef-faq-answer">' . wp_kses_post(apply_filters('the_content', get_the_content())) . '</div></details>';
    }
    echo '</div>';
    wp_reset_postdata();
}

/**
 * İçeriğin galeri görsellerini ön yüzde çıktılar.
 */
function ef_render_post_gallery($post_id, $title = 'Galeri')
{
    $ids = ef_get_meta('gallery', $post_id);
    $ids = array_filter(array_map('absint', explode(',', (string) $ids)));
    $ids = array_values(array_filter($ids, function ($id) { return wp_attachment_is_image($id); }));
    if (!$ids) {
        return;
    }
    echo '<div class="ef-container"><section class="ef-post-gallery"><h2>' . esc_html($title) . '</h2><div class="ef-amenity-gallery">';
    foreach ($ids as $id) {
        echo wp_get_attachment_image($id, 'ef-card', false, array(
            'alt' => esc_attr(get_the_title($post_id) . ' galeri görseli'),
            'loading' => 'lazy',
        ));
    }
    echo '</div></section></div>';
}

/**
 * Mağaza / ödeme bağlantısı kutusu (Customizer'dan düzenlenir).
 */
function ef_render_payment_box()
{
    $url = ef_theme_option('market_payment_url', '');
    $label = ef_theme_option('market_payment_label', 'Mağazada Öde');
    $text = ef_theme_option('market_payment_text', 'Paket ve üyelik ödemelerin için güvenli mağaza bağlantımız.');
    echo '<div class="ef-payment" id="ef-payment">';
    echo '<div><h2>Ödeme ve Mağaza</h2><p>' . esc_html($text) . '</p></div>';
    if ($url) {
        echo '<a class="ef-button ef-button-primary" href="' . esc_url($url) . '" target="_blank" rel="noopener noreferrer">' . esc_html($label) . '</a>';
    } else {
        echo '<span class="ef-tag">Ödeme bağlantısı yönetici tarafından eklenecek</span>';
    }
    echo '</div>';
}

/**
 * Sayfalama bağlantılarını çıktılar.
 */
function ef_pagination()
{
    global $wp_query;
    $links = paginate_links(array(
        'total'   => isset($wp_query->max_num_pages) ? $wp_query->max_num_pages : 1,
        'current' => max(1, get_query_var('paged')),
        'type'    => 'list',
    ));
    if ($links) {
        echo '<nav class="ef-pagination" aria-label="Sayfalama">' . wp_kses_post($links) . '</nav>';
    }
}

/**
 * Ana sayfa bölüm listesini döndürür (Task 4'te genişletilecek).
 */
function ef_get_home_sections()
{
    $allowed = array('hero', 'individual', 'group', 'packages', 'trainers', 'facilities', 'stats', 'testimonials', 'cta');
    $raw = ef_theme_option('ef_home_sections', implode(',', $allowed));
    $parts = array_filter(array_map('trim', explode(',', (string) $raw)));
    return array_values(array_intersect($parts, $allowed));
}
