<?php
require dirname(__DIR__) . '/wp-load.php';
$query = new WP_Query(array(
    'post_type'      => 'ef_booking',
    'post_status'    => 'publish',
    'posts_per_page' => -1,
    'fields'         => 'ids',
    'meta_query'     => array(array('key' => '_ef_email', 'value' => 'test.randevu', 'compare' => 'LIKE')),
));
if (isset($argv[1]) && 'cleanup' === $argv[1]) {
    foreach ($query->posts as $id) { wp_delete_post($id, true); }
    echo "cleaned\n";
} else {
    echo count($query->posts) . "\n";
}
