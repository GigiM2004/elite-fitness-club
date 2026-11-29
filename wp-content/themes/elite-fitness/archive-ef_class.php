<?php
/**
 * Template Name: Grup Antrenmanları
 */
/**
 * Grup antrenmanları listesi.
 */
get_header();
$page = get_queried_object();
$classes = ef_get_classes(array('posts_per_page' => 6));
$categories = get_terms(array('taxonomy' => 'ef_class_category', 'hide_empty' => true));
?>

<div class="ef-container ef-archive">
    <header class="ef-archive-header">
        <p class="ef-eyebrow">Birlikte Güçlen</p>
        <h1 class="ef-page-title">Grup Antrenmanları</h1>
        <?php if ($page && !empty($page->post_content)) : ?>
            <div class="ef-entry-content"><?php echo wp_kses_post(apply_filters('the_content', $page->post_content)); ?></div>
        <?php endif; ?>
    </header>

    <div class="ef-section ef-training-info-section">
        <div class="ef-section-head"><p class="ef-eyebrow">Anlaşılır Bilgi</p><h2>Grup Antrenmanı Nedir?</h2><p><?php echo esc_html(ef_theme_option('ef_group_what', '')); ?></p></div>
        <div class="ef-grid ef-grid-2">
            <article class="ef-info-card">
                <h3>Seviye Açıklamaları</h3>
                <ul class="ef-detail-list">
                    <?php foreach (ef_option_lines('ef_group_levels') as $line) : ?>
                        <li><?php echo esc_html($line); ?></li>
                    <?php endforeach; ?>
                </ul>
            </article>
            <article class="ef-info-card">
                <h3>Grup Antrenmanının Faydaları</h3>
                <ul class="ef-detail-list">
                    <?php foreach (ef_option_lines('ef_group_benefits') as $line) : ?>
                        <li><?php echo esc_html($line); ?></li>
                    <?php endforeach; ?>
                </ul>
            </article>
        </div>
        <div class="ef-grid ef-grid-2" style="margin-top:1.6rem;">
            <article class="ef-info-card">
                <h3>Derse Hazırlık</h3>
                <ul class="ef-detail-list">
                    <?php foreach (ef_option_lines('ef_group_prepare') as $line) : ?>
                        <li><?php echo esc_html($line); ?></li>
                    <?php endforeach; ?>
                </ul>
            </article>
            <article class="ef-info-card">
                <h3>Ders Akışı</h3>
                <ul class="ef-detail-list">
                    <?php foreach (ef_option_lines('ef_group_flow') as $line) : ?>
                        <li><?php echo esc_html($line); ?></li>
                    <?php endforeach; ?>
                </ul>
            </article>
        </div>
    </div>

    <div class="ef-section ef-training-info-section">
        <div class="ef-section-head"><p class="ef-eyebrow">SSS</p><h2>Grup Antrenmanı Hakkında Sıkça Sorulanlar</h2></div>
        <?php ef_render_faq_category('Grup Antrenmanı'); ?>
    </div>

    <div class="ef-filter-bar">
        <label for="ef-class-filter">Ders Kategorisi</label>
        <select id="ef-class-filter">
            <option value="">Tüm Dersler</option>
            <?php foreach ($categories as $term) : ?>
                <option value="<?php echo esc_attr($term->slug); ?>"><?php echo esc_html($term->name); ?></option>
            <?php endforeach; ?>
        </select>
        <label for="ef-difficulty-filter">Zorluk</label>
        <select id="ef-difficulty-filter" class="ef-difficulty-filter">
            <option value="">Tüm Seviyeler</option>
            <option value="Başlangıç">Başlangıç</option>
            <option value="Orta">Orta</option>
            <option value="İleri">İleri</option>
        </select>
    </div>

    <div class="ef-section-head"><p class="ef-eyebrow">Karşılaştırma</p><h2>Hangi Ders Size Uygun?</h2></div>
    <div class="ef-table-wrap">
        <table class="ef-table ef-class-compare">
            <thead><tr><th>Ders</th><th>Seviye</th><th>Süre</th><th>Kapasite</th><th>Odak</th><th>Eğitmen</th></tr></thead>
            <tbody>
            <?php foreach ($classes as $class) : ?>
                <?php
                $compare_trainer = (int) ef_get_meta('trainer_id', $class->ID);
                $compare_terms = get_the_terms($class, 'ef_class_category');
                $compare_category = ($compare_terms && !is_wp_error($compare_terms)) ? $compare_terms[0]->slug : '';
                ?>
                <tr data-category="<?php echo esc_attr($compare_category); ?>" data-difficulty="<?php echo esc_attr(ef_get_meta('difficulty', $class->ID)); ?>">
                    <td><a href="<?php echo esc_url(get_permalink($class)); ?>"><?php echo esc_html($class->post_title); ?></a></td>
                    <td><?php echo esc_html(ef_get_meta('difficulty', $class->ID)); ?></td>
                    <td><?php echo esc_html(ef_get_meta('duration', $class->ID)); ?> dk</td>
                    <td><?php echo esc_html(ef_get_meta('capacity', $class->ID)); ?> kişi</td>
                    <td><?php echo esc_html(ef_get_meta('focus', $class->ID)); ?></td>
                    <td><?php echo $compare_trainer ? esc_html(get_the_title($compare_trainer)) : '—'; ?></td>
                </tr>
            <?php endforeach; ?>
            </tbody>
        </table>
    </div>

    <div class="ef-grid ef-grid-3" id="ef-class-grid">
        <?php foreach ($classes as $class) : ?>
            <?php $terms = get_the_terms($class, 'ef_class_category'); ?>
            <article class="ef-card ef-class-card" data-category="<?php echo esc_attr($terms && !is_wp_error($terms) ? $terms[0]->slug : ''); ?>" data-difficulty="<?php echo esc_attr(ef_get_meta('difficulty', $class->ID)); ?>">
                <a class="ef-card-image" href="<?php echo esc_url(get_permalink($class)); ?>"><?php ef_card_image($class); ?></a>
                <div class="ef-card-body">
                    <div class="ef-card-meta">
                        <span class="ef-tag ef-tag-accent"><?php echo esc_html(ef_get_meta('difficulty', $class->ID)); ?></span>
                        <span class="ef-tag"><?php echo esc_html(ef_get_meta('duration', $class->ID)); ?> dk</span>
                        <span class="ef-tag"><?php echo esc_html(ef_get_meta('capacity', $class->ID)); ?> kişi</span>
                    </div>
                    <?php $class_trainer = (int) ef_get_meta('trainer_id', $class->ID); ?>
                    <h2 class="ef-card-title"><a href="<?php echo esc_url(get_permalink($class)); ?>"><?php echo esc_html($class->post_title); ?></a></h2>
                    <p><?php echo esc_html(wp_trim_words(ef_get_meta('description', $class->ID), 18)); ?></p>
                    <?php $slots = ef_get_repeater('schedule', $class->ID); ?>
                    <?php if ($slots) : ?>
                        <p class="ef-muted-small"><strong>Seanslar:</strong> <?php echo esc_html(implode(' · ', array_map(function ($s) {
                            return (isset($s['day']) ? $s['day'] : '') . ' ' . (isset($s['time']) ? $s['time'] : '');
                        }, array_slice($slots, 0, 3)))); ?></p>
                    <?php endif; ?>
                    <p class="ef-muted-small"><?php echo $class_trainer ? 'Eğitmen: ' . esc_html(get_the_title($class_trainer)) : ''; ?></p>
                    <a class="ef-button ef-button-outline ef-button-small" href="<?php echo esc_url(get_permalink($class)); ?>">Sınıfı İncele ve Kayıt Ol</a>
                </div>
            </article>
        <?php endforeach; ?>
    </div>
</div>

<?php get_footer(); ?>
