<?php
$cta_url = ef_theme_option('ef_cta_button_url', '');
if (!$cta_url) { $cta_url = ef_page_url('online-randevu'); }
?>

<div class="ef-container">
    <div class="ef-cta-band ef-reveal">
        <div>
            <h2><?php echo esc_html(ef_theme_option('ef_cta_title', 'İlk Adımı At. Güçlenmeye Bugün Başla.')); ?></h2>
            <p><?php echo esc_html(ef_theme_option('ef_cta_text')); ?></p>
        </div>
        <a class="ef-button ef-button-primary" href="<?php echo esc_url($cta_url); ?>"><?php echo esc_html(ef_theme_option('ef_cta_button', 'Hemen Randevu Al')); ?></a>
    </div>
</div>
