<?php
/**
 * Template Name: Sıkça Sorulan Sorular
 */
/**
 * Sıkça Sorulan Sorular sayfası.
 */
get_header();
$page = get_queried_object();
?>

<div class="ef-container ef-archive">
    <header class="ef-archive-header">
        <p class="ef-eyebrow">Merak Ettiklerin</p>
        <h1 class="ef-page-title">Sıkça Sorulan Sorular</h1>
        <?php if ($page && !empty($page->post_content)) : ?>
            <div class="ef-entry-content"><?php echo wp_kses_post(apply_filters('the_content', $page->post_content)); ?></div>
        <?php endif; ?>
    </header>

    <div class="ef-faq-list">
        <?php
/**
 * Template Name: Sıkça Sorulan Sorular
 */
        $faqs = get_posts(array('post_type' => 'ef_faq', 'posts_per_page' => -1, 'orderby' => 'menu_order', 'order' => 'ASC'));
        foreach ($faqs as $faq) :
            ?>
            <details class="ef-faq-item">
                <summary><?php echo esc_html($faq->post_title); ?><span aria-hidden="true">+</span></summary>
                <div class="ef-faq-answer"><?php echo wp_kses_post(apply_filters('the_content', $faq->post_content)); ?></div>
            </details>
        <?php endforeach; ?>
    </div>
</div>

<?php get_footer(); ?>
