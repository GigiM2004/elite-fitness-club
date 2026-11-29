<?php $testimonials = get_posts(array('post_type' => 'ef_testimonial', 'posts_per_page' => 6, 'orderby' => 'menu_order', 'order' => 'ASC')); ?>

<div class="ef-container">
    <div class="ef-section-head ef-reveal">
        <p class="ef-eyebrow">Gerçek Deneyimler</p>
        <h2><?php echo esc_html(ef_section_text('testimonials', 'title')); ?></h2>
        <p><?php echo esc_html(ef_section_text('testimonials', 'subtitle')); ?></p>
    </div>
    <div class="ef-grid ef-grid-3">
        <?php foreach ($testimonials as $testimonial) : ?>
            <article class="ef-testimonial ef-reveal">
                <div class="ef-stars" aria-hidden="true">
                    <?php echo str_repeat('★', (int) ef_get_meta('rating', $testimonial->ID)) . str_repeat('☆', 5 - (int) ef_get_meta('rating', $testimonial->ID)); ?>
                </div>
                <span class="screen-reader-text"><?php echo esc_html(ef_get_meta('rating', $testimonial->ID)); ?> / 5 yıldız</span>
                <blockquote><?php echo esc_html(wp_trim_words($testimonial->post_content, 32)); ?></blockquote>
                <div class="ef-testimonial-author">
                    <?php if (has_post_thumbnail($testimonial)) : ?>
                        <?php echo get_the_post_thumbnail($testimonial, 'thumbnail', array('alt' => esc_attr(ef_get_meta('photo_alt', $testimonial->ID)))); ?>
                    <?php endif; ?>
                    <div><strong><?php echo esc_html($testimonial->post_title); ?></strong><span><?php echo esc_html(ef_get_meta('role', $testimonial->ID)); ?></span></div>
                </div>
            </article>
        <?php endforeach; ?>
    </div>
</div>
