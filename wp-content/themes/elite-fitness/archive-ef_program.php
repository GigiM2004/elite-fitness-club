<?php
/**
 * Template Name: Antrenman Programları
 */
/**
 * Antrenman programları listesi.
 */
get_header();
$page = get_queried_object();
$programs = ef_get_programs(array('posts_per_page' => 6));
?>

<div class="ef-container ef-archive">
    <header class="ef-archive-header">
        <p class="ef-eyebrow">Yol Haritan</p>
        <h1 class="ef-page-title">Antrenman Programları</h1>
        <?php if ($page && !empty($page->post_content)) : ?>
            <div class="ef-entry-content"><?php echo wp_kses_post(apply_filters('the_content', $page->post_content)); ?></div>
        <?php endif; ?>
    </header>

    <div class="ef-grid ef-grid-3">
        <?php foreach ($programs as $program) : ?>
            <?php $trainer_id = (int) ef_get_meta('trainer_id', $program->ID); ?>
            <article class="ef-card">
                <a class="ef-card-image" href="<?php echo esc_url(get_permalink($program)); ?>"><?php ef_card_image($program); ?></a>
                <div class="ef-card-body">
                    <div class="ef-card-meta">
                        <span class="ef-tag ef-tag-accent"><?php echo esc_html(ef_get_meta('difficulty', $program->ID)); ?></span>
                        <span class="ef-tag"><?php echo esc_html(ef_get_meta('duration', $program->ID)); ?> dk</span>
                    </div>
                    <h2 class="ef-card-title"><a href="<?php echo esc_url(get_permalink($program)); ?>"><?php echo esc_html($program->post_title); ?></a></h2>
                    <p><?php echo esc_html(wp_trim_words(ef_get_meta('description', $program->ID), 18)); ?></p>
                    <?php $objectives = ef_get_repeater('objectives', $program->ID); ?>
                    <?php if (!empty($objectives[0]['text'])) : ?>
                        <p class="ef-muted-small"><strong>Hedef:</strong> <?php echo esc_html($objectives[0]['text']); ?></p>
                    <?php endif; ?>
                    <p class="ef-muted-small"><strong>Ekipman:</strong> <?php echo esc_html(ef_get_meta('equipment', $program->ID)); ?> · <?php echo esc_html(ef_get_meta('days', $program->ID)); ?></p>
                    <p class="ef-muted-small"><?php echo $trainer_id ? 'Eğitmen: ' . esc_html(get_the_title($trainer_id)) : ''; ?></p>
                    <a class="ef-button ef-button-outline ef-button-small" href="<?php echo esc_url(get_permalink($program)); ?>">Programı İncele</a>
                </div>
            </article>
        <?php endforeach; ?>
    </div>
</div>

<?php get_footer(); ?>
