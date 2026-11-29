<?php
/**
 * Template Name: Salonlarımız
 */
/**
 * Salonlarımız.
 */
get_header();
$page = get_queried_object();
$facilities = ef_get_facilities(array('posts_per_page' => 4));
?>

<div class="ef-container ef-archive">
    <header class="ef-archive-header">
        <p class="ef-eyebrow">Antrenman Alanları</p>
        <h1 class="ef-page-title">Salonlarımız</h1>
        <?php if ($page && !empty($page->post_content)) : ?>
            <div class="ef-entry-content"><?php echo wp_kses_post(apply_filters('the_content', $page->post_content)); ?></div>
        <?php endif; ?>
    </header>

    <div class="ef-grid ef-grid-2">
        <?php foreach ($facilities as $facility) : ?>
            <article class="ef-card">
                <a class="ef-card-image" href="<?php echo esc_url(get_permalink($facility)); ?>"><?php ef_card_image($facility); ?></a>
                <div class="ef-card-body">
                    <span class="ef-tag ef-tag-accent"><?php echo esc_html(ef_get_meta('type', $facility->ID)); ?></span>
                    <h2 class="ef-card-title"><a href="<?php echo esc_url(get_permalink($facility)); ?>"><?php echo esc_html($facility->post_title); ?></a></h2>
                    <p><?php echo esc_html(ef_get_meta('location', $facility->ID)); ?></p>
                    <p><?php echo esc_html(wp_trim_words(ef_get_meta('description', $facility->ID), 20)); ?></p>
                    <?php $equipment = ef_get_repeater('equipment', $facility->ID); ?>
                    <?php if ($equipment) : ?>
                        <p class="ef-muted-small"><strong>Ekipmanlar:</strong> <?php echo esc_html(implode(', ', array_map(function ($e) {
                            return isset($e['text']) ? $e['text'] : '';
                        }, array_slice($equipment, 0, 4)))); ?></p>
                    <?php endif; ?>
                    <div class="ef-card-meta">
                        <span class="ef-tag"><?php echo esc_html(ef_get_meta('capacity', $facility->ID)); ?> kişi</span>
                        <span class="ef-tag"><?php echo esc_html(ef_get_meta('hours', $facility->ID)); ?></span>
                        <span class="ef-tag"><?php echo esc_html(ef_format_price(ef_get_meta('rental_price', $facility->ID))); ?>/saat</span>
                    </div>
                    <div class="ef-card-actions">
                        <a class="ef-button ef-button-outline ef-button-small" href="<?php echo esc_url(get_permalink($facility)); ?>">Detaylar</a>
                        <a class="ef-button ef-button-primary ef-button-small" href="<?php echo esc_url(ef_page_url('salon-kiralama') . '?facility=' . $facility->ID); ?>">Kiralama Talebi</a>
                    </div>
                </div>
            </article>
        <?php endforeach; ?>
    </div>
</div>

<?php get_footer(); ?>
