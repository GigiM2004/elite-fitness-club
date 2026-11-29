<?php
require dirname(__DIR__) . '/wp-load.php';
$type = isset($argv[1]) ? sanitize_key($argv[1]) : 'ef_rental';
$mode = isset($argv[2]) ? $argv[2] : 'count';
if (!in_array($type, array('ef_rental', 'ef_membership'), true)) { $type = 'ef_rental'; }
$query = new WP_Query(array(
    'post_type'      => $type,
    'post_status'    => 'publish',
    'posts_per_page' => -1,
    'fields'         => 'ids',
    'meta_query'     => array(array('key' => '_ef_email', 'value' => 'test.', 'compare' => 'LIKE')),
));
if ('cleanup' === $mode) {
    foreach ($query->posts as $id) { wp_delete_post($id, true); }
    echo "cleaned\n";
} else {
    echo count($query->posts) . "\n";
}
