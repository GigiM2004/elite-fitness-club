<?php
/**
 * Aktivasyon kurulumu: sayfalar, menüler, varsayılan ayarlar.
 */

if (!defined('ABSPATH')) {
    exit;
}

/**
 * Eklenti aktifleştirildiğinde çalışır.
 */
function ef_activate()
{
    $first_install = !get_option('ef_installed', 0);

    if ($first_install) {
        ef_create_pages();
        ef_create_menu();
    }
    ef_default_options();

    if (!get_option('permalink_structure')) {
        update_option('permalink_structure', '/%postname%/');
    }

    update_option('ef_installed', 1);
    flush_rewrite_rules();
}

/**
 * Varsayılan site ayarlarını yazar (zuf, tekrar aktifleştirmede ezilmez).
 */
function ef_default_options()
{
    $defaults = array(
        'ef_hero_image'        => content_url('/uploads/elite-fitness/gym-training.jpg'),
        'ef_hero_title'        => 'Gücünü Keşfet, Sınırlarını Aş.',
        'ef_hero_subtitle'     => 'Elite Fitness Club’ta uzman antrenörlerimizle kişisel hedeflerine ulaş, gücünü keşfet ve sınırlarını aş. Modern tesislerimiz, bilimsel antrenman programlarımız ve senin potansiyeline inanan ekibimizle yanındayız.',
        'ef_hero_button_1'     => 'Antrenörlerimizi Keşfet',
        'ef_hero_button_2'     => 'Hemen Randevu Al',
        'ef_stat_1_number'     => '15+',
        'ef_stat_1_label'      => 'Yıllık Deneyim',
        'ef_stat_2_number'     => '24',
        'ef_stat_2_label'      => 'Uzman Antrenör',
        'ef_stat_3_number'     => '6.500+',
        'ef_stat_3_label'      => 'Mutlu Üye',
        'ef_stat_4_number'     => '98%',
        'ef_stat_4_label'      => 'Başarı Oranı',
        'ef_cta_title'         => 'İlk Adımı At. Güçlenmeye Bugün Başla.',
        'ef_cta_text'          => 'Sana özel hazırlanmış antrenman programları ve uzman eğitmenlerle hedeflerine ulaşmanın tam zamanı. Ücretsiz değerlendirme görüşmesi için hemen randevu al.',
        'ef_cta_button'        => 'Hemen Randevu Al',
        'ef_individual_intro'  => 'Bireysel antrenman, hedeflerine, mevcut seviyene ve sağlık geçmişine göre tamamen sana özel hazırlanan bir programdır. Uzman eğitmenin her seansta yanında olur, tekniğini düzeltir ve ilerlemeni ölçer.',
        'ef_individual_objectives' => "Güç ve kas kütlesini artırmak\nSürdürülebilir kilo vermek\nPostür ve hareket kalitesini geliştirmek\nKardiyo dayanıklılığını artırmak",
        'ef_individual_plan_steps' => "Ücretsiz değerlendirme ve hedef belirleme\nKişisel antrenman programının hazırlanması\nEğitmen eşliğinde düzenli seanslar\nÖlçüm, geri bildirim ve program güncelleme",
        'ef_individual_what'  => 'Bireysel antrenman, yalnızca sizin hedeflerinize göre hazırlanan ve eğitmeninizle birebir yürütülen bir çalışma programıdır. Her seans seviyenize, o günkü durumunuza ve ilerlemenize göre uyarlanır.',
        'ef_individual_who'   => 'Yeni başlayanlar, kilo vermek isteyenler, kas ve güç kazanmak isteyenler, sakatlık sonrası dönüş yapanlar ve yarışmaya hazırlananlar için uygundur.',
        'ef_individual_first' => 'İlk seansta sağlık geçmişiniz alınır, hedefleriniz konuşulur, ölçümler yapılır ve hareket kaliteniz değerlendirilir. Bu bilgilerle ilk programınız oluşturulur.',
        'ef_individual_flow'  => "Isınma ve mobilite (10 dk)\nAna antrenman bloğu (35-60 dk)\nSoğuma ve esneme (10 dk)\nGeri bildirim ve bir sonraki seansın planı",
        'ef_group_what'       => 'Grup antrenmanları, aynı hedefi paylaşan kişilerin uzman bir eğitmen eşliğinde birlikte çalıştığı derslerdir. Motivasyon, düzen ve sosyal etkileşim sağlar; program eğitmen tarafından gruba göre uyarlanır.',
        'ef_group_levels'     => "Başlangıç: Temel hareketler, düşük tempo ve teknik odak.\nOrta: Artan yoğunluk, daha karmaşık hareketler ve tempolu çalışma.\nİleri: Yüksek yoğunluk, gelişmiş hareketler ve performans odaklı antrenman.",
        'ef_group_prepare'    => "Rahat spor kıyafeti ve uygun antrenman ayakkabısı\nSu şişesi ve küçük bir havlu\nDerse başlamadan 10-15 dakika önce gelip ısınma\nPilates veya yoga için matınız varsa getirin",
        'ef_group_flow'       => "Isınma ve eklem mobilizasyonu (5-10 dk)\nAna çalışma bloğu (20-35 dk)\nSoğuma, esneme ve geri bildirim (5-10 dk)",
        'ef_group_benefits'   => "Eğitmen eşliğinde doğru teknik\nGrup motivasyonu ve düzenli katılım\nFarklı antrenman türlerini deneyimleme\nKontenjan sınırlı olduğu için kişisel ilgi",
        'ef_about_image'      => content_url('/uploads/elite-fitness/gym-interior.jpg'),
        'ef_about_story'      => 'Elite Fitness Club, gücün yalnızca ağırlıklarda değil; kararlılıkta, disiplinde ve doğru yönlendirmede olduğuna inanan bir antrenman merkezidir. Modern tesisimizde bilimsel programlar, sertifikalı eğitmenler ve her üyeye özel ilgiyle çalışıyoruz. Amacımız geçici sonuçlar değil, sürdürülebilir bir yaşam biçimi kazandırmaktır.',
        'ef_about_mission'    => 'Herkesin potansiyeline ulaşması için güvenli, ölçülebilir ve kişiye özel antrenman deneyimi sunmak.',
        'ef_about_vision'     => 'Güç, disiplin ve dönüşümü bir araya getiren; üyelerinin hedeflerine ulaştığı örnek bir fitness kulübü olmak.',
        'ef_about_values'     => "Uzmanlık: Sertifikalı ve deneyimli eğitmenler\nŞeffaflık: Ölçülebilir ilerleme ve açık iletişim\nDisiplin: Düzenli çalışma ve sürdürülebilir alışkanlıklar\nTopluluk: Birlikte güçlenen bir antrenman kültürü",
        'ef_about_process'    => "Değerlendirme: Hedef ve seviye analizi\nPlanlama: Kişiye özel program hazırlığı\nUygulama: Eğitmen eşliğinde düzenli seanslar\nTakip: Ölçüm, geri bildirim ve program güncelleme",
        'contact_address'   => 'Atatürk Caddesi No: 128, Kadıköy / İstanbul',
        'contact_phone'     => '+90 216 555 01 01',
        'contact_email'     => 'info@elitefitnessclub.com',
        'contact_hours'     => 'Pazartesi – Pazar / 06:00 – 23:00',
        'contact_map'       => 'https://www.google.com/maps?q=Kadikoy%20Istanbul',
        'social_instagram'  => 'https://instagram.com/elitefitnessclub',
        'social_youtube'    => 'https://youtube.com/@elitefitnessclub',
        'social_facebook'   => 'https://facebook.com/elitefitnessclub',
        'footer_text'       => 'Gücünü keşfet, sınırlarını aş. Elite Fitness Club ile hedeflerine ulaş.',
        'copyright'         => '© 2026 Elite Fitness Club. Tüm hakları saklıdır.',
        'accent_color'      => '#E50935',
        'home_sections'     => 'hero,individual,group,packages,trainers,facilities,stats,testimonials,cta',
        'market_payment_url'=> '',
        'market_payment_label' => 'Mağazada Öde',
        'market_payment_text'  => 'Paket ve üyelik ödemelerin için güvenli mağaza bağlantımız.',
        'ef_meta_description'  => 'Elite Fitness Club — gücünü keşfet, sınırlarını aş. Uzman antrenörler, kişisel programlar ve modern tesislerle hedeflerine ulaş.',
    );

    $options = get_option('ef_options', array());
    if (!is_array($options)) {
        $options = array();
    }
    foreach ($defaults as $key => $value) {
        if (!array_key_exists($key, $options)) {
            $options[$key] = $value;
        }
    }
    update_option('ef_options', $options);
}

/**
 * 15 Türkçe sayfayı oluşturur / günceller.
 */
function ef_create_pages()
{
    if (get_option('ef_installed', 0)) {
        return;
    }
    $pages = array(
        'ana-sayfa'               => array('Ana Sayfa', 'front-page.php', 'Elite Fitness Club’a hoş geldin. Gücünü keşfet, sınırlarını aş.'),
        'hakkimizda'              => array('Hakkımızda', 'page-about.php', 'Hikâyemiz, değerlerimiz ve ekibimiz hakkında daha fazlasını keşfet.'),
        'pt-antrenorlerimiz'      => array('PT Antrenörlerimiz', 'archive-ef_trainer.php', 'Alanında uzman sertifikalı antrenörlerimizle tanış.'),
        'bireysel-antrenman'      => array('Bireysel Antrenman', 'page-individual.php', 'Tamamen sana özel hazırlanan bireysel antrenman programları.'),
        'grup-antrenmanlari'      => array('Grup Antrenmanları', 'archive-ef_class.php', 'Enerjisi yüksek, uzman eğitmenli grup dersleri.'),
        'pt-paketleri-ve-fiyatlar'=> array('PT Paketleri ve Fiyatlar', 'archive-ef_package.php', 'İhtiyacına uygun PT paketlerini incele ve seç.'),
        'antrenman-programlari'   => array('Antrenman Programları', 'archive-ef_program.php', 'Hedefine yönelik yapılandırılmış antrenman programları.'),
        'antrenor-detaylari'      => array('Antrenör Detayları', 'page-trainer-detail.php', 'Antrenör profillerini, uzmanlıklarını ve uygunluk takvimlerini incele.'),
        'online-randevu'          => array('Online Randevu', 'page-booking.php', 'Antrenörünü, paketini ve uygun saatini seç; randevunu dakikalar içinde oluştur.'),
        'salonlarimiz'            => array('Salonlarımız', 'archive-ef_facility.php', 'Modern ekipmanlarla donatılmış salonlarımızı ve tesislerimizi keşfet.'),
        'salon-kiralama'          => array('Salon Kiralama', 'page-rental.php', 'Antrenman veya etkinliğin için salonumuzu kirala.'),
        'uyelik-islemleri'        => array('Üyelik İşlemleri', 'page-membership.php', 'Üyelik paketlerimizi incele ve başvurunu oluştur.'),
        'iletisim'                => array('İletişim', 'page-contact.php', 'Bize ulaş, sorularını sor, randevu veya üyelik hakkında bilgi al.'),
        'sss'                     => array('Sıkça Sorulan Sorular', 'archive-ef_faq.php', 'En çok merak edilen soruların yanıtları.'),
        'gizlilik-politikasi'     => array('Gizlilik Politikası', 'page.php', 'Kişisel verilerinin korunması ve KVKK aydınlatma metni.'),
    );

    // Varsayılan kurulumda gelen taslak Gizlilik Politikası sayfasını yeniden kullan.
    $privacy = get_page_by_path('gizlilik-ilkesi', OBJECT, 'page');
    if ($privacy) {
        wp_update_post(array(
            'ID'          => $privacy->ID,
            'post_name'   => 'gizlilik-politikasi',
            'post_status' => 'publish',
        ));
    }

    foreach ($pages as $slug => $data) {
        $existing = get_page_by_path($slug, OBJECT, 'page');
        $postarr = array(
            'post_title'   => $data[0],
            'post_content' => $data[2],
            'post_status'  => 'publish',
            'post_type'    => 'page',
        );

        if ($existing) {
            $postarr['ID'] = $existing->ID;
            wp_update_post($postarr);
            $page_id = $existing->ID;
        } else {
            $postarr['post_name'] = $slug;
            $page_id = wp_insert_post($postarr);
        }

        if ($page_id) {
            update_post_meta($page_id, '_wp_page_template', $data[1]);
        }
    }

    $front = get_page_by_path('ana-sayfa', OBJECT, 'page');
    if ($front) {
        update_option('show_on_front', 'page');
        update_option('page_on_front', $front->ID);
    }
}

/**
 * Ana ve alt menüleri oluşturur; menü konumları temaya kaydedilir.
 */
function ef_create_menu()
{
    if (get_option('ef_installed', 0)) {
        return;
    }
    $primary_items = array(
        'Ana Sayfa'           => 'ana-sayfa',
        'Hakkımızda'          => 'hakkimizda',
        'PT Antrenörlerimiz'  => 'pt-antrenorlerimiz',
        'Bireysel Antrenman'  => 'bireysel-antrenman',
        'Grup Antrenmanları'  => 'grup-antrenmanlari',
        'PT Paketleri'        => 'pt-paketleri-ve-fiyatlar',
        'Online Randevu'      => 'online-randevu',
    );

    $footer_items = array(
        'Antrenman Programları' => 'antrenman-programlari',
        'Salonlarımız'          => 'salonlarimiz',
        'Salon Kiralama'        => 'salon-kiralama',
        'Üyelik İşlemleri'      => 'uyelik-islemleri',
        'İletişim'              => 'iletisim',
        'Sıkça Sorulan Sorular' => 'sss',
        'Gizlilik Politikası'   => 'gizlilik-politikasi',
    );

    $primary_id = ef_create_single_menu('Elite Ana Menü', $primary_items);
    $footer_id = ef_create_single_menu('Elite Alt Menü', $footer_items);

    update_option('ef_primary_menu_id', $primary_id);
    update_option('ef_footer_menu_id', $footer_id);
}

/**
 * Tek bir menü oluşturur / günceller ve öğelerini sıfırlar.
 */
function ef_create_single_menu($name, $items)
{
    $menu = wp_get_nav_menu_object($name);
    $menu_id = $menu ? (int) $menu->term_id : wp_create_nav_menu($name);
    if (is_wp_error($menu_id) || !$menu_id) {
        return 0;
    }

    $old_items = wp_get_nav_menu_items($menu_id);
    if (is_array($old_items)) {
        foreach ($old_items as $item) {
            wp_delete_post($item->ID, true);
        }
    }

    foreach ($items as $title => $slug) {
        $page = get_page_by_path($slug, OBJECT, 'page');
        if (!$page) {
            continue;
        }
        wp_update_nav_menu_item($menu_id, 0, array(
            'menu-item-title'  => $title,
            'menu-item-url'    => get_permalink($page->ID),
            'menu-item-status' => 'publish',
            'menu-item-type'   => 'custom',
        ));
    }

    return $menu_id;
}
