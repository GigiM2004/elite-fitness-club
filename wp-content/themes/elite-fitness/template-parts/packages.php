<?php $packages = ef_get_packages(array('posts_per_page' => 3, 'orderby' => 'menu_order')); ?>

<div class="ef-container">
    <div class="ef-section-head ef-reveal">
        <p class="ef-eyebrow">Fiyatlar ve Paketler</p>
        <h2><?php echo esc_html(ef_section_text('packages', 'title')); ?></h2>
        <p><?php echo esc_html(ef_section_text('packages', 'subtitle')); ?></p>
    </div>
    <div class="ef-grid ef-grid-3">
        <?php foreach ($packages as $package) : ?>
            <article class="ef-price-card ef-reveal<?php echo ef_get_meta('featured', $package->ID) === '1' ? ' ef-price-featured' : ''; ?>">
                <?php if (ef_get_meta('featured', $package->ID) === '1') : ?><span class="ef-price-badge">En Popüler</span><?php endif; ?>
                <?php if (has_post_thumbnail($package)) : ?>
                    <a class="ef-price-image" href="<?php echo esc_url(ef_page_url('online-randevu') . '?package=' . $package->ID); ?>">
                        <?php echo get_the_post_thumbnail($package, 'ef-card', array('alt' => esc_attr($package->post_title), 'loading' => 'lazy')); ?>
                    </a>
                <?php endif; ?>
                <h3><?php echo esc_html($package->post_title); ?></h3>
                <p class="ef-price"><?php echo esc_html(ef_format_price(ef_get_meta('price', $package->ID))); ?></p>
                <p class="ef-price-meta"><?php echo esc_html(ef_get_meta('sessions', $package->ID)); ?> seans · <?php echo esc_html(ef_get_meta('duration', $package->ID)); ?> dk · <?php echo esc_html(ef_get_meta('validity', $package->ID)); ?></p>
                <a class="ef-button <?php echo ef_get_meta('featured', $package->ID) === '1' ? 'ef-button-primary' : 'ef-button-outline'; ?>" href="<?php echo esc_url(ef_page_url('online-randevu') . '?package=' . $package->ID); ?>">Paketi Seç</a>
            </article>
        <?php endforeach; ?>
    </div>
    <div class="ef-section-actions">
        <a class="ef-button ef-button-outline" href="<?php echo esc_url(ef_page_url('pt-paketleri-ve-fiyatlar')); ?>">Tüm Paketleri Gör</a>
    </div>
</div>
