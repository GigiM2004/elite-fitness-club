<?php
/**
 * Site başlığı.
 */
?>
<!DOCTYPE html>
<html <?php language_attributes(); ?>>
<head>
    <meta charset="<?php bloginfo('charset'); ?>">
    <meta name="viewport" content="width=device-width, initial-scale=1">
    <link rel="profile" href="https://gmpg.org/xfn/11">
    <meta name="description" content="<?php echo esc_attr(ef_theme_option('ef_meta_description', get_bloginfo('description'))); ?>">
    <?php wp_head(); ?>
</head>
<body <?php body_class(); ?>>
<?php wp_body_open(); ?>

<a class="ef-skip-link" href="#ef-main">İçeriğe geç</a>

<header class="ef-header" id="ef-header">
    <div class="ef-container ef-header-inner">
        <a class="ef-logo" href="<?php echo esc_url(home_url('/')); ?>" aria-label="EF ELITE FITNESS CLUB ana sayfa">
            <?php if (has_custom_logo()) : ?>
                <?php echo wp_get_attachment_image((int) get_theme_mod('custom_logo'), 'full', false, array('alt' => 'Elite Fitness Club logosu')); ?>
            <?php else : ?>
                <span class="ef-logo-mark" aria-hidden="true">EF</span>
                <span class="ef-logo-text">ELITE <strong>FITNESS</strong> CLUB</span>
            <?php endif; ?>
        </a>

        <button class="ef-menu-toggle" id="ef-menu-toggle" type="button" aria-expanded="false" aria-controls="ef-primary-menu" aria-label="Menüyü aç veya kapat">
            <span></span><span></span><span></span>
        </button>

        <?php
        wp_nav_menu(array(
            'theme_location' => 'primary',
            'menu_id'        => 'ef-primary-menu',
            'menu_class'     => 'ef-nav',
            'container'      => false,
            'fallback_cb'    => function () {
                echo '<ul class="ef-nav"><li><a href="' . esc_url(home_url('/')) . '">Ana Sayfa</a></li></ul>';
            },
        ));
        ?>
    </div>
</header>

<button class="ef-a11y-toggle" id="ef-a11y-toggle" type="button" aria-expanded="false" aria-controls="ef-a11y-panel" aria-label="♿ Erişilebilirlik ayarlarını aç veya kapat">♿</button>

<div class="ef-a11y-panel" id="ef-a11y-panel" hidden aria-labelledby="ef-a11y-title">
    <h2 id="ef-a11y-title">Erişilebilirlik Ayarları</h2>
    <div class="ef-a11y-row">
        <button type="button" data-a11y="font-up" aria-label="A+ yazı boyutunu büyüt">A+</button>
        <button type="button" data-a11y="font-down" aria-label="A− yazı boyutunu küçült">A−</button>
    </div>
    <div class="ef-a11y-row">
        <button type="button" data-a11y="contrast" aria-pressed="false">Yüksek Kontrast</button>
    </div>
    <div class="ef-a11y-row">
        <button type="button" data-a11y="grayscale" aria-pressed="false">Gri Ton</button>
    </div>
    <div class="ef-a11y-row">
        <button type="button" data-a11y="reset">Ayarları Sıfırla</button>
    </div>
</div>

<main id="ef-main" tabindex="-1">
