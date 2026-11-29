<?php $facilities = ef_get_facilities(array('posts_per_page' => 4)); ?>

<div class="ef-container">
    <div class="ef-section-head ef-reveal">
        <p class="ef-eyebrow">Tesisler</p>
        <h2><?php echo esc_html(ef_section_text('facilities', 'title')); ?></h2>
        <p><?php echo esc_html(ef_section_text('facilities', 'subtitle')); ?></p>
    </div>
    <div class="ef-grid ef-grid-4">
        <?php foreach ($facilities as $facility) : ?>
            <article class="ef-card ef-reveal">
                <div class="ef-card-image"><?php ef_card_image($facility); ?></div>
                <div class="ef-card-body">
                    <h3 class="ef-card-title"><?php echo esc_html($facility->post_title); ?></h3>
                    <p><?php echo esc_html(ef_get_meta('location', $facility->ID)); ?></p>
                    <p class="ef-muted-small"><?php echo esc_html(ef_get_meta('capacity', $facility->ID)); ?> kişi · <?php echo esc_html(ef_get_meta('hours', $facility->ID)); ?></p>
                </div>
            </article>
        <?php endforeach; ?>
    </div>
    <div class="ef-section-actions">
        <a class="ef-button ef-button-outline" href="<?php echo esc_url(ef_page_url('salonlarimiz')); ?>">Tüm Tesisler</a>
    </div>
</div>
