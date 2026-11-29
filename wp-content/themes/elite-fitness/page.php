<?php
/**
 * Varsayılan sayfa şablonu.
 */
get_header();
?>

<article id="post-<?php the_ID(); ?>" <?php post_class('ef-entry ef-container'); ?>>
    <header class="ef-entry-header">
        <h1 class="ef-page-title"><?php the_title(); ?></h1>
    </header>
    <div class="ef-entry-content">
        <?php
        the_content();
        wp_link_pages(array('before' => '<nav class="ef-pages">', 'after' => '</nav>'));
        ?>
    </div>
</article>

<?php get_footer(); ?>
