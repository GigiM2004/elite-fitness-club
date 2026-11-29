<?php
/**
 * Custom post type tanımları.
 */

if (!defined('ABSPATH')) {
    exit;
}

/**
 * Tüm içerik türlerini kaydeder (init hook).
 */
function ef_register_post_types()
{
    $public_types = array(
        'ef_trainer' => array(
            'labels'       => ef_cpt_labels('Antrenör', 'Antrenörler'),
            'singular'     => 'Antrenör',
            'plural'       => 'Antrenörler',
            'slug'         => 'antrenor',
            'menu_icon'    => 'dashicons-groups',
            'supports'     => array('title', 'editor', 'thumbnail', 'excerpt', 'revisions'),
        ),
        'ef_package' => array(
            'labels'       => ef_cpt_labels('PT Paketi', 'PT Paketleri'),
            'singular'     => 'PT Paketi',
            'plural'       => 'PT Paketleri',
            'slug'         => 'pt-paketi',
            'menu_icon'    => 'dashicons-tickets-alt',
            'supports'     => array('title', 'editor', 'thumbnail', 'page-attributes', 'revisions'),
        ),
        'ef_program' => array(
            'labels'       => ef_cpt_labels('Antrenman Programı', 'Antrenman Programları'),
            'singular'     => 'Antrenman Programı',
            'plural'       => 'Antrenman Programları',
            'slug'         => 'program',
            'menu_icon'    => 'dashicons-chart-line',
            'supports'     => array('title', 'editor', 'thumbnail', 'excerpt', 'revisions'),
        ),
        'ef_class' => array(
            'labels'       => ef_cpt_labels('Grup Dersi', 'Grup Dersleri'),
            'singular'     => 'Grup Dersi',
            'plural'       => 'Grup Dersleri',
            'slug'         => 'grup-dersi',
            'menu_icon'    => 'dashicons-universal-access-alt',
            'supports'     => array('title', 'editor', 'thumbnail', 'excerpt', 'revisions'),
        ),
        'ef_facility' => array(
            'labels'       => ef_cpt_labels('Salon', 'Salonlar'),
            'singular'     => 'Salon',
            'plural'       => 'Salonlar',
            'slug'         => 'salon',
            'menu_icon'    => 'dashicons-building',
            'supports'     => array('title', 'editor', 'thumbnail', 'excerpt', 'revisions'),
        ),
        'ef_testimonial' => array(
            'labels'       => ef_cpt_labels('Yorum', 'Yorumlar'),
            'singular'     => 'Yorum',
            'plural'       => 'Yorumlar',
            'slug'         => 'yorum',
            'menu_icon'    => 'dashicons-format-quote',
            'supports'     => array('title', 'editor', 'thumbnail'),
        ),
        'ef_faq' => array(
            'labels'       => ef_cpt_labels('SSS', 'Sıkça Sorulan Sorular'),
            'singular'     => 'SSS',
            'plural'       => 'Sıkça Sorulan Sorular',
            'slug'         => 'sss',
            'menu_icon'    => 'dashicons-editor-help',
            'supports'     => array('title', 'editor', 'page-attributes'),
        ),
        'ef_amenity' => array(
            'labels'       => ef_cpt_labels('Tesis Olanağı', 'Tesis Olanakları'),
            'singular'     => 'Tesis Olanağı',
            'plural'       => 'Tesis Olanakları',
            'slug'         => 'tesis-olanagi',
            'menu_icon'    => 'dashicons-building',
            'supports'     => array('title', 'editor', 'thumbnail', 'page-attributes', 'revisions'),
        ),
        'ef_membership_plan' => array(
            'labels'       => ef_cpt_labels('Üyelik Planı', 'Üyelik Planları'),
            'singular'     => 'Üyelik Planı',
            'plural'       => 'Üyelik Planları',
            'slug'         => 'uyelik-plani',
            'menu_icon'    => 'dashicons-id-alt',
            'supports'     => array('title', 'editor', 'page-attributes'),
        ),
    );

    foreach ($public_types as $post_type => $args) {
        register_post_type($post_type, array(
            'labels'              => $args['labels'],
            'public'              => true,
            'publicly_queryable'  => true,
            'show_ui'             => true,
            'show_in_menu'        => true,
            'show_in_rest'        => true,
            'has_archive'         => false,
            'rewrite'             => array('slug' => $args['slug'], 'with_front' => false),
            'supports'            => $args['supports'],
            'menu_icon'           => $args['menu_icon'],
            'hierarchical'        => false,
            'exclude_from_search' => false,
        ));
    }

    $private_types = array(
        'ef_booking'   => array('Randevu', 'Randevular', 'dashicons-calendar-alt'),
        'ef_rental'    => array('Salon Kiralaması', 'Salon Kiralamaları', 'dashicons-calendar'),
        'ef_membership'=> array('Üyelik Başvurusu', 'Üyelik Başvuruları', 'dashicons-groups'),
        'ef_message'   => array('Mesaj', 'Mesajlar', 'dashicons-email-alt'),
    );

    foreach ($private_types as $post_type => $info) {
        register_post_type($post_type, array(
            'labels'              => ef_cpt_labels($info[0], $info[1]),
            'public'              => false,
            'publicly_queryable'  => false,
            'show_ui'             => true,
            'show_in_menu'        => true,
            'show_in_rest'        => false,
            'has_archive'         => false,
            'rewrite'             => false,
            'supports'            => array('title', 'editor', 'comments'),
            'menu_icon'           => $info[2],
            'exclude_from_search' => true,
            'capability_type'     => 'post',
        ));
    }
}
