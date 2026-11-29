<div class="ef-container">
    <div class="ef-section-head ef-reveal">
        <p class="ef-eyebrow">Başarılarımız</p>
        <h2><?php echo esc_html(ef_section_text('stats', 'title')); ?></h2>
        <p><?php echo esc_html(ef_section_text('stats', 'subtitle')); ?></p>
    </div>
    <?php
    $stat_defaults = array(
        1 => array('15+', 'Yıllık Deneyim'),
        2 => array('24', 'Uzman Antrenör'),
        3 => array('6.500+', 'Mutlu Üye'),
        4 => array('98%', 'Başarı Oranı'),
    );
    ?>
    <div class="ef-grid ef-grid-4 ef-stats">
        <?php for ($i = 1; $i <= 4; $i++) : ?>
            <div class="ef-stat ef-reveal">
                <strong><?php echo esc_html(ef_theme_option('ef_stat_' . $i . '_number', $stat_defaults[$i][0])); ?></strong>
                <span><?php echo esc_html(ef_theme_option('ef_stat_' . $i . '_label', $stat_defaults[$i][1])); ?></span>
            </div>
        <?php endfor; ?>
    </div>
</div>
