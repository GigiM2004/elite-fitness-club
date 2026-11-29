<?php
/**
 * Grup dersi detayı ve kayıt formu.
 */
get_header();

while (have_posts()) : the_post();
    $class_id = get_the_ID();
    $schedule = ef_get_repeater('schedule', $class_id);
    $objectives = ef_get_repeater('objectives', $class_id);
    $benefits = ef_get_repeater('benefits', $class_id);
    $prepare = ef_get_repeater('prepare', $class_id);
    $parts = ef_get_repeater('session_parts', $class_id);
    $trainer_id = (int) ef_get_meta('trainer_id', $class_id);
    $max_date = (new DateTime('today', wp_timezone()))->modify('+60 days')->format('Y-m-d');
    ?>

    <div class="ef-container ef-entry">
        <header class="ef-entry-header">
            <p class="ef-eyebrow">Grup Antrenmanı</p>
            <h1 class="ef-page-title"><?php the_title(); ?></h1>
            <p><?php echo esc_html(ef_get_meta('description', $class_id)); ?></p>
        </header>

        <?php if (has_post_thumbnail()) : ?>
            <div class="ef-program-image"><?php the_post_thumbnail('ef-card', array('alt' => esc_attr(ef_get_meta('image_alt', $class_id) ?: get_the_title()))); ?></div>
        <?php endif; ?>

        <div class="ef-program-layout">
            <div>
                <section>
                    <h2>Ders Bilgileri</h2>
                    <dl class="ef-info-list">
                        <dt>Zorluk Seviyesi</dt><dd><?php echo esc_html(ef_get_meta('difficulty', $class_id)); ?></dd>
                        <dt>Süre</dt><dd><?php echo esc_html(ef_get_meta('duration', $class_id)); ?> dakika</dd>
                        <dt>Maksimum Katılımcı</dt><dd><?php echo esc_html(ef_get_meta('capacity', $class_id)); ?> kişi</dd>
                        <dt>Ders Odağı</dt><dd><?php echo esc_html(ef_get_meta('focus', $class_id)); ?></dd>
                        <dt>Uygun Katılımcılar</dt><dd><?php echo esc_html(ef_get_meta('suitable', $class_id)); ?></dd>
                        <dt>Ekipman</dt><dd><?php echo esc_html(ef_get_meta('equipment', $class_id)); ?></dd>
                    </dl>
                </section>

                <section>
                    <h2>Ders İçeriği</h2>
                    <p><?php echo esc_html(ef_get_meta('expect', $class_id)); ?></p>
                    <?php if ($objectives) : ?>
                        <h3>Kazanımlar</h3>
                        <ul class="ef-detail-list">
                            <?php foreach ($objectives as $item) : ?>
                                <li><?php echo esc_html(isset($item['text']) ? $item['text'] : ''); ?></li>
                            <?php endforeach; ?>
                        </ul>
                    <?php endif; ?>
                    <?php if ($benefits) : ?>
                        <h3>Dersin Faydaları</h3>
                        <ul class="ef-detail-list">
                            <?php foreach ($benefits as $item) : ?>
                                <li><?php echo esc_html(isset($item['text']) ? $item['text'] : ''); ?></li>
                            <?php endforeach; ?>
                        </ul>
                    <?php endif; ?>
                </section>

                <?php if ($prepare) : ?>
                    <section>
                        <h2>Derse Hazırlık</h2>
                        <ul class="ef-detail-list">
                            <?php foreach ($prepare as $item) : ?>
                                <li><?php echo esc_html(isset($item['text']) ? $item['text'] : ''); ?></li>
                            <?php endforeach; ?>
                        </ul>
                    </section>
                <?php endif; ?>

                <?php if ($parts) : ?>
                    <section>
                        <h2>Seans Akışı</h2>
                        <table class="ef-table">
                            <thead><tr><th>Bölüm</th><th>Süre</th></tr></thead>
                            <tbody>
                            <?php foreach ($parts as $item) : ?>
                                <tr><td><?php echo esc_html(isset($item['part']) ? $item['part'] : ''); ?></td><td><?php echo esc_html(isset($item['duration']) ? $item['duration'] : ''); ?></td></tr>
                            <?php endforeach; ?>
                            </tbody>
                        </table>
                    </section>
                <?php endif; ?>

                <section>
                    <h2>Haftalık Seans Çizelgesi</h2>
                    <table class="ef-table">
                        <thead><tr><th>Gün</th><th>Saat</th></tr></thead>
                        <tbody>
                        <?php foreach ($schedule as $slot) : ?>
                            <tr><td><?php echo esc_html(isset($slot['day']) ? $slot['day'] : ''); ?></td><td><?php echo esc_html(isset($slot['time']) ? $slot['time'] : ''); ?></td></tr>
                        <?php endforeach; ?>
                        </tbody>
                    </table>
                </section>
            </div>

            <aside class="ef-program-aside">
                <?php if ($trainer_id) : ?>
                    <div class="ef-program-trainer">
                        <h3>Eğitmen</h3>
                        <?php if (has_post_thumbnail($trainer_id)) : ?>
                            <?php echo get_the_post_thumbnail($trainer_id, 'thumbnail', array('alt' => esc_attr(get_the_title($trainer_id)))); ?>
                        <?php endif; ?>
                        <strong><a href="<?php echo esc_url(get_permalink($trainer_id)); ?>"><?php echo esc_html(get_the_title($trainer_id)); ?></a></strong>
                        <span><?php echo esc_html(ef_get_meta('title', $trainer_id)); ?></span>
                    </div>
                <?php endif; ?>

                <h2>Sınıfa Kayıt Ol</h2>
                <?php if (isset($_GET['ef_registered'])) : ?>
                    <p class="ef-form-success">Kaydın oluşturuldu (<?php echo esc_html(sanitize_text_field(wp_unslash($_GET['ef_registered']))); ?>). Onaylandığında bilgilendirileceksin.</p>
                <?php endif; ?>
                <?php ef_render_form_messages(); ?>

                <form method="post" action="<?php echo esc_url(admin_url('admin-post.php')); ?>" class="ef-form">
                    <input type="hidden" name="action" value="ef_class_registration">
                    <input type="hidden" name="ef_class_id" value="<?php echo esc_attr($class_id); ?>">
                    <?php wp_nonce_field('ef_class_registration_action', 'ef_class_nonce'); ?>
                    <div class="ef-form-grid">
                        <div class="ef-field"><label for="ef-class-name">Ad Soyad <span class="ef-required">*</span></label><input id="ef-class-name" name="ef_name" type="text" value="<?php echo esc_attr(ef_old_value('name')); ?>" required></div>
                        <div class="ef-field"><label for="ef-class-email">E-posta <span class="ef-required">*</span></label><input id="ef-class-email" name="ef_email" type="email" value="<?php echo esc_attr(ef_old_value('email')); ?>" required></div>
                        <div class="ef-field"><label for="ef-class-phone">Telefon <span class="ef-required">*</span></label><input id="ef-class-phone" name="ef_phone" type="tel" value="<?php echo esc_attr(ef_old_value('phone')); ?>" required></div>
                        <div class="ef-field"><label for="ef-class-date">Tarih <span class="ef-required">*</span></label><input id="ef-class-date" name="ef_date" type="date" min="<?php echo esc_attr(gmdate('Y-m-d')); ?>" max="<?php echo esc_attr($max_date); ?>" required></div>
                        <div class="ef-field ef-field-full"><label for="ef-class-time">Saat <span class="ef-required">*</span></label>
                            <select id="ef-class-time" name="ef_time" required>
                                <option value="">Saat seçin</option>
                                <?php foreach ($schedule as $slot) : ?>
                                    <option value="<?php echo esc_attr(isset($slot['time']) ? $slot['time'] : ''); ?>" data-day="<?php echo esc_attr(isset($slot['day']) ? $slot['day'] : ''); ?>"><?php echo esc_html((isset($slot['day']) ? $slot['day'] : '') . ' — ' . (isset($slot['time']) ? $slot['time'] : '')); ?></option>
                                <?php endforeach; ?>
                            </select>
                        </div>
                        <div class="ef-field ef-field-full">
                            <label class="ef-consent"><input type="checkbox" name="ef_consent" value="1" required>
                            <span><a href="<?php echo esc_url(ef_page_url('gizlilik-politikasi')); ?>" target="_blank" rel="noopener">Gizlilik Politikası</a>'nı okudum, kişisel verilerimin işlenmesini kabul ediyorum. <span class="ef-required">*</span></span></label>
                        </div>
                    </div>
                    <p><button class="ef-button ef-button-primary" type="submit">Kaydı Oluştur</button></p>
                </form>
            </aside>
        </div>
    </div>

    <?php ef_render_post_gallery($class_id, 'Ders Galerisi'); ?>

    <?php
endwhile;

get_footer();
