<?php
/**
 * Template Name: PT Paketleri
 */
/**
 * PT paketleri ve fiyatlar.
 */
get_header();
$page = get_queried_object();
$packages = ef_get_packages(array('posts_per_page' => 6, 'orderby' => 'menu_order'));
?>

<div class="ef-container ef-archive">
    <header class="ef-archive-header">
        <p class="ef-eyebrow">Fiyatlar</p>
        <h1 class="ef-page-title">PT Paketleri ve Fiyatlar</h1>
        <?php if ($page && !empty($page->post_content)) : ?>
            <div class="ef-entry-content"><?php echo wp_kses_post(apply_filters('the_content', $page->post_content)); ?></div>
        <?php endif; ?>
    </header>

    <div class="ef-grid ef-grid-3">
        <?php foreach ($packages as $package) : ?>
            <?php $featured = ef_get_meta('featured', $package->ID) === '1'; ?>
            <article class="ef-price-card<?php echo $featured ? ' ef-price-featured' : ''; ?>">
                <?php if ($featured) : ?><span class="ef-price-badge">En Popüler</span><?php endif; ?>
                <?php if (has_post_thumbnail($package)) : ?>
                    <a class="ef-price-image" href="<?php echo esc_url(ef_page_url('online-randevu') . '?package=' . $package->ID); ?>">
                        <?php echo get_the_post_thumbnail($package, 'ef-card', array('alt' => esc_attr($package->post_title), 'loading' => 'lazy')); ?>
                    </a>
                <?php endif; ?>
                <h2><?php echo esc_html($package->post_title); ?></h2>
                <p class="ef-price"><?php echo esc_html(ef_format_price(ef_get_meta('price', $package->ID))); ?></p>
                <p class="ef-price-meta"><?php echo esc_html(ef_get_meta('sessions', $package->ID)); ?> seans · <?php echo esc_html(ef_get_meta('duration', $package->ID)); ?> dakika / seans · <?php echo esc_html(ef_get_meta('validity', $package->ID)); ?> geçerli</p>
                <?php
/**
 * Template Name: PT Paketleri
 */
                $services = ef_get_repeater('services', $package->ID);
                if ($services) :
                    ?>
                    <ul class="ef-detail-list">
                        <?php foreach ($services as $service) : ?>
                            <li><?php echo esc_html(isset($service['text']) ? $service['text'] : ''); ?></li>
                        <?php endforeach; ?>
                    </ul>
                <?php endif; ?>
                <p class="ef-muted-small">Uygun: <?php echo esc_html(ef_get_meta('suitable', $package->ID)); ?></p>
                <a class="ef-button <?php echo $featured ? 'ef-button-primary' : 'ef-button-outline'; ?>" href="<?php echo esc_url(ef_page_url('online-randevu') . '?package=' . $package->ID); ?>">Paketi Seç</a>
            </article>
        <?php endforeach; ?>
    </div>

    <?php ef_render_payment_box(); ?>
</div>

<?php get_footer(); ?>
