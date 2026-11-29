<?php
/**
 * Tesis olanağı detay sayfası.
 */
get_header();

while (have_posts()) : the_post();
    $amenity_id = get_the_ID();
    $features = ef_get_repeater('features', $amenity_id);
    $rules = ef_get_repeater('rules', $amenity_id);
    $gallery_ids = array_filter(array_map('absint', explode(',', (string) ef_get_meta('gallery', $amenity_id))));
    $gallery_ids = array_values(array_filter($gallery_ids, function ($id) { return wp_attachment_is_image($id); }));
    $related_id = (int) ef_get_meta('related_facility', $amenity_id);
    $back_url = ef_page_url('tesis-olanaklari');
    ?>

    <div class="ef-container ef-entry">
        <nav class="ef-breadcrumb" aria-label="Breadcrumb">
            <a href="<?php echo esc_url($back_url); ?>">Tesis Olanakları</a><span aria-hidden="true"> / </span><span><?php the_title(); ?></span>
        </nav>

        <header class="ef-entry-header">
            <p class="ef-eyebrow"><?php echo esc_html(ef_get_meta('subtitle', $amenity_id)); ?></p>
            <h1 class="ef-page-title"><?php the_title(); ?></h1>
        </header>

        <?php if (has_post_thumbnail()) : ?>
            <div class="ef-program-image">
                <?php the_post_thumbnail('ef-hero', array('alt' => esc_attr(ef_get_meta('image_alt', $amenity_id) ?: get_the_title()))); ?>
            </div>
        <?php endif; ?>

        <div class="ef-program-layout">
            <div>
                <section>
                    <h2>Hakkında</h2>
                    <div class="ef-entry-content"><?php echo wp_kses_post(apply_filters('the_content', get_the_content())); ?></div>
                </section>

                <?php if ($features) : ?>
                    <section>
                        <h2>Detaylı Özellikler</h2>
                        <ul class="ef-detail-list">
                            <?php foreach ($features as $feature) : ?>
                                <li><?php echo esc_html(isset($feature['text']) ? $feature['text'] : ''); ?></li>
                            <?php endforeach; ?>
                        </ul>
                    </section>
                <?php endif; ?>

                <?php if ($gallery_ids) : ?>
                    <section>
                        <h2>Galeri</h2>
                        <div class="ef-amenity-gallery">
                            <?php foreach ($gallery_ids as $attachment_id) : ?>
                                <?php echo wp_get_attachment_image($attachment_id, 'ef-card', false, array('alt' => esc_attr(get_the_title($amenity_id) . ' görünümü'), 'loading' => 'lazy')); ?>
                            <?php endforeach; ?>
                        </div>
                    </section>
                <?php endif; ?>

                <?php if ($rules) : ?>
                    <section>
                        <h2>Kullanım Kuralları</h2>
                        <ul class="ef-detail-list">
                            <?php foreach ($rules as $rule) : ?>
                                <li><?php echo esc_html(isset($rule['text']) ? $rule['text'] : ''); ?></li>
                            <?php endforeach; ?>
                        </ul>
                    </section>
                <?php endif; ?>

                <section>
                    <h2>Erişilebilirlik ve Rezervasyon</h2>
                    <div class="ef-grid ef-grid-2">
                        <article class="ef-info-card"><h3>Erişilebilirlik</h3><p><?php echo esc_html(ef_get_meta('accessibility', $amenity_id)); ?></p></article>
                        <article class="ef-info-card"><h3>Rezervasyon</h3><p><?php echo esc_html(ef_get_meta('reservation', $amenity_id)); ?></p></article>
                    </div>
                </section>
            </div>

            <aside class="ef-program-aside">
                <h2>Kullanım Bilgileri</h2>
                <dl class="ef-info-list">
                    <dt>Konum</dt><dd><?php echo esc_html(ef_get_meta('location', $amenity_id)); ?></dd>
                    <dt>Kullanım Saatleri</dt><dd><?php echo esc_html(ef_get_meta('hours', $amenity_id)); ?></dd>
                    <dt>Kapasite</dt><dd><?php echo esc_html(ef_get_meta('capacity', $amenity_id)); ?></dd>
                    <dt>Ücret / Koşul</dt><dd><?php echo esc_html(ef_get_meta('price', $amenity_id)); ?></dd>
                    <?php if ($related_id) : ?>
                        <dt>İlgili Salon</dt><dd><a href="<?php echo esc_url(get_permalink($related_id)); ?>"><?php echo esc_html(get_the_title($related_id)); ?></a></dd>
                    <?php endif; ?>
                </dl>
                <a class="ef-button ef-button-primary" href="<?php echo esc_url(ef_page_url('online-randevu')); ?>">Randevu Al</a>
                <a class="ef-button ef-button-outline" href="<?php echo esc_url($back_url); ?>">Tüm Olanaklar</a>
            </aside>
        </div>
    </div>

    <?php
endwhile;

get_footer();
