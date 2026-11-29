<?php
/**
 * Site alt bilgisi.
 */
?>
</main>

<footer class="ef-footer" id="ef-footer">
    <div class="ef-container">
        <div class="ef-footer-grid">
            <div class="ef-footer-brand">
                <span class="ef-logo-mark" aria-hidden="true">EF</span>
                <h2 class="ef-footer-title">ELITE FITNESS CLUB</h2>
                <p><?php echo esc_html(ef_theme_option('footer_text', 'Gücünü keşfet, sınırlarını aş.')); ?></p>
            </div>

            <div>
                <h2 class="ef-footer-heading">Hızlı Bağlantılar</h2>
                <?php
                wp_nav_menu(array(
                    'theme_location' => 'footer',
                    'menu_id'        => 'ef-footer-menu',
                    'menu_class'     => 'ef-footer-links',
                    'container'      => false,
                    'fallback_cb'    => '__return_false',
                ));
                ?>
            </div>

            <div>
                <h2 class="ef-footer-heading">İletişim</h2>
                <address class="ef-footer-contact">
                    <p><?php echo esc_html(ef_theme_option('contact_address')); ?></p>
                    <p><a href="tel:<?php echo esc_attr(preg_replace('/[^0-9+]/', '', (string) ef_theme_option('contact_phone'))); ?>"><?php echo esc_html(ef_theme_option('contact_phone')); ?></a></p>
                    <p><a href="mailto:<?php echo esc_attr((string) ef_theme_option('contact_email')); ?>"><?php echo esc_html(ef_theme_option('contact_email')); ?></a></p>
                    <p><?php echo esc_html(ef_theme_option('contact_hours')); ?></p>
                </address>
            </div>

            <div>
                <h2 class="ef-footer-heading">Bizi Takip Et</h2>
                <ul class="ef-social-links">
                    <?php foreach (array('Instagram' => 'social_instagram', 'YouTube' => 'social_youtube', 'Facebook' => 'social_facebook') as $label => $key) : ?>
                        <?php $url = ef_theme_option($key); ?>
                        <?php if ($url) : ?>
                            <li><a href="<?php echo esc_url($url); ?>" target="_blank" rel="noopener noreferrer"><?php echo esc_html($label); ?></a></li>
                        <?php endif; ?>
                    <?php endforeach; ?>
                </ul>
            </div>
        </div>

        <div class="ef-footer-bottom">
            <p><?php echo esc_html(ef_theme_option('copyright', '© 2026 Elite Fitness Club. Tüm hakları saklıdır.')); ?></p>
            <a href="<?php echo esc_url(get_permalink(get_page_by_path('gizlilik-politikasi', OBJECT, 'page'))); ?>">Gizlilik Politikası</a>
        </div>
    </div>
</footer>

<?php wp_footer(); ?>
</body>
</html>
