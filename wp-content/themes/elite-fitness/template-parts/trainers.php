<?php $trainers = ef_get_trainers(array('posts_per_page' => 3)); ?>

<div class="ef-container">
    <div class="ef-section-head ef-reveal">
        <p class="ef-eyebrow">Ekibimiz</p>
        <h2><?php echo esc_html(ef_section_text('trainers', 'title')); ?></h2>
        <p><?php echo esc_html(ef_section_text('trainers', 'subtitle')); ?></p>
    </div>
    <div class="ef-grid ef-grid-3">
        <?php foreach ($trainers as $trainer) : ?>
            <article class="ef-card ef-trainer-card ef-reveal">
                <a class="ef-card-image ef-portrait" href="<?php echo esc_url(get_permalink($trainer)); ?>"><?php ef_card_image($trainer, 'ef-portrait'); ?></a>
                <div class="ef-card-body">
                    <span class="ef-tag ef-tag-accent"><?php echo esc_html(ef_get_meta('title', $trainer->ID)); ?></span>
                    <h3 class="ef-card-title"><?php echo esc_html($trainer->post_title); ?></h3>
                    <p><?php echo esc_html(ef_get_meta('experience', $trainer->ID)); ?> yıl deneyim · <?php echo esc_html(ef_get_meta('specialties', $trainer->ID)); ?></p>
                    <div class="ef-card-actions">
                        <a class="ef-button ef-button-outline ef-button-small" href="<?php echo esc_url(get_permalink($trainer)); ?>">Profili Gör</a>
                        <a class="ef-button ef-button-primary ef-button-small" href="<?php echo esc_url(ef_page_url('online-randevu') . '?trainer=' . $trainer->ID); ?>">Randevu Al</a>
                    </div>
                </div>
            </article>
        <?php endforeach; ?>
    </div>
    <div class="ef-section-actions">
        <a class="ef-button ef-button-primary" href="<?php echo esc_url(ef_page_url('pt-antrenorlerimiz')); ?>">Tüm Antrenörler</a>
    </div>
</div>
