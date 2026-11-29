<?php
/**
 * Template Name: Hakkımızda
 * Kulüp kimliği, hikâye, misyon/vizyon, değerler, tesis ve ekip.
 */
get_header();

$page = get_queried_object();
$about_image = ef_theme_option('ef_about_image', '');
if (!$about_image) {
    $about_image = content_url('/uploads/elite-fitness/gym-interior.jpg');
}
$values = ef_option_lines('ef_about_values');
$process = ef_option_lines('ef_about_process');
$trainers = ef_get_trainers(array('posts_per_page' => 6));
$facilities = ef_get_facilities(array('posts_per_page' => 4));
$stat_defaults = array(
    1 => array('15+', 'Yıllık Deneyim'),
    2 => array('24', 'Uzman Antrenör'),
    3 => array('6.500+', 'Mutlu Üye'),
    4 => array('98%', 'Başarı Oranı'),
);
?>

<section class="ef-about-hero" aria-label="Hakkımızda tanıtımı">
    <img class="ef-about-hero-img" src="<?php echo esc_url($about_image); ?>" alt="Elite Fitness Club antrenman salonu" >
    <div class="ef-about-hero-overlay"></div>
    <div class="ef-container ef-about-hero-inner">
        <p class="ef-eyebrow">Biz Kimiz?</p>
        <h1 class="ef-page-title">Güç, Disiplin, Dönüşüm</h1>
        <p>Elite Fitness Club, hedeflerine ulaşmak isteyen herkes için güvenli, modern ve kişiye özel bir antrenman merkezidir.</p>
    </div>
</section>

<div class="ef-container ef-entry">
    <?php if ($page && !empty($page->post_content)) : ?>
        <div class="ef-entry-content"><?php echo wp_kses_post(apply_filters('the_content', $page->post_content)); ?></div>
    <?php endif; ?>
</div>

<div class="ef-section">
    <div class="ef-container">
        <div class="ef-section-head"><p class="ef-eyebrow">Hikâyemiz</p><h2>Neden Elite Fitness Club?</h2></div>
        <div class="ef-grid ef-grid-2">
            <div class="ef-about-story">
                <p><?php echo esc_html(ef_theme_option('ef_about_story', '')); ?></p>
                <a class="ef-button ef-button-primary" href="<?php echo esc_url(ef_page_url('pt-antrenorlerimiz')); ?>">Ekibimizle Tanış</a>
            </div>
            <div class="ef-about-photos">
                <?php foreach ($facilities as $facility) : ?>
                    <a href="<?php echo esc_url(get_permalink($facility)); ?>" class="ef-about-photo">
                        <?php ef_card_image($facility); ?>
                        <span><?php echo esc_html($facility->post_title); ?></span>
                    </a>
                <?php endforeach; ?>
            </div>
        </div>
    </div>
</div>

<div class="ef-section ef-section-alt">
    <div class="ef-container">
        <div class="ef-section-head"><p class="ef-eyebrow">Yönümüz</p><h2>Misyonumuz ve Vizyonumuz</h2></div>
        <div class="ef-grid ef-grid-2">
            <article class="ef-info-card"><h3>Misyonumuz</h3><p><?php echo esc_html(ef_theme_option('ef_about_mission', '')); ?></p></article>
            <article class="ef-info-card"><h3>Vizyonumuz</h3><p><?php echo esc_html(ef_theme_option('ef_about_vision', '')); ?></p></article>
        </div>
        <?php if ($values) : ?>
            <h3 class="ef-subheading">Değerlerimiz</h3>
            <div class="ef-grid ef-grid-4">
                <?php foreach ($values as $value) : ?>
                    <article class="ef-step-card"><span class="ef-step-number" aria-hidden="true">✓</span><h3><?php echo esc_html($value); ?></h3></article>
                <?php endforeach; ?>
            </div>
        <?php endif; ?>
    </div>
</div>

<?php if ($process) : ?>
    <div class="ef-section">
        <div class="ef-container">
            <div class="ef-section-head"><p class="ef-eyebrow">Yol Haritası</p><h2>Nasıl Çalışıyoruz?</h2></div>
            <div class="ef-grid ef-grid-4">
                <?php foreach ($process as $index => $step) : ?>
                    <article class="ef-step-card"><span class="ef-step-number"><?php echo esc_html((string) ($index + 1)); ?></span><h3><?php echo esc_html($step); ?></h3></article>
                <?php endforeach; ?>
            </div>
        </div>
    </div>
<?php endif; ?>

<div class="ef-section ef-section-alt">
    <div class="ef-container">
        <div class="ef-section-head"><p class="ef-eyebrow">Rakamlarla</p><h2>Başarılarımız</h2></div>
        <div class="ef-grid ef-grid-4 ef-stats">
            <?php for ($i = 1; $i <= 4; $i++) : ?>
                <div class="ef-stat"><strong><?php echo esc_html(ef_theme_option('ef_stat_' . $i . '_number', $stat_defaults[$i][0])); ?></strong><span><?php echo esc_html(ef_theme_option('ef_stat_' . $i . '_label', $stat_defaults[$i][1])); ?></span></div>
            <?php endfor; ?>
        </div>
    </div>
</div>

<div class="ef-section">
    <div class="ef-container">
        <div class="ef-section-head"><p class="ef-eyebrow">Ekibimiz</p><h2>Sizi Güçlendiren Antrenörler</h2></div>
        <div class="ef-grid ef-grid-3">
            <?php foreach ($trainers as $trainer) : ?>
                <article class="ef-card ef-trainer-mini">
                    <a class="ef-card-image ef-portrait" href="<?php echo esc_url(get_permalink($trainer)); ?>"><?php ef_card_image($trainer, 'ef-portrait'); ?></a>
                    <div class="ef-card-body">
                        <span class="ef-tag ef-tag-accent"><?php echo esc_html(ef_get_meta('title', $trainer->ID)); ?></span>
                        <h3 class="ef-card-title"><a href="<?php echo esc_url(get_permalink($trainer)); ?>"><?php echo esc_html($trainer->post_title); ?></a></h3>
                        <p><?php echo esc_html(ef_get_meta('experience', $trainer->ID)); ?> yıl deneyim</p>
                        <a class="ef-button ef-button-outline ef-button-small" href="<?php echo esc_url(get_permalink($trainer)); ?>">Profili Gör</a>
                    </div>
                </article>
            <?php endforeach; ?>
        </div>
    </div>
</div>

<div class="ef-section ef-section-alt">
    <div class="ef-container">
        <div class="ef-cta-band">
            <div><h2>İlk Adımı At. Güçlenmeye Bugün Başla.</h2><p></p></div>
            <a class="ef-button ef-button-primary" href="<?php echo esc_url(ef_page_url('online-randevu')); ?>">Hemen Randevu Al</a>
        </div>
    </div>
</div>

<?php get_footer(); ?>
