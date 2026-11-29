<?php
/**
 * Taksonomi tanımları.
 */

if (!defined('ABSPATH')) {
    exit;
}

/**
 * Uzmanlık, zorluk ve ders kategorilerini kaydeder (init hook).
 */
function ef_register_taxonomies()
{
    $taxonomies = array(
        'ef_specialty' => array(
            'labels' => ef_cpt_labels('Uzmanlık', 'Uzmanlıklar'),
            'object_type' => array('ef_trainer'),
        ),
        'ef_difficulty' => array(
            'labels' => ef_cpt_labels('Zorluk Seviyesi', 'Zorluk Seviyeleri'),
            'object_type' => array('ef_program', 'ef_class'),
        ),
        'ef_class_category' => array(
            'labels' => ef_cpt_labels('Ders Kategorisi', 'Ders Kategorileri'),
            'object_type' => array('ef_class'),
        ),
    );

    foreach ($taxonomies as $taxonomy => $args) {
        register_taxonomy($taxonomy, $args['object_type'], array(
            'labels'            => $args['labels'],
            'hierarchical'      => true,
            'public'            => true,
            'show_ui'           => true,
            'show_in_rest'      => true,
            'show_admin_column' => true,
            'rewrite'           => array('slug' => str_replace('_', '-', $taxonomy), 'with_front' => false),
        ));
    }
}
