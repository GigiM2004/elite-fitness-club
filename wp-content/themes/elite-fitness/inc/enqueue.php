<?php
/**
 * Varlık (asset) yükleme.
 */

if (!defined('ABSPATH')) {
    exit;
}

add_action('wp_enqueue_scripts', 'ef_enqueue_assets');

/**
 * Tema CSS/JS dosyalarını yükler.
 */
function ef_enqueue_assets()
{
    wp_enqueue_style(
        'elite-fitness-main',
        EF_THEME_URL . '/assets/css/main.css',
        array(),
        EF_THEME_VERSION,
        'all'
    );

    wp_enqueue_script(
        'elite-fitness-main',
        EF_THEME_URL . '/assets/js/main.js',
        array(),
        EF_THEME_VERSION,
        true
    );

    $accent = sanitize_hex_color(ef_theme_option('ef_accent_color', '#E50935'));
    if ($accent) {
        wp_add_inline_style('elite-fitness-main', ':root{--ef-accent:' . $accent . ';}');
    }

    wp_localize_script('elite-fitness-main', 'efAjax', array(
        'ajaxUrl' => admin_url('admin-ajax.php'),
        'nonce'   => wp_create_nonce('ef_ajax_nonce'),
    ));
}
