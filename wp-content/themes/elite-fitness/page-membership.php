<?php
/**
 * Template Name: Üyelik İşlemleri
 */
/**
 * Üyelik planları ve başvuru formu.
 */
get_header();
$page = get_queried_object();
$plans = get_posts(array('post_type' => 'ef_membership_plan', 'posts_per_page' => 4, 'orderby' => 'menu_order', 'order' => 'ASC'));
$plan_pre = absint(isset($_GET['plan']) ? $_GET['plan'] : 0);
$reference = isset($_GET['ef_applied']) ? sanitize_text_field(wp_unslash($_GET['ef_applied'])) : '';
?>

<div class="ef-container ef-entry">
    <header class="ef-entry-header">
        <p class="ef-eyebrow">Üyelik</p>
        <h1 class="ef-page-title">Üyelik İşlemleri</h1>
        <?php if ($page && !empty($page->post_content)) : ?>
            <div class="ef-entry-content"><?php echo wp_kses_post(apply_filters('the_content', $page->post_content)); ?></div>
        <?php endif; ?>
    </header>

    <div class="ef-grid ef-grid-4">
        <?php foreach ($plans as $plan) : ?>
            <?php $featured = ef_get_meta('featured', $plan->ID) === '1'; ?>
            <article class="ef-price-card<?php echo $featured ? ' ef-price-featured' : ''; ?>">
                <?php if ($featured) : ?><span class="ef-price-badge">En Popüler</span><?php endif; ?>
                <h2><?php echo esc_html($plan->post_title); ?></h2>
                <p class="ef-price"><?php echo esc_html(ef_format_price(ef_get_meta('price', $plan->ID))); ?></p>
                <p class="ef-price-meta"><?php echo esc_html(ef_get_meta('duration', $plan->ID)); ?> süreyle geçerli</p>
                <ul class="ef-detail-list">
                    <?php foreach (ef_get_repeater('benefits', $plan->ID) as $benefit) : ?>
                        <li><?php echo esc_html(isset($benefit['text']) ? $benefit['text'] : ''); ?></li>
                    <?php endforeach; ?>
                </ul>
                <a class="ef-button <?php echo $featured ? 'ef-button-primary' : 'ef-button-outline'; ?>" href="#ef-membership-form">Bu Planı Seç</a>
            </article>
        <?php endforeach; ?>
    </div>

    <?php ef_render_payment_box(); ?>

    <div id="ef-membership-form" class="ef-membership-form">
        <h2>Üyelik Başvurusu</h2>
        <?php if ($reference) : ?>
            <div class="ef-confirmation" role="status">
                <h3>Başvurun alındı!</h3>
                <p>Başvuru numaran: <strong><?php echo esc_html($reference); ?></strong>. Üyeliğin yönetici onayına alındı; onaylanana kadar aktif değildir.</p>
            </div>
        <?php else : ?>
            <?php ef_render_form_messages(); ?>
            <form method="post" action="<?php echo esc_url(admin_url('admin-post.php')); ?>" class="ef-booking-form">
                <input type="hidden" name="action" value="ef_membership">
                <?php wp_nonce_field('ef_membership_action', 'ef_membership_nonce'); ?>
                <div class="ef-form-grid">
                    <div class="ef-field"><label for="ef-member-name">Ad Soyad <span class="ef-required">*</span></label><input id="ef-member-name" name="ef_name" type="text" value="<?php echo esc_attr(ef_old_value('name')); ?>" required></div>
                    <div class="ef-field"><label for="ef-member-email">E-posta <span class="ef-required">*</span></label><input id="ef-member-email" name="ef_email" type="email" value="<?php echo esc_attr(ef_old_value('email')); ?>" required></div>
                    <div class="ef-field"><label for="ef-member-phone">Telefon <span class="ef-required">*</span></label><input id="ef-member-phone" name="ef_phone" type="tel" value="<?php echo esc_attr(ef_old_value('phone')); ?>" required></div>
                    <div class="ef-field"><label for="ef-member-plan">Üyelik Planı <span class="ef-required">*</span></label>
                        <select id="ef-member-plan" name="ef_plan_id" required>
                            <option value="">Plan seçin</option>
                            <?php foreach ($plans as $plan) : ?>
                                <option value="<?php echo esc_attr($plan->ID); ?>"<?php selected($plan_pre, $plan->ID); ?>><?php echo esc_html($plan->post_title); ?></option>
                            <?php endforeach; ?>
                        </select>
                    </div>
                    <div class="ef-field ef-field-full"><label for="ef-member-address">Adres</label><textarea id="ef-member-address" name="ef_address"><?php echo esc_textarea(ef_old_value('address')); ?></textarea></div>
                    <div class="ef-field ef-field-full">
                        <label class="ef-consent"><input type="checkbox" name="ef_consent" value="1" required>
                        <span><a href="<?php echo esc_url(ef_page_url('gizlilik-politikasi')); ?>" target="_blank" rel="noopener">Gizlilik Politikası</a>'nı okudum, kişisel verilerimin üyelik başvurusu amacıyla işlenmesini kabul ediyorum. <span class="ef-required">*</span></span></label>
                    </div>
                </div>
                <p><button class="ef-button ef-button-primary" type="submit">Başvuruyu Gönder</button></p>
            </form>
        <?php endif; ?>
    </div>
</div>

<?php get_footer(); ?>
