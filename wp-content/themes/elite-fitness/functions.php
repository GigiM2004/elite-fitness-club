<?php
/**
 * Elite Fitness tema bootstrap.
 */

if (!defined('ABSPATH')) {
    exit;
}

define('EF_THEME_VERSION', '1.1.8');
define('EF_THEME_PATH', get_template_directory());
define('EF_THEME_URL', get_template_directory_uri());

require_once EF_THEME_PATH . '/inc/helpers.php';
require_once EF_THEME_PATH . '/inc/enqueue.php';
require_once EF_THEME_PATH . '/inc/customizer.php';

add_action('after_setup_theme', 'ef_theme_setup');

/**
 * Tema destekleri, menü konumları ve varsayılan menü atamaları.
 */
function ef_theme_setup()
{
    load_theme_textdomain('elite-fitness', EF_THEME_PATH . '/languages');

    add_theme_support('title-tag');
    add_theme_support('post-thumbnails');
    add_theme_support('automatic-feed-links');
    add_theme_support('responsive-embeds');
    add_theme_support('align-wide');
    add_theme_support('html5', array('search-form', 'comment-form', 'comment-list', 'gallery', 'caption', 'style', 'script'));
    add_theme_support('custom-logo', array(
        'height'      => 56,
        'width'       => 220,
        'flex-height' => true,
        'flex-width'  => true,
    ));

    add_image_size('ef-hero', 1920, 900, true);
    add_image_size('ef-card', 800, 600, true);
    add_image_size('ef-portrait', 600, 750, true);

    ef_register_nav_menus();
    ef_assign_default_menu_locations();
}

/**
 * Menü konumlarını kaydeder.
 */
function ef_register_nav_menus()
{
    register_nav_menus(array(
        'primary' => 'Ana Menü',
        'footer'  => 'Alt Menü',
        'mobile'  => 'Mobil Menü',
    ));
}

/**
 * Eklenti tarafından oluşturulan menüleri tema konumlarına bağlar.
 */
function ef_assign_default_menu_locations()
{
    $locations = get_theme_mod('nav_menu_locations', array());
    if (!is_array($locations)) {
        $locations = array();
    }

    $primary = (int) get_option('ef_primary_menu_id', 0);
    $footer = (int) get_option('ef_footer_menu_id', 0);

    if ($primary && empty($locations['primary'])) {
        $locations['primary'] = $primary;
    }
    if ($footer && empty($locations['footer'])) {
        $locations['footer'] = $footer;
    }

    set_theme_mod('nav_menu_locations', $locations);
}
