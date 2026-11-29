<?php
/**
 * Antrenör detay profili.
 */
get_header();

while (have_posts()) : the_post();
    $trainer_id = get_the_ID();
    $certificates = ef_get_repeater('certificates', $trainer_id);
    $availability = ef_get_repeater('availability', $trainer_id);
    $booking_url = ef_page_url('online-randevu') . '?trainer=' . $trainer_id;
    ?>

    <div class="ef-container ef-entry ef-trainer-detail">
        <div class="ef-trainer-hero">
            <div class="ef-trainer-photo">
                <?php if (has_post_thumbnail()) : ?>
                    <?php the_post_thumbnail('ef-portrait', array('alt' => esc_attr(ef_get_meta('photo_alt', $trainer_id) ?: get_the_title()))); ?>
                <?php endif; ?>
            </div>
            <div class="ef-trainer-intro">
                <p class="ef-eyebrow">Antrenör Profili</p>
                <h1 class="ef-page-title"><?php the_title(); ?></h1>
                <p class="ef-trainer-title"><?php echo esc_html(ef_get_meta('title', $trainer_id)); ?></p>
                <div class="ef-card-meta">
                    <span class="ef-tag ef-tag-accent"><?php echo esc_html(ef_get_meta('experience', $trainer_id)); ?> yıl deneyim</span>
                    <span class="ef-tag"><?php echo esc_html(ef_get_meta('training_types', $trainer_id)); ?></span>
                </div>
                <a class="ef-button ef-button-primary" href="<?php echo esc_url($booking_url); ?>">Bu Antrenörle Randevu Al</a>
            </div>
        </div>

        <div class="ef-trainer-content">
            <section>
                <h2>Biyografi</h2>
                <?php
                $bio = ef_get_meta('bio', $trainer_id);
                echo $bio ? '<p>' . esc_html($bio) . '</p>' : '<div class="ef-entry-content">' . wp_kses_post(get_the_content()) . '</div>';
                ?>
            </section>

            <section>
                <h2>Eğitim</h2>
                <p><?php echo esc_html(ef_get_meta('education', $trainer_id)); ?></p>
            </section>

            <section>
                <h2>Sertifikalar ve Yeterlilikler</h2>
                <ul class="ef-detail-list">
                    <?php foreach ($certificates as $cert) : ?>
                        <li><strong><?php echo esc_html(isset($cert['name']) ? $cert['name'] : ''); ?></strong> — <?php echo esc_html((isset($cert['issuer']) ? $cert['issuer'] : '') . ' (' . (isset($cert['year']) ? $cert['year'] : '') . ')'); ?></li>
                    <?php endforeach; ?>
                </ul>
            </section>

            <section>
                <h2>Uzmanlık Alanları</h2>
                <p><?php echo esc_html(ef_get_meta('specialties', $trainer_id)); ?></p>
            </section>

            <section>
                <h2>Haftalık Çalışma Programı</h2>
                <?php if ($availability) : ?>
                    <table class="ef-table">
                        <thead><tr><th>Gün</th><th>Başlangıç</th><th>Bitiş</th></tr></thead>
                        <tbody>
                        <?php foreach ($availability as $slot) : ?>
                            <tr><td><?php echo esc_html(isset($slot['day']) ? $slot['day'] : ''); ?></td><td><?php echo esc_html(isset($slot['start']) ? $slot['start'] : ''); ?></td><td><?php echo esc_html(isset($slot['end']) ? $slot['end'] : ''); ?></td></tr>
                        <?php endforeach; ?>
                        </tbody>
                    </table>
                <?php else : ?>
                    <p>Çalışma programı henüz güncellenmedi.</p>
                <?php endif; ?>
            </section>

            <section class="ef-booking-calendar" data-trainer-id="<?php echo esc_attr($trainer_id); ?>" data-booking-url="<?php echo esc_url($booking_url); ?>">
                <h2>Online Randevu Takvimi</h2>
                <p>Müsait tarih ve saatleri görüp doğrudan randevu oluşturabilirsin. Rezervasyonlar bugünden itibaren 60 gün ileriye açıktır.</p>
                <?php
                $availability = function_exists('ef_trainer_availability') ? ef_trainer_availability($trainer_id) : array();
                $day_short = array(1 => 'Pzt', 2 => 'Sal', 3 => 'Çar', 4 => 'Per', 5 => 'Cum', 6 => 'Cmt', 7 => 'Paz');
                $day_long = array(1 => 'Pazartesi', 2 => 'Salı', 3 => 'Çarşamba', 4 => 'Perşembe', 5 => 'Cuma', 6 => 'Cumartesi', 7 => 'Pazar');
                ?>
                <div class="ef-calendar-grid" id="ef-calendar-grid" aria-label="Müsait tarihler">
                    <?php for ($i = 0; $i < 14; $i++) : ?>
                        <?php
                        $day = new DateTime('today +' . $i . ' days', wp_timezone());
                        $num = (int) $day->format('N');
                        $works = isset($availability[$day_long[$num]]);
                        ?>
                        <button type="button" class="ef-cal-day<?php echo $works ? ' ef-cal-day-works' : ''; ?>"
                                data-date="<?php echo esc_attr($day->format('Y-m-d')); ?>"
                                data-trainer="<?php echo esc_attr($trainer_id); ?>"
                                data-duration="60"
                                aria-label="<?php echo esc_attr($day_long[$num] . ' ' . $day->format('d.m.Y')); ?>"
                                <?php echo $works ? '' : 'disabled'; ?>>
                            <span class="ef-cal-day-name"><?php echo esc_html($day_short[$num]); ?></span>
                            <strong><?php echo esc_html($day->format('d')); ?></strong>
                            <span class="ef-cal-day-month"><?php echo esc_html($day->format('m')); ?></span>
                        </button>
                    <?php endfor; ?>
                </div>
                <div class="ef-calendar-slots" id="ef-calendar-slots"><p>Bir tarih seçtiğinizde müsait saatler burada listelenir.</p></div>
                <a class="ef-button ef-button-outline" href="<?php echo esc_url($booking_url); ?>">Randevu Formuna Git</a>
            </section>
        </div>
    </div>

    <?php ef_render_post_gallery($trainer_id, 'Antrenör Galerisi'); ?>

    <?php
endwhile;

get_footer();
