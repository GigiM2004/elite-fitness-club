<?php
/**
 * Template Name: Antrenör Detayları
 */
/**
 * Antrenör detay yönlendirme sayfası.
 */
$selected = isset($_GET['trainer']) ? absint($_GET['trainer']) : 0;
if ($selected && 'ef_trainer' === get_post_type($selected) && 'publish' === get_post_status($selected)) {
    wp_safe_redirect(get_permalink($selected), 302);
    exit;
}

get_header();
$page = get_queried_object();
$trainers = ef_get_trainers(array('posts_per_page' => 6));
?>

<div class="ef-container ef-archive">
    <header class="ef-archive-header">
        <p class="ef-eyebrow">Ekip</p>
        <h1 class="ef-page-title">Antrenör Detayları</h1>
        <?php if ($page && !empty($page->post_content)) : ?>
            <div class="ef-entry-content"><?php echo wp_kses_post(apply_filters('the_content', $page->post_content)); ?></div>
        <?php endif; ?>
    </header>
    <div class="ef-grid ef-grid-3">
        <?php foreach ($trainers as $trainer) : ?>
            <article class="ef-card">
                <a class="ef-card-image ef-portrait" href="<?php echo esc_url(get_permalink($trainer)); ?>"><?php ef_card_image($trainer, 'ef-portrait'); ?></a>
                <div class="ef-card-body"><h2 class="ef-card-title"><a href="<?php echo esc_url(get_permalink($trainer)); ?>"><?php echo esc_html($trainer->post_title); ?></a></h2><p><?php echo esc_html(ef_get_meta('title', $trainer->ID)); ?></p></div>
            </article>
        <?php endforeach; ?>
    </div>
</div>

<?php get_footer(); ?>
