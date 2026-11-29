<?php
/**
 * Template Name: Salon Kiralama
 */
/**
 * Salon kiralama formu.
 */
get_header();
$page = get_queried_object();
$facilities = ef_get_facilities(array('posts_per_page' => 4));
$facility_pre = absint(isset($_GET['facility']) ? $_GET['facility'] : 0);
$reference = isset($_GET['ef_rented']) ? sanitize_text_field(wp_unslash($_GET['ef_rented'])) : '';
$min_date = wp_date('Y-m-d');
$max_date = (new DateTime('today', wp_timezone()))->modify('+60 days')->format('Y-m-d');
?>

<div class="ef-container ef-entry">
    <header class="ef-entry-header">
        <p class="ef-eyebrow">Özel Alan</p>
        <h1 class="ef-page-title">Salon Kiralama</h1>
        <?php if ($page && !empty($page->post_content)) : ?>
            <div class="ef-entry-content"><?php echo wp_kses_post(apply_filters('the_content', $page->post_content)); ?></div>
        <?php endif; ?>
    </header>

    <?php if ($reference) : ?>
        <div class="ef-confirmation" role="status">
            <h2>Kiralama talebin alındı!</h2>
            <p>Talebin numarası: <strong><?php echo esc_html($reference); ?></strong>. Yönetici onayı sonrasında bilgilendirileceksin. Onaylanana kadar rezervasyon "bekliyor" durumundadır.</p>
        </div>
    <?php else : ?>
        <?php ef_render_form_messages(); ?>
        <form method="post" action="<?php echo esc_url(admin_url('admin-post.php')); ?>" class="ef-booking-form">
            <input type="hidden" name="action" value="ef_rental">
            <?php wp_nonce_field('ef_rental_action', 'ef_rental_nonce'); ?>
            <div class="ef-form-grid">
                <div class="ef-field"><label for="ef-rental-name">Ad Soyad <span class="ef-required">*</span></label><input id="ef-rental-name" name="ef_name" type="text" value="<?php echo esc_attr(ef_old_value('name')); ?>" required></div>
                <div class="ef-field"><label for="ef-rental-email">E-posta <span class="ef-required">*</span></label><input id="ef-rental-email" name="ef_email" type="email" value="<?php echo esc_attr(ef_old_value('email')); ?>" required></div>
                <div class="ef-field"><label for="ef-rental-phone">Telefon <span class="ef-required">*</span></label><input id="ef-rental-phone" name="ef_phone" type="tel" value="<?php echo esc_attr(ef_old_value('phone')); ?>" required></div>
                <div class="ef-field"><label for="ef-rental-facility">Salon <span class="ef-required">*</span></label>
                    <select id="ef-rental-facility" name="ef_facility_id" required>
                        <option value="">Salon seçin</option>
                        <?php foreach ($facilities as $facility) : ?>
                            <option value="<?php echo esc_attr($facility->ID); ?>"<?php selected($facility_pre, $facility->ID); ?>><?php echo esc_html($facility->post_title); ?></option>
                        <?php endforeach; ?>
                    </select>
                </div>
                <div class="ef-field"><label for="ef-rental-date">Rezervasyon Tarihi <span class="ef-required">*</span></label><input id="ef-rental-date" name="ef_date" type="date" min="<?php echo esc_attr($min_date); ?>" max="<?php echo esc_attr($max_date); ?>" value="<?php echo esc_attr(ef_old_value('date')); ?>" required></div>
                <div class="ef-field"><label for="ef-rental-participants">Katılımcı Sayısı <span class="ef-required">*</span></label><input id="ef-rental-participants" name="ef_participants" type="number" min="1" max="100" value="<?php echo esc_attr(ef_old_value('participants', '1')); ?>" required></div>
                <div class="ef-field"><label for="ef-rental-start">Başlangıç Saati <span class="ef-required">*</span></label><input id="ef-rental-start" name="ef_start" type="time" value="<?php echo esc_attr(ef_old_value('start_time')); ?>" required></div>
                <div class="ef-field"><label for="ef-rental-end">Bitiş Saati <span class="ef-required">*</span></label><input id="ef-rental-end" name="ef_end" type="time" value="<?php echo esc_attr(ef_old_value('end_time')); ?>" required></div>
                <div class="ef-field ef-field-full"><label for="ef-rental-requests">Ek İstekler</label><textarea id="ef-rental-requests" name="ef_requests"><?php echo esc_textarea(ef_old_value('requests')); ?></textarea></div>
                <div class="ef-field ef-field-full">
                    <label class="ef-consent"><input type="checkbox" name="ef_consent" value="1" required>
                    <span><a href="<?php echo esc_url(ef_page_url('gizlilik-politikasi')); ?>" target="_blank" rel="noopener">Gizlilik Politikası</a>'nı okudum, kişisel verilerimin işlenmesini kabul ediyorum. <span class="ef-required">*</span></span></label>
                </div>
            </div>
            <p><button class="ef-button ef-button-primary" type="submit">Kiralama Talebi Gönder</button></p>
        </form>
    <?php endif; ?>
</div>

<?php get_footer(); ?>
