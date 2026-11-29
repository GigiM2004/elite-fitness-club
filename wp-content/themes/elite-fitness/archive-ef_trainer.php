<?php
/**
 * Template Name: PT Antrenörleri
 */
/**
 * PT antrenörleri listesi.
 */
get_header();
$page = get_queried_object();
$terms = get_terms(array('taxonomy' => 'ef_specialty', 'hide_empty' => true, 'orderby' => 'name'));
$trainers = ef_get_trainers(array('posts_per_page' => 6));
?>

<div class="ef-container ef-archive">
    <header class="ef-archive-header">
        <p class="ef-eyebrow">Uzman Ekibimiz</p>
        <h1 class="ef-page-title">PT Antrenörlerimiz</h1>
        <?php if ($page && !empty($page->post_content)) : ?>
            <div class="ef-entry-content"><?php echo wp_kses_post(apply_filters('the_content', $page->post_content)); ?></div>
        <?php endif; ?>
    </header>

    <div class="ef-filter-bar">
        <label for="ef-specialty-filter">Uzmanlık Alanı</label>
        <select id="ef-specialty-filter" class="ef-specialty-filter" data-nonce="<?php echo esc_attr(wp_create_nonce('ef_ajax_nonce')); ?>">
            <option value="">Tüm Uzmanlıklar</option>
            <?php foreach ($terms as $term) : ?>
                <option value="<?php echo esc_attr($term->slug); ?>"><?php echo esc_html($term->name); ?></option>
            <?php endforeach; ?>
        </select>
    </div>

    <div class="ef-grid ef-grid-3" id="ef-trainer-grid">
        <?php foreach ($trainers as $trainer) : ?>
            <article class="ef-card ef-trainer-card">
                <a class="ef-card-image ef-portrait" href="<?php echo esc_url(get_permalink($trainer)); ?>"><?php ef_card_image($trainer, 'ef-portrait'); ?></a>
                <div class="ef-card-body">
                    <span class="ef-tag ef-tag-accent"><?php echo esc_html(ef_get_meta('title', $trainer->ID)); ?></span>
                    <h2 class="ef-card-title"><a href="<?php echo esc_url(get_permalink($trainer)); ?>"><?php echo esc_html($trainer->post_title); ?></a></h2>
                    <p><?php echo esc_html(ef_get_meta('experience', $trainer->ID)); ?> yıl deneyim</p>
                    <p class="ef-muted-small"><?php echo esc_html(ef_get_meta('specialties', $trainer->ID)); ?></p>
                    <div class="ef-card-actions">
                        <a class="ef-button ef-button-outline ef-button-small" href="<?php echo esc_url(get_permalink($trainer)); ?>">Profili Gör</a>
                        <a class="ef-button ef-button-primary ef-button-small" href="<?php echo esc_url(ef_page_url('online-randevu') . '?trainer=' . $trainer->ID); ?>">Randevu Al</a>
                    </div>
                </div>
            </article>
        <?php endforeach; ?>
    </div>
</div>

<?php get_footer(); ?>
