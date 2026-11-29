<?php
/**
 * Plugin Name: Elite Fitness Core
 * Plugin URI: https://localhost/proje
 * Description: ELITE FITNESS CLUB için içerik türleri, formlar ve yönetim altyapısı.
 * Version: 1.0.0
 * Author: Elite Fitness Club
 * Text Domain: elite-fitness
 */

if (!defined('ABSPATH')) {
    exit;
}

define('EF_CORE_VERSION', '1.1.4');
define('EF_CORE_PATH', plugin_dir_path(__FILE__));
define('EF_CORE_URL', plugin_dir_url(__FILE__));

require_once EF_CORE_PATH . 'includes/helpers.php';
require_once EF_CORE_PATH . 'includes/cpt.php';
require_once EF_CORE_PATH . 'includes/taxonomies.php';
require_once EF_CORE_PATH . 'includes/meta-boxes.php';
require_once EF_CORE_PATH . 'includes/install.php';
require_once EF_CORE_PATH . 'includes/seed.php';
require_once EF_CORE_PATH . 'includes/ajax.php';
require_once EF_CORE_PATH . 'includes/forms.php';
require_once EF_CORE_PATH . 'includes/booking.php';
require_once EF_CORE_PATH . 'includes/admin-pages.php';

register_activation_hook(__FILE__, 'ef_activate');

add_action('init', 'ef_register_post_types');
add_action('init', 'ef_register_taxonomies');
add_action('admin_enqueue_scripts', 'ef_admin_assets');
