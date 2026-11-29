<?php
/**
 * Template Name: Bireysel Antrenman
 * Bireysel antrenman tanıtımı, hedefler, program, eğitmenler, uygunluk ve fiyatlar.
 */
get_header();

$page = get_queried_object();
$trainers = ef_get_trainers(array('posts_per_page' => 6));
$packages = ef_get_packages(array('posts_per_page' => 6));

$individual_image = ef_theme_option('ef_individual_image', '');
if (!$individual_image) {
    $individual_image = content_url('/uploads/elite-fitness/gym-training.jpg');
}
$individual_intro = ef_theme_option('ef_individual_intro', 'Hedeflerine göre tamamen sana özel hazırlanan bireysel antrenman programları.');
$objectives_raw = (string) ef_theme_option('ef_individual_objectives', '');
$objectives = array_filter(array_map('trim', explode("\n", $objectives_raw)));
$steps_raw = (string) ef_theme_option('ef_individual_plan_steps', '');
$steps = array_filter(array_map('trim', explode("\n", $steps_raw)));

$training = isset($_GET['training']) ? sanitize_text_field(wp_unslash($_GET['training'])) : 'individual';
$trainer_pre = absint(isset($_GET['trainer']) ? $_GET['trainer'] : 0);
$package_pre = absint(isset($_GET['package']) ? $_GET['package'] : 0);
$date_pre = isset($_GET['date']) ? sanitize_text_field(wp_unslash($_GET['date'])) : '';
$duration_pre = absint(isset($_GET['duration']) ? $_GET['duration'] : 60);
if (!in_array($duration_pre, array(30, 45, 60, 90), true)) {
    $duration_pre = 60;
}
?>

<section class="ef-individual-hero" aria-label="Bireysel antrenman tanıtımı">
    <img src="<?php echo esc_url($individual_image); ?>" alt="Bireysel antrenman sırasında eğitmen ve danışan" class="ef-individual-hero-img">
    <div class="ef-individual-hero-overlay"></div>
    <div class="ef-container ef-individual-hero-inner">
        <p class="ef-eyebrow">Sana Özel Antrenman</p>
        <h1 class="ef-page-title">Bireysel Antrenman</h1>
        <p class="ef-individual-lead"><?php echo esc_html($individual_intro); ?></p>
        <div class="ef-hero-actions">
            <a class="ef-button ef-button-primary" href="<?php echo esc_url(ef_page_url('online-randevu')); ?>">Hemen Randevu Al</a>
            <a class="ef-button ef-button-outline" href="#ef-individual-trainers">Eğitmenleri Gör</a>
        </div>
    </div>
</section>

<div class="ef-container ef-entry">
    <?php if ($page && !empty($page->post_content)) : ?>
        <div class="ef-entry-content"><?php echo wp_kses_post(apply_filters('the_content', $page->post_content)); ?></div>
    <?php endif; ?>
</div>

<div class="ef-section ef-section-alt">
    <div class="ef-container">
        <div class="ef-section-head"><p class="ef-eyebrow">Avantajlar</p><h2>Bireysel Antrenmanın Faydaları</h2></div>
        <div class="ef-grid ef-grid-3">
            <?php foreach (array(
                array('Kişisel Program', 'Hedeflerin, seviyen ve sağlık geçmişin dikkate alınarak program hazırlanır.'),
                array('Ölçülebilir İlerleme', 'Haftalık takip ve düzenli ölçümlerle gelişimin görünür olur.'),
                array('Motivasyon ve Disiplin', 'Eğitmenin yanında olduğu için programına daha kolay bağlı kalırsın.'),
                array('Güvenli Teknik', 'Hareketler başlangıçta öğretilir ve düzenli olarak düzeltilir.'),
                array('Beslenme Desteği', 'Antrenmanını destekleyen sürdürülebilir beslenme önerileri.'),
                array('Esnek Planlama', 'Randevularını eğitmeninin müsait saatlerine göre ayarlarsın.'),
            ) as $benefit) : ?>
                <article class="ef-card"><div class="ef-card-body"><h3><?php echo esc_html($benefit[0]); ?></h3><p><?php echo esc_html($benefit[1]); ?></p></div></article>
            <?php endforeach; ?>
        </div>
    </div>
</div>

<div class="ef-section">
    <div class="ef-container">
        <div class="ef-section-head"><p class="ef-eyebrow">Anlaşılır Bilgi</p><h2>Bireysel Antrenman Nedir?</h2></div>
        <div class="ef-grid ef-grid-2">
            <article class="ef-info-card">
                <h3>Nedir?</h3>
                <p><?php echo esc_html(ef_theme_option('ef_individual_what', '')); ?></p>
            </article>
            <article class="ef-info-card">
                <h3>Kimler İçin Uygundur?</h3>
                <p><?php echo esc_html(ef_theme_option('ef_individual_who', '')); ?></p>
            </article>
        </div>
    </div>
</div>

<div class="ef-section ef-section-alt">
    <div class="ef-container">
        <div class="ef-section-head"><p class="ef-eyebrow">İlk Gün</p><h2>İlk Seansta Ne Olur?</h2><p><?php echo esc_html(ef_theme_option('ef_individual_first', '')); ?></p></div>
        <h3 class="ef-subheading">Seans Akışı</h3>
        <div class="ef-grid ef-grid-4">
            <?php foreach (ef_option_lines('ef_individual_flow') as $index => $step) : ?>
                <article class="ef-step-card"><span class="ef-step-number"><?php echo esc_html((string) ($index + 1)); ?></span><h3><?php echo esc_html($step); ?></h3></article>
            <?php endforeach; ?>
        </div>
    </div>
</div>

<div class="ef-section">
    <div class="ef-container">
        <div class="ef-section-head"><p class="ef-eyebrow">SSS</p><h2>Bireysel Antrenman Hakkında Sıkça Sorulanlar</h2></div>
        <?php ef_render_faq_category('Bireysel Antrenman'); ?>
    </div>
</div>

<?php if ($objectives) : ?>
    <div class="ef-section">
        <div class="ef-container">
            <div class="ef-section-head"><p class="ef-eyebrow">Hedefler</p><h2>Antrenman Hedefleri</h2><p>Hedeflerin birlikte belirlenir, program bu hedeflere göre şekillenir.</p></div>
            <div class="ef-grid ef-grid-2">
                <?php foreach ($objectives as $objective) : ?>
                    <div class="ef-objective"><span aria-hidden="true">✓</span><p><?php echo esc_html($objective); ?></p></div>
                <?php endforeach; ?>
            </div>
        </div>
    </div>
<?php endif; ?>

<?php if ($steps) : ?>
    <div class="ef-section ef-section-alt">
        <div class="ef-container">
            <div class="ef-section-head"><p class="ef-eyebrow">Yol Haritası</p><h2>Kişisel Antrenman Programı Nasıl Hazırlanır?</h2></div>
            <div class="ef-grid ef-grid-4">
                <?php foreach ($steps as $index => $step) : ?>
                    <article class="ef-step-card">
                        <span class="ef-step-number"><?php echo esc_html((string) ($index + 1)); ?></span>
                        <h3><?php echo esc_html($step); ?></h3>
                    </article>
                <?php endforeach; ?>
            </div>
        </div>
    </div>
<?php endif; ?>

<div class="ef-section" id="ef-individual-trainers">
    <div class="ef-container">
        <div class="ef-section-head"><p class="ef-eyebrow">Ekip</p><h2>Bireysel Antrenman Eğitmenleri</h2><p>Eğitmenini seç, uygun gün ve saati birlikte planlayalım.</p></div>
        <div class="ef-grid ef-grid-3">
            <?php foreach ($trainers as $trainer) : ?>
                <article class="ef-card ef-trainer-mini">
                    <a class="ef-card-image ef-portrait" href="<?php echo esc_url(get_permalink($trainer)); ?>"><?php ef_card_image($trainer, 'ef-portrait'); ?></a>
                    <div class="ef-card-body">
                        <span class="ef-tag ef-tag-accent"><?php echo esc_html(ef_get_meta('title', $trainer->ID)); ?></span>
                        <h3 class="ef-card-title"><a href="<?php echo esc_url(get_permalink($trainer)); ?>"><?php echo esc_html($trainer->post_title); ?></a></h3>
                        <p><?php echo esc_html(ef_get_meta('experience', $trainer->ID)); ?> yıl deneyim · <?php echo esc_html(ef_get_meta('specialties', $trainer->ID)); ?></p>
                        <a class="ef-button ef-button-primary ef-button-small" href="<?php echo esc_url(ef_page_url('online-randevu') . '?trainer=' . $trainer->ID . '&training=individual'); ?>">Bu Eğitmenle Randevu Al</a>
                    </div>
                </article>
            <?php endforeach; ?>
        </div>
    </div>
</div>

<div class="ef-section ef-section-alt">
    <div class="ef-container">
        <div class="ef-section-head"><p class="ef-eyebrow">Takvim</p><h2>Uygun Günler ve Saatler</h2><p>Eğitmenlerin haftalık çalışma programı aşağıdadır. Müsait saatler randevu formunda tarihe göre listelenir.</p></div>
        <table class="ef-table">
            <thead><tr><th>Eğitmen</th><th>Çalışma Günleri</th><th>Saat Aralığı</th></tr></thead>
            <tbody>
            <?php foreach ($trainers as $trainer) : ?>
                <?php
                $availability = function_exists('ef_trainer_availability') ? ef_trainer_availability($trainer->ID) : array();
                $days = array_keys($availability);
                $ranges = array();
                foreach ($availability as $times) {
                    $ranges[] = $times[0] . '–' . $times[1];
                }
                ?>
                <tr>
                    <td><?php echo esc_html($trainer->post_title); ?></td>
                    <td><?php echo esc_html($days ? implode(', ', $days) : 'Program güncellenmedi'); ?></td>
                    <td><?php echo esc_html($ranges ? implode(', ', array_unique($ranges)) : '—'); ?></td>
                </tr>
            <?php endforeach; ?>
            </tbody>
        </table>
    </div>
</div>

<div class="ef-section">
    <div class="ef-container">
        <div class="ef-section-head"><p class="ef-eyebrow">Seanslar</p><h2>Seans Süreleri ve Fiyatlar</h2><p>Paketini seç, randevu formuna ön seçim olarak taşıyalım.</p></div>
        <div class="ef-grid ef-grid-3">
            <?php foreach ($packages as $package) : ?>
                <?php $featured = ef_get_meta('featured', $package->ID) === '1'; ?>
                <article class="ef-price-card<?php echo $featured ? ' ef-price-featured' : ''; ?>">
                    <?php if ($featured) : ?><span class="ef-price-badge">En Popüler</span><?php endif; ?>
                    <h3><?php echo esc_html($package->post_title); ?></h3>
                    <p class="ef-price"><?php echo esc_html(ef_format_price(ef_get_meta('price', $package->ID))); ?></p>
                    <p class="ef-price-meta"><?php echo esc_html(ef_get_meta('sessions', $package->ID)); ?> seans · <?php echo esc_html(ef_get_meta('duration', $package->ID)); ?> dk · <?php echo esc_html(ef_get_meta('validity', $package->ID)); ?></p>
                    <a class="ef-button <?php echo $featured ? 'ef-button-primary' : 'ef-button-outline'; ?>" href="<?php echo esc_url(ef_page_url('online-randevu') . '?package=' . $package->ID . '&training=individual'); ?>">Paketi Seç</a>
                </article>
            <?php endforeach; ?>
        </div>
    </div>
</div>

<div class="ef-section ef-section-alt">
    <div class="ef-container">
        <div class="ef-section-head"><p class="ef-eyebrow">Adım 1</p><h2>Antrenmanını ve Eğitmenini Seç</h2><p>Seans süresini ve eğitmenini belirle; randevu formuna ön seçim olarak taşıyalım.</p></div>
        <form class="ef-selection-form" method="get" action="<?php echo esc_url(ef_page_url('online-randevu')); ?>">
            <div class="ef-form-grid">
                <div class="ef-field">
                    <label for="ef-training-type">Antrenman Türü</label>
                    <select id="ef-training-type" name="training"><option value="individual">Bireysel Antrenman</option></select>
                </div>
                <div class="ef-field">
                    <label for="ef-duration">Seans Süresi</label>
                    <select id="ef-duration" name="duration">
                        <?php foreach (array(30, 45, 60, 90) as $d) : ?>
                            <option value="<?php echo esc_attr($d); ?>"<?php selected($duration_pre, $d); ?>><?php echo esc_html($d); ?> dakika</option>
                        <?php endforeach; ?>
                    </select>
                </div>
                <div class="ef-field ef-field-full">
                    <label for="ef-trainer">Eğitmen</label>
                    <select id="ef-trainer" name="trainer">
                        <option value="">Eğitmen seç (isteğe bağlı)</option>
                        <?php foreach ($trainers as $trainer) : ?>
                            <option value="<?php echo esc_attr($trainer->ID); ?>"<?php selected($trainer_pre, $trainer->ID); ?>><?php echo esc_html($trainer->post_title); ?></option>
                        <?php endforeach; ?>
                    </select>
                </div>
            </div>
            <p><button class="ef-button ef-button-primary" type="submit">Randevuya Devam Et</button></p>
        </form>
    </div>
</div>

<?php get_footer(); ?>
