<?php
/**
 * Yedek şablon — WordPress bir tema için index.php zorunluluğu getirir.
 */
get_header();
?>

<div class="ef-container ef-archive">
    <?php if (have_posts()) : ?>
        <header class="ef-archive-header"><h1 class="ef-page-title"><?php the_archive_title(); ?></h1></header>
        <div class="ef-grid">
            <?php
            while (have_posts()) :
                the_post();
                ?>
                <article id="post-<?php the_ID(); ?>" <?php post_class('ef-card'); ?>>
                    <?php if (has_post_thumbnail()) : ?>
                        <a class="ef-card-image" href="<?php the_permalink(); ?>"><?php the_post_thumbnail('ef-card'); ?></a>
                    <?php endif; ?>
                    <div class="ef-card-body">
                        <h2 class="ef-card-title"><a href="<?php the_permalink(); ?>"><?php the_title(); ?></a></h2>
                        <div class="ef-card-excerpt"><?php the_excerpt(); ?></div>
                    </div>
                </article>
            <?php endwhile; ?>
        </div>
        <?php ef_pagination(); ?>
    <?php else : ?>
        <header class="ef-archive-header"><h1 class="ef-page-title">İçerik Bulunamadı</h1></header>
        <p>Aradığın içerik bulunamadı. <a href="<?php echo esc_url(home_url('/')); ?>">Ana sayfaya dön</a>.</p>
    <?php endif; ?>
</div>

<?php get_footer(); ?>
