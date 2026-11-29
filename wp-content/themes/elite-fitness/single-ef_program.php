<?php
/**
 * Antrenman programı detayı ve haftalık çizelge.
 */
get_header();

while (have_posts()) : the_post();
    $program_id = get_the_ID();
    $objectives = ef_get_repeater('objectives', $program_id);
    $content_items = ef_get_repeater('content', $program_id);
    $schedule = ef_get_repeater('weekly_schedule', $program_id);
    $trainer_id = (int) ef_get_meta('trainer_id', $program_id);
    $booking_url = ef_page_url('online-randevu') . '?training=individual&program=' . $program_id;
    ?>

    <div class="ef-container ef-entry">
        <header class="ef-entry-header">
            <p class="ef-eyebrow">Antrenman Programı</p>
            <h1 class="ef-page-title"><?php the_title(); ?></h1>
            <p><?php echo esc_html(ef_get_meta('description', $program_id)); ?></p>
        </header>

        <?php if (has_post_thumbnail()) : ?>
            <div class="ef-program-image"><?php the_post_thumbnail('ef-card', array('alt' => esc_attr(ef_get_meta('image_alt', $program_id) ?: get_the_title()))); ?></div>
        <?php endif; ?>

        <div class="ef-program-layout">
            <div>
                <section>
                    <h2>Antrenman Hedefleri</h2>
                    <ul class="ef-detail-list">
                        <?php foreach ($objectives as $item) : ?>
                            <li><?php echo esc_html(isset($item['text']) ? $item['text'] : ''); ?></li>
                        <?php endforeach; ?>
                    </ul>
                </section>

                <section>
                    <h2>Program İçeriği</h2>
                    <ul class="ef-detail-list">
                        <?php foreach ($content_items as $item) : ?>
                            <li><?php echo esc_html(isset($item['text']) ? $item['text'] : ''); ?></li>
                        <?php endforeach; ?>
                    </ul>
                </section>

                <section>
                    <h2>Haftalık Program</h2>
                    <?php if ($schedule) : ?>
                        <table class="ef-table">
                            <thead><tr><th>Gün</th><th>Çalışma</th><th>Süre</th></tr></thead>
                            <tbody>
                            <?php foreach ($schedule as $row) : ?>
                                <tr>
                                    <td><?php echo esc_html(isset($row['day']) ? $row['day'] : ''); ?></td>
                                    <td><?php echo esc_html(isset($row['topic']) ? $row['topic'] : ''); ?></td>
                                    <td><?php echo esc_html(isset($row['duration']) ? $row['duration'] : ''); ?> dk</td>
                                </tr>
                            <?php endforeach; ?>
                            </tbody>
                        </table>
                    <?php else : ?>
                        <p>Haftalık program henüz yayınlanmadı.</p>
                    <?php endif; ?>
                </section>
            </div>

            <aside class="ef-program-aside">
                <h2>Program Bilgileri</h2>
                <dl class="ef-info-list">
                    <dt>Zorluk</dt><dd><?php echo esc_html(ef_get_meta('difficulty', $program_id)); ?></dd>
                    <dt>Ekipman</dt><dd><?php echo esc_html(ef_get_meta('equipment', $program_id)); ?></dd>
                    <dt>Süre</dt><dd><?php echo esc_html(ef_get_meta('duration', $program_id)); ?> dakika</dd>
                    <dt>Antrenman Günleri</dt><dd><?php echo esc_html(ef_get_meta('days', $program_id)); ?></dd>
                    <dt>Uygun Katılımcılar</dt><dd><?php echo esc_html(ef_get_meta('suitable', $program_id)); ?></dd>
                </dl>

                <?php if ($trainer_id) : ?>
                    <div class="ef-program-trainer">
                        <h3>Atanan Antrenör</h3>
                        <?php if (has_post_thumbnail($trainer_id)) : ?>
                            <?php echo get_the_post_thumbnail($trainer_id, 'thumbnail', array('alt' => esc_attr(get_the_title($trainer_id)))); ?>
                        <?php endif; ?>
                        <strong><a href="<?php echo esc_url(get_permalink($trainer_id)); ?>"><?php echo esc_html(get_the_title($trainer_id)); ?></a></strong>
                        <span><?php echo esc_html(ef_get_meta('title', $trainer_id)); ?></span>
                    </div>
                <?php endif; ?>

                <a class="ef-button ef-button-primary" href="<?php echo esc_url($booking_url); ?>">Bu Programla Randevu Al</a>
            </aside>
        </div>
    </div>

    <?php ef_render_post_gallery($program_id, 'Program Galerisi'); ?>

    <?php
endwhile;

get_footer();
