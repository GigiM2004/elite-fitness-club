<?php
/**
 * Template Name: Tesis Olanakları
 * Tesis olanakları ve sosyal alanlar.
 */
get_header();
$page = get_queried_object();
$amenities = get_posts(array('post_type' => 'ef_amenity', 'posts_per_page' => -1, 'orderby' => 'menu_order', 'order' => 'ASC'));
?>

<div class="ef-container ef-entry">
    <header class="ef-entry-header">
        <p class="ef-eyebrow">Tesis Olanakları</p>
        <h1 class="ef-page-title">Tesis Olanakları</h1>
        <?php if ($page && !empty($page->post_content)) : ?>
            <div class="ef-entry-content"><?php echo wp_kses_post(apply_filters('the_content', $page->post_content)); ?></div>
        <?php endif; ?>
    </header>

    <?php if ($amenities) : ?>
        <div class="ef-grid ef-grid-3">
            <?php foreach ($amenities as $amenity) : ?>
                <article class="ef-card ef-amenity-card">
                    <?php if (has_post_thumbnail($amenity)) : ?>
                        <a class="ef-card-image" href="<?php echo esc_url(get_permalink($amenity)); ?>">
                            <?php echo get_the_post_thumbnail($amenity, 'ef-card', array(
                                'alt' => esc_attr(ef_get_meta('image_alt', $amenity->ID) ?: get_the_title($amenity)),
                                'loading' => 'lazy',
                            )); ?>
                        </a>
                    <?php endif; ?>
                    <div class="ef-card-body">
                        <span class="ef-tag ef-tag-accent"><?php echo esc_html(ef_get_meta('subtitle', $amenity->ID)); ?></span>
                        <h2 class="ef-card-title"><a href="<?php echo esc_url(get_permalink($amenity)); ?>"><?php echo esc_html($amenity->post_title); ?></a></h2>
                        <div class="ef-card-excerpt"><?php echo wp_kses_post(apply_filters('the_content', $amenity->post_content)); ?></div>
                        <?php $amenity_features = ef_get_repeater('features', $amenity->ID); ?>
                        <?php if ($amenity_features) : ?>
                            <p class="ef-muted-small"><?php echo esc_html(implode(' · ', array_map(function ($f) {
                                return isset($f['text']) ? $f['text'] : '';
                            }, array_slice($amenity_features, 0, 3)))); ?></p>
                        <?php endif; ?>
                        <p class="ef-muted-small"><?php echo esc_html(ef_get_meta('location', $amenity->ID)); ?> · <?php echo esc_html(ef_get_meta('hours', $amenity->ID)); ?></p>
                        <p class="ef-muted-small"><?php echo esc_html(ef_get_meta('price', $amenity->ID)); ?></p>
                        <a class="ef-button ef-button-outline ef-button-small" href="<?php echo esc_url(get_permalink($amenity)); ?>">Detayları Gör</a>
                    </div>
                </article>
            <?php endforeach; ?>
        </div>
    <?php else : ?>
        <p>Henüz tesis olanağı eklenmedi.</p>
    <?php endif; ?>

    <div class="ef-section-actions">
        <a class="ef-button ef-button-primary" href="<?php echo esc_url(ef_page_url('salon-kiralama')); ?>">Salon Kiralamayı Keşfet</a>
        <a class="ef-button ef-button-outline" href="<?php echo esc_url(ef_page_url('uyelik-islemleri')); ?>">Üyelik İşlemleri</a>
    </div>
</div>

<?php get_footer(); ?>
