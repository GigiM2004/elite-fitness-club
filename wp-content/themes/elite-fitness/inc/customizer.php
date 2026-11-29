<?php
/**
 * WordPress Customizer — tüm site geneli içerik ve ayarlar.
 */

if (!defined('ABSPATH')) {
    exit;
}

if (!class_exists('WP_Customize_Control')) {
    require_once ABSPATH . WPINC . '/class-wp-customize-control.php';
}

add_action('customize_register', 'ef_customize_register');
add_action('customize_controls_enqueue_scripts', 'ef_customize_sortable_assets');

/**
 * Ana sayfa bölümleri için sürükle-bırak sıralama kontrolü.
 */
class EF_Customize_Sortable_Control extends WP_Customize_Control
{
    public $type = 'ef_sortable';
    public $choices = array();

    public function enqueue()
    {
        wp_enqueue_script('jquery-ui-sortable');
        wp_enqueue_script(
            'ef-customizer-sortable',
            EF_THEME_URL . '/assets/js/customizer.js',
            array('jquery', 'jquery-ui-sortable'),
            EF_THEME_VERSION,
            true
        );
        wp_enqueue_style('ef-customizer', EF_THEME_URL . '/assets/css/customizer.css', array(), EF_THEME_VERSION);
    }

    public function render_content()
    {
        $value = (string) $this->value();
        $selected = array_filter(array_map('trim', explode(',', $value)));
        $ordered = array_merge($selected, array_diff(array_keys($this->choices), $selected));
        echo '<span class="customize-control-title">' . esc_html($this->label) . '</span>';
        if (!empty($this->description)) {
            echo '<span class="description customize-control-description">' . esc_html($this->description) . '</span>';
        }
        echo '<ul class="ef-sortable-list">';
        foreach ($ordered as $slug) {
            if (!isset($this->choices[$slug])) { continue; }
            echo '<li data-slug="' . esc_attr($slug) . '"><span class="ef-sort-handle" aria-hidden="true">⠿</span>' . esc_html($this->choices[$slug]) . '</li>';
        }
        echo '</ul>';
        echo '<input type="hidden" ' . $this->get_link() . ' value="' . esc_attr(implode(',', $ordered)) . '">';
    }
}

/**
 * Özelleştirici varlıkları (yalnızca sortable kontrol için).
 */
function ef_customize_sortable_assets()
{
    wp_enqueue_script('jquery-ui-sortable');
}

/**
 * Elite Fitness panelini, bölümlerini ve kontrollerini kaydeder.
 */
function ef_customize_register($wp_customize)
{
    $wp_customize->add_panel('ef_settings', array(
        'title'       => 'Elite Fitness Ayarları',
        'description' => 'Site genelindeki tüm metinler, görseller, iletişim bilgileri ve ana sayfa düzeni buradan düzenlenir.',
        'priority'    => 10,
    ));

    $sections = array(
        'ef_hero'        => 'Hero Bölümü',
        'ef_about'       => 'Hakkımızda',
        'ef_individual'  => 'Bireysel Antrenman',
        'ef_group'       => 'Grup Antrenmanları',
        'ef_stats'       => 'İstatistikler',
        'ef_cta'         => 'Çağrı Merkezi (CTA)',
        'ef_contact'     => 'İletişim Bilgileri',
        'ef_social'      => 'Sosyal Medya',
        'ef_footer'      => 'Alt Bilgi',
        'ef_payment'     => 'Mağaza / Ödeme',
        'ef_seo'         => 'SEO',
        'ef_colors'      => 'Renkler',
        'ef_home_layout' => 'Ana Sayfa Düzeni',
    );

    foreach ($sections as $id => $title) {
        $wp_customize->add_section($id, array(
            'title'    => $title,
            'panel'    => 'ef_settings',
            'priority' => 20,
        ));
    }

    // Hero
    ef_customize_add_text($wp_customize, 'ef_hero_title', 'Ana Başlık', 'ef_hero', 'Gücünü Keşfet, Sınırlarını Aş.');
    ef_customize_add_text($wp_customize, 'ef_hero_subtitle', 'Açıklama', 'ef_hero', '', 'textarea');
    ef_customize_add_text($wp_customize, 'ef_hero_button_1', '1. Buton Etiketi', 'ef_hero', 'Antrenörlerimizi Keşfet');
    ef_customize_add_text($wp_customize, 'ef_hero_button_1_url', '1. Buton Bağlantısı', 'ef_hero', '', 'url');
    ef_customize_add_text($wp_customize, 'ef_hero_button_2', '2. Buton Etiketi', 'ef_hero', 'Hemen Randevu Al');
    ef_customize_add_text($wp_customize, 'ef_hero_button_2_url', '2. Buton Bağlantısı', 'ef_hero', '', 'url');

    $wp_customize->add_setting('ef_hero_image', array(
        'default'           => '',
        'sanitize_callback' => 'esc_url_raw',
        'transport'         => 'refresh',
    ));
    $wp_customize->add_control(new WP_Customize_Image_Control($wp_customize, 'ef_hero_image', array(
        'label'    => 'Hero Arka Plan Görseli',
        'section'  => 'ef_hero',
        'settings' => 'ef_hero_image',
    )));

    // Bireysel antrenman
    ef_customize_add_text($wp_customize, 'ef_individual_intro', 'Tanıtım Yazısı', 'ef_individual', '', 'textarea');
    ef_customize_add_text($wp_customize, 'ef_individual_objectives', 'Antrenman Hedefleri (her satıra bir tane)', 'ef_individual', '', 'textarea');
    ef_customize_add_text($wp_customize, 'ef_individual_plan_steps', 'Program Adımları (her satıra bir tane)', 'ef_individual', '', 'textarea');
    $wp_customize->add_setting('ef_individual_image', array(
        'default'           => '',
        'sanitize_callback' => 'esc_url_raw',
        'transport'         => 'refresh',
    ));
    $wp_customize->add_control(new WP_Customize_Image_Control($wp_customize, 'ef_individual_image', array(
        'label'    => 'Bireysel Antrenman Görseli',
        'section'  => 'ef_individual',
        'settings' => 'ef_individual_image',
    )));

    // Hakkımızda
    ef_customize_add_text($wp_customize, 'ef_about_story', 'Hikâyemiz', 'ef_about', '', 'textarea');
    ef_customize_add_text($wp_customize, 'ef_about_mission', 'Misyonumuz', 'ef_about', '', 'textarea');
    ef_customize_add_text($wp_customize, 'ef_about_vision', 'Vizyonumuz', 'ef_about', '', 'textarea');
    ef_customize_add_text($wp_customize, 'ef_about_values', 'Değerlerimiz (her satıra bir madde)', 'ef_about', '', 'textarea');
    ef_customize_add_text($wp_customize, 'ef_about_process', 'Nasıl Çalışıyoruz? (her satıra bir adım)', 'ef_about', '', 'textarea');
    $wp_customize->add_setting('ef_about_image', array(
        'default'           => '',
        'sanitize_callback' => 'esc_url_raw',
        'transport'         => 'refresh',
    ));
    $wp_customize->add_control(new WP_Customize_Image_Control($wp_customize, 'ef_about_image', array(
        'label'    => 'Hakkımızda Görseli',
        'section'  => 'ef_about',
        'settings' => 'ef_about_image',
    )));

    // Bireysel antrenman — açıklayıcı bilgiler
    ef_customize_add_text($wp_customize, 'ef_individual_what', 'Bireysel Antrenman Nedir?', 'ef_individual', '', 'textarea');
    ef_customize_add_text($wp_customize, 'ef_individual_who', 'Kimler İçin Uygundur?', 'ef_individual', '', 'textarea');
    ef_customize_add_text($wp_customize, 'ef_individual_first', 'İlk Seansta Ne Olur?', 'ef_individual', '', 'textarea');
    ef_customize_add_text($wp_customize, 'ef_individual_flow', 'Seans Akışı (her satıra bir adım)', 'ef_individual', '', 'textarea');

    // Grup antrenmanları — açıklayıcı bilgiler
    ef_customize_add_text($wp_customize, 'ef_group_what', 'Grup Antrenmanı Nedir?', 'ef_group', '', 'textarea');
    ef_customize_add_text($wp_customize, 'ef_group_levels', 'Seviye Açıklamaları (her satıra bir seviye)', 'ef_group', '', 'textarea');
    ef_customize_add_text($wp_customize, 'ef_group_prepare', 'Derse Hazırlık (her satıra bir madde)', 'ef_group', '', 'textarea');
    ef_customize_add_text($wp_customize, 'ef_group_flow', 'Ders Akışı (her satıra bir adım)', 'ef_group', '', 'textarea');
    ef_customize_add_text($wp_customize, 'ef_group_benefits', 'Grup Antrenmanının Faydaları (her satıra bir madde)', 'ef_group', '', 'textarea');

    // İstatistikler
    $stats = array(
        '1' => array('15+', 'Yıllık Deneyim'),
        '2' => array('24', 'Uzman Antrenör'),
        '3' => array('6.500+', 'Mutlu Üye'),
        '4' => array('98%', 'Başarı Oranı'),
    );
    foreach ($stats as $i => $values) {
        ef_customize_add_text($wp_customize, 'ef_stat_' . $i . '_number', 'İstatistik ' . $i . ' — Sayı', 'ef_stats', $values[0]);
        ef_customize_add_text($wp_customize, 'ef_stat_' . $i . '_label', 'İstatistik ' . $i . ' — Etiket', 'ef_stats', $values[1]);
    }

    // CTA
    ef_customize_add_text($wp_customize, 'ef_cta_title', 'CTA Başlığı', 'ef_cta', 'İlk Adımı At. Güçlenmeye Bugün Başla.');
    ef_customize_add_text($wp_customize, 'ef_cta_text', 'CTA Açıklaması', 'ef_cta', '', 'textarea');
    ef_customize_add_text($wp_customize, 'ef_cta_button', 'CTA Buton Etiketi', 'ef_cta', 'Hemen Randevu Al');
    ef_customize_add_text($wp_customize, 'ef_cta_button_url', 'CTA Buton Bağlantısı', 'ef_cta', '', 'url');

    // İletişim
    ef_customize_add_text($wp_customize, 'contact_address', 'Adres', 'ef_contact', 'Atatürk Caddesi No: 128, Kadıköy / İstanbul', 'textarea');
    ef_customize_add_text($wp_customize, 'contact_phone', 'Telefon', 'ef_contact', '+90 216 555 01 01');
    ef_customize_add_text($wp_customize, 'contact_email', 'E-posta', 'ef_contact', 'info@elitefitnessclub.com', 'email');
    ef_customize_add_text($wp_customize, 'contact_hours', 'Çalışma Saatleri', 'ef_contact', 'Pazartesi – Pazar / 06:00 – 23:00');
    ef_customize_add_text($wp_customize, 'contact_map', 'Harita Bağlantısı', 'ef_contact', 'https://www.google.com/maps?q=Kadikoy%20Istanbul', 'url');

    // Sosyal medya
    ef_customize_add_text($wp_customize, 'social_instagram', 'Instagram', 'ef_social', 'https://instagram.com/elitefitnessclub', 'url');
    ef_customize_add_text($wp_customize, 'social_youtube', 'YouTube', 'ef_social', 'https://youtube.com/@elitefitnessclub', 'url');
    ef_customize_add_text($wp_customize, 'social_facebook', 'Facebook', 'ef_social', 'https://facebook.com/elitefitnessclub', 'url');

    // Footer
    ef_customize_add_text($wp_customize, 'footer_text', 'Kısa Açıklama', 'ef_footer', 'Gücünü keşfet, sınırlarını aş.', 'textarea');
    ef_customize_add_text($wp_customize, 'copyright', 'Telif Hakkı', 'ef_footer', '© 2026 Elite Fitness Club. Tüm hakları saklıdır.');

    // Mağaza / Ödeme
    ef_customize_add_text($wp_customize, 'market_payment_url', 'Mağaza / Ödeme Bağlantısı', 'ef_payment', '', 'url');
    ef_customize_add_text($wp_customize, 'market_payment_label', 'Bağlantı Etiketi', 'ef_payment', 'Mağazada Öde');
    ef_customize_add_text($wp_customize, 'market_payment_text', 'Açıklama', 'ef_payment', 'Paket ve üyelik ödemelerin için güvenli mağaza bağlantımız.', 'textarea');

    // SEO
    ef_customize_add_text($wp_customize, 'ef_meta_description', 'Meta Açıklama', 'ef_seo', '', 'textarea');

    // Renkler
    $wp_customize->add_setting('ef_accent_color', array(
        'default'           => '#E50935',
        'sanitize_callback' => 'sanitize_hex_color',
        'transport'         => 'refresh',
    ));
    $wp_customize->add_control(new WP_Customize_Color_Control($wp_customize, 'ef_accent_color', array(
        'label'    => 'Vurgu Rengi',
        'section'  => 'ef_colors',
        'settings' => 'ef_accent_color',
    )));

    // Ana sayfa düzeni
    $sections_list = array(
        'hero'        => 'Hero',
        'individual'  => 'Bireysel Antrenman',
        'group'       => 'Grup Antrenmanları',
        'packages'    => 'PT Paketleri',
        'trainers'    => 'Antrenörler',
        'facilities'  => 'Tesisler',
        'stats'       => 'İstatistikler',
        'testimonials'=> 'Yorumlar',
        'cta'         => 'CTA',
    );

    $wp_customize->add_setting('ef_home_sections', array(
        'default'           => 'hero,individual,group,packages,trainers,facilities,stats,testimonials,cta',
        'sanitize_callback' => 'sanitize_text_field',
        'transport'         => 'refresh',
    ));
    $wp_customize->add_control(new EF_Customize_Sortable_Control($wp_customize, 'ef_home_sections', array(
        'label'       => 'Bölüm Sırası (sürükle-bırak)',
        'description' => 'Satırları sürükleyerek ana sayfa bölümlerinin sırasını değiştirin. Görünürlüğü aşağıdaki kutulardan ayarlayın.',
        'section'     => 'ef_home_layout',
        'settings'    => 'ef_home_sections',
        'choices'     => $sections_list,
    )));

    $section_defaults = array(
        'hero'        => array('Gücünü Keşfet, Sınırlarını Aş.', 'Uzman eğitmenler ve modern tesislerle hedeflerine ulaş.'),
        'individual'  => array('Bireysel Antrenman', 'Tamamen sana özel hazırlanan programlarla hedefe odaklan.'),
        'group'       => array('Grup Antrenmanları', 'Enerjik dersler, uzman eğitmenler ve güçlü bir topluluk.'),
        'packages'    => array('PT Paketleri', 'İhtiyacına uygun paketi seç, ilerlemeyi birlikte takip edelim.'),
        'trainers'    => array('Antrenörlerimiz', 'Alanlarında uzman, sertifikalı eğitmenlerimizle tanış.'),
        'facilities'  => array('Tesislerimiz', 'Antrenmanını konforlu hale getiren modern alanlar.'),
        'stats'       => array('Rakamlarla Elite', 'Yılların deneyimi ve binlerce başarı hikâyesi.'),
        'testimonials'=> array('Üyelerimiz Ne Diyor?', 'Gerçek deneyimler, gerçek dönüşümler.'),
        'cta'         => array('İlk Adımı At. Güçlenmeye Bugün Başla.', 'Ücretsiz değerlendirme görüşmesi için hemen randevu al.'),
    );
    foreach ($section_defaults as $slug => $texts) {
        ef_customize_add_text($wp_customize, 'ef_section_' . $slug . '_title', $sections_list[$slug] . ' — Başlık', 'ef_home_layout', $texts[0]);
        ef_customize_add_text($wp_customize, 'ef_section_' . $slug . '_subtitle', $sections_list[$slug] . ' — Açıklama', 'ef_home_layout', $texts[1], 'textarea');
    }

    foreach ($sections_list as $slug => $label) {
        $setting = 'ef_show_' . $slug;
        $wp_customize->add_setting($setting, array(
            'default'           => true,
            'sanitize_callback' => 'rest_sanitize_boolean',
            'transport'         => 'refresh',
        ));
        $wp_customize->add_control($setting, array(
            'label'    => $label . ' bölümünü göster',
            'section'  => 'ef_home_layout',
            'type'     => 'checkbox',
            'settings' => $setting,
        ));
    }
}

/**
 * Customizer metin kontrolü ekler.
 */
function ef_customize_add_text($wp_customize, $id, $label, $section, $default = '', $type = 'text')
{
    $defaults = function_exists('ef_get_option') ? ef_get_option($id, $default) : $default;

    $sanitize = 'sanitize_text_field';
    if ('textarea' === $type) {
        $sanitize = 'sanitize_textarea_field';
    } elseif (in_array($type, array('url', 'email'), true)) {
        $sanitize = 'esc_url_raw';
    }

    $wp_customize->add_setting($id, array(
        'default'           => $defaults,
        'sanitize_callback' => $sanitize,
        'transport'         => 'refresh',
    ));
    $wp_customize->add_control($id, array(
        'label'    => $label,
        'section'  => $section,
        'type'     => $type,
        'settings' => $id,
    ));
}
