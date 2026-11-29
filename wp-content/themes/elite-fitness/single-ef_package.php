<?php
/**
 * PT paketi detayı ve galerisi.
 */
get_header();

while (have_posts()) : the_post();
    $package_id = get_the_ID();
    ?>
    <div class="ef-container ef-entry">
        <header class="ef-entry-header">
            <p class="ef-eyebrow">PT Paketi</p>
            <h1 class="ef-page-title"><?php the_title(); ?></h1>
        </header>
        <div class="ef-entry-content"><?php the_content(); ?></div>
    </div>
    <?php ef_render_post_gallery($package_id, 'Paket Galerisi'); ?>
    <?php
endwhile;

get_footer();
