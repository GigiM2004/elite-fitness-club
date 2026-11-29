<?php
/**
 * Yorum detayı ve galerisi.
 */
get_header();

while (have_posts()) : the_post();
    $testimonial_id = get_the_ID();
    ?>
    <div class="ef-container ef-entry">
        <header class="ef-entry-header">
            <p class="ef-eyebrow">Üye Yorumu</p>
            <h1 class="ef-page-title"><?php the_title(); ?></h1>
        </header>
        <div class="ef-entry-content"><?php the_content(); ?></div>
    </div>
    <?php ef_render_post_gallery($testimonial_id, 'Yorum Galerisi'); ?>
    <?php
endwhile;

get_footer();
