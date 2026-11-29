<?php
$hero_image = ef_theme_option('ef_hero_image', '');
if (!$hero_image) {
    $hero_image = content_url('/uploads/elite-fitness/hero-gym.jpg');
}
$button_1_url = ef_theme_option('ef_hero_button_1_url', '');
$button_2_url = ef_theme_option('ef_hero_button_2_url', '');
if (!$button_1_url) { $button_1_url = ef_page_url('pt-antrenorlerimiz'); }
if (!$button_2_url) { $button_2_url = ef_page_url('online-randevu'); }
?>

<div class="ef-hero">
    <div class="ef-hero-media">
        <img class="ef-hero-image" src="<?php echo esc_url($hero_image); ?>" alt="" aria-hidden="true">
    </div>
    <div class="ef-hero-overlay"></div>
    <div class="ef-container ef-hero-inner">
        <p class="ef-eyebrow ef-hero-anim ef-hero-anim-1">Elite Fitness Club — Güç, Disiplin, Dönüşüm</p>
        <h1 class="ef-hero-title ef-hero-anim ef-hero-anim-2"><?php echo esc_html(ef_theme_option('ef_hero_title', 'Gücünü Keşfet, Sınırlarını Aş.')); ?></h1>
        <p class="ef-hero-subtitle ef-hero-anim ef-hero-anim-3"><?php echo esc_html(ef_theme_option('ef_hero_subtitle')); ?></p>
        <div class="ef-hero-actions ef-hero-anim ef-hero-anim-4">
            <a class="ef-button ef-button-primary" href="<?php echo esc_url($button_1_url); ?>"><?php echo esc_html(ef_theme_option('ef_hero_button_1', 'Antrenörlerimizi Keşfet')); ?></a>
            <a class="ef-button ef-button-outline" href="<?php echo esc_url($button_2_url); ?>"><?php echo esc_html(ef_theme_option('ef_hero_button_2', 'Hemen Randevu Al')); ?></a>
        </div>
        <div class="ef-hero-note ef-hero-anim ef-hero-anim-5" aria-hidden="true"><span></span> Sertifikalı eğitmenler · Kişisel programlar · Modern tesisler</div>
    </div>
    <button class="ef-scroll-cue" type="button" aria-label="Keşfet — sonraki bölüme kaydır">
        <span class="ef-scroll-cue-line" aria-hidden="true"></span>
        <span class="ef-scroll-cue-text">Keşfet</span>
    </button>
</div>
