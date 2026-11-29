<?php
/**
 * Yönetici menüsü, kayıt listeleri ve durum yönetimi.
 */

if (!defined('ABSPATH')) {
    exit;
}

add_action('admin_menu', 'ef_admin_menu');
add_action('admin_init', 'ef_add_admin_columns');
add_action('add_meta_boxes', 'ef_add_record_meta_box');
add_action('add_meta_boxes', 'ef_add_preview_meta_box');
add_action('admin_post_ef_change_status', 'ef_handle_status_change');
add_action('admin_post_ef_bulk_status', 'ef_handle_bulk_status');
add_action('wp_dashboard_setup', 'ef_add_dashboard_widget');
add_action('admin_post_ef_backup', 'ef_backup_database');
add_action('admin_post_ef_download_backup', 'ef_handle_backup_download');

/**
 * Yönetici menüsünü oluşturur.
 */
function ef_admin_menu()
{
    add_menu_page(
        'Elite Fitness',
        'Elite Fitness',
        'manage_options',
        'elite-fitness',
        'ef_render_dashboard_page',
        'dashicons-heart',
        25
    );
    add_submenu_page('elite-fitness', 'Genel Bakış', 'Genel Bakış', 'manage_options', 'elite-fitness', 'ef_render_dashboard_page');
    add_submenu_page('elite-fitness', 'Randevular', 'Randevular', 'manage_options', 'ef-bookings', function () {
        ef_render_records_page('ef_booking');
    });
    add_submenu_page('elite-fitness', 'Grup Kayıtları', 'Grup Kayıtları', 'manage_options', 'ef-group-bookings', function () {
        ef_render_records_page('ef_booking', 'group');
    });
    add_submenu_page('elite-fitness', 'Salon Kiralamaları', 'Salon Kiralamaları', 'manage_options', 'ef-rentals', function () {
        ef_render_records_page('ef_rental');
    });
    add_submenu_page('elite-fitness', 'Üyelik Başvuruları', 'Üyelik Başvuruları', 'manage_options', 'ef-memberships', function () {
        ef_render_records_page('ef_membership');
    });
    add_submenu_page('elite-fitness', 'Mesajlar', 'Mesajlar', 'manage_options', 'ef-messages', function () {
        ef_render_records_page('ef_message');
    });
    add_submenu_page('elite-fitness', 'Yedekleme', 'Yedekleme', 'manage_options', 'ef-backup', 'ef_render_backup_page');
    add_submenu_page('elite-fitness', 'Site Ayarları', 'Site Ayarları', 'manage_options', 'ef-settings', function () {
        echo '<div class="wrap"><h1>Site Ayarları</h1><p>Aşağıdaki bağlantıdan tema özelleştiricisini açarak tüm metinleri, görselleri, renkleri ve ana sayfa düzenini düzenleyebilirsiniz.</p><a class="button button-primary" href="' . esc_url(admin_url('customize.php')) . '">Özelleştiriciyi Aç</a></div>';
    });
}

/**
 * Yedekleme dizini (web kökü altında, .htaccess ile korumalı).
 */
function ef_backup_dir()
{
    $dir = dirname(EF_CORE_PATH, 3) . '/database/backups';
    if (!is_dir($dir)) {
        wp_mkdir_p($dir);
    }
    if (!file_exists($dir . '/.htaccess')) {
        file_put_contents($dir . '/.htaccess', "deny from all\n");
    }
    if (!file_exists($dir . '/index.php')) {
        file_put_contents($dir . '/index.php', "<?php // sessiz\n");
    }
    return $dir;
}

/**
 *mysqldump ile veritabanı yedeği alır.
 */
function ef_backup_database()
{
    if (!current_user_can('manage_options')) {
        wp_die('Yetkiniz yok.', 'Hata', array('response' => 403));
    }
    check_admin_referer('ef_backup_action');

    $dir = ef_backup_dir();
    $file = $dir . '/ef-' . gmdate('Ymd-His') . '.sql';
    $command = '"C:\\xampp\\mysql\\bin\\mysqldump.exe" -u root --default-character-set=utf8mb4 --single-transaction proje > "' . $file . '"';
    $output = array();
    $code = 0;
    if (function_exists('exec')) {
        exec($command, $output, $code);
    } else {
        $code = 1;
    }

    $ok = (0 === $code && file_exists($file) && filesize($file) > 1000);
    set_transient('ef_backup_notice_' . get_current_user_id(), $ok ? 'ok' : 'fail', 60);
    wp_safe_redirect(admin_url('admin.php?page=ef-backup&ef_backup_done=1'));
    exit;
}

/**
 * Yedek dosyasını güvenli şekilde indirir.
 */
function ef_handle_backup_download()
{
    if (!current_user_can('manage_options')) {
        wp_die('Yetkiniz yok.', 'Hata', array('response' => 403));
    }
    $file = isset($_GET['file']) ? sanitize_file_name(wp_unslash($_GET['file'])) : '';
    check_admin_referer('ef_download_' . $file);
    if (!preg_match('/^ef-[0-9]{8}-[0-9]{6}\.sql$/', $file)) {
        wp_die('Geçersiz dosya.', 'Hata', array('response' => 400));
    }
    $path = ef_backup_dir() . '/' . $file;
    if (!file_exists($path)) {
        wp_die('Dosya bulunamadı.', 'Hata', array('response' => 404));
    }
    header('Content-Type: application/sql; charset=utf-8');
    header('Content-Disposition: attachment; filename="' . $file . '"');
    header('Content-Length: ' . filesize($path));
    readfile($path);
    exit;
}

/**
 * Yedekleme yönetim sayfası.
 */
function ef_render_backup_page()
{
    if (!current_user_can('manage_options')) { return; }
    echo '<div class="wrap"><h1>Elite Fitness — Yedekleme ve Geri Yükleme</h1>';

    if (isset($_GET['ef_backup_done'])) {
        $notice = get_transient('ef_backup_notice_' . get_current_user_id());
        delete_transient('ef_backup_notice_' . get_current_user_id());
        if ('ok' === $notice) {
            echo '<div class="notice notice-success"><p>Yedek oluşturuldu.</p></div>';
        } elseif ('fail' === $notice) {
            echo '<div class="notice notice-error"><p>Yedek alınamadı. mysqldump yolunu kontrol edin.</p></div>';
        }
    }

    echo '<p>Değişiklik yapmadan önce yedek alın. Yedek dosyası <code>database/backups/</code> altına kaydedilir ve dışarıdan erişime kapatılır.</p>';
    $url = wp_nonce_url(admin_url('admin-post.php?action=ef_backup'), 'ef_backup_action');
    echo '<p><a class="button button-primary" href="' . esc_url($url) . '">Şimdi Yedek Al</a></p>';

    $files = glob(ef_backup_dir() . '/ef-*.sql');
    rsort($files);
    echo '<h2>Mevcut yedekler</h2><table class="widefat striped"><thead><tr><th>Dosya</th><th>Tarih</th><th>Boyut</th><th>İndir</th></tr></thead><tbody>';
    if (!$files) {
        echo '<tr><td colspan="4">Henüz yedek yok.</td></tr>';
    }
    foreach ($files as $path) {
        $name = basename($path);
        $download = wp_nonce_url(admin_url('admin-post.php?action=ef_download_backup&file=' . $name), 'ef_download_' . $name);
        echo '<tr><td>' . esc_html($name) . '</td><td>' . esc_html(date('d.m.Y H:i', filemtime($path))) . '</td><td>' . esc_html(round(filesize($path) / 1024) . ' KB') . '</td><td><a href="' . esc_url($download) . '">İndir</a></td></tr>';
    }
    echo '</tbody></table>';
    echo '<h2>Geri yükleme</h2><p>phpMyAdmin → <code>proje</code> veritabanı → İçe Aktar → yedek dosyasını seçin. Mevcut verilerin yerine geçeceği için önce başka bir yedek alın.</p>';
    echo '</div>';
}

/**
 * Yönetici ana sayfasına son randevular widget'i.
 */
function ef_add_dashboard_widget()
{
    wp_add_dashboard_widget('ef_recent_bookings', 'Elite Fitness — Son Randevular', 'ef_render_dashboard_widget');
}

/**
 * Son 5 randevuyu çıktılar.
 */
function ef_render_dashboard_widget()
{
    $query = new WP_Query(array(
        'post_type'      => 'ef_booking',
        'post_status'    => 'publish',
        'posts_per_page' => 5,
        'orderby'        => 'date',
        'order'          => 'DESC',
    ));
    if (!$query->have_posts()) {
        echo '<p>Henüz randevu yok. <a href="' . esc_url(admin_url('admin.php?page=ef-bookings')) . '">Randevular sayfasını aç</a>.</p>';
        return;
    }
    echo '<ul class="ef-dashboard-list">';
    while ($query->have_posts()) {
        $query->the_post();
        $id = get_the_ID();
        echo '<li><strong>' . esc_html(ef_get_meta('name', $id) ?: get_the_title($id)) . '</strong> — '
            . esc_html(ef_get_meta('date', $id) . ' ' . ef_get_meta('time', $id)) . ' · '
            . esc_html(ef_get_meta('trainer_id', $id) ? get_the_title((int) ef_get_meta('trainer_id', $id)) : '') . ' · '
            . esc_html(ef_status_label(ef_get_meta('status', $id) ?: 'pending')) . '</li>';
    }
    echo '</ul>';
    echo '<p><a class="button button-primary" href="' . esc_url(admin_url('admin.php?page=ef-bookings')) . '">Tüm Randevuları Yönet</a></p>';
    wp_reset_postdata();
}

/**
 * Genel bakış sayfası.
 */
function ef_render_dashboard_page()
{
    echo '<div class="wrap"><h1>Elite Fitness Club</h1><p>Randevu, kiralama, üyelik ve mesajları soldaki menülerden yönetebilirsiniz. Site içerikleri ve ayarları <a href="' . esc_url(admin_url('customize.php')) . '">Özelleştirici</a> üzerinden düzenlenir.</p>';
    echo '<div class="ef-admin-cards">';
    foreach (array('ef_booking' => 'Randevular', 'ef_rental' => 'Salon Kiralamaları', 'ef_membership' => 'Üyelikler', 'ef_message' => 'Mesajlar') as $type => $label) {
        $count = wp_count_posts($type);
        echo '<div class="ef-admin-card"><strong>' . esc_html($label) . '</strong><span>' . (int) (isset($count->publish) ? $count->publish : 0) . '</span></div>';
    }
    echo '</div></div>';
}

/**
 * Kayıt listesi tablosu.
 */
function ef_render_records_page($post_type, $training_type = '')
{
    if (!current_user_can('manage_options')) {
        return;
    }
    $status_filter = isset($_GET['ef_status']) ? sanitize_text_field(wp_unslash($_GET['ef_status'])) : '';
    $args = array(
        'post_type'      => $post_type,
        'post_status'    => 'publish',
        'posts_per_page' => 50,
        'orderby'        => 'date',
        'order'          => 'DESC',
    );
    $meta_query = array();
    if ($status_filter && in_array($status_filter, array('pending', 'confirmed', 'rejected', 'replied'), true)) {
        $meta_query[] = array('key' => '_ef_status', 'value' => $status_filter, 'compare' => '=');
    }
    if ($training_type) {
        $meta_query[] = array('key' => '_ef_training_type', 'value' => $training_type, 'compare' => '=');
    }
    if ($meta_query) {
        $args['meta_query'] = $meta_query;
    }
    $query = new WP_Query($args);

    $titles = array(
        'ef_booking'  => 'Randevular',
        'ef_rental'   => 'Salon Kiralamaları',
        'ef_membership' => 'Üyelik Başvuruları',
        'ef_message'  => 'Mesajlar',
    );
    echo '<div class="wrap"><h1>' . esc_html($titles[$post_type]) . '</h1>';
    echo '<form method="get" class="ef-admin-filter"><input type="hidden" name="page" value="' . esc_attr(isset($_GET['page']) ? sanitize_text_field(wp_unslash($_GET['page'])) : '') . '">';
    echo '<label for="ef-status-filter">Durum: </label><select id="ef-status-filter" name="ef_status" onchange="this.form.submit()">';
    foreach (array('' => 'Tümü', 'pending' => 'Bekliyor', 'confirmed' => 'Onaylandı', 'rejected' => 'Reddedildi', 'replied' => 'Yanıtlandı') as $value => $label) {
        echo '<option value="' . esc_attr($value) . '"' . selected($status_filter, $value, false) . '>' . esc_html($label) . '</option>';
    }
    echo '</select></form>';

    $current_page = isset($_GET['page']) ? sanitize_key(wp_unslash($_GET['page'])) : 'ef-bookings';
    echo '<form method="post" action="' . esc_url(admin_url('admin-post.php')) . '">';
    echo '<input type="hidden" name="action" value="ef_bulk_status">';
    echo '<input type="hidden" name="ef_page" value="' . esc_attr($current_page) . '">';
    wp_nonce_field('ef_bulk_action', 'ef_bulk_nonce');
    echo '<div class="ef-bulk-bar"><select name="ef_bulk_action"><option value="">Toplu işlem seçin</option>';
    if ('ef_message' === $post_type) {
        echo '<option value="replied">Yanıtlandı olarak işaretle</option>';
    } else {
        echo '<option value="confirmed">Seçilenleri Onayla</option>';
    }
    echo '<option value="rejected">Seçilenleri Reddet</option><option value="pending">Beklemeye Al</option></select>';
    echo '<button type="submit" class="button">Uygula</button></div>';

    echo '<table class="widefat striped"><thead><tr><th><input type="checkbox" id="ef-select-all"></th><th>Tarih</th><th>Ad</th><th>Detay</th><th>Durum</th><th>Referans</th><th>İşlem</th></tr></thead><tbody>';
    if (!$query->have_posts()) {
        echo '<tr><td colspan="7">Kayıt bulunamadı.</td></tr>';
    }
    while ($query->have_posts()) {
        $query->the_post();
        $id = get_the_ID();
        $status = ef_get_meta('status', $id) ?: 'pending';
        $name = ef_get_meta('name', $id) ?: get_the_title($id);
        $detail = array();
        if ('ef_booking' === $post_type) {
            $trainer_id = (int) ef_get_meta('trainer_id', $id);
            $detail[] = $trainer_id ? get_the_title($trainer_id) : 'Eğitmen seçilmedi';
            $detail[] = ef_get_meta('date', $id) . ' ' . ef_get_meta('time', $id);
        } elseif ('ef_rental' === $post_type) {
            $detail[] = get_the_title((int) ef_get_meta('facility_id', $id));
            $detail[] = ef_get_meta('date', $id) . ' ' . ef_get_meta('start_time', $id) . '–' . ef_get_meta('end_time', $id);
        } elseif ('ef_membership' === $post_type) {
            $detail[] = get_the_title((int) ef_get_meta('plan_id', $id));
            $detail[] = ef_get_meta('phone', $id);
        } else {
            $detail[] = ef_get_meta('email', $id);
        }
        echo '<tr>';
        echo '<td><input type="checkbox" name="ef_record_ids[]" value="' . esc_attr($id) . '"></td>';
        echo '<td>' . esc_html(get_the_date('d.m.Y H:i', $id)) . '</td>';
        echo '<td>' . esc_html($name) . '</td>';
        echo '<td>' . esc_html(implode(' · ', $detail)) . '</td>';
        echo '<td><span class="ef-status-badge ef-status-' . esc_attr($status) . '">' . esc_html(ef_status_label($status)) . '</span></td>';
        echo '<td>' . esc_html(ef_get_meta('reference', $id)) . '</td>';
        echo '<td>';
        $actions = 'ef_message' === $post_type
            ? array('replied' => 'Yanıtlandı', 'rejected' => 'Kapat', 'pending' => 'Beklemeye Al')
            : array('confirmed' => 'Onayla', 'rejected' => 'Reddet', 'pending' => 'Beklemeye Al');
        foreach ($actions as $new_status => $label) {
            if ($new_status === $status) { continue; }
            $url = wp_nonce_url(admin_url('admin-post.php?action=ef_change_status&id=' . $id . '&status=' . $new_status . '&type=' . $post_type), 'ef_status_' . $id);
            echo '<a class="button button-small" href="' . esc_url($url) . '">' . esc_html($label) . '</a> ';
        }
        echo '</td></tr>';
    }
    echo '</tbody></table></form></div>';
    wp_reset_postdata();
}

/**
 * Durum etiketi.
 */
function ef_status_label($status)
{
    $labels = array('pending' => 'Bekliyor', 'confirmed' => 'Onaylandı', 'rejected' => 'Reddedildi', 'replied' => 'Yanıtlandı');
    return isset($labels[$status]) ? $labels[$status] : $status;
}

/**
 * Durum güncelleme handler'ı.
 */
function ef_handle_status_change()
{
    if (!current_user_can('manage_options')) {
        wp_die('Yetkiniz yok.', 'Hata', array('response' => 403));
    }
    $id = absint(isset($_GET['id']) ? $_GET['id'] : 0);
    $status = sanitize_text_field(wp_unslash(isset($_GET['status']) ? $_GET['status'] : ''));
    check_admin_referer('ef_status_' . $id);
    ef_update_record_status($id, $status);

    $type = sanitize_text_field(wp_unslash(isset($_GET['type']) ? $_GET['type'] : 'ef_booking'));
    $pages = array('ef_booking' => 'ef-bookings', 'ef_rental' => 'ef-rentals', 'ef_membership' => 'ef-memberships', 'ef_message' => 'ef-messages');
    $page = isset($pages[$type]) ? $pages[$type] : 'ef-bookings';
    wp_safe_redirect(admin_url('admin.php?page=' . $page . '&ef_updated=1'));
    exit;
}

/**
 * Kayıt durumunu güvenli şekilde günceller.
 */
function ef_update_record_status($id, $status)
{
    $id = absint($id);
    if (!$id || !in_array($status, array('pending', 'confirmed', 'rejected', 'replied'), true)) {
        return false;
    }
    $post_type = get_post_type($id);
    if (!in_array($post_type, array('ef_booking', 'ef_rental', 'ef_membership', 'ef_message'), true)) {
        return false;
    }
    $old_status = ef_get_meta('status', $id) ?: 'pending';
    update_post_meta($id, '_ef_status', $status);
    update_post_meta($id, '_ef_status_date', current_time('mysql'));
    if ($old_status !== $status) {
        ef_send_status_notification($id, $status, $old_status);
    }
    return true;
}

/**
 * Durum değişikliğinde başvuru sahibine e-posta gönderir.
 */
function ef_send_status_notification($id, $status, $old_status = '')
{
    $email = ef_get_meta('email', $id);
    if (!$email || !is_email($email)) {
        return false;
    }
    $types = array(
        'ef_booking'   => 'Randevu',
        'ef_rental'    => 'Salon kiralama',
        'ef_membership'=> 'Üyelik başvurusu',
        'ef_message'   => 'Mesaj',
    );
    $type = isset($types[get_post_type($id)]) ? $types[get_post_type($id)] : 'Başvuru';
    $reference = ef_get_meta('reference', $id) ?: ('#' . $id);
    $name = ef_get_meta('name', $id) ?: 'Merhaba';
    $messages = array(
        'confirmed' => 'talebiniz onaylandı.',
        'rejected'  => 'talebiniz maalesef reddedildi. Detaylar için bize ulaşabilirsiniz.',
        'replied'   => 'mesajınız yanıtlandı. Detaylar için e-posta kutunuzu kontrol edin.',
        'pending'   => 'talebiniz yeniden incelemeye alındı.',
    );
    $subject = $type . ' Durum Güncellemesi — ' . $reference . ' — ' . ef_status_label($status);
    $message = "Merhaba " . $name . ",\n\n" . $reference . " numaralı " . mb_strtolower($type) . " " . $messages[$status]
        . "\n\nELITE FITNESS CLUB\n" . home_url('/');
    return wp_mail($email, $subject, $message);
}

/**
 * Toplu durum güncelleme (admin-post handler).
 */
function ef_handle_bulk_status()
{
    if (!current_user_can('manage_options')) {
        wp_die('Yetkiniz yok.', 'Hata', array('response' => 403));
    }
    check_admin_referer('ef_bulk_action');
    $status = sanitize_text_field(wp_unslash(isset($_POST['ef_bulk_action']) ? $_POST['ef_bulk_action'] : ''));
    if (!in_array($status, array('pending', 'confirmed', 'rejected', 'replied'), true)) {
        wp_die('Geçersiz işlem.', 'Hata', array('response' => 400));
    }
    $ids = isset($_POST['ef_record_ids']) && is_array($_POST['ef_record_ids']) ? array_map('absint', $_POST['ef_record_ids']) : array();
    $changed = 0;
    foreach ($ids as $id) {
        if ($id && ef_update_record_status($id, $status)) { $changed++; }
    }
    $page = sanitize_key(wp_unslash(isset($_POST['ef_page']) ? $_POST['ef_page'] : 'ef-bookings'));
    wp_safe_redirect(admin_url('admin.php?page=' . $page . '&ef_updated=' . $changed));
    exit;
}

/**
 * Önizleme meta kutusu (yayınlamadan önce kontrol).
 */
function ef_add_preview_meta_box()
{
    $types = array('ef_trainer', 'ef_package', 'ef_program', 'ef_class', 'ef_facility', 'ef_amenity', 'ef_testimonial', 'ef_faq', 'ef_membership_plan');
    foreach ($types as $type) {
        add_meta_box('ef_preview_box', 'Güvenli Önizleme', 'ef_render_preview_meta_box', $type, 'side', 'high');
    }
}

/**
 * Önizleme bağlantısını çıktılar.
 */
function ef_render_preview_meta_box($post)
{
    $url = get_preview_post_link($post);
    echo '<p>Değişiklikleri yayınlamadan önce sitede görmek için önizleyin.</p>';
    if ($url) {
        echo '<p><a class="button button-secondary" href="' . esc_url($url) . '" target="_blank" rel="noopener">Önizleyi Aç</a></p>';
    }
    echo '<p class="description">Kaydettikten sonra sayfa yenilenir; yanlış bir değişiklik yaptıysanız revizyonlardan geri dönebilirsiniz.</p>';
}

/**
 * Kayıt detay meta kutusu.
 */
function ef_add_record_meta_box()
{
    foreach (array('ef_booking', 'ef_rental', 'ef_membership', 'ef_message') as $post_type) {
        add_meta_box('ef_record_details', 'Kayıt Detayları', 'ef_render_record_meta_box', $post_type, 'normal', 'high');
    }
}

/**
 * Kayıt detaylarını çıktılar.
 */
function ef_render_record_meta_box($post)
{
    echo '<div class="ef-meta-grid">';
    $meta = get_post_meta($post->ID);
    ksort($meta);
    foreach ($meta as $key => $values) {
        if (strpos($key, '_ef_') !== 0) { continue; }
        echo '<p><strong>' . esc_html(substr($key, 4)) . ':</strong> ' . esc_html(is_array($values) ? implode(', ', $values) : $values) . '</p>';
    }
    echo '</div>';
}

/**
 * CPT listelerine ek kolonlar.
 */
function ef_add_admin_columns()
{
    $columns = array(
        'ef_trainer' => array('ef_title' => 'Unvan', 'ef_experience' => 'Deneyim'),
        'ef_package' => array('ef_price' => 'Fiyat', 'ef_sessions' => 'Seans'),
        'ef_class'   => array('ef_difficulty' => 'Zorluk', 'ef_capacity' => 'Kapasite'),
        'ef_facility'=> array('ef_type' => 'Tür', 'ef_capacity' => 'Kapasite'),
        'ef_booking' => array('ef_status' => 'Durum', 'ef_reference' => 'Referans'),
        'ef_rental'  => array('ef_status' => 'Durum', 'ef_reference' => 'Referans'),
        'ef_membership' => array('ef_status' => 'Durum', 'ef_reference' => 'Referans'),
    );
    foreach ($columns as $post_type => $extra) {
        add_filter('manage_' . $post_type . '_posts_columns', function ($defaults) use ($extra) {
            foreach ($extra as $key => $label) {
                $defaults[$key] = $label;
            }
            return $defaults;
        });
        add_action('manage_' . $post_type . '_posts_custom_column', function ($column, $post_id) use ($extra) {
            if (!isset($extra[$column])) { return; }
            $meta_key = '_' . $column;
            $value = get_post_meta($post_id, $meta_key, true);
            if ('ef_status' === $column) { $value = ef_status_label($value ?: 'pending'); }
            if ('ef_price' === $column && function_exists('ef_format_price')) { $value = ef_format_price($value); }
            echo esc_html($value);
        }, 10, 2);
    }
}
