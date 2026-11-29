<?php
/**
 * 404 sayfası.
 */
get_header();
?>

<div class="ef-container ef-not-found">
    <p class="ef-eyebrow">404 — Sayfa Bulunamadı</p>
    <h1 class="ef-page-title">Aradığın sayfa burada değil.</h1>
    <p>Bağlantı değişmiş olabilir. Ana sayfaya dönerek tekrar deneyebilirsin.</p>
    <a class="ef-button ef-button-primary" href="<?php echo esc_url(home_url('/')); ?>">Ana Sayfaya Dön</a>
</div>

<?php get_footer(); ?>
