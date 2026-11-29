<?php
/**
 * Template Name: Online Randevu
 */
/**
 * Online randevu sayfası.
 */
get_header();
$page = get_queried_object();

$training = isset($_GET['training']) ? sanitize_text_field(wp_unslash($_GET['training'])) : 'individual';
$trainer_pre = absint(isset($_GET['trainer']) ? $_GET['trainer'] : 0);
$package_pre = absint(isset($_GET['package']) ? $_GET['package'] : 0);
$date_pre = isset($_GET['date']) ? sanitize_text_field(wp_unslash($_GET['date'])) : '';
$duration_pre = absint(isset($_GET['duration']) ? $_GET['duration'] : 60);
if (!in_array($duration_pre, array(30, 45, 60, 90), true)) { $duration_pre = 60; }

$trainers = ef_get_trainers(array('posts_per_page' => 6));
$packages = ef_get_packages(array('posts_per_page' => 6));
$min_date = wp_date('Y-m-d');
$max_date = (new DateTime('today', wp_timezone()))->modify('+60 days')->format('Y-m-d');
$reference = isset($_GET['ef_booked']) ? sanitize_text_field(wp_unslash($_GET['ef_booked'])) : '';

$booking = null;
if ($reference) {
    $query = new WP_Query(array(
        'post_type'      => 'ef_booking',
        'post_status'    => 'publish',
        'posts_per_page' => 1,
        'meta_query'     => array(array('key' => '_ef_reference', 'value' => $reference, 'compare' => '=')),
    ));
    if ($query->have_posts()) { $booking = $query->posts[0]; }
}
?>

<div class="ef-container ef-entry">
    <header class="ef-entry-header">
        <p class="ef-eyebrow">Randevu</p>
        <h1 class="ef-page-title">Online Randevu</h1>
        <?php if ($page && !empty($page->post_content)) : ?>
            <div class="ef-entry-content"><?php echo wp_kses_post(apply_filters('the_content', $page->post_content)); ?></div>
        <?php endif; ?>
    </header>

    <?php if ($booking) : ?>
        <div class="ef-confirmation" role="status">
            <p class="ef-eyebrow">Randevun Oluşturuldu</p>
            <h2>Talebin alındı, <?php echo esc_html(ef_get_meta('name', $booking->ID)); ?>!</h2>
            <p>Randevu numaran: <strong><?php echo esc_html($reference); ?></strong>. Yönetici onayı sonrasında e-posta ile bilgilendirileceksin. Onaylanana kadar randevu "bekliyor" durumundadır.</p>
            <dl class="ef-info-list">
                <dt>Eğitmen</dt><dd><?php echo esc_html(get_the_title((int) ef_get_meta('trainer_id', $booking->ID))); ?></dd>
                <dt>Tarih ve Saat</dt><dd><?php echo esc_html(ef_get_meta('date', $booking->ID) . ' ' . ef_get_meta('time', $booking->ID)); ?></dd>
                <dt>Süre</dt><dd><?php echo esc_html(ef_get_meta('duration', $booking->ID)); ?> dakika</dd>
                <dt>Paket</dt><dd><?php echo esc_html(ef_get_meta('package_id', $booking->ID) ? get_the_title((int) ef_get_meta('package_id', $booking->ID)) : 'Paket seçilmedi'); ?></dd>
                <dt>Durum</dt><dd>Bekliyor</dd>
            </dl>
            <a class="ef-button ef-button-outline" href="<?php echo esc_url(ef_page_url('ana-sayfa')); ?>">Ana Sayfaya Dön</a>
        </div>
    <?php else : ?>
        <?php ef_render_form_messages(); ?>
        <form method="post" action="<?php echo esc_url(admin_url('admin-post.php')); ?>" class="ef-booking-form" id="ef-booking-form">
            <input type="hidden" name="action" value="ef_booking">
            <?php wp_nonce_field('ef_booking_action', 'ef_booking_nonce'); ?>

            <fieldset class="ef-form-section">
                <legend>1. Antrenman Bilgileri</legend>
                <div class="ef-form-grid">
                    <div class="ef-field">
                        <label for="ef-booking-training">Antrenman Türü <span class="ef-required">*</span></label>
                        <select id="ef-booking-training" name="ef_training_type" required>
                            <option value="individual"<?php selected($training, 'individual'); ?>>Bireysel Antrenman</option>
                            <option value="group"<?php selected($training, 'group'); ?>>Grup Antrenmanı</option>
                        </select>
                    </div>
                    <div class="ef-field">
                        <label for="ef-booking-trainer">Antrenör <span class="ef-required">*</span></label>
                        <select id="ef-booking-trainer" name="ef_trainer_id" required>
                            <option value="">Antrenör seçin</option>
                            <?php foreach ($trainers as $trainer) : ?>
                                <option value="<?php echo esc_attr($trainer->ID); ?>"<?php selected($trainer_pre, $trainer->ID); ?>><?php echo esc_html($trainer->post_title); ?> — <?php echo esc_html(ef_get_meta('title', $trainer->ID)); ?></option>
                            <?php endforeach; ?>
                        </select>
                    </div>
                    <div class="ef-field">
                        <label for="ef-booking-package">Paket</label>
                        <select id="ef-booking-package" name="ef_package_id">
                            <option value="">Paket seçin (isteğe bağlı)</option>
                            <?php foreach ($packages as $package) : ?>
                                <option value="<?php echo esc_attr($package->ID); ?>" data-duration="<?php echo esc_attr(ef_get_meta('duration', $package->ID)); ?>"<?php selected($package_pre, $package->ID); ?>><?php echo esc_html($package->post_title); ?> — <?php echo esc_html(ef_format_price(ef_get_meta('price', $package->ID))); ?></option>
                            <?php endforeach; ?>
                        </select>
                    </div>
                    <div class="ef-field">
                        <label for="ef-booking-duration">Seans Süresi <span class="ef-required">*</span></label>
                        <select id="ef-booking-duration" name="ef_duration" required>
                            <?php foreach (array(30, 45, 60, 90) as $d) : ?>
                                <option value="<?php echo esc_attr($d); ?>"<?php selected($duration_pre, $d); ?>><?php echo esc_html($d); ?> dakika</option>
                            <?php endforeach; ?>
                        </select>
                    </div>
                </div>
            </fieldset>

            <fieldset class="ef-form-section">
                <legend>2. Tarih ve Saat</legend>
                <div class="ef-form-grid">
                    <div class="ef-field">
                        <label for="ef-booking-date">Tercih Edilen Tarih <span class="ef-required">*</span></label>
                        <input id="ef-booking-date" name="ef_date" type="date" min="<?php echo esc_attr($min_date); ?>" max="<?php echo esc_attr($max_date); ?>" value="<?php echo esc_attr(ef_old_value('date', $date_pre)); ?>" required>
                    </div>
                    <div class="ef-field">
                        <label for="ef-booking-time">Müsait Saat <span class="ef-required">*</span></label>
                        <select id="ef-booking-time" name="ef_time" required>
                            <option value="">Önce tarih seçin</option>
                        </select>
                        <small>Müsait saatler eğitmenin çalışma programına göre listelenir. Rezervasyon en az 2 saat önceden alınabilir.</small>
                    </div>
                </div>
            </fieldset>

            <fieldset class="ef-form-section">
                <legend>3. İletişim Bilgileri</legend>
                <div class="ef-form-grid">
                    <div class="ef-field"><label for="ef-booking-name">Ad Soyad <span class="ef-required">*</span></label><input id="ef-booking-name" name="ef_name" type="text" value="<?php echo esc_attr(ef_old_value('name')); ?>" required></div>
                    <div class="ef-field"><label for="ef-booking-email">E-posta <span class="ef-required">*</span></label><input id="ef-booking-email" name="ef_email" type="email" value="<?php echo esc_attr(ef_old_value('email')); ?>" required></div>
                    <div class="ef-field ef-field-full"><label for="ef-booking-phone">Telefon <span class="ef-required">*</span></label><input id="ef-booking-phone" name="ef_phone" type="tel" value="<?php echo esc_attr(ef_old_value('phone')); ?>" required></div>
                    <div class="ef-field ef-field-full"><label for="ef-booking-message">Ek Mesaj</label><textarea id="ef-booking-message" name="ef_message"><?php echo esc_textarea(ef_old_value('message')); ?></textarea></div>
                    <div class="ef-field ef-field-full">
                        <label class="ef-consent"><input type="checkbox" name="ef_consent" value="1" required>
                        <span><a href="<?php echo esc_url(ef_page_url('gizlilik-politikasi')); ?>" target="_blank" rel="noopener">Gizlilik Politikası</a>'nı okudum, kişisel verilerimin randevu oluşturma amacıyla işlenmesini kabul ediyorum. <span class="ef-required">*</span></span></label>
                    </div>
                </div>
            </fieldset>

            <p><button class="ef-button ef-button-primary" type="submit">Randevu Talebini Gönder</button></p>
        </form>
    <?php endif; ?>
</div>

<?php get_footer(); ?>
