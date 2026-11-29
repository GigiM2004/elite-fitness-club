<?php
/**
 * WordPress WXR (XML) export dosyası üretir.
 */
require dirname(__DIR__) . '/wp-load.php';

global $wpdb;

$target = dirname(__DIR__) . '/exports/elite-fitness-wordpress.xml';
if (!is_dir(dirname($target))) {
    mkdir(dirname($target), 0777, true);
}
$handle = fopen($target, 'wb');
if (!$handle) {
    fwrite(STDERR, "Dosya yazılamadı: $target\n");
    exit(1);
}

function ef_cdata($text)
{
    return '<![CDATA[' . str_replace(']]>', ']]]]><![CDATA[>', (string) $text) . ']]>';
}

function ef_xml_escape($text)
{
    return htmlspecialchars((string) $text, ENT_XML1 | ENT_QUOTES, 'UTF-8');
}

$site_url = home_url('/');
$header = '<?xml version="1.0" encoding="UTF-8" ?>' . "\n"
    . '<rss version="2.0"' . "\n"
    . '  xmlns:excerpt="http://wordpress.org/export/1.2/excerpt/"' . "\n"
    . '  xmlns:content="http://purl.org/rss/1.0/modules/content/"' . "\n"
    . '  xmlns:wfw="http://wellformedweb.org/CommentAPI/"' . "\n"
    . '  xmlns:dc="http://purl.org/dc/elements/1.1/"' . "\n"
    . '  xmlns:wp="http://wordpress.org/export/1.2/">' . "\n"
    . '<channel>' . "\n"
    . '<title>' . ef_xml_escape(get_bloginfo('name')) . '</title>' . "\n"
    . '<link>' . ef_xml_escape($site_url) . '</link>' . "\n"
    . '<description>' . ef_xml_escape(get_bloginfo('description')) . '</description>' . "\n"
    . '<pubDate>' . gmdate('D, d M Y H:i:s +0000') . '</pubDate>' . "\n"
    . '<language>tr</language>' . "\n"
    . '<wp:wxr_version>1.2</wp:wxr_version>' . "\n"
    . '<wp:base_site_url>' . ef_xml_escape($site_url) . '</wp:base_site_url>' . "\n"
    . '<wp:base_blog_url>' . ef_xml_escape($site_url) . '</wp:base_blog_url>' . "\n\n";
fwrite($handle, $header);

$rows = $wpdb->get_results("SELECT * FROM {$wpdb->posts} ORDER BY ID ASC");
$count = 0;

foreach ($rows as $post) {
    $post_type = $post->post_type;
    $permalink = get_permalink($post->ID);
    if ('attachment' === $post_type) {
        $permalink = wp_get_attachment_url($post->ID);
    }
    $author = get_the_author_meta('user_login', (int) $post->post_author);

    $item = '<item>' . "\n"
        . '<title>' . ef_xml_escape($post->post_title) . '</title>' . "\n"
        . '<link>' . ef_xml_escape($permalink) . '</link>' . "\n"
        . '<pubDate>' . ef_xml_escape($post->post_date_gmt . ' +0000') . '</pubDate>' . "\n"
        . '<dc:creator>' . ef_xml_escape($author) . '</dc:creator>' . "\n"
        . '<guid isPermaLink="false">' . ef_xml_escape($site_url . '?p=' . $post->ID) . '</guid>' . "\n"
        . '<description></description>' . "\n"
        . '<content:encoded>' . ef_cdata($post->post_content) . '</content:encoded>' . "\n"
        . '<excerpt:encoded>' . ef_cdata($post->post_excerpt) . '</excerpt:encoded>' . "\n"
        . '<wp:post_id>' . (int) $post->ID . '</wp:post_id>' . "\n"
        . '<wp:post_date>' . ef_xml_escape($post->post_date) . '</wp:post_date>' . "\n"
        . '<wp:post_date_gmt>' . ef_xml_escape($post->post_date_gmt) . '</wp:post_date_gmt>' . "\n"
        . '<wp:comment_status>' . ef_xml_escape($post->comment_status) . '</wp:comment_status>' . "\n"
        . '<wp:ping_status>' . ef_xml_escape($post->ping_status) . '</wp:ping_status>' . "\n"
        . '<wp:post_name>' . ef_xml_escape($post->post_name) . '</wp:post_name>' . "\n"
        . '<wp:status>' . ef_xml_escape($post->post_status) . '</wp:status>' . "\n"
        . '<wp:post_parent>' . (int) $post->post_parent . '</wp:post_parent>' . "\n"
        . '<wp:menu_order>' . (int) $post->menu_order . '</wp:menu_order>' . "\n"
        . '<wp:post_type>' . ef_xml_escape($post_type) . '</wp:post_type>' . "\n"
        . '<wp:post_password>' . ef_xml_escape($post->post_password) . '</wp:post_password>' . "\n"
        . '<wp:is_sticky>0</wp:is_sticky>' . "\n";

    if ('attachment' === $post_type) {
        $item .= '<wp:attachment_url>' . ef_xml_escape($permalink) . '</wp:attachment_url>' . "\n";
    }

    $taxonomies = get_object_taxonomies($post_type, 'objects');
    foreach ($taxonomies as $taxonomy => $taxonomy_object) {
        $terms = wp_get_object_terms($post->ID, $taxonomy);
        if (is_wp_error($terms)) {
            continue;
        }
        foreach ($terms as $term) {
            $item .= '<wp:category domain="' . ef_xml_escape($taxonomy) . '" nicename="' . ef_xml_escape($term->slug) . '">'
                . ef_cdata($term->name) . '</wp:category>' . "\n";
        }
    }

    $meta_rows = $wpdb->get_results($wpdb->prepare(
        "SELECT meta_key, meta_value FROM {$wpdb->postmeta} WHERE post_id = %d ORDER BY meta_id ASC",
        $post->ID
    ));
    foreach ($meta_rows as $meta) {
        $item .= '<wp:postmeta><wp:meta_key>' . ef_cdata($meta->meta_key)
            . '</wp:meta_key><wp:meta_value>' . ef_cdata($meta->meta_value) . '</wp:meta_value></wp:postmeta>' . "\n";
    }

    $item .= '</item>' . "\n\n";
    fwrite($handle, $item);
    $count++;
}

fwrite($handle, '</channel>' . "\n" . '</rss>' . "\n");
fclose($handle);

echo "WXR_WRITTEN items=$count path=$target\n";
