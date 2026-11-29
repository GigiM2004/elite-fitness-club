<?php
/**
 * Salon detayı ve galeri.
 */
get_header();

while (have_posts()) : the_post();
    $facility_id = get_the_ID();
    $equipment = ef_get_repeater('equipment', $facility_id);
    $gallery_ids = array_filter(array_map('absint', explode(',', (string) ef_get_meta('gallery', $facility_id))));
    $gallery_ids = array_values(array_filter($gallery_ids, function ($id) { return wp_attachment_is_image($id); }));
    ?>

    <div class="ef-container ef-entry">
        <header class="ef-entry-header">
            <p class="ef-eyebrow">Salon</p>
            <h1 class="ef-page-title"><?php the_title(); ?></h1>
            <p><?php echo esc_html(ef_get_meta('description', $facility_id)); ?></p>
        </header>

        <?php if ($gallery_ids) : ?>
            <div class="ef-gallery">
                <?php foreach ($gallery_ids as $attachment_id) : ?>
                    <?php echo wp_get_attachment_image($attachment_id, 'ef-card', false, array('alt' => esc_attr(get_the_title($facility_id) . ' görünümü'), 'loading' => 'lazy')); ?>
                <?php endforeach; ?>
            </div>
        <?php elseif (has_post_thumbnail()) : ?>
            <div class="ef-program-image"><?php the_post_thumbnail('ef-card'); ?></div>
        <?php endif; ?>

        <div class="ef-program-layout">
            <div>
                <section>
                    <h2>Mevcut Ekipmanlar</h2>
                    <ul class="ef-detail-list">
                        <?php foreach ($equipment as $item) : ?>
                            <li><?php echo esc_html(isset($item['text']) ? $item['text'] : ''); ?></li>
                        <?php endforeach; ?>
                    </ul>
                </section>
            </div>
            <aside class="ef-program-aside">
                <h2>Salon Bilgileri</h2>
                <dl class="ef-info-list">
                    <dt>Konum</dt><dd><?php echo esc_html(ef_get_meta('location', $facility_id)); ?></dd>
                    <dt>Kapasite</dt><dd><?php echo esc_html(ef_get_meta('capacity', $facility_id)); ?> kişi</dd>
                    <dt>Açılış Saatleri</dt><dd><?php echo esc_html(ef_get_meta('hours', $facility_id)); ?></dd>
                    <dt>Saatlik Kiralama</dt><dd><?php echo esc_html(ef_format_price(ef_get_meta('rental_price', $facility_id))); ?></dd>
                </dl>
                <a class="ef-button ef-button-primary" href="<?php echo esc_url(ef_page_url('salon-kiralama') . '?facility=' . $facility_id); ?>">Kiralama Talebi Oluştur</a>
            </aside>
        </div>
    </div>

    <?php
endwhile;

get_footer();
