<?php
/**
 * Ana sayfa — bölümler Customizer sırasına göre render edilir.
 */
get_header();

$sections = ef_get_home_sections();
foreach ($sections as $slug) {
    if (!get_theme_mod('ef_show_' . $slug, true)) {
        continue;
    }
    $template = 'template-parts/' . sanitize_key($slug);
    if (!locate_template($template . '.php')) {
        continue;
    }
    echo '<section class="ef-section ef-section-' . esc_attr($slug) . '" data-ef-section="' . esc_attr($slug) . '">';
    get_template_part($template);
    echo '</section>';
}

get_footer();
