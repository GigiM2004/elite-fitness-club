<?php
$trainers = ef_get_trainers(array('posts_per_page' => 1, 'orderby' => 'menu_order'));
$photo = $trainers ? get_the_post_thumbnail_url($trainers[0]->ID, 'ef-card') : content_url('/uploads/elite-fitness/gym-training.jpg');
?>

<div class="ef-container ef-split">
    <div class="ef-split-media ef-reveal">
        <img src="<?php echo esc_url($photo); ?>" alt="Kişisel antrenman sırasında eğitmen ve danışan" loading="lazy">
        <div class="ef-split-badge"><strong>%100</strong><span>Sana özel program</span></div>
    </div>
    <div class="ef-split-content ef-reveal">
        <p class="ef-eyebrow">Bireysel Antrenman</p>
        <h2><?php echo esc_html(ef_section_text('individual', 'title')); ?></h2>
        <p><?php echo esc_html(ef_section_text('individual', 'subtitle')); ?></p>
        <ul class="ef-check-list">
            <li>Hedefine göre ölçülebilir program</li>
            <li>Haftalık ilerleme takibi ve geri bildirim</li>
            <li>Beslenme ve yaşam tarzı danışmanlığı</li>
            <li>Eğitmeninle esnek randevu planlaması</li>
        </ul>
        <a class="ef-button ef-button-primary" href="<?php echo esc_url(ef_page_url('bireysel-antrenman')); ?>">Bireysel Antrenmanı Keşfet</a>
    </div>
</div>
