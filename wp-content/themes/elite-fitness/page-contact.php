<?php
/**
 * Template Name: İletişim
 */
/**
 * İletişim sayfası.
 */
get_header();
$page = get_queried_object();
$map = ef_theme_option('contact_map');
?>

<div class="ef-container ef-entry">
    <header class="ef-entry-header">
        <p class="ef-eyebrow">Bize Ulaşın</p>
        <h1 class="ef-page-title">İletişim</h1>
    </header>
    <?php if ($page && !empty($page->post_content)) : ?>
        <div class="ef-entry-content"><?php echo wp_kses_post(apply_filters('the_content', $page->post_content)); ?></div>
    <?php endif; ?>

    <div class="ef-grid ef-grid-2 ef-contact-grid">
        <div>
            <h2>İletişim Bilgileri</h2>
            <address class="ef-contact-info">
                <p><strong>Adres</strong><br><?php echo esc_html(ef_theme_option('contact_address')); ?></p>
                <p><strong>Telefon</strong><br><a href="tel:<?php echo esc_attr(preg_replace('/[^0-9+]/', '', (string) ef_theme_option('contact_phone'))); ?>"><?php echo esc_html(ef_theme_option('contact_phone')); ?></a></p>
                <p><strong>E-posta</strong><br><a href="mailto:<?php echo esc_attr((string) ef_theme_option('contact_email')); ?>"><?php echo esc_html(ef_theme_option('contact_email')); ?></a></p>
                <p><strong>Çalışma Saatleri</strong><br><?php echo esc_html(ef_theme_option('contact_hours')); ?></p>
            </address>
            <?php if ($map) : ?>
                <iframe class="ef-map" src="<?php echo esc_url($map); ?>" title="Elite Fitness Club harita konumu" loading="lazy" referrerpolicy="no-referrer-when-downgrade"></iframe>
            <?php endif; ?>
        </div>

        <div>
            <h2>Mesaj Gönder</h2>
            <?php if (isset($_GET['ef_sent'])) : ?>
                <p class="ef-form-success">Mesajın alındı. En kısa sürede dönüş yapacağız.</p>
            <?php endif; ?>
            <form method="post" action="<?php echo esc_url(admin_url('admin-post.php')); ?>" class="ef-form">
                <input type="hidden" name="action" value="ef_contact">
                <?php wp_nonce_field('ef_contact_action', 'ef_contact_nonce'); ?>
                <div class="ef-form-grid">
                    <div class="ef-field"><label for="ef-contact-name">Ad Soyad <span class="ef-required">*</span></label><input id="ef-contact-name" name="ef_name" type="text" required></div>
                    <div class="ef-field"><label for="ef-contact-email">E-posta <span class="ef-required">*</span></label><input id="ef-contact-email" name="ef_email" type="email" required></div>
                    <div class="ef-field ef-field-full"><label for="ef-contact-subject">Konu</label><input id="ef-contact-subject" name="ef_subject" type="text"></div>
                    <div class="ef-field ef-field-full"><label for="ef-contact-message">Mesaj <span class="ef-required">*</span></label><textarea id="ef-contact-message" name="ef_message" required></textarea></div>
                    <div class="ef-field ef-field-full">
                        <label class="ef-consent"><input type="checkbox" name="ef_consent" value="1" required>
                        <span><a href="<?php echo esc_url(ef_page_url('gizlilik-politikasi')); ?>" target="_blank" rel="noopener">Gizlilik Politikası</a>'nı okudum, kişisel verilerimin işlenmesini kabul ediyorum. <span class="ef-required">*</span></span></label>
                    </div>
                </div>
                <p><button class="ef-button ef-button-primary" type="submit">Mesajı Gönder</button></p>
            </form>
        </div>
    </div>
</div>

<?php get_footer(); ?>
