<?php $classes = ef_get_classes(array('posts_per_page' => 3)); ?>

<div class="ef-container">
    <div class="ef-section-head ef-reveal">
        <p class="ef-eyebrow">Birlikte Güçlen</p>
        <h2><?php echo esc_html(ef_section_text('group', 'title')); ?></h2>
        <p><?php echo esc_html(ef_section_text('group', 'subtitle')); ?></p>
    </div>
    <div class="ef-grid ef-grid-3">
        <?php foreach ($classes as $class) : ?>
            <article class="ef-card ef-reveal">
                <a class="ef-card-image" href="<?php echo esc_url(get_permalink($class)); ?>"><?php ef_card_image($class); ?></a>
                <div class="ef-card-body">
                    <div class="ef-card-meta">
                        <span class="ef-tag ef-tag-accent"><?php echo esc_html(ef_get_meta('difficulty', $class->ID)); ?></span>
                        <span class="ef-tag"><?php echo esc_html(ef_get_meta('duration', $class->ID)); ?> dk</span>
                        <span class="ef-tag"><?php echo esc_html(ef_get_meta('capacity', $class->ID)); ?> kişi</span>
                    </div>
                    <h3 class="ef-card-title"><?php echo esc_html($class->post_title); ?></h3>
                    <p><?php echo esc_html(wp_trim_words(ef_get_meta('description', $class->ID), 16)); ?></p>
                    <a class="ef-button ef-button-outline ef-button-small" href="<?php echo esc_url(get_permalink($class)); ?>">Sınıfı İncele</a>
                </div>
            </article>
        <?php endforeach; ?>
    </div>
    <div class="ef-section-actions">
        <a class="ef-button ef-button-primary" href="<?php echo esc_url(ef_page_url('grup-antrenmanlari')); ?>">Tüm Grup Dersleri</a>
    </div>
</div>
