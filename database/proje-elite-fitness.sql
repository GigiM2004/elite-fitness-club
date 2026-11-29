/*M!999999\- enable the sandbox mode */ 
-- MariaDB dump 10.19  Distrib 10.11.19-MariaDB, for Win64 (AMD64)
--
-- Host: localhost    Database: proje
-- ------------------------------------------------------
-- Server version	10.11.19-MariaDB

/*!40101 SET @OLD_CHARACTER_SET_CLIENT=@@CHARACTER_SET_CLIENT */;
/*!40101 SET @OLD_CHARACTER_SET_RESULTS=@@CHARACTER_SET_RESULTS */;
/*!40101 SET @OLD_COLLATION_CONNECTION=@@COLLATION_CONNECTION */;
/*!40101 SET NAMES utf8mb4 */;
/*!40103 SET @OLD_TIME_ZONE=@@TIME_ZONE */;
/*!40103 SET TIME_ZONE='+00:00' */;
/*!40014 SET @OLD_UNIQUE_CHECKS=@@UNIQUE_CHECKS, UNIQUE_CHECKS=0 */;
/*!40014 SET @OLD_FOREIGN_KEY_CHECKS=@@FOREIGN_KEY_CHECKS, FOREIGN_KEY_CHECKS=0 */;
/*!40101 SET @OLD_SQL_MODE=@@SQL_MODE, SQL_MODE='NO_AUTO_VALUE_ON_ZERO' */;
/*!40111 SET @OLD_SQL_NOTES=@@SQL_NOTES, SQL_NOTES=0 */;

--
-- Temporary table structure for view `ef_grup_kayitlari`
--

DROP TABLE IF EXISTS `ef_grup_kayitlari`;
/*!50001 DROP VIEW IF EXISTS `ef_grup_kayitlari`*/;
SET @saved_cs_client     = @@character_set_client;
SET character_set_client = utf8mb4;
/*!50001 CREATE VIEW `ef_grup_kayitlari` AS SELECT
 NULL AS `kayit_id`,
 NULL AS `referans_no`,
 NULL AS `ad_soyad`,
 NULL AS `e_posta`,
 NULL AS `ders_id`,
 NULL AS `tarih`,
 NULL AS `saat`,
 NULL AS `durum`,
 NULL AS `olusturulma` */;
SET character_set_client = @saved_cs_client;

--
-- Temporary table structure for view `ef_mesajlar`
--

DROP TABLE IF EXISTS `ef_mesajlar`;
/*!50001 DROP VIEW IF EXISTS `ef_mesajlar`*/;
SET @saved_cs_client     = @@character_set_client;
SET character_set_client = utf8mb4;
/*!50001 CREATE VIEW `ef_mesajlar` AS SELECT
 NULL AS `mesaj_id`,
 NULL AS `ad_soyad`,
 NULL AS `e_posta`,
 NULL AS `konu`,
 NULL AS `mesaj`,
 NULL AS `durum`,
 NULL AS `olusturulma` */;
SET character_set_client = @saved_cs_client;

--
-- Temporary table structure for view `ef_randevular`
--

DROP TABLE IF EXISTS `ef_randevular`;
/*!50001 DROP VIEW IF EXISTS `ef_randevular`*/;
SET @saved_cs_client     = @@character_set_client;
SET character_set_client = utf8mb4;
/*!50001 CREATE VIEW `ef_randevular` AS SELECT
 NULL AS `randevu_id`,
 NULL AS `referans_no`,
 NULL AS `ad_soyad`,
 NULL AS `e_posta`,
 NULL AS `telefon`,
 NULL AS `antrenor_id`,
 NULL AS `paket_id`,
 NULL AS `tarih`,
 NULL AS `saat`,
 NULL AS `sure_dk`,
 NULL AS `durum`,
 NULL AS `kvkk_onay_zamani`,
 NULL AS `olusturulma` */;
SET character_set_client = @saved_cs_client;

--
-- Temporary table structure for view `ef_salon_kiralama`
--

DROP TABLE IF EXISTS `ef_salon_kiralama`;
/*!50001 DROP VIEW IF EXISTS `ef_salon_kiralama`*/;
SET @saved_cs_client     = @@character_set_client;
SET character_set_client = utf8mb4;
/*!50001 CREATE VIEW `ef_salon_kiralama` AS SELECT
 NULL AS `kiralama_id`,
 NULL AS `referans_no`,
 NULL AS `ad_soyad`,
 NULL AS `e_posta`,
 NULL AS `salon_id`,
 NULL AS `tarih`,
 NULL AS `baslangic`,
 NULL AS `bitis`,
 NULL AS `katilimci`,
 NULL AS `durum`,
 NULL AS `olusturulma` */;
SET character_set_client = @saved_cs_client;

--
-- Temporary table structure for view `ef_uyelik_basvurulari`
--

DROP TABLE IF EXISTS `ef_uyelik_basvurulari`;
/*!50001 DROP VIEW IF EXISTS `ef_uyelik_basvurulari`*/;
SET @saved_cs_client     = @@character_set_client;
SET character_set_client = utf8mb4;
/*!50001 CREATE VIEW `ef_uyelik_basvurulari` AS SELECT
 NULL AS `basvuru_id`,
 NULL AS `referans_no`,
 NULL AS `ad_soyad`,
 NULL AS `e_posta`,
 NULL AS `plan_id`,
 NULL AS `telefon`,
 NULL AS `durum`,
 NULL AS `olusturulma` */;
SET character_set_client = @saved_cs_client;

--
-- Table structure for table `wp_commentmeta`
--

DROP TABLE IF EXISTS `wp_commentmeta`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8mb4 */;
CREATE TABLE `wp_commentmeta` (
  `meta_id` bigint(20) unsigned NOT NULL AUTO_INCREMENT,
  `comment_id` bigint(20) unsigned NOT NULL DEFAULT 0,
  `meta_key` varchar(255) DEFAULT NULL,
  `meta_value` longtext DEFAULT NULL,
  PRIMARY KEY (`meta_id`),
  KEY `comment_id` (`comment_id`),
  KEY `meta_key` (`meta_key`(191))
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_520_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `wp_commentmeta`
--

LOCK TABLES `wp_commentmeta` WRITE;
/*!40000 ALTER TABLE `wp_commentmeta` DISABLE KEYS */;
/*!40000 ALTER TABLE `wp_commentmeta` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `wp_comments`
--

DROP TABLE IF EXISTS `wp_comments`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8mb4 */;
CREATE TABLE `wp_comments` (
  `comment_ID` bigint(20) unsigned NOT NULL AUTO_INCREMENT,
  `comment_post_ID` bigint(20) unsigned NOT NULL DEFAULT 0,
  `comment_author` tinytext NOT NULL,
  `comment_author_email` varchar(100) NOT NULL DEFAULT '',
  `comment_author_url` varchar(200) NOT NULL DEFAULT '',
  `comment_author_IP` varchar(100) NOT NULL DEFAULT '',
  `comment_date` datetime NOT NULL DEFAULT '0000-00-00 00:00:00',
  `comment_date_gmt` datetime NOT NULL DEFAULT '0000-00-00 00:00:00',
  `comment_content` text NOT NULL,
  `comment_karma` int(11) NOT NULL DEFAULT 0,
  `comment_approved` varchar(20) NOT NULL DEFAULT '1',
  `comment_agent` varchar(255) NOT NULL DEFAULT '',
  `comment_type` varchar(20) NOT NULL DEFAULT 'comment',
  `comment_parent` bigint(20) unsigned NOT NULL DEFAULT 0,
  `user_id` bigint(20) unsigned NOT NULL DEFAULT 0,
  PRIMARY KEY (`comment_ID`),
  KEY `comment_post_ID` (`comment_post_ID`),
  KEY `comment_approved_date_gmt` (`comment_approved`,`comment_date_gmt`),
  KEY `comment_date_gmt` (`comment_date_gmt`),
  KEY `comment_parent` (`comment_parent`),
  KEY `comment_author_email` (`comment_author_email`(10))
) ENGINE=InnoDB AUTO_INCREMENT=2 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_520_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `wp_comments`
--

LOCK TABLES `wp_comments` WRITE;
/*!40000 ALTER TABLE `wp_comments` DISABLE KEYS */;
INSERT INTO `wp_comments` VALUES
(1,1,'Bir WordPress yorumcusu','wapuu@wordpress.example','https://tr.wordpress.org/','','2026-11-26 16:00:39','2026-11-26 13:00:39','Merhaba, bu bir yorumdur.\nYorum yönetimine başlamak, düzenlemek ve silmek için lütfen Başlangıç ekranındaki yorumlar bölümüne gidin.\nYorumcuların avatarları <a href=\"https://gravatar.com/\">Gravatar</a> üzerinden alınır.',0,'1','','comment',0,0);
/*!40000 ALTER TABLE `wp_comments` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `wp_links`
--

DROP TABLE IF EXISTS `wp_links`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8mb4 */;
CREATE TABLE `wp_links` (
  `link_id` bigint(20) unsigned NOT NULL AUTO_INCREMENT,
  `link_url` varchar(255) NOT NULL DEFAULT '',
  `link_name` varchar(255) NOT NULL DEFAULT '',
  `link_image` varchar(255) NOT NULL DEFAULT '',
  `link_target` varchar(25) NOT NULL DEFAULT '',
  `link_description` varchar(255) NOT NULL DEFAULT '',
  `link_visible` varchar(20) NOT NULL DEFAULT 'Y',
  `link_owner` bigint(20) unsigned NOT NULL DEFAULT 1,
  `link_rating` int(11) NOT NULL DEFAULT 0,
  `link_updated` datetime NOT NULL DEFAULT '0000-00-00 00:00:00',
  `link_rel` varchar(255) NOT NULL DEFAULT '',
  `link_notes` mediumtext NOT NULL,
  `link_rss` varchar(255) NOT NULL DEFAULT '',
  PRIMARY KEY (`link_id`),
  KEY `link_visible` (`link_visible`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_520_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `wp_links`
--

LOCK TABLES `wp_links` WRITE;
/*!40000 ALTER TABLE `wp_links` DISABLE KEYS */;
/*!40000 ALTER TABLE `wp_links` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `wp_options`
--

DROP TABLE IF EXISTS `wp_options`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8mb4 */;
CREATE TABLE `wp_options` (
  `option_id` bigint(20) unsigned NOT NULL AUTO_INCREMENT,
  `option_name` varchar(191) NOT NULL DEFAULT '',
  `option_value` longtext NOT NULL,
  `autoload` varchar(20) NOT NULL DEFAULT 'yes',
  PRIMARY KEY (`option_id`),
  UNIQUE KEY `option_name` (`option_name`),
  KEY `autoload` (`autoload`)
) ENGINE=InnoDB AUTO_INCREMENT=889 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_520_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `wp_options`
--

LOCK TABLES `wp_options` WRITE;
/*!40000 ALTER TABLE `wp_options` DISABLE KEYS */;
INSERT INTO `wp_options` VALUES
(1,'cron','a:11:{i:1795968039;a:1:{s:34:\"wp_privacy_delete_old_export_files\";a:1:{s:32:\"40cd750bba9870f18aada2478b24840a\";a:3:{s:8:\"schedule\";s:6:\"hourly\";s:4:\"args\";a:0:{}s:8:\"interval\";i:3600;}}}i:1796000451;a:1:{s:21:\"wp_update_user_counts\";a:1:{s:32:\"40cd750bba9870f18aada2478b24840a\";a:3:{s:8:\"schedule\";s:10:\"twicedaily\";s:4:\"args\";a:0:{}s:8:\"interval\";i:43200;}}}i:1796004039;a:1:{s:16:\"wp_version_check\";a:1:{s:32:\"40cd750bba9870f18aada2478b24840a\";a:3:{s:8:\"schedule\";s:10:\"twicedaily\";s:4:\"args\";a:0:{}s:8:\"interval\";i:43200;}}}i:1796005839;a:1:{s:17:\"wp_update_plugins\";a:1:{s:32:\"40cd750bba9870f18aada2478b24840a\";a:3:{s:8:\"schedule\";s:10:\"twicedaily\";s:4:\"args\";a:0:{}s:8:\"interval\";i:43200;}}}i:1796007639;a:1:{s:16:\"wp_update_themes\";a:1:{s:32:\"40cd750bba9870f18aada2478b24840a\";a:3:{s:8:\"schedule\";s:10:\"twicedaily\";s:4:\"args\";a:0:{}s:8:\"interval\";i:43200;}}}i:1796043639;a:2:{s:32:\"recovery_mode_clean_expired_keys\";a:1:{s:32:\"40cd750bba9870f18aada2478b24840a\";a:3:{s:8:\"schedule\";s:5:\"daily\";s:4:\"args\";a:0:{}s:8:\"interval\";i:86400;}}s:41:\"wp_privacy_personal_data_cleanup_requests\";a:1:{s:32:\"40cd750bba9870f18aada2478b24840a\";a:3:{s:8:\"schedule\";s:5:\"daily\";s:4:\"args\";a:0:{}s:8:\"interval\";i:86400;}}}i:1796043651;a:2:{s:19:\"wp_scheduled_delete\";a:1:{s:32:\"40cd750bba9870f18aada2478b24840a\";a:3:{s:8:\"schedule\";s:5:\"daily\";s:4:\"args\";a:0:{}s:8:\"interval\";i:86400;}}s:25:\"delete_expired_transients\";a:1:{s:32:\"40cd750bba9870f18aada2478b24840a\";a:3:{s:8:\"schedule\";s:5:\"daily\";s:4:\"args\";a:0:{}s:8:\"interval\";i:86400;}}}i:1796043655;a:1:{s:30:\"wp_scheduled_auto_draft_delete\";a:1:{s:32:\"40cd750bba9870f18aada2478b24840a\";a:3:{s:8:\"schedule\";s:5:\"daily\";s:4:\"args\";a:0:{}s:8:\"interval\";i:86400;}}}i:1796306535;a:1:{s:30:\"wp_delete_temp_updater_backups\";a:1:{s:32:\"40cd750bba9870f18aada2478b24840a\";a:3:{s:8:\"schedule\";s:6:\"weekly\";s:4:\"args\";a:0:{}s:8:\"interval\";i:604800;}}}i:1796389239;a:1:{s:30:\"wp_site_health_scheduled_check\";a:1:{s:32:\"40cd750bba9870f18aada2478b24840a\";a:3:{s:8:\"schedule\";s:6:\"weekly\";s:4:\"args\";a:0:{}s:8:\"interval\";i:604800;}}}s:7:\"version\";i:2;}','on'),
(2,'siteurl','http://localhost/PROJE','on'),
(3,'home','http://localhost/PROJE','on'),
(4,'blogname','ELITE FITNESS CLUB','on'),
(5,'blogdescription','Gücünü Keşfet, Sınırlarını Aş. — Profesyonel PT ve Fitness Kulübü','on'),
(6,'users_can_register','0','on'),
(7,'admin_email','ghadirmardini2004@gmail.com','on'),
(8,'start_of_week','1','on'),
(9,'use_balanceTags','0','on'),
(10,'use_smilies','1','on'),
(11,'require_name_email','1','on'),
(12,'comments_notify','1','on'),
(13,'posts_per_rss','10','on'),
(14,'rss_use_excerpt','0','on'),
(15,'mailserver_url','mail.example.com','on'),
(16,'mailserver_login','login@example.com','on'),
(17,'mailserver_pass','','on'),
(18,'mailserver_port','110','on'),
(19,'default_category','1','on'),
(20,'default_comment_status','open','on'),
(21,'default_ping_status','open','on'),
(22,'default_pingback_flag','1','on'),
(23,'posts_per_page','10','on'),
(24,'date_format','j F Y','on'),
(25,'time_format','H:i','on'),
(26,'links_updated_date_format','j F Y H:i','on'),
(27,'comment_moderation','0','on'),
(28,'moderation_notify','1','on'),
(29,'permalink_structure','/%year%/%monthnum%/%day%/%postname%/','on'),
(30,'rewrite_rules','a:263:{s:11:\"^wp-json/?$\";s:22:\"index.php?rest_route=/\";s:14:\"^wp-json/(.*)?\";s:33:\"index.php?rest_route=/$matches[1]\";s:21:\"^index.php/wp-json/?$\";s:22:\"index.php?rest_route=/\";s:24:\"^index.php/wp-json/(.*)?\";s:33:\"index.php?rest_route=/$matches[1]\";s:17:\"^wp-sitemap\\.xml$\";s:23:\"index.php?sitemap=index\";s:17:\"^wp-sitemap\\.xsl$\";s:36:\"index.php?sitemap-stylesheet=sitemap\";s:23:\"^wp-sitemap-index\\.xsl$\";s:34:\"index.php?sitemap-stylesheet=index\";s:48:\"^wp-sitemap-([a-z]+?)-([a-z\\d_-]+?)-(\\d+?)\\.xml$\";s:75:\"index.php?sitemap=$matches[1]&sitemap-subtype=$matches[2]&paged=$matches[3]\";s:34:\"^wp-sitemap-([a-z]+?)-(\\d+?)\\.xml$\";s:47:\"index.php?sitemap=$matches[1]&paged=$matches[2]\";s:47:\"category/(.+?)/feed/(feed|rdf|rss|rss2|atom)/?$\";s:52:\"index.php?category_name=$matches[1]&feed=$matches[2]\";s:42:\"category/(.+?)/(feed|rdf|rss|rss2|atom)/?$\";s:52:\"index.php?category_name=$matches[1]&feed=$matches[2]\";s:23:\"category/(.+?)/embed/?$\";s:46:\"index.php?category_name=$matches[1]&embed=true\";s:35:\"category/(.+?)/page/?([0-9]{1,})/?$\";s:53:\"index.php?category_name=$matches[1]&paged=$matches[2]\";s:17:\"category/(.+?)/?$\";s:35:\"index.php?category_name=$matches[1]\";s:44:\"tag/([^/]+)/feed/(feed|rdf|rss|rss2|atom)/?$\";s:42:\"index.php?tag=$matches[1]&feed=$matches[2]\";s:39:\"tag/([^/]+)/(feed|rdf|rss|rss2|atom)/?$\";s:42:\"index.php?tag=$matches[1]&feed=$matches[2]\";s:20:\"tag/([^/]+)/embed/?$\";s:36:\"index.php?tag=$matches[1]&embed=true\";s:32:\"tag/([^/]+)/page/?([0-9]{1,})/?$\";s:43:\"index.php?tag=$matches[1]&paged=$matches[2]\";s:14:\"tag/([^/]+)/?$\";s:25:\"index.php?tag=$matches[1]\";s:45:\"type/([^/]+)/feed/(feed|rdf|rss|rss2|atom)/?$\";s:50:\"index.php?post_format=$matches[1]&feed=$matches[2]\";s:40:\"type/([^/]+)/(feed|rdf|rss|rss2|atom)/?$\";s:50:\"index.php?post_format=$matches[1]&feed=$matches[2]\";s:21:\"type/([^/]+)/embed/?$\";s:44:\"index.php?post_format=$matches[1]&embed=true\";s:33:\"type/([^/]+)/page/?([0-9]{1,})/?$\";s:51:\"index.php?post_format=$matches[1]&paged=$matches[2]\";s:15:\"type/([^/]+)/?$\";s:33:\"index.php?post_format=$matches[1]\";s:36:\"antrenor/[^/]+/attachment/([^/]+)/?$\";s:32:\"index.php?attachment=$matches[1]\";s:46:\"antrenor/[^/]+/attachment/([^/]+)/trackback/?$\";s:37:\"index.php?attachment=$matches[1]&tb=1\";s:66:\"antrenor/[^/]+/attachment/([^/]+)/feed/(feed|rdf|rss|rss2|atom)/?$\";s:49:\"index.php?attachment=$matches[1]&feed=$matches[2]\";s:61:\"antrenor/[^/]+/attachment/([^/]+)/(feed|rdf|rss|rss2|atom)/?$\";s:49:\"index.php?attachment=$matches[1]&feed=$matches[2]\";s:61:\"antrenor/[^/]+/attachment/([^/]+)/comment-page-([0-9]{1,})/?$\";s:50:\"index.php?attachment=$matches[1]&cpage=$matches[2]\";s:42:\"antrenor/[^/]+/attachment/([^/]+)/embed/?$\";s:43:\"index.php?attachment=$matches[1]&embed=true\";s:25:\"antrenor/([^/]+)/embed/?$\";s:43:\"index.php?ef_trainer=$matches[1]&embed=true\";s:29:\"antrenor/([^/]+)/trackback/?$\";s:37:\"index.php?ef_trainer=$matches[1]&tb=1\";s:37:\"antrenor/([^/]+)/page/?([0-9]{1,})/?$\";s:50:\"index.php?ef_trainer=$matches[1]&paged=$matches[2]\";s:44:\"antrenor/([^/]+)/comment-page-([0-9]{1,})/?$\";s:50:\"index.php?ef_trainer=$matches[1]&cpage=$matches[2]\";s:33:\"antrenor/([^/]+)(?:/([0-9]+))?/?$\";s:49:\"index.php?ef_trainer=$matches[1]&page=$matches[2]\";s:25:\"antrenor/[^/]+/([^/]+)/?$\";s:32:\"index.php?attachment=$matches[1]\";s:35:\"antrenor/[^/]+/([^/]+)/trackback/?$\";s:37:\"index.php?attachment=$matches[1]&tb=1\";s:55:\"antrenor/[^/]+/([^/]+)/feed/(feed|rdf|rss|rss2|atom)/?$\";s:49:\"index.php?attachment=$matches[1]&feed=$matches[2]\";s:50:\"antrenor/[^/]+/([^/]+)/(feed|rdf|rss|rss2|atom)/?$\";s:49:\"index.php?attachment=$matches[1]&feed=$matches[2]\";s:50:\"antrenor/[^/]+/([^/]+)/comment-page-([0-9]{1,})/?$\";s:50:\"index.php?attachment=$matches[1]&cpage=$matches[2]\";s:31:\"antrenor/[^/]+/([^/]+)/embed/?$\";s:43:\"index.php?attachment=$matches[1]&embed=true\";s:37:\"pt-paketi/[^/]+/attachment/([^/]+)/?$\";s:32:\"index.php?attachment=$matches[1]\";s:47:\"pt-paketi/[^/]+/attachment/([^/]+)/trackback/?$\";s:37:\"index.php?attachment=$matches[1]&tb=1\";s:67:\"pt-paketi/[^/]+/attachment/([^/]+)/feed/(feed|rdf|rss|rss2|atom)/?$\";s:49:\"index.php?attachment=$matches[1]&feed=$matches[2]\";s:62:\"pt-paketi/[^/]+/attachment/([^/]+)/(feed|rdf|rss|rss2|atom)/?$\";s:49:\"index.php?attachment=$matches[1]&feed=$matches[2]\";s:62:\"pt-paketi/[^/]+/attachment/([^/]+)/comment-page-([0-9]{1,})/?$\";s:50:\"index.php?attachment=$matches[1]&cpage=$matches[2]\";s:43:\"pt-paketi/[^/]+/attachment/([^/]+)/embed/?$\";s:43:\"index.php?attachment=$matches[1]&embed=true\";s:26:\"pt-paketi/([^/]+)/embed/?$\";s:43:\"index.php?ef_package=$matches[1]&embed=true\";s:30:\"pt-paketi/([^/]+)/trackback/?$\";s:37:\"index.php?ef_package=$matches[1]&tb=1\";s:38:\"pt-paketi/([^/]+)/page/?([0-9]{1,})/?$\";s:50:\"index.php?ef_package=$matches[1]&paged=$matches[2]\";s:45:\"pt-paketi/([^/]+)/comment-page-([0-9]{1,})/?$\";s:50:\"index.php?ef_package=$matches[1]&cpage=$matches[2]\";s:34:\"pt-paketi/([^/]+)(?:/([0-9]+))?/?$\";s:49:\"index.php?ef_package=$matches[1]&page=$matches[2]\";s:26:\"pt-paketi/[^/]+/([^/]+)/?$\";s:32:\"index.php?attachment=$matches[1]\";s:36:\"pt-paketi/[^/]+/([^/]+)/trackback/?$\";s:37:\"index.php?attachment=$matches[1]&tb=1\";s:56:\"pt-paketi/[^/]+/([^/]+)/feed/(feed|rdf|rss|rss2|atom)/?$\";s:49:\"index.php?attachment=$matches[1]&feed=$matches[2]\";s:51:\"pt-paketi/[^/]+/([^/]+)/(feed|rdf|rss|rss2|atom)/?$\";s:49:\"index.php?attachment=$matches[1]&feed=$matches[2]\";s:51:\"pt-paketi/[^/]+/([^/]+)/comment-page-([0-9]{1,})/?$\";s:50:\"index.php?attachment=$matches[1]&cpage=$matches[2]\";s:32:\"pt-paketi/[^/]+/([^/]+)/embed/?$\";s:43:\"index.php?attachment=$matches[1]&embed=true\";s:35:\"program/[^/]+/attachment/([^/]+)/?$\";s:32:\"index.php?attachment=$matches[1]\";s:45:\"program/[^/]+/attachment/([^/]+)/trackback/?$\";s:37:\"index.php?attachment=$matches[1]&tb=1\";s:65:\"program/[^/]+/attachment/([^/]+)/feed/(feed|rdf|rss|rss2|atom)/?$\";s:49:\"index.php?attachment=$matches[1]&feed=$matches[2]\";s:60:\"program/[^/]+/attachment/([^/]+)/(feed|rdf|rss|rss2|atom)/?$\";s:49:\"index.php?attachment=$matches[1]&feed=$matches[2]\";s:60:\"program/[^/]+/attachment/([^/]+)/comment-page-([0-9]{1,})/?$\";s:50:\"index.php?attachment=$matches[1]&cpage=$matches[2]\";s:41:\"program/[^/]+/attachment/([^/]+)/embed/?$\";s:43:\"index.php?attachment=$matches[1]&embed=true\";s:24:\"program/([^/]+)/embed/?$\";s:43:\"index.php?ef_program=$matches[1]&embed=true\";s:28:\"program/([^/]+)/trackback/?$\";s:37:\"index.php?ef_program=$matches[1]&tb=1\";s:36:\"program/([^/]+)/page/?([0-9]{1,})/?$\";s:50:\"index.php?ef_program=$matches[1]&paged=$matches[2]\";s:43:\"program/([^/]+)/comment-page-([0-9]{1,})/?$\";s:50:\"index.php?ef_program=$matches[1]&cpage=$matches[2]\";s:32:\"program/([^/]+)(?:/([0-9]+))?/?$\";s:49:\"index.php?ef_program=$matches[1]&page=$matches[2]\";s:24:\"program/[^/]+/([^/]+)/?$\";s:32:\"index.php?attachment=$matches[1]\";s:34:\"program/[^/]+/([^/]+)/trackback/?$\";s:37:\"index.php?attachment=$matches[1]&tb=1\";s:54:\"program/[^/]+/([^/]+)/feed/(feed|rdf|rss|rss2|atom)/?$\";s:49:\"index.php?attachment=$matches[1]&feed=$matches[2]\";s:49:\"program/[^/]+/([^/]+)/(feed|rdf|rss|rss2|atom)/?$\";s:49:\"index.php?attachment=$matches[1]&feed=$matches[2]\";s:49:\"program/[^/]+/([^/]+)/comment-page-([0-9]{1,})/?$\";s:50:\"index.php?attachment=$matches[1]&cpage=$matches[2]\";s:30:\"program/[^/]+/([^/]+)/embed/?$\";s:43:\"index.php?attachment=$matches[1]&embed=true\";s:38:\"grup-dersi/[^/]+/attachment/([^/]+)/?$\";s:32:\"index.php?attachment=$matches[1]\";s:48:\"grup-dersi/[^/]+/attachment/([^/]+)/trackback/?$\";s:37:\"index.php?attachment=$matches[1]&tb=1\";s:68:\"grup-dersi/[^/]+/attachment/([^/]+)/feed/(feed|rdf|rss|rss2|atom)/?$\";s:49:\"index.php?attachment=$matches[1]&feed=$matches[2]\";s:63:\"grup-dersi/[^/]+/attachment/([^/]+)/(feed|rdf|rss|rss2|atom)/?$\";s:49:\"index.php?attachment=$matches[1]&feed=$matches[2]\";s:63:\"grup-dersi/[^/]+/attachment/([^/]+)/comment-page-([0-9]{1,})/?$\";s:50:\"index.php?attachment=$matches[1]&cpage=$matches[2]\";s:44:\"grup-dersi/[^/]+/attachment/([^/]+)/embed/?$\";s:43:\"index.php?attachment=$matches[1]&embed=true\";s:27:\"grup-dersi/([^/]+)/embed/?$\";s:41:\"index.php?ef_class=$matches[1]&embed=true\";s:31:\"grup-dersi/([^/]+)/trackback/?$\";s:35:\"index.php?ef_class=$matches[1]&tb=1\";s:39:\"grup-dersi/([^/]+)/page/?([0-9]{1,})/?$\";s:48:\"index.php?ef_class=$matches[1]&paged=$matches[2]\";s:46:\"grup-dersi/([^/]+)/comment-page-([0-9]{1,})/?$\";s:48:\"index.php?ef_class=$matches[1]&cpage=$matches[2]\";s:35:\"grup-dersi/([^/]+)(?:/([0-9]+))?/?$\";s:47:\"index.php?ef_class=$matches[1]&page=$matches[2]\";s:27:\"grup-dersi/[^/]+/([^/]+)/?$\";s:32:\"index.php?attachment=$matches[1]\";s:37:\"grup-dersi/[^/]+/([^/]+)/trackback/?$\";s:37:\"index.php?attachment=$matches[1]&tb=1\";s:57:\"grup-dersi/[^/]+/([^/]+)/feed/(feed|rdf|rss|rss2|atom)/?$\";s:49:\"index.php?attachment=$matches[1]&feed=$matches[2]\";s:52:\"grup-dersi/[^/]+/([^/]+)/(feed|rdf|rss|rss2|atom)/?$\";s:49:\"index.php?attachment=$matches[1]&feed=$matches[2]\";s:52:\"grup-dersi/[^/]+/([^/]+)/comment-page-([0-9]{1,})/?$\";s:50:\"index.php?attachment=$matches[1]&cpage=$matches[2]\";s:33:\"grup-dersi/[^/]+/([^/]+)/embed/?$\";s:43:\"index.php?attachment=$matches[1]&embed=true\";s:33:\"salon/[^/]+/attachment/([^/]+)/?$\";s:32:\"index.php?attachment=$matches[1]\";s:43:\"salon/[^/]+/attachment/([^/]+)/trackback/?$\";s:37:\"index.php?attachment=$matches[1]&tb=1\";s:63:\"salon/[^/]+/attachment/([^/]+)/feed/(feed|rdf|rss|rss2|atom)/?$\";s:49:\"index.php?attachment=$matches[1]&feed=$matches[2]\";s:58:\"salon/[^/]+/attachment/([^/]+)/(feed|rdf|rss|rss2|atom)/?$\";s:49:\"index.php?attachment=$matches[1]&feed=$matches[2]\";s:58:\"salon/[^/]+/attachment/([^/]+)/comment-page-([0-9]{1,})/?$\";s:50:\"index.php?attachment=$matches[1]&cpage=$matches[2]\";s:39:\"salon/[^/]+/attachment/([^/]+)/embed/?$\";s:43:\"index.php?attachment=$matches[1]&embed=true\";s:22:\"salon/([^/]+)/embed/?$\";s:44:\"index.php?ef_facility=$matches[1]&embed=true\";s:26:\"salon/([^/]+)/trackback/?$\";s:38:\"index.php?ef_facility=$matches[1]&tb=1\";s:34:\"salon/([^/]+)/page/?([0-9]{1,})/?$\";s:51:\"index.php?ef_facility=$matches[1]&paged=$matches[2]\";s:41:\"salon/([^/]+)/comment-page-([0-9]{1,})/?$\";s:51:\"index.php?ef_facility=$matches[1]&cpage=$matches[2]\";s:30:\"salon/([^/]+)(?:/([0-9]+))?/?$\";s:50:\"index.php?ef_facility=$matches[1]&page=$matches[2]\";s:22:\"salon/[^/]+/([^/]+)/?$\";s:32:\"index.php?attachment=$matches[1]\";s:32:\"salon/[^/]+/([^/]+)/trackback/?$\";s:37:\"index.php?attachment=$matches[1]&tb=1\";s:52:\"salon/[^/]+/([^/]+)/feed/(feed|rdf|rss|rss2|atom)/?$\";s:49:\"index.php?attachment=$matches[1]&feed=$matches[2]\";s:47:\"salon/[^/]+/([^/]+)/(feed|rdf|rss|rss2|atom)/?$\";s:49:\"index.php?attachment=$matches[1]&feed=$matches[2]\";s:47:\"salon/[^/]+/([^/]+)/comment-page-([0-9]{1,})/?$\";s:50:\"index.php?attachment=$matches[1]&cpage=$matches[2]\";s:28:\"salon/[^/]+/([^/]+)/embed/?$\";s:43:\"index.php?attachment=$matches[1]&embed=true\";s:33:\"yorum/[^/]+/attachment/([^/]+)/?$\";s:32:\"index.php?attachment=$matches[1]\";s:43:\"yorum/[^/]+/attachment/([^/]+)/trackback/?$\";s:37:\"index.php?attachment=$matches[1]&tb=1\";s:63:\"yorum/[^/]+/attachment/([^/]+)/feed/(feed|rdf|rss|rss2|atom)/?$\";s:49:\"index.php?attachment=$matches[1]&feed=$matches[2]\";s:58:\"yorum/[^/]+/attachment/([^/]+)/(feed|rdf|rss|rss2|atom)/?$\";s:49:\"index.php?attachment=$matches[1]&feed=$matches[2]\";s:58:\"yorum/[^/]+/attachment/([^/]+)/comment-page-([0-9]{1,})/?$\";s:50:\"index.php?attachment=$matches[1]&cpage=$matches[2]\";s:39:\"yorum/[^/]+/attachment/([^/]+)/embed/?$\";s:43:\"index.php?attachment=$matches[1]&embed=true\";s:22:\"yorum/([^/]+)/embed/?$\";s:47:\"index.php?ef_testimonial=$matches[1]&embed=true\";s:26:\"yorum/([^/]+)/trackback/?$\";s:41:\"index.php?ef_testimonial=$matches[1]&tb=1\";s:34:\"yorum/([^/]+)/page/?([0-9]{1,})/?$\";s:54:\"index.php?ef_testimonial=$matches[1]&paged=$matches[2]\";s:41:\"yorum/([^/]+)/comment-page-([0-9]{1,})/?$\";s:54:\"index.php?ef_testimonial=$matches[1]&cpage=$matches[2]\";s:30:\"yorum/([^/]+)(?:/([0-9]+))?/?$\";s:53:\"index.php?ef_testimonial=$matches[1]&page=$matches[2]\";s:22:\"yorum/[^/]+/([^/]+)/?$\";s:32:\"index.php?attachment=$matches[1]\";s:32:\"yorum/[^/]+/([^/]+)/trackback/?$\";s:37:\"index.php?attachment=$matches[1]&tb=1\";s:52:\"yorum/[^/]+/([^/]+)/feed/(feed|rdf|rss|rss2|atom)/?$\";s:49:\"index.php?attachment=$matches[1]&feed=$matches[2]\";s:47:\"yorum/[^/]+/([^/]+)/(feed|rdf|rss|rss2|atom)/?$\";s:49:\"index.php?attachment=$matches[1]&feed=$matches[2]\";s:47:\"yorum/[^/]+/([^/]+)/comment-page-([0-9]{1,})/?$\";s:50:\"index.php?attachment=$matches[1]&cpage=$matches[2]\";s:28:\"yorum/[^/]+/([^/]+)/embed/?$\";s:43:\"index.php?attachment=$matches[1]&embed=true\";s:31:\"sss/[^/]+/attachment/([^/]+)/?$\";s:32:\"index.php?attachment=$matches[1]\";s:41:\"sss/[^/]+/attachment/([^/]+)/trackback/?$\";s:37:\"index.php?attachment=$matches[1]&tb=1\";s:61:\"sss/[^/]+/attachment/([^/]+)/feed/(feed|rdf|rss|rss2|atom)/?$\";s:49:\"index.php?attachment=$matches[1]&feed=$matches[2]\";s:56:\"sss/[^/]+/attachment/([^/]+)/(feed|rdf|rss|rss2|atom)/?$\";s:49:\"index.php?attachment=$matches[1]&feed=$matches[2]\";s:56:\"sss/[^/]+/attachment/([^/]+)/comment-page-([0-9]{1,})/?$\";s:50:\"index.php?attachment=$matches[1]&cpage=$matches[2]\";s:37:\"sss/[^/]+/attachment/([^/]+)/embed/?$\";s:43:\"index.php?attachment=$matches[1]&embed=true\";s:20:\"sss/([^/]+)/embed/?$\";s:39:\"index.php?ef_faq=$matches[1]&embed=true\";s:24:\"sss/([^/]+)/trackback/?$\";s:33:\"index.php?ef_faq=$matches[1]&tb=1\";s:32:\"sss/([^/]+)/page/?([0-9]{1,})/?$\";s:46:\"index.php?ef_faq=$matches[1]&paged=$matches[2]\";s:39:\"sss/([^/]+)/comment-page-([0-9]{1,})/?$\";s:46:\"index.php?ef_faq=$matches[1]&cpage=$matches[2]\";s:28:\"sss/([^/]+)(?:/([0-9]+))?/?$\";s:45:\"index.php?ef_faq=$matches[1]&page=$matches[2]\";s:20:\"sss/[^/]+/([^/]+)/?$\";s:32:\"index.php?attachment=$matches[1]\";s:30:\"sss/[^/]+/([^/]+)/trackback/?$\";s:37:\"index.php?attachment=$matches[1]&tb=1\";s:50:\"sss/[^/]+/([^/]+)/feed/(feed|rdf|rss|rss2|atom)/?$\";s:49:\"index.php?attachment=$matches[1]&feed=$matches[2]\";s:45:\"sss/[^/]+/([^/]+)/(feed|rdf|rss|rss2|atom)/?$\";s:49:\"index.php?attachment=$matches[1]&feed=$matches[2]\";s:45:\"sss/[^/]+/([^/]+)/comment-page-([0-9]{1,})/?$\";s:50:\"index.php?attachment=$matches[1]&cpage=$matches[2]\";s:26:\"sss/[^/]+/([^/]+)/embed/?$\";s:43:\"index.php?attachment=$matches[1]&embed=true\";s:41:\"tesis-olanagi/[^/]+/attachment/([^/]+)/?$\";s:32:\"index.php?attachment=$matches[1]\";s:51:\"tesis-olanagi/[^/]+/attachment/([^/]+)/trackback/?$\";s:37:\"index.php?attachment=$matches[1]&tb=1\";s:71:\"tesis-olanagi/[^/]+/attachment/([^/]+)/feed/(feed|rdf|rss|rss2|atom)/?$\";s:49:\"index.php?attachment=$matches[1]&feed=$matches[2]\";s:66:\"tesis-olanagi/[^/]+/attachment/([^/]+)/(feed|rdf|rss|rss2|atom)/?$\";s:49:\"index.php?attachment=$matches[1]&feed=$matches[2]\";s:66:\"tesis-olanagi/[^/]+/attachment/([^/]+)/comment-page-([0-9]{1,})/?$\";s:50:\"index.php?attachment=$matches[1]&cpage=$matches[2]\";s:47:\"tesis-olanagi/[^/]+/attachment/([^/]+)/embed/?$\";s:43:\"index.php?attachment=$matches[1]&embed=true\";s:30:\"tesis-olanagi/([^/]+)/embed/?$\";s:43:\"index.php?ef_amenity=$matches[1]&embed=true\";s:34:\"tesis-olanagi/([^/]+)/trackback/?$\";s:37:\"index.php?ef_amenity=$matches[1]&tb=1\";s:42:\"tesis-olanagi/([^/]+)/page/?([0-9]{1,})/?$\";s:50:\"index.php?ef_amenity=$matches[1]&paged=$matches[2]\";s:49:\"tesis-olanagi/([^/]+)/comment-page-([0-9]{1,})/?$\";s:50:\"index.php?ef_amenity=$matches[1]&cpage=$matches[2]\";s:38:\"tesis-olanagi/([^/]+)(?:/([0-9]+))?/?$\";s:49:\"index.php?ef_amenity=$matches[1]&page=$matches[2]\";s:30:\"tesis-olanagi/[^/]+/([^/]+)/?$\";s:32:\"index.php?attachment=$matches[1]\";s:40:\"tesis-olanagi/[^/]+/([^/]+)/trackback/?$\";s:37:\"index.php?attachment=$matches[1]&tb=1\";s:60:\"tesis-olanagi/[^/]+/([^/]+)/feed/(feed|rdf|rss|rss2|atom)/?$\";s:49:\"index.php?attachment=$matches[1]&feed=$matches[2]\";s:55:\"tesis-olanagi/[^/]+/([^/]+)/(feed|rdf|rss|rss2|atom)/?$\";s:49:\"index.php?attachment=$matches[1]&feed=$matches[2]\";s:55:\"tesis-olanagi/[^/]+/([^/]+)/comment-page-([0-9]{1,})/?$\";s:50:\"index.php?attachment=$matches[1]&cpage=$matches[2]\";s:36:\"tesis-olanagi/[^/]+/([^/]+)/embed/?$\";s:43:\"index.php?attachment=$matches[1]&embed=true\";s:40:\"uyelik-plani/[^/]+/attachment/([^/]+)/?$\";s:32:\"index.php?attachment=$matches[1]\";s:50:\"uyelik-plani/[^/]+/attachment/([^/]+)/trackback/?$\";s:37:\"index.php?attachment=$matches[1]&tb=1\";s:70:\"uyelik-plani/[^/]+/attachment/([^/]+)/feed/(feed|rdf|rss|rss2|atom)/?$\";s:49:\"index.php?attachment=$matches[1]&feed=$matches[2]\";s:65:\"uyelik-plani/[^/]+/attachment/([^/]+)/(feed|rdf|rss|rss2|atom)/?$\";s:49:\"index.php?attachment=$matches[1]&feed=$matches[2]\";s:65:\"uyelik-plani/[^/]+/attachment/([^/]+)/comment-page-([0-9]{1,})/?$\";s:50:\"index.php?attachment=$matches[1]&cpage=$matches[2]\";s:46:\"uyelik-plani/[^/]+/attachment/([^/]+)/embed/?$\";s:43:\"index.php?attachment=$matches[1]&embed=true\";s:29:\"uyelik-plani/([^/]+)/embed/?$\";s:51:\"index.php?ef_membership_plan=$matches[1]&embed=true\";s:33:\"uyelik-plani/([^/]+)/trackback/?$\";s:45:\"index.php?ef_membership_plan=$matches[1]&tb=1\";s:41:\"uyelik-plani/([^/]+)/page/?([0-9]{1,})/?$\";s:58:\"index.php?ef_membership_plan=$matches[1]&paged=$matches[2]\";s:48:\"uyelik-plani/([^/]+)/comment-page-([0-9]{1,})/?$\";s:58:\"index.php?ef_membership_plan=$matches[1]&cpage=$matches[2]\";s:37:\"uyelik-plani/([^/]+)(?:/([0-9]+))?/?$\";s:57:\"index.php?ef_membership_plan=$matches[1]&page=$matches[2]\";s:29:\"uyelik-plani/[^/]+/([^/]+)/?$\";s:32:\"index.php?attachment=$matches[1]\";s:39:\"uyelik-plani/[^/]+/([^/]+)/trackback/?$\";s:37:\"index.php?attachment=$matches[1]&tb=1\";s:59:\"uyelik-plani/[^/]+/([^/]+)/feed/(feed|rdf|rss|rss2|atom)/?$\";s:49:\"index.php?attachment=$matches[1]&feed=$matches[2]\";s:54:\"uyelik-plani/[^/]+/([^/]+)/(feed|rdf|rss|rss2|atom)/?$\";s:49:\"index.php?attachment=$matches[1]&feed=$matches[2]\";s:54:\"uyelik-plani/[^/]+/([^/]+)/comment-page-([0-9]{1,})/?$\";s:50:\"index.php?attachment=$matches[1]&cpage=$matches[2]\";s:35:\"uyelik-plani/[^/]+/([^/]+)/embed/?$\";s:43:\"index.php?attachment=$matches[1]&embed=true\";s:53:\"ef-specialty/([^/]+)/feed/(feed|rdf|rss|rss2|atom)/?$\";s:51:\"index.php?ef_specialty=$matches[1]&feed=$matches[2]\";s:48:\"ef-specialty/([^/]+)/(feed|rdf|rss|rss2|atom)/?$\";s:51:\"index.php?ef_specialty=$matches[1]&feed=$matches[2]\";s:29:\"ef-specialty/([^/]+)/embed/?$\";s:45:\"index.php?ef_specialty=$matches[1]&embed=true\";s:41:\"ef-specialty/([^/]+)/page/?([0-9]{1,})/?$\";s:52:\"index.php?ef_specialty=$matches[1]&paged=$matches[2]\";s:23:\"ef-specialty/([^/]+)/?$\";s:34:\"index.php?ef_specialty=$matches[1]\";s:54:\"ef-difficulty/([^/]+)/feed/(feed|rdf|rss|rss2|atom)/?$\";s:52:\"index.php?ef_difficulty=$matches[1]&feed=$matches[2]\";s:49:\"ef-difficulty/([^/]+)/(feed|rdf|rss|rss2|atom)/?$\";s:52:\"index.php?ef_difficulty=$matches[1]&feed=$matches[2]\";s:30:\"ef-difficulty/([^/]+)/embed/?$\";s:46:\"index.php?ef_difficulty=$matches[1]&embed=true\";s:42:\"ef-difficulty/([^/]+)/page/?([0-9]{1,})/?$\";s:53:\"index.php?ef_difficulty=$matches[1]&paged=$matches[2]\";s:24:\"ef-difficulty/([^/]+)/?$\";s:35:\"index.php?ef_difficulty=$matches[1]\";s:58:\"ef-class-category/([^/]+)/feed/(feed|rdf|rss|rss2|atom)/?$\";s:56:\"index.php?ef_class_category=$matches[1]&feed=$matches[2]\";s:53:\"ef-class-category/([^/]+)/(feed|rdf|rss|rss2|atom)/?$\";s:56:\"index.php?ef_class_category=$matches[1]&feed=$matches[2]\";s:34:\"ef-class-category/([^/]+)/embed/?$\";s:50:\"index.php?ef_class_category=$matches[1]&embed=true\";s:46:\"ef-class-category/([^/]+)/page/?([0-9]{1,})/?$\";s:57:\"index.php?ef_class_category=$matches[1]&paged=$matches[2]\";s:28:\"ef-class-category/([^/]+)/?$\";s:39:\"index.php?ef_class_category=$matches[1]\";s:48:\".*wp-(atom|rdf|rss|rss2|feed|commentsrss2)\\.php$\";s:18:\"index.php?feed=old\";s:20:\".*wp-app\\.php(/.*)?$\";s:19:\"index.php?error=403\";s:18:\".*wp-register.php$\";s:23:\"index.php?register=true\";s:32:\"feed/(feed|rdf|rss|rss2|atom)/?$\";s:27:\"index.php?&feed=$matches[1]\";s:27:\"(feed|rdf|rss|rss2|atom)/?$\";s:27:\"index.php?&feed=$matches[1]\";s:8:\"embed/?$\";s:21:\"index.php?&embed=true\";s:20:\"page/?([0-9]{1,})/?$\";s:28:\"index.php?&paged=$matches[1]\";s:27:\"comment-page-([0-9]{1,})/?$\";s:38:\"index.php?&page_id=7&cpage=$matches[1]\";s:41:\"comments/feed/(feed|rdf|rss|rss2|atom)/?$\";s:42:\"index.php?&feed=$matches[1]&withcomments=1\";s:36:\"comments/(feed|rdf|rss|rss2|atom)/?$\";s:42:\"index.php?&feed=$matches[1]&withcomments=1\";s:17:\"comments/embed/?$\";s:21:\"index.php?&embed=true\";s:44:\"search/(.+)/feed/(feed|rdf|rss|rss2|atom)/?$\";s:40:\"index.php?s=$matches[1]&feed=$matches[2]\";s:39:\"search/(.+)/(feed|rdf|rss|rss2|atom)/?$\";s:40:\"index.php?s=$matches[1]&feed=$matches[2]\";s:20:\"search/(.+)/embed/?$\";s:34:\"index.php?s=$matches[1]&embed=true\";s:32:\"search/(.+)/page/?([0-9]{1,})/?$\";s:41:\"index.php?s=$matches[1]&paged=$matches[2]\";s:14:\"search/(.+)/?$\";s:23:\"index.php?s=$matches[1]\";s:47:\"author/([^/]+)/feed/(feed|rdf|rss|rss2|atom)/?$\";s:50:\"index.php?author_name=$matches[1]&feed=$matches[2]\";s:42:\"author/([^/]+)/(feed|rdf|rss|rss2|atom)/?$\";s:50:\"index.php?author_name=$matches[1]&feed=$matches[2]\";s:23:\"author/([^/]+)/embed/?$\";s:44:\"index.php?author_name=$matches[1]&embed=true\";s:35:\"author/([^/]+)/page/?([0-9]{1,})/?$\";s:51:\"index.php?author_name=$matches[1]&paged=$matches[2]\";s:17:\"author/([^/]+)/?$\";s:33:\"index.php?author_name=$matches[1]\";s:69:\"([0-9]{4})/([0-9]{1,2})/([0-9]{1,2})/feed/(feed|rdf|rss|rss2|atom)/?$\";s:80:\"index.php?year=$matches[1]&monthnum=$matches[2]&day=$matches[3]&feed=$matches[4]\";s:64:\"([0-9]{4})/([0-9]{1,2})/([0-9]{1,2})/(feed|rdf|rss|rss2|atom)/?$\";s:80:\"index.php?year=$matches[1]&monthnum=$matches[2]&day=$matches[3]&feed=$matches[4]\";s:45:\"([0-9]{4})/([0-9]{1,2})/([0-9]{1,2})/embed/?$\";s:74:\"index.php?year=$matches[1]&monthnum=$matches[2]&day=$matches[3]&embed=true\";s:57:\"([0-9]{4})/([0-9]{1,2})/([0-9]{1,2})/page/?([0-9]{1,})/?$\";s:81:\"index.php?year=$matches[1]&monthnum=$matches[2]&day=$matches[3]&paged=$matches[4]\";s:39:\"([0-9]{4})/([0-9]{1,2})/([0-9]{1,2})/?$\";s:63:\"index.php?year=$matches[1]&monthnum=$matches[2]&day=$matches[3]\";s:56:\"([0-9]{4})/([0-9]{1,2})/feed/(feed|rdf|rss|rss2|atom)/?$\";s:64:\"index.php?year=$matches[1]&monthnum=$matches[2]&feed=$matches[3]\";s:51:\"([0-9]{4})/([0-9]{1,2})/(feed|rdf|rss|rss2|atom)/?$\";s:64:\"index.php?year=$matches[1]&monthnum=$matches[2]&feed=$matches[3]\";s:32:\"([0-9]{4})/([0-9]{1,2})/embed/?$\";s:58:\"index.php?year=$matches[1]&monthnum=$matches[2]&embed=true\";s:44:\"([0-9]{4})/([0-9]{1,2})/page/?([0-9]{1,})/?$\";s:65:\"index.php?year=$matches[1]&monthnum=$matches[2]&paged=$matches[3]\";s:26:\"([0-9]{4})/([0-9]{1,2})/?$\";s:47:\"index.php?year=$matches[1]&monthnum=$matches[2]\";s:43:\"([0-9]{4})/feed/(feed|rdf|rss|rss2|atom)/?$\";s:43:\"index.php?year=$matches[1]&feed=$matches[2]\";s:38:\"([0-9]{4})/(feed|rdf|rss|rss2|atom)/?$\";s:43:\"index.php?year=$matches[1]&feed=$matches[2]\";s:19:\"([0-9]{4})/embed/?$\";s:37:\"index.php?year=$matches[1]&embed=true\";s:31:\"([0-9]{4})/page/?([0-9]{1,})/?$\";s:44:\"index.php?year=$matches[1]&paged=$matches[2]\";s:13:\"([0-9]{4})/?$\";s:26:\"index.php?year=$matches[1]\";s:58:\"[0-9]{4}/[0-9]{1,2}/[0-9]{1,2}/[^/]+/attachment/([^/]+)/?$\";s:32:\"index.php?attachment=$matches[1]\";s:68:\"[0-9]{4}/[0-9]{1,2}/[0-9]{1,2}/[^/]+/attachment/([^/]+)/trackback/?$\";s:37:\"index.php?attachment=$matches[1]&tb=1\";s:88:\"[0-9]{4}/[0-9]{1,2}/[0-9]{1,2}/[^/]+/attachment/([^/]+)/feed/(feed|rdf|rss|rss2|atom)/?$\";s:49:\"index.php?attachment=$matches[1]&feed=$matches[2]\";s:83:\"[0-9]{4}/[0-9]{1,2}/[0-9]{1,2}/[^/]+/attachment/([^/]+)/(feed|rdf|rss|rss2|atom)/?$\";s:49:\"index.php?attachment=$matches[1]&feed=$matches[2]\";s:83:\"[0-9]{4}/[0-9]{1,2}/[0-9]{1,2}/[^/]+/attachment/([^/]+)/comment-page-([0-9]{1,})/?$\";s:50:\"index.php?attachment=$matches[1]&cpage=$matches[2]\";s:64:\"[0-9]{4}/[0-9]{1,2}/[0-9]{1,2}/[^/]+/attachment/([^/]+)/embed/?$\";s:43:\"index.php?attachment=$matches[1]&embed=true\";s:53:\"([0-9]{4})/([0-9]{1,2})/([0-9]{1,2})/([^/]+)/embed/?$\";s:91:\"index.php?year=$matches[1]&monthnum=$matches[2]&day=$matches[3]&name=$matches[4]&embed=true\";s:57:\"([0-9]{4})/([0-9]{1,2})/([0-9]{1,2})/([^/]+)/trackback/?$\";s:85:\"index.php?year=$matches[1]&monthnum=$matches[2]&day=$matches[3]&name=$matches[4]&tb=1\";s:77:\"([0-9]{4})/([0-9]{1,2})/([0-9]{1,2})/([^/]+)/feed/(feed|rdf|rss|rss2|atom)/?$\";s:97:\"index.php?year=$matches[1]&monthnum=$matches[2]&day=$matches[3]&name=$matches[4]&feed=$matches[5]\";s:72:\"([0-9]{4})/([0-9]{1,2})/([0-9]{1,2})/([^/]+)/(feed|rdf|rss|rss2|atom)/?$\";s:97:\"index.php?year=$matches[1]&monthnum=$matches[2]&day=$matches[3]&name=$matches[4]&feed=$matches[5]\";s:65:\"([0-9]{4})/([0-9]{1,2})/([0-9]{1,2})/([^/]+)/page/?([0-9]{1,})/?$\";s:98:\"index.php?year=$matches[1]&monthnum=$matches[2]&day=$matches[3]&name=$matches[4]&paged=$matches[5]\";s:72:\"([0-9]{4})/([0-9]{1,2})/([0-9]{1,2})/([^/]+)/comment-page-([0-9]{1,})/?$\";s:98:\"index.php?year=$matches[1]&monthnum=$matches[2]&day=$matches[3]&name=$matches[4]&cpage=$matches[5]\";s:61:\"([0-9]{4})/([0-9]{1,2})/([0-9]{1,2})/([^/]+)(?:/([0-9]+))?/?$\";s:97:\"index.php?year=$matches[1]&monthnum=$matches[2]&day=$matches[3]&name=$matches[4]&page=$matches[5]\";s:47:\"[0-9]{4}/[0-9]{1,2}/[0-9]{1,2}/[^/]+/([^/]+)/?$\";s:32:\"index.php?attachment=$matches[1]\";s:57:\"[0-9]{4}/[0-9]{1,2}/[0-9]{1,2}/[^/]+/([^/]+)/trackback/?$\";s:37:\"index.php?attachment=$matches[1]&tb=1\";s:77:\"[0-9]{4}/[0-9]{1,2}/[0-9]{1,2}/[^/]+/([^/]+)/feed/(feed|rdf|rss|rss2|atom)/?$\";s:49:\"index.php?attachment=$matches[1]&feed=$matches[2]\";s:72:\"[0-9]{4}/[0-9]{1,2}/[0-9]{1,2}/[^/]+/([^/]+)/(feed|rdf|rss|rss2|atom)/?$\";s:49:\"index.php?attachment=$matches[1]&feed=$matches[2]\";s:72:\"[0-9]{4}/[0-9]{1,2}/[0-9]{1,2}/[^/]+/([^/]+)/comment-page-([0-9]{1,})/?$\";s:50:\"index.php?attachment=$matches[1]&cpage=$matches[2]\";s:53:\"[0-9]{4}/[0-9]{1,2}/[0-9]{1,2}/[^/]+/([^/]+)/embed/?$\";s:43:\"index.php?attachment=$matches[1]&embed=true\";s:64:\"([0-9]{4})/([0-9]{1,2})/([0-9]{1,2})/comment-page-([0-9]{1,})/?$\";s:81:\"index.php?year=$matches[1]&monthnum=$matches[2]&day=$matches[3]&cpage=$matches[4]\";s:51:\"([0-9]{4})/([0-9]{1,2})/comment-page-([0-9]{1,})/?$\";s:65:\"index.php?year=$matches[1]&monthnum=$matches[2]&cpage=$matches[3]\";s:38:\"([0-9]{4})/comment-page-([0-9]{1,})/?$\";s:44:\"index.php?year=$matches[1]&cpage=$matches[2]\";s:27:\".?.+?/attachment/([^/]+)/?$\";s:32:\"index.php?attachment=$matches[1]\";s:37:\".?.+?/attachment/([^/]+)/trackback/?$\";s:37:\"index.php?attachment=$matches[1]&tb=1\";s:57:\".?.+?/attachment/([^/]+)/feed/(feed|rdf|rss|rss2|atom)/?$\";s:49:\"index.php?attachment=$matches[1]&feed=$matches[2]\";s:52:\".?.+?/attachment/([^/]+)/(feed|rdf|rss|rss2|atom)/?$\";s:49:\"index.php?attachment=$matches[1]&feed=$matches[2]\";s:52:\".?.+?/attachment/([^/]+)/comment-page-([0-9]{1,})/?$\";s:50:\"index.php?attachment=$matches[1]&cpage=$matches[2]\";s:33:\".?.+?/attachment/([^/]+)/embed/?$\";s:43:\"index.php?attachment=$matches[1]&embed=true\";s:16:\"(.?.+?)/embed/?$\";s:41:\"index.php?pagename=$matches[1]&embed=true\";s:20:\"(.?.+?)/trackback/?$\";s:35:\"index.php?pagename=$matches[1]&tb=1\";s:40:\"(.?.+?)/feed/(feed|rdf|rss|rss2|atom)/?$\";s:47:\"index.php?pagename=$matches[1]&feed=$matches[2]\";s:35:\"(.?.+?)/(feed|rdf|rss|rss2|atom)/?$\";s:47:\"index.php?pagename=$matches[1]&feed=$matches[2]\";s:28:\"(.?.+?)/page/?([0-9]{1,})/?$\";s:48:\"index.php?pagename=$matches[1]&paged=$matches[2]\";s:35:\"(.?.+?)/comment-page-([0-9]{1,})/?$\";s:48:\"index.php?pagename=$matches[1]&cpage=$matches[2]\";s:24:\"(.?.+?)(?:/([0-9]+))?/?$\";s:47:\"index.php?pagename=$matches[1]&page=$matches[2]\";}','on'),
(31,'hack_file','0','on'),
(32,'blog_charset','UTF-8','on'),
(33,'moderation_keys','','off'),
(34,'active_plugins','a:1:{i:0;s:41:\"elite-fitness-core/elite-fitness-core.php\";}','on'),
(35,'category_base','','on'),
(36,'ping_sites','https://rpc.pingomatic.com/','on'),
(37,'comment_max_links','2','on'),
(38,'gmt_offset','3','on'),
(39,'default_email_category','1','on'),
(40,'recently_edited','','off'),
(41,'template','elite-fitness','on'),
(42,'stylesheet','elite-fitness','on'),
(43,'comment_registration','0','on'),
(44,'html_type','text/html','on'),
(45,'use_trackback','0','on'),
(46,'default_role','subscriber','on'),
(47,'db_version','61833','on'),
(48,'uploads_use_yearmonth_folders','1','on'),
(49,'upload_path','','on'),
(50,'blog_public','1','on'),
(51,'default_link_category','2','on'),
(52,'show_on_front','page','on'),
(53,'tag_base','','on'),
(54,'show_avatars','1','on'),
(55,'avatar_rating','G','on'),
(56,'upload_url_path','','on'),
(57,'thumbnail_size_w','150','on'),
(58,'thumbnail_size_h','150','on'),
(59,'thumbnail_crop','1','on'),
(60,'medium_size_w','300','on'),
(61,'medium_size_h','300','on'),
(62,'avatar_default','mystery','on'),
(63,'large_size_w','1024','on'),
(64,'large_size_h','1024','on'),
(65,'image_default_link_type','none','on'),
(66,'image_default_size','','on'),
(67,'image_default_align','','on'),
(68,'close_comments_for_old_posts','0','on'),
(69,'close_comments_days_old','14','on'),
(70,'thread_comments','1','on'),
(71,'thread_comments_depth','5','on'),
(72,'page_comments','0','on'),
(73,'comments_per_page','50','on'),
(74,'default_comments_page','newest','on'),
(75,'comment_order','asc','on'),
(76,'sticky_posts','a:0:{}','on'),
(77,'widget_categories','a:2:{i:1;a:0:{}s:12:\"_multiwidget\";i:1;}','auto'),
(78,'widget_text','a:2:{i:1;a:0:{}s:12:\"_multiwidget\";i:1;}','auto'),
(79,'widget_rss','a:2:{i:1;a:0:{}s:12:\"_multiwidget\";i:1;}','auto'),
(80,'uninstall_plugins','a:0:{}','off'),
(81,'timezone_string','Europe/Istanbul','on'),
(82,'page_for_posts','0','on'),
(83,'page_on_front','7','on'),
(84,'default_post_format','0','on'),
(85,'link_manager_enabled','0','on'),
(86,'finished_splitting_shared_terms','1','on'),
(87,'site_icon','0','on'),
(88,'medium_large_size_w','768','on'),
(89,'medium_large_size_h','0','on'),
(90,'wp_page_for_privacy_policy','3','on'),
(91,'show_comments_cookies_opt_in','1','on'),
(92,'admin_email_lifespan','1811250039','on'),
(93,'disallowed_keys','','off'),
(94,'comment_previously_approved','1','on'),
(95,'auto_plugin_theme_update_emails','a:0:{}','off'),
(96,'auto_update_core_dev','enabled','on'),
(97,'auto_update_core_minor','enabled','on'),
(98,'auto_update_core_major','enabled','on'),
(99,'wp_force_deactivated_plugins','a:0:{}','on'),
(100,'wp_attachment_pages_enabled','0','on'),
(101,'wp_notes_notify','1','on'),
(102,'initial_db_version','61833','on'),
(103,'wp_user_roles','a:5:{s:13:\"administrator\";a:2:{s:4:\"name\";s:13:\"Administrator\";s:12:\"capabilities\";a:61:{s:13:\"switch_themes\";b:1;s:11:\"edit_themes\";b:1;s:16:\"activate_plugins\";b:1;s:12:\"edit_plugins\";b:1;s:10:\"edit_users\";b:1;s:10:\"edit_files\";b:1;s:14:\"manage_options\";b:1;s:17:\"moderate_comments\";b:1;s:17:\"manage_categories\";b:1;s:12:\"manage_links\";b:1;s:12:\"upload_files\";b:1;s:6:\"import\";b:1;s:15:\"unfiltered_html\";b:1;s:10:\"edit_posts\";b:1;s:17:\"edit_others_posts\";b:1;s:20:\"edit_published_posts\";b:1;s:13:\"publish_posts\";b:1;s:10:\"edit_pages\";b:1;s:4:\"read\";b:1;s:8:\"level_10\";b:1;s:7:\"level_9\";b:1;s:7:\"level_8\";b:1;s:7:\"level_7\";b:1;s:7:\"level_6\";b:1;s:7:\"level_5\";b:1;s:7:\"level_4\";b:1;s:7:\"level_3\";b:1;s:7:\"level_2\";b:1;s:7:\"level_1\";b:1;s:7:\"level_0\";b:1;s:17:\"edit_others_pages\";b:1;s:20:\"edit_published_pages\";b:1;s:13:\"publish_pages\";b:1;s:12:\"delete_pages\";b:1;s:19:\"delete_others_pages\";b:1;s:22:\"delete_published_pages\";b:1;s:12:\"delete_posts\";b:1;s:19:\"delete_others_posts\";b:1;s:22:\"delete_published_posts\";b:1;s:20:\"delete_private_posts\";b:1;s:18:\"edit_private_posts\";b:1;s:18:\"read_private_posts\";b:1;s:20:\"delete_private_pages\";b:1;s:18:\"edit_private_pages\";b:1;s:18:\"read_private_pages\";b:1;s:12:\"delete_users\";b:1;s:12:\"create_users\";b:1;s:17:\"unfiltered_upload\";b:1;s:14:\"edit_dashboard\";b:1;s:14:\"update_plugins\";b:1;s:14:\"delete_plugins\";b:1;s:15:\"install_plugins\";b:1;s:13:\"update_themes\";b:1;s:14:\"install_themes\";b:1;s:11:\"update_core\";b:1;s:10:\"list_users\";b:1;s:12:\"remove_users\";b:1;s:13:\"promote_users\";b:1;s:18:\"edit_theme_options\";b:1;s:13:\"delete_themes\";b:1;s:6:\"export\";b:1;}}s:6:\"editor\";a:2:{s:4:\"name\";s:6:\"Editor\";s:12:\"capabilities\";a:34:{s:17:\"moderate_comments\";b:1;s:17:\"manage_categories\";b:1;s:12:\"manage_links\";b:1;s:12:\"upload_files\";b:1;s:15:\"unfiltered_html\";b:1;s:10:\"edit_posts\";b:1;s:17:\"edit_others_posts\";b:1;s:20:\"edit_published_posts\";b:1;s:13:\"publish_posts\";b:1;s:10:\"edit_pages\";b:1;s:4:\"read\";b:1;s:7:\"level_7\";b:1;s:7:\"level_6\";b:1;s:7:\"level_5\";b:1;s:7:\"level_4\";b:1;s:7:\"level_3\";b:1;s:7:\"level_2\";b:1;s:7:\"level_1\";b:1;s:7:\"level_0\";b:1;s:17:\"edit_others_pages\";b:1;s:20:\"edit_published_pages\";b:1;s:13:\"publish_pages\";b:1;s:12:\"delete_pages\";b:1;s:19:\"delete_others_pages\";b:1;s:22:\"delete_published_pages\";b:1;s:12:\"delete_posts\";b:1;s:19:\"delete_others_posts\";b:1;s:22:\"delete_published_posts\";b:1;s:20:\"delete_private_posts\";b:1;s:18:\"edit_private_posts\";b:1;s:18:\"read_private_posts\";b:1;s:20:\"delete_private_pages\";b:1;s:18:\"edit_private_pages\";b:1;s:18:\"read_private_pages\";b:1;}}s:6:\"author\";a:2:{s:4:\"name\";s:6:\"Author\";s:12:\"capabilities\";a:10:{s:12:\"upload_files\";b:1;s:10:\"edit_posts\";b:1;s:20:\"edit_published_posts\";b:1;s:13:\"publish_posts\";b:1;s:4:\"read\";b:1;s:7:\"level_2\";b:1;s:7:\"level_1\";b:1;s:7:\"level_0\";b:1;s:12:\"delete_posts\";b:1;s:22:\"delete_published_posts\";b:1;}}s:11:\"contributor\";a:2:{s:4:\"name\";s:11:\"Contributor\";s:12:\"capabilities\";a:5:{s:10:\"edit_posts\";b:1;s:4:\"read\";b:1;s:7:\"level_1\";b:1;s:7:\"level_0\";b:1;s:12:\"delete_posts\";b:1;}}s:10:\"subscriber\";a:2:{s:4:\"name\";s:10:\"Subscriber\";s:12:\"capabilities\";a:2:{s:4:\"read\";b:1;s:7:\"level_0\";b:1;}}}','on'),
(104,'fresh_site','0','off'),
(105,'WPLANG','tr_TR','auto'),
(106,'user_count','1','off'),
(107,'widget_block','a:6:{i:2;a:1:{s:7:\"content\";s:19:\"<!-- wp:search /-->\";}i:3;a:1:{s:7:\"content\";s:154:\"<!-- wp:group --><div class=\"wp-block-group\"><!-- wp:heading --><h2>Son Yazılar</h2><!-- /wp:heading --><!-- wp:latest-posts /--></div><!-- /wp:group -->\";}i:4;a:1:{s:7:\"content\";s:224:\"<!-- wp:group --><div class=\"wp-block-group\"><!-- wp:heading --><h2>Son yorumlar</h2><!-- /wp:heading --><!-- wp:latest-comments {\"displayAvatar\":false,\"displayDate\":false,\"displayExcerpt\":false} /--></div><!-- /wp:group -->\";}i:5;a:1:{s:7:\"content\";s:147:\"<!-- wp:group --><div class=\"wp-block-group\"><!-- wp:heading --><h2>Arşivler</h2><!-- /wp:heading --><!-- wp:archives /--></div><!-- /wp:group -->\";}i:6;a:1:{s:7:\"content\";s:151:\"<!-- wp:group --><div class=\"wp-block-group\"><!-- wp:heading --><h2>Kategoriler</h2><!-- /wp:heading --><!-- wp:categories /--></div><!-- /wp:group -->\";}s:12:\"_multiwidget\";i:1;}','auto'),
(108,'sidebars_widgets','a:2:{s:19:\"wp_inactive_widgets\";a:5:{i:0;s:7:\"block-2\";i:1;s:7:\"block-3\";i:2;s:7:\"block-4\";i:3;s:7:\"block-5\";i:4;s:7:\"block-6\";}s:13:\"array_version\";i:3;}','auto'),
(109,'widget_pages','a:1:{s:12:\"_multiwidget\";i:1;}','auto'),
(110,'widget_calendar','a:1:{s:12:\"_multiwidget\";i:1;}','auto'),
(111,'widget_archives','a:1:{s:12:\"_multiwidget\";i:1;}','auto'),
(112,'widget_media_audio','a:1:{s:12:\"_multiwidget\";i:1;}','auto'),
(113,'widget_media_image','a:1:{s:12:\"_multiwidget\";i:1;}','auto'),
(114,'widget_media_gallery','a:1:{s:12:\"_multiwidget\";i:1;}','auto'),
(115,'widget_media_video','a:1:{s:12:\"_multiwidget\";i:1;}','auto'),
(116,'widget_meta','a:1:{s:12:\"_multiwidget\";i:1;}','auto'),
(117,'widget_search','a:1:{s:12:\"_multiwidget\";i:1;}','auto'),
(118,'widget_recent-posts','a:1:{s:12:\"_multiwidget\";i:1;}','auto'),
(119,'widget_recent-comments','a:1:{s:12:\"_multiwidget\";i:1;}','auto'),
(120,'widget_tag_cloud','a:1:{s:12:\"_multiwidget\";i:1;}','auto'),
(121,'widget_nav_menu','a:1:{s:12:\"_multiwidget\";i:1;}','auto'),
(122,'widget_custom_html','a:1:{s:12:\"_multiwidget\";i:1;}','auto'),
(123,'_transient_wp_core_block_css_files','a:2:{s:7:\"version\";s:5:\"7.1.5\";s:5:\"files\";a:624:{i:0;s:31:\"accordion-heading/style-rtl.css\";i:1;s:35:\"accordion-heading/style-rtl.min.css\";i:2;s:27:\"accordion-heading/style.css\";i:3;s:31:\"accordion-heading/style.min.css\";i:4;s:28:\"accordion-item/style-rtl.css\";i:5;s:32:\"accordion-item/style-rtl.min.css\";i:6;s:24:\"accordion-item/style.css\";i:7;s:28:\"accordion-item/style.min.css\";i:8;s:29:\"accordion-panel/style-rtl.css\";i:9;s:33:\"accordion-panel/style-rtl.min.css\";i:10;s:25:\"accordion-panel/style.css\";i:11;s:29:\"accordion-panel/style.min.css\";i:12;s:23:\"accordion/style-rtl.css\";i:13;s:27:\"accordion/style-rtl.min.css\";i:14;s:19:\"accordion/style.css\";i:15;s:23:\"accordion/style.min.css\";i:16;s:22:\"archives/style-rtl.css\";i:17;s:26:\"archives/style-rtl.min.css\";i:18;s:18:\"archives/style.css\";i:19;s:22:\"archives/style.min.css\";i:20;s:20:\"audio/editor-rtl.css\";i:21;s:24:\"audio/editor-rtl.min.css\";i:22;s:16:\"audio/editor.css\";i:23;s:20:\"audio/editor.min.css\";i:24;s:19:\"audio/style-rtl.css\";i:25;s:23:\"audio/style-rtl.min.css\";i:26;s:15:\"audio/style.css\";i:27;s:19:\"audio/style.min.css\";i:28;s:19:\"audio/theme-rtl.css\";i:29;s:23:\"audio/theme-rtl.min.css\";i:30;s:15:\"audio/theme.css\";i:31;s:19:\"audio/theme.min.css\";i:32;s:21:\"avatar/editor-rtl.css\";i:33;s:25:\"avatar/editor-rtl.min.css\";i:34;s:17:\"avatar/editor.css\";i:35;s:21:\"avatar/editor.min.css\";i:36;s:20:\"avatar/style-rtl.css\";i:37;s:24:\"avatar/style-rtl.min.css\";i:38;s:16:\"avatar/style.css\";i:39;s:20:\"avatar/style.min.css\";i:40;s:25:\"breadcrumbs/style-rtl.css\";i:41;s:29:\"breadcrumbs/style-rtl.min.css\";i:42;s:21:\"breadcrumbs/style.css\";i:43;s:25:\"breadcrumbs/style.min.css\";i:44;s:21:\"button/editor-rtl.css\";i:45;s:25:\"button/editor-rtl.min.css\";i:46;s:17:\"button/editor.css\";i:47;s:21:\"button/editor.min.css\";i:48;s:20:\"button/style-rtl.css\";i:49;s:24:\"button/style-rtl.min.css\";i:50;s:16:\"button/style.css\";i:51;s:20:\"button/style.min.css\";i:52;s:22:\"buttons/editor-rtl.css\";i:53;s:26:\"buttons/editor-rtl.min.css\";i:54;s:18:\"buttons/editor.css\";i:55;s:22:\"buttons/editor.min.css\";i:56;s:21:\"buttons/style-rtl.css\";i:57;s:25:\"buttons/style-rtl.min.css\";i:58;s:17:\"buttons/style.css\";i:59;s:21:\"buttons/style.min.css\";i:60;s:22:\"calendar/style-rtl.css\";i:61;s:26:\"calendar/style-rtl.min.css\";i:62;s:18:\"calendar/style.css\";i:63;s:22:\"calendar/style.min.css\";i:64;s:25:\"categories/editor-rtl.css\";i:65;s:29:\"categories/editor-rtl.min.css\";i:66;s:21:\"categories/editor.css\";i:67;s:25:\"categories/editor.min.css\";i:68;s:24:\"categories/style-rtl.css\";i:69;s:28:\"categories/style-rtl.min.css\";i:70;s:20:\"categories/style.css\";i:71;s:24:\"categories/style.min.css\";i:72;s:19:\"code/editor-rtl.css\";i:73;s:23:\"code/editor-rtl.min.css\";i:74;s:15:\"code/editor.css\";i:75;s:19:\"code/editor.min.css\";i:76;s:18:\"code/style-rtl.css\";i:77;s:22:\"code/style-rtl.min.css\";i:78;s:14:\"code/style.css\";i:79;s:18:\"code/style.min.css\";i:80;s:18:\"code/theme-rtl.css\";i:81;s:22:\"code/theme-rtl.min.css\";i:82;s:14:\"code/theme.css\";i:83;s:18:\"code/theme.min.css\";i:84;s:22:\"columns/editor-rtl.css\";i:85;s:26:\"columns/editor-rtl.min.css\";i:86;s:18:\"columns/editor.css\";i:87;s:22:\"columns/editor.min.css\";i:88;s:21:\"columns/style-rtl.css\";i:89;s:25:\"columns/style-rtl.min.css\";i:90;s:17:\"columns/style.css\";i:91;s:21:\"columns/style.min.css\";i:92;s:33:\"comment-author-name/style-rtl.css\";i:93;s:37:\"comment-author-name/style-rtl.min.css\";i:94;s:29:\"comment-author-name/style.css\";i:95;s:33:\"comment-author-name/style.min.css\";i:96;s:29:\"comment-content/style-rtl.css\";i:97;s:33:\"comment-content/style-rtl.min.css\";i:98;s:25:\"comment-content/style.css\";i:99;s:29:\"comment-content/style.min.css\";i:100;s:26:\"comment-date/style-rtl.css\";i:101;s:30:\"comment-date/style-rtl.min.css\";i:102;s:22:\"comment-date/style.css\";i:103;s:26:\"comment-date/style.min.css\";i:104;s:31:\"comment-edit-link/style-rtl.css\";i:105;s:35:\"comment-edit-link/style-rtl.min.css\";i:106;s:27:\"comment-edit-link/style.css\";i:107;s:31:\"comment-edit-link/style.min.css\";i:108;s:32:\"comment-reply-link/style-rtl.css\";i:109;s:36:\"comment-reply-link/style-rtl.min.css\";i:110;s:28:\"comment-reply-link/style.css\";i:111;s:32:\"comment-reply-link/style.min.css\";i:112;s:30:\"comment-template/style-rtl.css\";i:113;s:34:\"comment-template/style-rtl.min.css\";i:114;s:26:\"comment-template/style.css\";i:115;s:30:\"comment-template/style.min.css\";i:116;s:42:\"comments-pagination-numbers/editor-rtl.css\";i:117;s:46:\"comments-pagination-numbers/editor-rtl.min.css\";i:118;s:38:\"comments-pagination-numbers/editor.css\";i:119;s:42:\"comments-pagination-numbers/editor.min.css\";i:120;s:34:\"comments-pagination/editor-rtl.css\";i:121;s:38:\"comments-pagination/editor-rtl.min.css\";i:122;s:30:\"comments-pagination/editor.css\";i:123;s:34:\"comments-pagination/editor.min.css\";i:124;s:33:\"comments-pagination/style-rtl.css\";i:125;s:37:\"comments-pagination/style-rtl.min.css\";i:126;s:29:\"comments-pagination/style.css\";i:127;s:33:\"comments-pagination/style.min.css\";i:128;s:29:\"comments-title/editor-rtl.css\";i:129;s:33:\"comments-title/editor-rtl.min.css\";i:130;s:25:\"comments-title/editor.css\";i:131;s:29:\"comments-title/editor.min.css\";i:132;s:23:\"comments/editor-rtl.css\";i:133;s:27:\"comments/editor-rtl.min.css\";i:134;s:19:\"comments/editor.css\";i:135;s:23:\"comments/editor.min.css\";i:136;s:22:\"comments/style-rtl.css\";i:137;s:26:\"comments/style-rtl.min.css\";i:138;s:18:\"comments/style.css\";i:139;s:22:\"comments/style.min.css\";i:140;s:20:\"cover/editor-rtl.css\";i:141;s:24:\"cover/editor-rtl.min.css\";i:142;s:16:\"cover/editor.css\";i:143;s:20:\"cover/editor.min.css\";i:144;s:19:\"cover/style-rtl.css\";i:145;s:23:\"cover/style-rtl.min.css\";i:146;s:15:\"cover/style.css\";i:147;s:19:\"cover/style.min.css\";i:148;s:22:\"details/editor-rtl.css\";i:149;s:26:\"details/editor-rtl.min.css\";i:150;s:18:\"details/editor.css\";i:151;s:22:\"details/editor.min.css\";i:152;s:21:\"details/style-rtl.css\";i:153;s:25:\"details/style-rtl.min.css\";i:154;s:17:\"details/style.css\";i:155;s:21:\"details/style.min.css\";i:156;s:20:\"embed/editor-rtl.css\";i:157;s:24:\"embed/editor-rtl.min.css\";i:158;s:16:\"embed/editor.css\";i:159;s:20:\"embed/editor.min.css\";i:160;s:19:\"embed/style-rtl.css\";i:161;s:23:\"embed/style-rtl.min.css\";i:162;s:15:\"embed/style.css\";i:163;s:19:\"embed/style.min.css\";i:164;s:19:\"embed/theme-rtl.css\";i:165;s:23:\"embed/theme-rtl.min.css\";i:166;s:15:\"embed/theme.css\";i:167;s:19:\"embed/theme.min.css\";i:168;s:19:\"file/editor-rtl.css\";i:169;s:23:\"file/editor-rtl.min.css\";i:170;s:15:\"file/editor.css\";i:171;s:19:\"file/editor.min.css\";i:172;s:18:\"file/style-rtl.css\";i:173;s:22:\"file/style-rtl.min.css\";i:174;s:14:\"file/style.css\";i:175;s:18:\"file/style.min.css\";i:176;s:23:\"footnotes/style-rtl.css\";i:177;s:27:\"footnotes/style-rtl.min.css\";i:178;s:19:\"footnotes/style.css\";i:179;s:23:\"footnotes/style.min.css\";i:180;s:23:\"freeform/editor-rtl.css\";i:181;s:27:\"freeform/editor-rtl.min.css\";i:182;s:19:\"freeform/editor.css\";i:183;s:23:\"freeform/editor.min.css\";i:184;s:22:\"gallery/editor-rtl.css\";i:185;s:26:\"gallery/editor-rtl.min.css\";i:186;s:18:\"gallery/editor.css\";i:187;s:22:\"gallery/editor.min.css\";i:188;s:21:\"gallery/style-rtl.css\";i:189;s:25:\"gallery/style-rtl.min.css\";i:190;s:17:\"gallery/style.css\";i:191;s:21:\"gallery/style.min.css\";i:192;s:21:\"gallery/theme-rtl.css\";i:193;s:25:\"gallery/theme-rtl.min.css\";i:194;s:17:\"gallery/theme.css\";i:195;s:21:\"gallery/theme.min.css\";i:196;s:20:\"group/editor-rtl.css\";i:197;s:24:\"group/editor-rtl.min.css\";i:198;s:16:\"group/editor.css\";i:199;s:20:\"group/editor.min.css\";i:200;s:19:\"group/style-rtl.css\";i:201;s:23:\"group/style-rtl.min.css\";i:202;s:15:\"group/style.css\";i:203;s:19:\"group/style.min.css\";i:204;s:19:\"group/theme-rtl.css\";i:205;s:23:\"group/theme-rtl.min.css\";i:206;s:15:\"group/theme.css\";i:207;s:19:\"group/theme.min.css\";i:208;s:21:\"heading/style-rtl.css\";i:209;s:25:\"heading/style-rtl.min.css\";i:210;s:17:\"heading/style.css\";i:211;s:21:\"heading/style.min.css\";i:212;s:19:\"html/editor-rtl.css\";i:213;s:23:\"html/editor-rtl.min.css\";i:214;s:15:\"html/editor.css\";i:215;s:19:\"html/editor.min.css\";i:216;s:19:\"icon/editor-rtl.css\";i:217;s:23:\"icon/editor-rtl.min.css\";i:218;s:15:\"icon/editor.css\";i:219;s:19:\"icon/editor.min.css\";i:220;s:18:\"icon/style-rtl.css\";i:221;s:22:\"icon/style-rtl.min.css\";i:222;s:14:\"icon/style.css\";i:223;s:18:\"icon/style.min.css\";i:224;s:20:\"image/editor-rtl.css\";i:225;s:24:\"image/editor-rtl.min.css\";i:226;s:16:\"image/editor.css\";i:227;s:20:\"image/editor.min.css\";i:228;s:19:\"image/style-rtl.css\";i:229;s:23:\"image/style-rtl.min.css\";i:230;s:15:\"image/style.css\";i:231;s:19:\"image/style.min.css\";i:232;s:19:\"image/theme-rtl.css\";i:233;s:23:\"image/theme-rtl.min.css\";i:234;s:15:\"image/theme.css\";i:235;s:19:\"image/theme.min.css\";i:236;s:29:\"latest-comments/style-rtl.css\";i:237;s:33:\"latest-comments/style-rtl.min.css\";i:238;s:25:\"latest-comments/style.css\";i:239;s:29:\"latest-comments/style.min.css\";i:240;s:27:\"latest-posts/editor-rtl.css\";i:241;s:31:\"latest-posts/editor-rtl.min.css\";i:242;s:23:\"latest-posts/editor.css\";i:243;s:27:\"latest-posts/editor.min.css\";i:244;s:26:\"latest-posts/style-rtl.css\";i:245;s:30:\"latest-posts/style-rtl.min.css\";i:246;s:22:\"latest-posts/style.css\";i:247;s:26:\"latest-posts/style.min.css\";i:248;s:18:\"list/style-rtl.css\";i:249;s:22:\"list/style-rtl.min.css\";i:250;s:14:\"list/style.css\";i:251;s:18:\"list/style.min.css\";i:252;s:22:\"loginout/style-rtl.css\";i:253;s:26:\"loginout/style-rtl.min.css\";i:254;s:18:\"loginout/style.css\";i:255;s:22:\"loginout/style.min.css\";i:256;s:19:\"math/editor-rtl.css\";i:257;s:23:\"math/editor-rtl.min.css\";i:258;s:15:\"math/editor.css\";i:259;s:19:\"math/editor.min.css\";i:260;s:18:\"math/style-rtl.css\";i:261;s:22:\"math/style-rtl.min.css\";i:262;s:14:\"math/style.css\";i:263;s:18:\"math/style.min.css\";i:264;s:25:\"media-text/editor-rtl.css\";i:265;s:29:\"media-text/editor-rtl.min.css\";i:266;s:21:\"media-text/editor.css\";i:267;s:25:\"media-text/editor.min.css\";i:268;s:24:\"media-text/style-rtl.css\";i:269;s:28:\"media-text/style-rtl.min.css\";i:270;s:20:\"media-text/style.css\";i:271;s:24:\"media-text/style.min.css\";i:272;s:19:\"more/editor-rtl.css\";i:273;s:23:\"more/editor-rtl.min.css\";i:274;s:15:\"more/editor.css\";i:275;s:19:\"more/editor.min.css\";i:276;s:30:\"navigation-link/editor-rtl.css\";i:277;s:34:\"navigation-link/editor-rtl.min.css\";i:278;s:26:\"navigation-link/editor.css\";i:279;s:30:\"navigation-link/editor.min.css\";i:280;s:29:\"navigation-link/style-rtl.css\";i:281;s:33:\"navigation-link/style-rtl.min.css\";i:282;s:25:\"navigation-link/style.css\";i:283;s:29:\"navigation-link/style.min.css\";i:284;s:38:\"navigation-overlay-close/style-rtl.css\";i:285;s:42:\"navigation-overlay-close/style-rtl.min.css\";i:286;s:34:\"navigation-overlay-close/style.css\";i:287;s:38:\"navigation-overlay-close/style.min.css\";i:288;s:33:\"navigation-submenu/editor-rtl.css\";i:289;s:37:\"navigation-submenu/editor-rtl.min.css\";i:290;s:29:\"navigation-submenu/editor.css\";i:291;s:33:\"navigation-submenu/editor.min.css\";i:292;s:25:\"navigation/editor-rtl.css\";i:293;s:29:\"navigation/editor-rtl.min.css\";i:294;s:21:\"navigation/editor.css\";i:295;s:25:\"navigation/editor.min.css\";i:296;s:24:\"navigation/style-rtl.css\";i:297;s:28:\"navigation/style-rtl.min.css\";i:298;s:20:\"navigation/style.css\";i:299;s:24:\"navigation/style.min.css\";i:300;s:23:\"nextpage/editor-rtl.css\";i:301;s:27:\"nextpage/editor-rtl.min.css\";i:302;s:19:\"nextpage/editor.css\";i:303;s:23:\"nextpage/editor.min.css\";i:304;s:24:\"page-list/editor-rtl.css\";i:305;s:28:\"page-list/editor-rtl.min.css\";i:306;s:20:\"page-list/editor.css\";i:307;s:24:\"page-list/editor.min.css\";i:308;s:23:\"page-list/style-rtl.css\";i:309;s:27:\"page-list/style-rtl.min.css\";i:310;s:19:\"page-list/style.css\";i:311;s:23:\"page-list/style.min.css\";i:312;s:24:\"paragraph/editor-rtl.css\";i:313;s:28:\"paragraph/editor-rtl.min.css\";i:314;s:20:\"paragraph/editor.css\";i:315;s:24:\"paragraph/editor.min.css\";i:316;s:23:\"paragraph/style-rtl.css\";i:317;s:27:\"paragraph/style-rtl.min.css\";i:318;s:19:\"paragraph/style.css\";i:319;s:23:\"paragraph/style.min.css\";i:320;s:28:\"playlist-track/style-rtl.css\";i:321;s:32:\"playlist-track/style-rtl.min.css\";i:322;s:24:\"playlist-track/style.css\";i:323;s:28:\"playlist-track/style.min.css\";i:324;s:23:\"playlist/editor-rtl.css\";i:325;s:27:\"playlist/editor-rtl.min.css\";i:326;s:19:\"playlist/editor.css\";i:327;s:23:\"playlist/editor.min.css\";i:328;s:22:\"playlist/style-rtl.css\";i:329;s:26:\"playlist/style-rtl.min.css\";i:330;s:18:\"playlist/style.css\";i:331;s:22:\"playlist/style.min.css\";i:332;s:35:\"post-author-biography/style-rtl.css\";i:333;s:39:\"post-author-biography/style-rtl.min.css\";i:334;s:31:\"post-author-biography/style.css\";i:335;s:35:\"post-author-biography/style.min.css\";i:336;s:30:\"post-author-name/style-rtl.css\";i:337;s:34:\"post-author-name/style-rtl.min.css\";i:338;s:26:\"post-author-name/style.css\";i:339;s:30:\"post-author-name/style.min.css\";i:340;s:26:\"post-author/editor-rtl.css\";i:341;s:30:\"post-author/editor-rtl.min.css\";i:342;s:22:\"post-author/editor.css\";i:343;s:26:\"post-author/editor.min.css\";i:344;s:25:\"post-author/style-rtl.css\";i:345;s:29:\"post-author/style-rtl.min.css\";i:346;s:21:\"post-author/style.css\";i:347;s:25:\"post-author/style.min.css\";i:348;s:33:\"post-comments-count/style-rtl.css\";i:349;s:37:\"post-comments-count/style-rtl.min.css\";i:350;s:29:\"post-comments-count/style.css\";i:351;s:33:\"post-comments-count/style.min.css\";i:352;s:33:\"post-comments-form/editor-rtl.css\";i:353;s:37:\"post-comments-form/editor-rtl.min.css\";i:354;s:29:\"post-comments-form/editor.css\";i:355;s:33:\"post-comments-form/editor.min.css\";i:356;s:32:\"post-comments-form/style-rtl.css\";i:357;s:36:\"post-comments-form/style-rtl.min.css\";i:358;s:28:\"post-comments-form/style.css\";i:359;s:32:\"post-comments-form/style.min.css\";i:360;s:32:\"post-comments-link/style-rtl.css\";i:361;s:36:\"post-comments-link/style-rtl.min.css\";i:362;s:28:\"post-comments-link/style.css\";i:363;s:32:\"post-comments-link/style.min.css\";i:364;s:26:\"post-content/style-rtl.css\";i:365;s:30:\"post-content/style-rtl.min.css\";i:366;s:22:\"post-content/style.css\";i:367;s:26:\"post-content/style.min.css\";i:368;s:23:\"post-date/style-rtl.css\";i:369;s:27:\"post-date/style-rtl.min.css\";i:370;s:19:\"post-date/style.css\";i:371;s:23:\"post-date/style.min.css\";i:372;s:27:\"post-excerpt/editor-rtl.css\";i:373;s:31:\"post-excerpt/editor-rtl.min.css\";i:374;s:23:\"post-excerpt/editor.css\";i:375;s:27:\"post-excerpt/editor.min.css\";i:376;s:26:\"post-excerpt/style-rtl.css\";i:377;s:30:\"post-excerpt/style-rtl.min.css\";i:378;s:22:\"post-excerpt/style.css\";i:379;s:26:\"post-excerpt/style.min.css\";i:380;s:34:\"post-featured-image/editor-rtl.css\";i:381;s:38:\"post-featured-image/editor-rtl.min.css\";i:382;s:30:\"post-featured-image/editor.css\";i:383;s:34:\"post-featured-image/editor.min.css\";i:384;s:33:\"post-featured-image/style-rtl.css\";i:385;s:37:\"post-featured-image/style-rtl.min.css\";i:386;s:29:\"post-featured-image/style.css\";i:387;s:33:\"post-featured-image/style.min.css\";i:388;s:34:\"post-navigation-link/style-rtl.css\";i:389;s:38:\"post-navigation-link/style-rtl.min.css\";i:390;s:30:\"post-navigation-link/style.css\";i:391;s:34:\"post-navigation-link/style.min.css\";i:392;s:27:\"post-template/style-rtl.css\";i:393;s:31:\"post-template/style-rtl.min.css\";i:394;s:23:\"post-template/style.css\";i:395;s:27:\"post-template/style.min.css\";i:396;s:24:\"post-terms/style-rtl.css\";i:397;s:28:\"post-terms/style-rtl.min.css\";i:398;s:20:\"post-terms/style.css\";i:399;s:24:\"post-terms/style.min.css\";i:400;s:31:\"post-time-to-read/style-rtl.css\";i:401;s:35:\"post-time-to-read/style-rtl.min.css\";i:402;s:27:\"post-time-to-read/style.css\";i:403;s:31:\"post-time-to-read/style.min.css\";i:404;s:24:\"post-title/style-rtl.css\";i:405;s:28:\"post-title/style-rtl.min.css\";i:406;s:20:\"post-title/style.css\";i:407;s:24:\"post-title/style.min.css\";i:408;s:26:\"preformatted/style-rtl.css\";i:409;s:30:\"preformatted/style-rtl.min.css\";i:410;s:22:\"preformatted/style.css\";i:411;s:26:\"preformatted/style.min.css\";i:412;s:24:\"pullquote/editor-rtl.css\";i:413;s:28:\"pullquote/editor-rtl.min.css\";i:414;s:20:\"pullquote/editor.css\";i:415;s:24:\"pullquote/editor.min.css\";i:416;s:23:\"pullquote/style-rtl.css\";i:417;s:27:\"pullquote/style-rtl.min.css\";i:418;s:19:\"pullquote/style.css\";i:419;s:23:\"pullquote/style.min.css\";i:420;s:23:\"pullquote/theme-rtl.css\";i:421;s:27:\"pullquote/theme-rtl.min.css\";i:422;s:19:\"pullquote/theme.css\";i:423;s:23:\"pullquote/theme.min.css\";i:424;s:39:\"query-pagination-numbers/editor-rtl.css\";i:425;s:43:\"query-pagination-numbers/editor-rtl.min.css\";i:426;s:35:\"query-pagination-numbers/editor.css\";i:427;s:39:\"query-pagination-numbers/editor.min.css\";i:428;s:31:\"query-pagination/editor-rtl.css\";i:429;s:35:\"query-pagination/editor-rtl.min.css\";i:430;s:27:\"query-pagination/editor.css\";i:431;s:31:\"query-pagination/editor.min.css\";i:432;s:30:\"query-pagination/style-rtl.css\";i:433;s:34:\"query-pagination/style-rtl.min.css\";i:434;s:26:\"query-pagination/style.css\";i:435;s:30:\"query-pagination/style.min.css\";i:436;s:25:\"query-title/style-rtl.css\";i:437;s:29:\"query-title/style-rtl.min.css\";i:438;s:21:\"query-title/style.css\";i:439;s:25:\"query-title/style.min.css\";i:440;s:25:\"query-total/style-rtl.css\";i:441;s:29:\"query-total/style-rtl.min.css\";i:442;s:21:\"query-total/style.css\";i:443;s:25:\"query-total/style.min.css\";i:444;s:20:\"query/editor-rtl.css\";i:445;s:24:\"query/editor-rtl.min.css\";i:446;s:16:\"query/editor.css\";i:447;s:20:\"query/editor.min.css\";i:448;s:19:\"quote/style-rtl.css\";i:449;s:23:\"quote/style-rtl.min.css\";i:450;s:15:\"quote/style.css\";i:451;s:19:\"quote/style.min.css\";i:452;s:19:\"quote/theme-rtl.css\";i:453;s:23:\"quote/theme-rtl.min.css\";i:454;s:15:\"quote/theme.css\";i:455;s:19:\"quote/theme.min.css\";i:456;s:23:\"read-more/style-rtl.css\";i:457;s:27:\"read-more/style-rtl.min.css\";i:458;s:19:\"read-more/style.css\";i:459;s:23:\"read-more/style.min.css\";i:460;s:18:\"rss/editor-rtl.css\";i:461;s:22:\"rss/editor-rtl.min.css\";i:462;s:14:\"rss/editor.css\";i:463;s:18:\"rss/editor.min.css\";i:464;s:17:\"rss/style-rtl.css\";i:465;s:21:\"rss/style-rtl.min.css\";i:466;s:13:\"rss/style.css\";i:467;s:17:\"rss/style.min.css\";i:468;s:21:\"search/editor-rtl.css\";i:469;s:25:\"search/editor-rtl.min.css\";i:470;s:17:\"search/editor.css\";i:471;s:21:\"search/editor.min.css\";i:472;s:20:\"search/style-rtl.css\";i:473;s:24:\"search/style-rtl.min.css\";i:474;s:16:\"search/style.css\";i:475;s:20:\"search/style.min.css\";i:476;s:20:\"search/theme-rtl.css\";i:477;s:24:\"search/theme-rtl.min.css\";i:478;s:16:\"search/theme.css\";i:479;s:20:\"search/theme.min.css\";i:480;s:24:\"separator/editor-rtl.css\";i:481;s:28:\"separator/editor-rtl.min.css\";i:482;s:20:\"separator/editor.css\";i:483;s:24:\"separator/editor.min.css\";i:484;s:23:\"separator/style-rtl.css\";i:485;s:27:\"separator/style-rtl.min.css\";i:486;s:19:\"separator/style.css\";i:487;s:23:\"separator/style.min.css\";i:488;s:23:\"separator/theme-rtl.css\";i:489;s:27:\"separator/theme-rtl.min.css\";i:490;s:19:\"separator/theme.css\";i:491;s:23:\"separator/theme.min.css\";i:492;s:24:\"shortcode/editor-rtl.css\";i:493;s:28:\"shortcode/editor-rtl.min.css\";i:494;s:20:\"shortcode/editor.css\";i:495;s:24:\"shortcode/editor.min.css\";i:496;s:24:\"site-logo/editor-rtl.css\";i:497;s:28:\"site-logo/editor-rtl.min.css\";i:498;s:20:\"site-logo/editor.css\";i:499;s:24:\"site-logo/editor.min.css\";i:500;s:23:\"site-logo/style-rtl.css\";i:501;s:27:\"site-logo/style-rtl.min.css\";i:502;s:19:\"site-logo/style.css\";i:503;s:23:\"site-logo/style.min.css\";i:504;s:27:\"site-tagline/editor-rtl.css\";i:505;s:31:\"site-tagline/editor-rtl.min.css\";i:506;s:23:\"site-tagline/editor.css\";i:507;s:27:\"site-tagline/editor.min.css\";i:508;s:26:\"site-tagline/style-rtl.css\";i:509;s:30:\"site-tagline/style-rtl.min.css\";i:510;s:22:\"site-tagline/style.css\";i:511;s:26:\"site-tagline/style.min.css\";i:512;s:25:\"site-title/editor-rtl.css\";i:513;s:29:\"site-title/editor-rtl.min.css\";i:514;s:21:\"site-title/editor.css\";i:515;s:25:\"site-title/editor.min.css\";i:516;s:24:\"site-title/style-rtl.css\";i:517;s:28:\"site-title/style-rtl.min.css\";i:518;s:20:\"site-title/style.css\";i:519;s:24:\"site-title/style.min.css\";i:520;s:26:\"social-link/editor-rtl.css\";i:521;s:30:\"social-link/editor-rtl.min.css\";i:522;s:22:\"social-link/editor.css\";i:523;s:26:\"social-link/editor.min.css\";i:524;s:27:\"social-links/editor-rtl.css\";i:525;s:31:\"social-links/editor-rtl.min.css\";i:526;s:23:\"social-links/editor.css\";i:527;s:27:\"social-links/editor.min.css\";i:528;s:26:\"social-links/style-rtl.css\";i:529;s:30:\"social-links/style-rtl.min.css\";i:530;s:22:\"social-links/style.css\";i:531;s:26:\"social-links/style.min.css\";i:532;s:21:\"spacer/editor-rtl.css\";i:533;s:25:\"spacer/editor-rtl.min.css\";i:534;s:17:\"spacer/editor.css\";i:535;s:21:\"spacer/editor.min.css\";i:536;s:20:\"spacer/style-rtl.css\";i:537;s:24:\"spacer/style-rtl.min.css\";i:538;s:16:\"spacer/style.css\";i:539;s:20:\"spacer/style.min.css\";i:540;s:23:\"tab-list/editor-rtl.css\";i:541;s:27:\"tab-list/editor-rtl.min.css\";i:542;s:19:\"tab-list/editor.css\";i:543;s:23:\"tab-list/editor.min.css\";i:544;s:22:\"tab-list/style-rtl.css\";i:545;s:26:\"tab-list/style-rtl.min.css\";i:546;s:18:\"tab-list/style.css\";i:547;s:22:\"tab-list/style.min.css\";i:548;s:23:\"tab-panel/style-rtl.css\";i:549;s:27:\"tab-panel/style-rtl.min.css\";i:550;s:19:\"tab-panel/style.css\";i:551;s:23:\"tab-panel/style.min.css\";i:552;s:20:\"table/editor-rtl.css\";i:553;s:24:\"table/editor-rtl.min.css\";i:554;s:16:\"table/editor.css\";i:555;s:20:\"table/editor.min.css\";i:556;s:19:\"table/style-rtl.css\";i:557;s:23:\"table/style-rtl.min.css\";i:558;s:15:\"table/style.css\";i:559;s:19:\"table/style.min.css\";i:560;s:19:\"table/theme-rtl.css\";i:561;s:23:\"table/theme-rtl.min.css\";i:562;s:15:\"table/theme.css\";i:563;s:19:\"table/theme.min.css\";i:564;s:18:\"tabs/style-rtl.css\";i:565;s:22:\"tabs/style-rtl.min.css\";i:566;s:14:\"tabs/style.css\";i:567;s:18:\"tabs/style.min.css\";i:568;s:23:\"tag-cloud/style-rtl.css\";i:569;s:27:\"tag-cloud/style-rtl.min.css\";i:570;s:19:\"tag-cloud/style.css\";i:571;s:23:\"tag-cloud/style.min.css\";i:572;s:28:\"template-part/editor-rtl.css\";i:573;s:32:\"template-part/editor-rtl.min.css\";i:574;s:24:\"template-part/editor.css\";i:575;s:28:\"template-part/editor.min.css\";i:576;s:27:\"template-part/theme-rtl.css\";i:577;s:31:\"template-part/theme-rtl.min.css\";i:578;s:23:\"template-part/theme.css\";i:579;s:27:\"template-part/theme.min.css\";i:580;s:24:\"term-count/style-rtl.css\";i:581;s:28:\"term-count/style-rtl.min.css\";i:582;s:20:\"term-count/style.css\";i:583;s:24:\"term-count/style.min.css\";i:584;s:30:\"term-description/style-rtl.css\";i:585;s:34:\"term-description/style-rtl.min.css\";i:586;s:26:\"term-description/style.css\";i:587;s:30:\"term-description/style.min.css\";i:588;s:23:\"term-name/style-rtl.css\";i:589;s:27:\"term-name/style-rtl.min.css\";i:590;s:19:\"term-name/style.css\";i:591;s:23:\"term-name/style.min.css\";i:592;s:28:\"term-template/editor-rtl.css\";i:593;s:32:\"term-template/editor-rtl.min.css\";i:594;s:24:\"term-template/editor.css\";i:595;s:28:\"term-template/editor.min.css\";i:596;s:27:\"term-template/style-rtl.css\";i:597;s:31:\"term-template/style-rtl.min.css\";i:598;s:23:\"term-template/style.css\";i:599;s:27:\"term-template/style.min.css\";i:600;s:27:\"text-columns/editor-rtl.css\";i:601;s:31:\"text-columns/editor-rtl.min.css\";i:602;s:23:\"text-columns/editor.css\";i:603;s:27:\"text-columns/editor.min.css\";i:604;s:26:\"text-columns/style-rtl.css\";i:605;s:30:\"text-columns/style-rtl.min.css\";i:606;s:22:\"text-columns/style.css\";i:607;s:26:\"text-columns/style.min.css\";i:608;s:19:\"verse/style-rtl.css\";i:609;s:23:\"verse/style-rtl.min.css\";i:610;s:15:\"verse/style.css\";i:611;s:19:\"verse/style.min.css\";i:612;s:20:\"video/editor-rtl.css\";i:613;s:24:\"video/editor-rtl.min.css\";i:614;s:16:\"video/editor.css\";i:615;s:20:\"video/editor.min.css\";i:616;s:19:\"video/style-rtl.css\";i:617;s:23:\"video/style-rtl.min.css\";i:618;s:15:\"video/style.css\";i:619;s:19:\"video/style.min.css\";i:620;s:19:\"video/theme-rtl.css\";i:621;s:23:\"video/theme-rtl.min.css\";i:622;s:15:\"video/theme.css\";i:623;s:19:\"video/theme.min.css\";}}','on'),
(126,'theme_mods_twentytwentyfive','a:4:{s:18:\"custom_css_post_id\";i:-1;s:16:\"sidebars_widgets\";a:2:{s:4:\"time\";i:1795707285;s:4:\"data\";a:3:{s:19:\"wp_inactive_widgets\";a:0:{}s:9:\"sidebar-1\";a:3:{i:0;s:7:\"block-2\";i:1;s:7:\"block-3\";i:2;s:7:\"block-4\";}s:9:\"sidebar-2\";a:2:{i:0;s:7:\"block-5\";i:1;s:7:\"block-6\";}}}s:19:\"wp_classic_sidebars\";a:0:{}s:18:\"nav_menu_locations\";a:0:{}}','off'),
(127,'_transient_wp_styles_for_blocks','a:2:{s:4:\"hash\";s:32:\"076709f7aa2c0571784ce2e7925b7d92\";s:6:\"blocks\";a:9:{s:32:\"832dc2d864d79097d8b8b493ad93453b\";s:0:\"\";s:32:\"45d3e0c4afcbd8cf25cb1ba51abfb3d7\";s:46:\":root :where(.wp-block-icon svg){width: 24px;}\";s:32:\"feca6e996f694be2d29599793228e0d7\";s:0:\"\";s:32:\"5eef131663eddaf830554df656fc2968\";s:324:\":where(.wp-block-gallery.is-layout-flex){gap: var( --wp--style--gallery-gap-default, var( --gallery-block--gutter-size, var( --wp--style--block-gap, 0.5em ) ) );}:where(.wp-block-gallery.is-layout-grid){gap: var( --wp--style--gallery-gap-default, var( --gallery-block--gutter-size, var( --wp--style--block-gap, 0.5em ) ) );}\";s:32:\"c99c05932c6685777ec5b856698fcc7d\";s:118:\":where(.wp-block-latest-posts.is-layout-flex){gap: 1.25em;}:where(.wp-block-latest-posts.is-layout-grid){gap: 1.25em;}\";s:32:\"dec8d648f30b13caec8e61374591787d\";s:120:\":where(.wp-block-post-template.is-layout-flex){gap: 1.25em;}:where(.wp-block-post-template.is-layout-grid){gap: 1.25em;}\";s:32:\"6c35533f7a92cce94808323603db9fc8\";s:120:\":where(.wp-block-term-template.is-layout-flex){gap: 1.25em;}:where(.wp-block-term-template.is-layout-grid){gap: 1.25em;}\";s:32:\"6a0505cd5c78a87ed77570cda43c1132\";s:102:\":where(.wp-block-columns.is-layout-flex){gap: 2em;}:where(.wp-block-columns.is-layout-grid){gap: 2em;}\";s:32:\"25a66f156386551185570f72a9f7d44e\";s:69:\":root :where(.wp-block-pullquote){font-size: 1.5em;line-height: 1.6;}\";}}','on'),
(129,'recovery_keys','a:0:{}','off'),
(137,'_site_transient_timeout_browser_735b24958f362fb300f95426389c3276','1796302854','off'),
(138,'_site_transient_browser_735b24958f362fb300f95426389c3276','a:10:{s:4:\"name\";s:6:\"Chrome\";s:7:\"version\";s:9:\"158.0.0.0\";s:8:\"platform\";s:7:\"Windows\";s:10:\"update_url\";s:29:\"https://www.google.com/chrome\";s:7:\"img_src\";s:43:\"http://s.w.org/images/browsers/chrome.png?1\";s:11:\"img_src_ssl\";s:44:\"https://s.w.org/images/browsers/chrome.png?1\";s:15:\"current_version\";s:2:\"18\";s:7:\"upgrade\";b:0;s:8:\"insecure\";b:0;s:6:\"mobile\";b:0;}','off'),
(139,'_site_transient_timeout_php_check_23c9d6f537c6a8e0935d4052e830149e','1796302855','off'),
(140,'_site_transient_php_check_23c9d6f537c6a8e0935d4052e830149e','a:5:{s:19:\"recommended_version\";s:3:\"8.3\";s:15:\"minimum_version\";s:3:\"7.4\";s:12:\"is_supported\";b:1;s:9:\"is_secure\";b:1;s:13:\"is_acceptable\";b:1;}','off'),
(148,'can_compress_scripts','1','on'),
(157,'finished_updating_comment_type','1','auto'),
(166,'_site_transient_update_core','O:8:\"stdClass\":4:{s:7:\"updates\";a:1:{i:0;O:8:\"stdClass\":10:{s:8:\"response\";s:6:\"latest\";s:8:\"download\";s:65:\"https://downloads.wordpress.org/release/tr_TR/wordpress-7.1.5.zip\";s:6:\"locale\";s:5:\"tr_TR\";s:8:\"packages\";O:8:\"stdClass\":5:{s:4:\"full\";s:65:\"https://downloads.wordpress.org/release/tr_TR/wordpress-7.1.5.zip\";s:10:\"no_content\";s:0:\"\";s:11:\"new_bundled\";s:0:\"\";s:7:\"partial\";s:0:\"\";s:8:\"rollback\";s:0:\"\";}s:7:\"current\";s:5:\"7.1.5\";s:7:\"version\";s:5:\"7.1.5\";s:11:\"php_version\";s:3:\"7.4\";s:13:\"mysql_version\";s:5:\"5.5.5\";s:11:\"new_bundled\";s:3:\"6.7\";s:15:\"partial_version\";s:0:\"\";}}s:12:\"last_checked\";i:1795960850;s:15:\"version_checked\";s:5:\"7.1.5\";s:12:\"translations\";a:0:{}}','off'),
(167,'_site_transient_update_themes','O:8:\"stdClass\":5:{s:12:\"last_checked\";i:1795964451;s:7:\"checked\";a:5:{s:13:\"elite-fitness\";s:5:\"1.1.7\";s:16:\"twentytwentyfive\";s:3:\"1.5\";s:16:\"twentytwentyfour\";s:3:\"1.6\";s:17:\"twentytwentythree\";s:3:\"1.7\";s:15:\"twentytwentytwo\";s:3:\"2.2\";}s:8:\"response\";a:0:{}s:9:\"no_update\";a:4:{s:16:\"twentytwentyfive\";a:6:{s:5:\"theme\";s:16:\"twentytwentyfive\";s:11:\"new_version\";s:3:\"1.5\";s:3:\"url\";s:46:\"https://wordpress.org/themes/twentytwentyfive/\";s:7:\"package\";s:62:\"https://downloads.wordpress.org/theme/twentytwentyfive.1.5.zip\";s:8:\"requires\";s:3:\"6.7\";s:12:\"requires_php\";s:3:\"7.2\";}s:16:\"twentytwentyfour\";a:6:{s:5:\"theme\";s:16:\"twentytwentyfour\";s:11:\"new_version\";s:3:\"1.6\";s:3:\"url\";s:46:\"https://wordpress.org/themes/twentytwentyfour/\";s:7:\"package\";s:62:\"https://downloads.wordpress.org/theme/twentytwentyfour.1.6.zip\";s:8:\"requires\";s:3:\"6.4\";s:12:\"requires_php\";s:3:\"7.0\";}s:17:\"twentytwentythree\";a:6:{s:5:\"theme\";s:17:\"twentytwentythree\";s:11:\"new_version\";s:3:\"1.7\";s:3:\"url\";s:47:\"https://wordpress.org/themes/twentytwentythree/\";s:7:\"package\";s:63:\"https://downloads.wordpress.org/theme/twentytwentythree.1.7.zip\";s:8:\"requires\";s:3:\"6.1\";s:12:\"requires_php\";s:3:\"5.6\";}s:15:\"twentytwentytwo\";a:6:{s:5:\"theme\";s:15:\"twentytwentytwo\";s:11:\"new_version\";s:3:\"2.2\";s:3:\"url\";s:45:\"https://wordpress.org/themes/twentytwentytwo/\";s:7:\"package\";s:61:\"https://downloads.wordpress.org/theme/twentytwentytwo.2.2.zip\";s:8:\"requires\";s:3:\"5.9\";s:12:\"requires_php\";s:3:\"5.6\";}}s:12:\"translations\";a:0:{}}','off'),
(168,'_site_transient_update_plugins','O:8:\"stdClass\":5:{s:12:\"last_checked\";i:1795960853;s:8:\"response\";a:0:{}s:12:\"translations\";a:0:{}s:9:\"no_update\";a:2:{s:19:\"akismet/akismet.php\";O:8:\"stdClass\":10:{s:2:\"id\";s:21:\"w.org/plugins/akismet\";s:4:\"slug\";s:7:\"akismet\";s:6:\"plugin\";s:19:\"akismet/akismet.php\";s:11:\"new_version\";s:5:\"5.7.2\";s:3:\"url\";s:38:\"https://wordpress.org/plugins/akismet/\";s:7:\"package\";s:56:\"https://downloads.wordpress.org/plugin/akismet.5.7.2.zip\";s:5:\"icons\";a:2:{s:2:\"2x\";s:60:\"https://ps.w.org/akismet/assets/icon-256x256.png?rev=2818463\";s:2:\"1x\";s:60:\"https://ps.w.org/akismet/assets/icon-128x128.png?rev=2818463\";}s:7:\"banners\";a:2:{s:2:\"2x\";s:63:\"https://ps.w.org/akismet/assets/banner-1544x500.png?rev=2900731\";s:2:\"1x\";s:62:\"https://ps.w.org/akismet/assets/banner-772x250.png?rev=2900731\";}s:11:\"banners_rtl\";a:0:{}s:8:\"requires\";s:3:\"5.8\";}s:9:\"hello.php\";O:8:\"stdClass\":10:{s:2:\"id\";s:25:\"w.org/plugins/hello-dolly\";s:4:\"slug\";s:11:\"hello-dolly\";s:6:\"plugin\";s:9:\"hello.php\";s:11:\"new_version\";s:5:\"1.7.2\";s:3:\"url\";s:42:\"https://wordpress.org/plugins/hello-dolly/\";s:7:\"package\";s:60:\"https://downloads.wordpress.org/plugin/hello-dolly.1.7.2.zip\";s:5:\"icons\";a:2:{s:2:\"2x\";s:64:\"https://ps.w.org/hello-dolly/assets/icon-256x256.jpg?rev=2052855\";s:2:\"1x\";s:64:\"https://ps.w.org/hello-dolly/assets/icon-128x128.jpg?rev=2052855\";}s:7:\"banners\";a:2:{s:2:\"2x\";s:67:\"https://ps.w.org/hello-dolly/assets/banner-1544x500.jpg?rev=2645582\";s:2:\"1x\";s:66:\"https://ps.w.org/hello-dolly/assets/banner-772x250.jpg?rev=2052855\";}s:11:\"banners_rtl\";a:0:{}s:8:\"requires\";s:3:\"4.6\";}}s:7:\"checked\";a:3:{s:19:\"akismet/akismet.php\";s:5:\"5.7.2\";s:41:\"elite-fitness-core/elite-fitness-core.php\";s:5:\"1.0.0\";s:9:\"hello.php\";s:5:\"1.7.2\";}}','off'),
(169,'auto_core_update_notified','a:4:{s:4:\"type\";s:7:\"success\";s:5:\"email\";s:27:\"ghadirmardini2004@gmail.com\";s:7:\"version\";s:5:\"7.1.5\";s:9:\"timestamp\";i:1795701774;}','off'),
(173,'ef_primary_menu_id','2','auto'),
(174,'ef_footer_menu_id','3','auto'),
(175,'ef_options','a:65:{s:10:\"hero_title\";s:39:\"Gücünü Keşfet, Sınırlarını Aş.\";s:13:\"hero_subtitle\";s:230:\"Elite Fitness Club’ta uzman antrenörlerimizle kişisel hedeflerine ulaş, gücünü keşfet ve sınırlarını aş. Modern tesislerimiz, bilimsel antrenman programlarımız ve senin potansiyeline inanan ekibimizle yanındayız.\";s:13:\"hero_button_1\";s:25:\"Antrenörlerimizi Keşfet\";s:13:\"hero_button_2\";s:16:\"Hemen Randevu Al\";s:13:\"stat_1_number\";s:3:\"15+\";s:12:\"stat_1_label\";s:16:\"Yıllık Deneyim\";s:13:\"stat_2_number\";s:2:\"24\";s:12:\"stat_2_label\";s:15:\"Uzman Antrenör\";s:13:\"stat_3_number\";s:6:\"6.500+\";s:12:\"stat_3_label\";s:10:\"Mutlu Üye\";s:13:\"stat_4_number\";s:3:\"98%\";s:12:\"stat_4_label\";s:15:\"Başarı Oranı\";s:9:\"cta_title\";s:44:\"İlk Adımı At. Güçlenmeye Bugün Başla.\";s:8:\"cta_text\";s:170:\"Sana özel hazırlanmış antrenman programları ve uzman eğitmenlerle hedeflerine ulaşmanın tam zamanı. Ücretsiz değerlendirme görüşmesi için hemen randevu al.\";s:10:\"cta_button\";s:16:\"Hemen Randevu Al\";s:15:\"contact_address\";s:47:\"Atatürk Caddesi No: 128, Kadıköy / İstanbul\";s:13:\"contact_phone\";s:17:\"+90 216 555 01 01\";s:13:\"contact_email\";s:25:\"info@elitefitnessclub.com\";s:13:\"contact_hours\";s:37:\"Pazartesi – Pazar / 06:00 – 23:00\";s:11:\"contact_map\";s:48:\"https://www.google.com/maps?q=Kadikoy%20Istanbul\";s:16:\"social_instagram\";s:38:\"https://instagram.com/elitefitnessclub\";s:14:\"social_youtube\";s:37:\"https://youtube.com/@elitefitnessclub\";s:15:\"social_facebook\";s:37:\"https://facebook.com/elitefitnessclub\";s:11:\"footer_text\";s:81:\"Gücünü keşfet, sınırlarını aş. Elite Fitness Club ile hedeflerine ulaş.\";s:9:\"copyright\";s:53:\"© 2026 Elite Fitness Club. Tüm hakları saklıdır.\";s:12:\"accent_color\";s:7:\"#E50935\";s:13:\"home_sections\";s:73:\"hero,individual,group,packages,trainers,facilities,stats,testimonials,cta\";s:18:\"market_payment_url\";s:0:\"\";s:20:\"market_payment_label\";s:14:\"Mağazada Öde\";s:19:\"market_payment_text\";s:67:\"Paket ve üyelik ödemelerin için güvenli mağaza bağlantımız.\";s:13:\"ef_hero_title\";s:39:\"Gücünü Keşfet, Sınırlarını Aş.\";s:16:\"ef_hero_subtitle\";s:230:\"Elite Fitness Club’ta uzman antrenörlerimizle kişisel hedeflerine ulaş, gücünü keşfet ve sınırlarını aş. Modern tesislerimiz, bilimsel antrenman programlarımız ve senin potansiyeline inanan ekibimizle yanındayız.\";s:16:\"ef_hero_button_1\";s:25:\"Antrenörlerimizi Keşfet\";s:16:\"ef_hero_button_2\";s:16:\"Hemen Randevu Al\";s:16:\"ef_stat_1_number\";s:3:\"15+\";s:15:\"ef_stat_1_label\";s:16:\"Yıllık Deneyim\";s:16:\"ef_stat_2_number\";s:2:\"24\";s:15:\"ef_stat_2_label\";s:15:\"Uzman Antrenör\";s:16:\"ef_stat_3_number\";s:6:\"6.500+\";s:15:\"ef_stat_3_label\";s:10:\"Mutlu Üye\";s:16:\"ef_stat_4_number\";s:3:\"98%\";s:15:\"ef_stat_4_label\";s:15:\"Başarı Oranı\";s:12:\"ef_cta_title\";s:44:\"İlk Adımı At. Güçlenmeye Bugün Başla.\";s:11:\"ef_cta_text\";s:170:\"Sana özel hazırlanmış antrenman programları ve uzman eğitmenlerle hedeflerine ulaşmanın tam zamanı. Ücretsiz değerlendirme görüşmesi için hemen randevu al.\";s:13:\"ef_cta_button\";s:16:\"Hemen Randevu Al\";s:19:\"ef_individual_intro\";s:214:\"Bireysel antrenman, hedeflerine, mevcut seviyene ve sağlık geçmişine göre tamamen sana özel hazırlanan bir programdır. Uzman eğitmenin her seansta yanında olur, tekniğini düzeltir ve ilerlemeni ölçer.\";s:24:\"ef_individual_objectives\";s:146:\"Güç ve kas kütlesini artırmak\nSürdürülebilir kilo vermek\nPostür ve hareket kalitesini geliştirmek\nKardiyo dayanıklılığını artırmak\";s:24:\"ef_individual_plan_steps\";s:177:\"Ücretsiz değerlendirme ve hedef belirleme\nKişisel antrenman programının hazırlanması\nEğitmen eşliğinde düzenli seanslar\nÖlçüm, geri bildirim ve program güncelleme\";s:13:\"ef_hero_image\";s:72:\"http://localhost/PROJE/wp-content/uploads/elite-fitness/gym-training.jpg\";s:18:\"ef_individual_what\";s:213:\"Bireysel antrenman, yalnızca sizin hedeflerinize göre hazırlanan ve eğitmeninizle birebir yürütülen bir çalışma programıdır. Her seans seviyenize, o günkü durumunuza ve ilerlemenize göre uyarlanır.\";s:17:\"ef_individual_who\";s:159:\"Yeni başlayanlar, kilo vermek isteyenler, kas ve güç kazanmak isteyenler, sakatlık sonrası dönüş yapanlar ve yarışmaya hazırlananlar için uygundur.\";s:19:\"ef_individual_first\";s:176:\"İlk seansta sağlık geçmişiniz alınır, hedefleriniz konuşulur, ölçümler yapılır ve hareket kaliteniz değerlendirilir. Bu bilgilerle ilk programınız oluşturulur.\";s:18:\"ef_individual_flow\";s:130:\"Isınma ve mobilite (10 dk)\nAna antrenman bloğu (35-60 dk)\nSoğuma ve esneme (10 dk)\nGeri bildirim ve bir sonraki seansın planı\";s:13:\"ef_group_what\";s:224:\"Grup antrenmanları, aynı hedefi paylaşan kişilerin uzman bir eğitmen eşliğinde birlikte çalıştığı derslerdir. Motivasyon, düzen ve sosyal etkileşim sağlar; program eğitmen tarafından gruba göre uyarlanır.\";s:15:\"ef_group_levels\";s:217:\"Başlangıç: Temel hareketler, düşük tempo ve teknik odak.\nOrta: Artan yoğunluk, daha karmaşık hareketler ve tempolu çalışma.\nİleri: Yüksek yoğunluk, gelişmiş hareketler ve performans odaklı antrenman.\";s:16:\"ef_group_prepare\";s:186:\"Rahat spor kıyafeti ve uygun antrenman ayakkabısı\nSu şişesi ve küçük bir havlu\nDerse başlamadan 10-15 dakika önce gelip ısınma\nPilates veya yoga için matınız varsa getirin\";s:13:\"ef_group_flow\";s:116:\"Isınma ve eklem mobilizasyonu (5-10 dk)\nAna çalışma bloğu (20-35 dk)\nSoğuma, esneme ve geri bildirim (5-10 dk)\";s:17:\"ef_group_benefits\";s:163:\"Eğitmen eşliğinde doğru teknik\nGrup motivasyonu ve düzenli katılım\nFarklı antrenman türlerini deneyimleme\nKontenjan sınırlı olduğu için kişisel ilgi\";s:14:\"ef_about_image\";s:72:\"http://localhost/PROJE/wp-content/uploads/elite-fitness/gym-interior.jpg\";s:14:\"ef_about_story\";s:358:\"Elite Fitness Club, gücün yalnızca ağırlıklarda değil; kararlılıkta, disiplinde ve doğru yönlendirmede olduğuna inanan bir antrenman merkezidir. Modern tesisimizde bilimsel programlar, sertifikalı eğitmenler ve her üyeye özel ilgiyle çalışıyoruz. Amacımız geçici sonuçlar değil, sürdürülebilir bir yaşam biçimi kazandırmaktır.\";s:16:\"ef_about_mission\";s:108:\"Herkesin potansiyeline ulaşması için güvenli, ölçülebilir ve kişiye özel antrenman deneyimi sunmak.\";s:15:\"ef_about_vision\";s:123:\"Güç, disiplin ve dönüşümü bir araya getiren; üyelerinin hedeflerine ulaştığı örnek bir fitness kulübü olmak.\";s:15:\"ef_about_values\";s:228:\"Uzmanlık: Sertifikalı ve deneyimli eğitmenler\nŞeffaflık: Ölçülebilir ilerleme ve açık iletişim\nDisiplin: Düzenli çalışma ve sürdürülebilir alışkanlıklar\nTopluluk: Birlikte güçlenen bir antrenman kültürü\";s:16:\"ef_about_process\";s:188:\"Değerlendirme: Hedef ve seviye analizi\nPlanlama: Kişiye özel program hazırlığı\nUygulama: Eğitmen eşliğinde düzenli seanslar\nTakip: Ölçüm, geri bildirim ve program güncelleme\";s:19:\"ef_meta_description\";s:142:\"Elite Fitness Club — gücünü keşfet, sınırlarını aş. Uzman antrenörler, kişisel programlar ve modern tesislerle hedeflerine ulaş.\";}','auto'),
(176,'current_theme','Elite Fitness','auto'),
(177,'theme_switched','','auto'),
(178,'theme_mods_elite-fitness','a:4:{s:18:\"nav_menu_locations\";a:2:{s:7:\"primary\";i:2;s:6:\"footer\";i:3;}s:18:\"custom_css_post_id\";i:-1;s:13:\"ef_hero_image\";s:72:\"http://localhost/PROJE/wp-content/uploads/elite-fitness/gym-training.jpg\";s:13:\"contact_email\";s:31:\"http://ghadirmardini5@gmail.com\";}','on'),
(190,'ef_specialty_children','a:0:{}','auto'),
(193,'ef_difficulty_children','a:0:{}','auto'),
(199,'ef_class_category_children','a:0:{}','auto'),
(203,'ef_image_ids','a:46:{s:12:\"hero-gym.jpg\";i:132;s:16:\"gym-interior.jpg\";i:133;s:17:\"gym-equipment.jpg\";i:134;s:16:\"gym-training.jpg\";i:135;s:11:\"weights.jpg\";i:136;s:18:\"fitness-studio.jpg\";i:137;s:11:\"workout.jpg\";i:138;s:8:\"hiit.jpg\";i:139;s:11:\"pilates.jpg\";i:140;s:8:\"yoga.jpg\";i:141;s:10:\"yoga-2.jpg\";i:142;s:14:\"functional.jpg\";i:143;s:12:\"spinning.jpg\";i:144;s:12:\"strength.jpg\";i:145;s:13:\"pilates-2.jpg\";i:146;s:14:\"antrenor-1.jpg\";i:147;s:14:\"antrenor-2.jpg\";i:148;s:14:\"antrenor-3.jpg\";i:149;s:14:\"antrenor-4.jpg\";i:150;s:14:\"antrenor-5.jpg\";i:151;s:14:\"antrenor-6.jpg\";i:152;s:14:\"antrenor-7.jpg\";i:153;s:14:\"antrenor-8.jpg\";i:154;s:14:\"antrenor-9.jpg\";i:155;s:15:\"antrenor-10.jpg\";i:156;s:15:\"antrenor-11.jpg\";i:157;s:17:\"tesis-soyunma.jpg\";i:158;s:14:\"tesis-kafe.jpg\";i:159;s:20:\"tesis-resepsiyon.jpg\";i:160;s:17:\"tesis-otopark.jpg\";i:161;s:15:\"tesis-salon.jpg\";i:1747;s:18:\"trainer-action.jpg\";i:163;s:13:\"dus-sauna.jpg\";i:703;s:8:\"kafe.jpg\";i:704;s:11:\"otopark.jpg\";i:705;s:18:\"spinning-class.jpg\";i:901;s:20:\"amenity-locker-1.jpg\";i:1412;s:20:\"amenity-locker-2.jpg\";i:1413;s:20:\"amenity-shower-1.jpg\";i:1414;s:20:\"amenity-shower-2.jpg\";i:1415;s:21:\"amenity-parking-1.jpg\";i:1416;s:23:\"amenity-equipment-1.jpg\";i:1417;s:18:\"amenity-cafe-1.jpg\";i:1418;s:20:\"amenity-lounge-1.jpg\";i:1419;s:20:\"amenity-lounge-2.jpg\";i:1420;s:23:\"amenity-reception-1.jpg\";i:1421;}','auto'),
(204,'ef_seeded','1','auto'),
(232,'ef_installed','1','auto'),
(286,'ef_amenities_seeded','1','auto'),
(287,'ef_pages_v2','1','auto'),
(378,'ef_unicode_repaired','1','auto'),
(379,'ef_unicode_repaired_count','51','auto'),
(530,'category_children','a:0:{}','auto'),
(537,'_transient_health-check-site-status-result','{\"good\":19,\"recommended\":5,\"critical\":2}','on'),
(538,'recovery_mode_email_last_sent','1795797319','auto'),
(566,'ef_training_faqs_seeded','1','auto'),
(605,'ef_classes_enriched','1','auto'),
(714,'ef_amenities_enriched','1','auto'),
(715,'ef_amenities_detailed','1','auto'),
(844,'_site_transient_timeout_available_translations','1795974346','off'),
(845,'_site_transient_available_translations','a:137:{s:2:\"af\";a:8:{s:8:\"language\";s:2:\"af\";s:7:\"version\";s:8:\"5.8-beta\";s:7:\"updated\";s:19:\"2021-05-13 15:59:22\";s:12:\"english_name\";s:9:\"Afrikaans\";s:11:\"native_name\";s:9:\"Afrikaans\";s:7:\"package\";s:64:\"https://downloads.wordpress.org/translation/core/5.8-beta/af.zip\";s:3:\"iso\";a:2:{i:1;s:2:\"af\";i:2;s:3:\"afr\";}s:7:\"strings\";a:1:{s:8:\"continue\";s:10:\"Gaan voort\";}}s:2:\"am\";a:8:{s:8:\"language\";s:2:\"am\";s:7:\"version\";s:6:\"6.0.19\";s:7:\"updated\";s:19:\"2022-09-29 20:43:49\";s:12:\"english_name\";s:7:\"Amharic\";s:11:\"native_name\";s:12:\"አማርኛ\";s:7:\"package\";s:62:\"https://downloads.wordpress.org/translation/core/6.0.19/am.zip\";s:3:\"iso\";a:2:{i:1;s:2:\"am\";i:2;s:3:\"amh\";}s:7:\"strings\";a:1:{s:8:\"continue\";s:9:\"ቀጥል\";}}s:3:\"arg\";a:8:{s:8:\"language\";s:3:\"arg\";s:7:\"version\";s:8:\"6.2-beta\";s:7:\"updated\";s:19:\"2022-09-22 16:46:56\";s:12:\"english_name\";s:9:\"Aragonese\";s:11:\"native_name\";s:9:\"Aragonés\";s:7:\"package\";s:65:\"https://downloads.wordpress.org/translation/core/6.2-beta/arg.zip\";s:3:\"iso\";a:3:{i:1;s:2:\"an\";i:2;s:3:\"arg\";i:3;s:3:\"arg\";}s:7:\"strings\";a:1:{s:8:\"continue\";s:8:\"Continar\";}}s:2:\"ar\";a:8:{s:8:\"language\";s:2:\"ar\";s:7:\"version\";s:5:\"7.1.5\";s:7:\"updated\";s:19:\"2026-11-13 08:36:14\";s:12:\"english_name\";s:6:\"Arabic\";s:11:\"native_name\";s:14:\"العربية\";s:7:\"package\";s:61:\"https://downloads.wordpress.org/translation/core/7.1.5/ar.zip\";s:3:\"iso\";a:2:{i:1;s:2:\"ar\";i:2;s:3:\"ara\";}s:7:\"strings\";a:1:{s:8:\"continue\";s:12:\"متابعة\";}}s:3:\"ary\";a:8:{s:8:\"language\";s:3:\"ary\";s:7:\"version\";s:6:\"4.8.35\";s:7:\"updated\";s:19:\"2017-01-26 15:42:35\";s:12:\"english_name\";s:15:\"Moroccan Arabic\";s:11:\"native_name\";s:31:\"العربية المغربية\";s:7:\"package\";s:63:\"https://downloads.wordpress.org/translation/core/4.8.35/ary.zip\";s:3:\"iso\";a:2:{i:1;s:2:\"ar\";i:3;s:3:\"ary\";}s:7:\"strings\";a:1:{s:8:\"continue\";s:16:\"المتابعة\";}}s:2:\"as\";a:8:{s:8:\"language\";s:2:\"as\";s:7:\"version\";s:5:\"7.0.9\";s:7:\"updated\";s:19:\"2026-03-29 23:05:25\";s:12:\"english_name\";s:8:\"Assamese\";s:11:\"native_name\";s:21:\"অসমীয়া\";s:7:\"package\";s:61:\"https://downloads.wordpress.org/translation/core/7.0.9/as.zip\";s:3:\"iso\";a:3:{i:1;s:2:\"as\";i:2;s:3:\"asm\";i:3;s:3:\"asm\";}s:7:\"strings\";a:1:{s:8:\"continue\";s:8:\"Continue\";}}s:3:\"azb\";a:8:{s:8:\"language\";s:3:\"azb\";s:7:\"version\";s:6:\"6.4.15\";s:7:\"updated\";s:19:\"2024-01-19 08:58:31\";s:12:\"english_name\";s:17:\"South Azerbaijani\";s:11:\"native_name\";s:29:\"گؤنئی آذربایجان\";s:7:\"package\";s:63:\"https://downloads.wordpress.org/translation/core/6.4.15/azb.zip\";s:3:\"iso\";a:2:{i:1;s:2:\"az\";i:3;s:3:\"azb\";}s:7:\"strings\";a:1:{s:8:\"continue\";s:8:\"Continue\";}}s:2:\"az\";a:8:{s:8:\"language\";s:2:\"az\";s:7:\"version\";s:5:\"4.7.2\";s:7:\"updated\";s:19:\"2016-11-06 00:09:27\";s:12:\"english_name\";s:11:\"Azerbaijani\";s:11:\"native_name\";s:16:\"Azərbaycan dili\";s:7:\"package\";s:61:\"https://downloads.wordpress.org/translation/core/4.7.2/az.zip\";s:3:\"iso\";a:2:{i:1;s:2:\"az\";i:2;s:3:\"aze\";}s:7:\"strings\";a:1:{s:8:\"continue\";s:5:\"Davam\";}}s:3:\"bcc\";a:8:{s:8:\"language\";s:3:\"bcc\";s:7:\"version\";s:5:\"7.1.5\";s:7:\"updated\";s:19:\"2026-11-07 20:59:59\";s:12:\"english_name\";s:16:\"Balochi Southern\";s:11:\"native_name\";s:23:\"بلوچی مکرانی\";s:7:\"package\";s:62:\"https://downloads.wordpress.org/translation/core/7.1.5/bcc.zip\";s:3:\"iso\";a:1:{i:3;s:3:\"bcc\";}s:7:\"strings\";a:1:{s:8:\"continue\";s:15:\"رَوان کن\";}}s:3:\"bel\";a:8:{s:8:\"language\";s:3:\"bel\";s:7:\"version\";s:6:\"4.9.36\";s:7:\"updated\";s:19:\"2026-11-13 22:25:31\";s:12:\"english_name\";s:10:\"Belarusian\";s:11:\"native_name\";s:29:\"Беларуская мова\";s:7:\"package\";s:63:\"https://downloads.wordpress.org/translation/core/4.9.36/bel.zip\";s:3:\"iso\";a:2:{i:1;s:2:\"be\";i:2;s:3:\"bel\";}s:7:\"strings\";a:1:{s:8:\"continue\";s:20:\"Працягнуць\";}}s:5:\"bg_BG\";a:8:{s:8:\"language\";s:5:\"bg_BG\";s:7:\"version\";s:5:\"7.1.5\";s:7:\"updated\";s:19:\"2026-10-26 15:12:26\";s:12:\"english_name\";s:9:\"Bulgarian\";s:11:\"native_name\";s:18:\"Български\";s:7:\"package\";s:64:\"https://downloads.wordpress.org/translation/core/7.1.5/bg_BG.zip\";s:3:\"iso\";a:2:{i:1;s:2:\"bg\";i:2;s:3:\"bul\";}s:7:\"strings\";a:1:{s:8:\"continue\";s:12:\"Напред\";}}s:5:\"bn_BD\";a:8:{s:8:\"language\";s:5:\"bn_BD\";s:7:\"version\";s:5:\"7.0.9\";s:7:\"updated\";s:19:\"2026-04-22 11:27:25\";s:12:\"english_name\";s:20:\"Bengali (Bangladesh)\";s:11:\"native_name\";s:15:\"বাংলা\";s:7:\"package\";s:64:\"https://downloads.wordpress.org/translation/core/7.0.9/bn_BD.zip\";s:3:\"iso\";a:1:{i:1;s:2:\"bn\";}s:7:\"strings\";a:1:{s:8:\"continue\";s:28:\"চালিয়ে যান\";}}s:2:\"bo\";a:8:{s:8:\"language\";s:2:\"bo\";s:7:\"version\";s:8:\"5.8-beta\";s:7:\"updated\";s:19:\"2020-10-30 03:24:38\";s:12:\"english_name\";s:7:\"Tibetan\";s:11:\"native_name\";s:21:\"བོད་ཡིག\";s:7:\"package\";s:64:\"https://downloads.wordpress.org/translation/core/5.8-beta/bo.zip\";s:3:\"iso\";a:2:{i:1;s:2:\"bo\";i:2;s:3:\"tib\";}s:7:\"strings\";a:1:{s:8:\"continue\";s:33:\"མུ་མཐུད་དུ།\";}}s:5:\"bs_BA\";a:8:{s:8:\"language\";s:5:\"bs_BA\";s:7:\"version\";s:6:\"6.2.16\";s:7:\"updated\";s:19:\"2023-02-22 20:45:53\";s:12:\"english_name\";s:7:\"Bosnian\";s:11:\"native_name\";s:8:\"Bosanski\";s:7:\"package\";s:65:\"https://downloads.wordpress.org/translation/core/6.2.16/bs_BA.zip\";s:3:\"iso\";a:2:{i:1;s:2:\"bs\";i:2;s:3:\"bos\";}s:7:\"strings\";a:1:{s:8:\"continue\";s:7:\"Nastavi\";}}s:2:\"ca\";a:8:{s:8:\"language\";s:2:\"ca\";s:7:\"version\";s:5:\"7.1.5\";s:7:\"updated\";s:19:\"2026-11-18 17:04:32\";s:12:\"english_name\";s:7:\"Catalan\";s:11:\"native_name\";s:7:\"Català\";s:7:\"package\";s:61:\"https://downloads.wordpress.org/translation/core/7.1.5/ca.zip\";s:3:\"iso\";a:2:{i:1;s:2:\"ca\";i:2;s:3:\"cat\";}s:7:\"strings\";a:1:{s:8:\"continue\";s:8:\"Continua\";}}s:11:\"ca_valencia\";a:8:{s:8:\"language\";s:11:\"ca_valencia\";s:7:\"version\";s:6:\"6.9.12\";s:7:\"updated\";s:19:\"2026-01-07 22:37:47\";s:12:\"english_name\";s:19:\"Catalan (Valencian)\";s:11:\"native_name\";s:19:\"Català (Valencià)\";s:7:\"package\";s:71:\"https://downloads.wordpress.org/translation/core/6.9.12/ca_valencia.zip\";s:3:\"iso\";a:2:{i:1;s:2:\"ca\";i:2;s:3:\"cat\";}s:7:\"strings\";a:1:{s:8:\"continue\";s:0:\"\";}}s:3:\"ceb\";a:8:{s:8:\"language\";s:3:\"ceb\";s:7:\"version\";s:5:\"4.7.2\";s:7:\"updated\";s:19:\"2016-03-02 17:25:51\";s:12:\"english_name\";s:7:\"Cebuano\";s:11:\"native_name\";s:7:\"Cebuano\";s:7:\"package\";s:62:\"https://downloads.wordpress.org/translation/core/4.7.2/ceb.zip\";s:3:\"iso\";a:2:{i:2;s:3:\"ceb\";i:3;s:3:\"ceb\";}s:7:\"strings\";a:1:{s:8:\"continue\";s:7:\"Padayun\";}}s:5:\"cs_CZ\";a:8:{s:8:\"language\";s:5:\"cs_CZ\";s:7:\"version\";s:5:\"7.1.5\";s:7:\"updated\";s:19:\"2026-09-20 10:05:20\";s:12:\"english_name\";s:5:\"Czech\";s:11:\"native_name\";s:9:\"Čeština\";s:7:\"package\";s:64:\"https://downloads.wordpress.org/translation/core/7.1.5/cs_CZ.zip\";s:3:\"iso\";a:2:{i:1;s:2:\"cs\";i:2;s:3:\"ces\";}s:7:\"strings\";a:1:{s:8:\"continue\";s:11:\"Pokračovat\";}}s:2:\"cy\";a:8:{s:8:\"language\";s:2:\"cy\";s:7:\"version\";s:5:\"7.1.5\";s:7:\"updated\";s:19:\"2026-09-30 15:53:04\";s:12:\"english_name\";s:5:\"Welsh\";s:11:\"native_name\";s:7:\"Cymraeg\";s:7:\"package\";s:61:\"https://downloads.wordpress.org/translation/core/7.1.5/cy.zip\";s:3:\"iso\";a:2:{i:1;s:2:\"cy\";i:2;s:3:\"cym\";}s:7:\"strings\";a:1:{s:8:\"continue\";s:6:\"Parhau\";}}s:5:\"da_DK\";a:8:{s:8:\"language\";s:5:\"da_DK\";s:7:\"version\";s:5:\"7.1.5\";s:7:\"updated\";s:19:\"2026-11-21 06:36:09\";s:12:\"english_name\";s:6:\"Danish\";s:11:\"native_name\";s:5:\"Dansk\";s:7:\"package\";s:64:\"https://downloads.wordpress.org/translation/core/7.1.5/da_DK.zip\";s:3:\"iso\";a:2:{i:1;s:2:\"da\";i:2;s:3:\"dan\";}s:7:\"strings\";a:1:{s:8:\"continue\";s:8:\"Fortsæt\";}}s:5:\"de_AT\";a:8:{s:8:\"language\";s:5:\"de_AT\";s:7:\"version\";s:5:\"7.1.5\";s:7:\"updated\";s:19:\"2026-06-16 18:46:25\";s:12:\"english_name\";s:16:\"German (Austria)\";s:11:\"native_name\";s:21:\"Deutsch (Österreich)\";s:7:\"package\";s:64:\"https://downloads.wordpress.org/translation/core/7.1.5/de_AT.zip\";s:3:\"iso\";a:1:{i:1;s:2:\"de\";}s:7:\"strings\";a:1:{s:8:\"continue\";s:6:\"Weiter\";}}s:14:\"de_CH_informal\";a:8:{s:8:\"language\";s:14:\"de_CH_informal\";s:7:\"version\";s:5:\"7.1.5\";s:7:\"updated\";s:19:\"2026-08-20 11:21:22\";s:12:\"english_name\";s:30:\"German (Switzerland, Informal)\";s:11:\"native_name\";s:21:\"Deutsch (Schweiz, Du)\";s:7:\"package\";s:73:\"https://downloads.wordpress.org/translation/core/7.1.5/de_CH_informal.zip\";s:3:\"iso\";a:1:{i:1;s:2:\"de\";}s:7:\"strings\";a:1:{s:8:\"continue\";s:6:\"Weiter\";}}s:12:\"de_DE_formal\";a:8:{s:8:\"language\";s:12:\"de_DE_formal\";s:7:\"version\";s:5:\"7.1.5\";s:7:\"updated\";s:19:\"2026-11-29 04:28:43\";s:12:\"english_name\";s:15:\"German (Formal)\";s:11:\"native_name\";s:13:\"Deutsch (Sie)\";s:7:\"package\";s:71:\"https://downloads.wordpress.org/translation/core/7.1.5/de_DE_formal.zip\";s:3:\"iso\";a:1:{i:1;s:2:\"de\";}s:7:\"strings\";a:1:{s:8:\"continue\";s:6:\"Weiter\";}}s:5:\"de_CH\";a:8:{s:8:\"language\";s:5:\"de_CH\";s:7:\"version\";s:5:\"7.1.5\";s:7:\"updated\";s:19:\"2026-08-20 11:23:55\";s:12:\"english_name\";s:20:\"German (Switzerland)\";s:11:\"native_name\";s:17:\"Deutsch (Schweiz)\";s:7:\"package\";s:64:\"https://downloads.wordpress.org/translation/core/7.1.5/de_CH.zip\";s:3:\"iso\";a:1:{i:1;s:2:\"de\";}s:7:\"strings\";a:1:{s:8:\"continue\";s:6:\"Weiter\";}}s:5:\"de_DE\";a:8:{s:8:\"language\";s:5:\"de_DE\";s:7:\"version\";s:5:\"7.1.5\";s:7:\"updated\";s:19:\"2026-11-29 04:30:31\";s:12:\"english_name\";s:6:\"German\";s:11:\"native_name\";s:7:\"Deutsch\";s:7:\"package\";s:64:\"https://downloads.wordpress.org/translation/core/7.1.5/de_DE.zip\";s:3:\"iso\";a:1:{i:1;s:2:\"de\";}s:7:\"strings\";a:1:{s:8:\"continue\";s:6:\"Weiter\";}}s:3:\"dsb\";a:8:{s:8:\"language\";s:3:\"dsb\";s:7:\"version\";s:6:\"6.2.16\";s:7:\"updated\";s:19:\"2022-07-16 12:13:09\";s:12:\"english_name\";s:13:\"Lower Sorbian\";s:11:\"native_name\";s:16:\"Dolnoserbšćina\";s:7:\"package\";s:63:\"https://downloads.wordpress.org/translation/core/6.2.16/dsb.zip\";s:3:\"iso\";a:2:{i:2;s:3:\"dsb\";i:3;s:3:\"dsb\";}s:7:\"strings\";a:1:{s:8:\"continue\";s:5:\"Dalej\";}}s:3:\"dzo\";a:8:{s:8:\"language\";s:3:\"dzo\";s:7:\"version\";s:5:\"4.7.2\";s:7:\"updated\";s:19:\"2016-06-29 08:59:03\";s:12:\"english_name\";s:8:\"Dzongkha\";s:11:\"native_name\";s:18:\"རྫོང་ཁ\";s:7:\"package\";s:62:\"https://downloads.wordpress.org/translation/core/4.7.2/dzo.zip\";s:3:\"iso\";a:2:{i:1;s:2:\"dz\";i:2;s:3:\"dzo\";}s:7:\"strings\";a:1:{s:8:\"continue\";s:8:\"Continue\";}}s:2:\"el\";a:8:{s:8:\"language\";s:2:\"el\";s:7:\"version\";s:5:\"7.1.5\";s:7:\"updated\";s:19:\"2026-09-28 10:28:32\";s:12:\"english_name\";s:5:\"Greek\";s:11:\"native_name\";s:16:\"Ελληνικά\";s:7:\"package\";s:61:\"https://downloads.wordpress.org/translation/core/7.1.5/el.zip\";s:3:\"iso\";a:2:{i:1;s:2:\"el\";i:2;s:3:\"ell\";}s:7:\"strings\";a:1:{s:8:\"continue\";s:16:\"Συνέχεια\";}}s:5:\"en_CA\";a:8:{s:8:\"language\";s:5:\"en_CA\";s:7:\"version\";s:5:\"7.1.5\";s:7:\"updated\";s:19:\"2026-09-23 10:44:04\";s:12:\"english_name\";s:16:\"English (Canada)\";s:11:\"native_name\";s:16:\"English (Canada)\";s:7:\"package\";s:64:\"https://downloads.wordpress.org/translation/core/7.1.5/en_CA.zip\";s:3:\"iso\";a:3:{i:1;s:2:\"en\";i:2;s:3:\"eng\";i:3;s:3:\"eng\";}s:7:\"strings\";a:1:{s:8:\"continue\";s:8:\"Continue\";}}s:5:\"en_NZ\";a:8:{s:8:\"language\";s:5:\"en_NZ\";s:7:\"version\";s:5:\"7.1.5\";s:7:\"updated\";s:19:\"2026-09-23 10:15:59\";s:12:\"english_name\";s:21:\"English (New Zealand)\";s:11:\"native_name\";s:21:\"English (New Zealand)\";s:7:\"package\";s:64:\"https://downloads.wordpress.org/translation/core/7.1.5/en_NZ.zip\";s:3:\"iso\";a:3:{i:1;s:2:\"en\";i:2;s:3:\"eng\";i:3;s:3:\"eng\";}s:7:\"strings\";a:1:{s:8:\"continue\";s:8:\"Continue\";}}s:5:\"en_ZA\";a:8:{s:8:\"language\";s:5:\"en_ZA\";s:7:\"version\";s:5:\"7.1.5\";s:7:\"updated\";s:19:\"2026-10-02 06:53:20\";s:12:\"english_name\";s:22:\"English (South Africa)\";s:11:\"native_name\";s:22:\"English (South Africa)\";s:7:\"package\";s:64:\"https://downloads.wordpress.org/translation/core/7.1.5/en_ZA.zip\";s:3:\"iso\";a:3:{i:1;s:2:\"en\";i:2;s:3:\"eng\";i:3;s:3:\"eng\";}s:7:\"strings\";a:1:{s:8:\"continue\";s:8:\"Continue\";}}s:5:\"en_GB\";a:8:{s:8:\"language\";s:5:\"en_GB\";s:7:\"version\";s:5:\"7.1.5\";s:7:\"updated\";s:19:\"2026-11-20 15:09:42\";s:12:\"english_name\";s:12:\"English (UK)\";s:11:\"native_name\";s:12:\"English (UK)\";s:7:\"package\";s:64:\"https://downloads.wordpress.org/translation/core/7.1.5/en_GB.zip\";s:3:\"iso\";a:3:{i:1;s:2:\"en\";i:2;s:3:\"eng\";i:3;s:3:\"eng\";}s:7:\"strings\";a:1:{s:8:\"continue\";s:8:\"Continue\";}}s:5:\"en_AU\";a:8:{s:8:\"language\";s:5:\"en_AU\";s:7:\"version\";s:5:\"7.1.5\";s:7:\"updated\";s:19:\"2026-11-24 06:28:02\";s:12:\"english_name\";s:19:\"English (Australia)\";s:11:\"native_name\";s:19:\"English (Australia)\";s:7:\"package\";s:64:\"https://downloads.wordpress.org/translation/core/7.1.5/en_AU.zip\";s:3:\"iso\";a:3:{i:1;s:2:\"en\";i:2;s:3:\"eng\";i:3;s:3:\"eng\";}s:7:\"strings\";a:1:{s:8:\"continue\";s:8:\"Continue\";}}s:2:\"eo\";a:8:{s:8:\"language\";s:2:\"eo\";s:7:\"version\";s:5:\"7.1.5\";s:7:\"updated\";s:19:\"2026-09-30 11:28:43\";s:12:\"english_name\";s:9:\"Esperanto\";s:11:\"native_name\";s:9:\"Esperanto\";s:7:\"package\";s:61:\"https://downloads.wordpress.org/translation/core/7.1.5/eo.zip\";s:3:\"iso\";a:2:{i:1;s:2:\"eo\";i:2;s:3:\"epo\";}s:7:\"strings\";a:1:{s:8:\"continue\";s:8:\"Daŭrigi\";}}s:5:\"es_AR\";a:8:{s:8:\"language\";s:5:\"es_AR\";s:7:\"version\";s:5:\"7.1.5\";s:7:\"updated\";s:19:\"2026-07-27 00:11:17\";s:12:\"english_name\";s:19:\"Spanish (Argentina)\";s:11:\"native_name\";s:21:\"Español de Argentina\";s:7:\"package\";s:64:\"https://downloads.wordpress.org/translation/core/7.1.5/es_AR.zip\";s:3:\"iso\";a:3:{i:1;s:2:\"es\";i:2;s:3:\"spa\";i:3;s:3:\"spa\";}s:7:\"strings\";a:1:{s:8:\"continue\";s:9:\"Continuar\";}}s:5:\"es_CO\";a:8:{s:8:\"language\";s:5:\"es_CO\";s:7:\"version\";s:5:\"7.1.5\";s:7:\"updated\";s:19:\"2026-11-19 01:43:34\";s:12:\"english_name\";s:18:\"Spanish (Colombia)\";s:11:\"native_name\";s:20:\"Español de Colombia\";s:7:\"package\";s:64:\"https://downloads.wordpress.org/translation/core/7.1.5/es_CO.zip\";s:3:\"iso\";a:3:{i:1;s:2:\"es\";i:2;s:3:\"spa\";i:3;s:3:\"spa\";}s:7:\"strings\";a:1:{s:8:\"continue\";s:9:\"Continuar\";}}s:5:\"es_CL\";a:8:{s:8:\"language\";s:5:\"es_CL\";s:7:\"version\";s:5:\"7.1.5\";s:7:\"updated\";s:19:\"2026-11-19 17:56:40\";s:12:\"english_name\";s:15:\"Spanish (Chile)\";s:11:\"native_name\";s:17:\"Español de Chile\";s:7:\"package\";s:64:\"https://downloads.wordpress.org/translation/core/7.1.5/es_CL.zip\";s:3:\"iso\";a:3:{i:1;s:2:\"es\";i:2;s:3:\"spa\";i:3;s:3:\"spa\";}s:7:\"strings\";a:1:{s:8:\"continue\";s:9:\"Continuar\";}}s:5:\"es_MX\";a:8:{s:8:\"language\";s:5:\"es_MX\";s:7:\"version\";s:5:\"7.1.5\";s:7:\"updated\";s:19:\"2026-11-23 16:43:32\";s:12:\"english_name\";s:16:\"Spanish (Mexico)\";s:11:\"native_name\";s:19:\"Español de México\";s:7:\"package\";s:64:\"https://downloads.wordpress.org/translation/core/7.1.5/es_MX.zip\";s:3:\"iso\";a:3:{i:1;s:2:\"es\";i:2;s:3:\"spa\";i:3;s:3:\"spa\";}s:7:\"strings\";a:1:{s:8:\"continue\";s:9:\"Continuar\";}}s:5:\"es_PE\";a:8:{s:8:\"language\";s:5:\"es_PE\";s:7:\"version\";s:6:\"6.9-RC\";s:7:\"updated\";s:19:\"2024-10-16 21:04:12\";s:12:\"english_name\";s:14:\"Spanish (Peru)\";s:11:\"native_name\";s:17:\"Español de Perú\";s:7:\"package\";s:65:\"https://downloads.wordpress.org/translation/core/6.9-RC/es_PE.zip\";s:3:\"iso\";a:3:{i:1;s:2:\"es\";i:2;s:3:\"spa\";i:3;s:3:\"spa\";}s:7:\"strings\";a:1:{s:8:\"continue\";s:9:\"Continuar\";}}s:5:\"es_VE\";a:8:{s:8:\"language\";s:5:\"es_VE\";s:7:\"version\";s:6:\"6.4.15\";s:7:\"updated\";s:19:\"2023-10-16 16:00:04\";s:12:\"english_name\";s:19:\"Spanish (Venezuela)\";s:11:\"native_name\";s:21:\"Español de Venezuela\";s:7:\"package\";s:65:\"https://downloads.wordpress.org/translation/core/6.4.15/es_VE.zip\";s:3:\"iso\";a:3:{i:1;s:2:\"es\";i:2;s:3:\"spa\";i:3;s:3:\"spa\";}s:7:\"strings\";a:1:{s:8:\"continue\";s:9:\"Continuar\";}}s:5:\"es_EC\";a:8:{s:8:\"language\";s:5:\"es_EC\";s:7:\"version\";s:6:\"6.2.16\";s:7:\"updated\";s:19:\"2023-04-21 13:32:10\";s:12:\"english_name\";s:17:\"Spanish (Ecuador)\";s:11:\"native_name\";s:19:\"Español de Ecuador\";s:7:\"package\";s:65:\"https://downloads.wordpress.org/translation/core/6.2.16/es_EC.zip\";s:3:\"iso\";a:3:{i:1;s:2:\"es\";i:2;s:3:\"spa\";i:3;s:3:\"spa\";}s:7:\"strings\";a:1:{s:8:\"continue\";s:9:\"Continuar\";}}s:5:\"es_DO\";a:8:{s:8:\"language\";s:5:\"es_DO\";s:7:\"version\";s:6:\"5.8.20\";s:7:\"updated\";s:19:\"2021-10-08 14:32:50\";s:12:\"english_name\";s:28:\"Spanish (Dominican Republic)\";s:11:\"native_name\";s:33:\"Español de República Dominicana\";s:7:\"package\";s:65:\"https://downloads.wordpress.org/translation/core/5.8.20/es_DO.zip\";s:3:\"iso\";a:3:{i:1;s:2:\"es\";i:2;s:3:\"spa\";i:3;s:3:\"spa\";}s:7:\"strings\";a:1:{s:8:\"continue\";s:9:\"Continuar\";}}s:5:\"es_UY\";a:8:{s:8:\"language\";s:5:\"es_UY\";s:7:\"version\";s:8:\"5.8-beta\";s:7:\"updated\";s:19:\"2021-03-31 18:33:26\";s:12:\"english_name\";s:17:\"Spanish (Uruguay)\";s:11:\"native_name\";s:19:\"Español de Uruguay\";s:7:\"package\";s:67:\"https://downloads.wordpress.org/translation/core/5.8-beta/es_UY.zip\";s:3:\"iso\";a:3:{i:1;s:2:\"es\";i:2;s:3:\"spa\";i:3;s:3:\"spa\";}s:7:\"strings\";a:1:{s:8:\"continue\";s:9:\"Continuar\";}}s:5:\"es_PR\";a:8:{s:8:\"language\";s:5:\"es_PR\";s:7:\"version\";s:6:\"5.4.26\";s:7:\"updated\";s:19:\"2020-04-29 15:36:59\";s:12:\"english_name\";s:21:\"Spanish (Puerto Rico)\";s:11:\"native_name\";s:23:\"Español de Puerto Rico\";s:7:\"package\";s:65:\"https://downloads.wordpress.org/translation/core/5.4.26/es_PR.zip\";s:3:\"iso\";a:3:{i:1;s:2:\"es\";i:2;s:3:\"spa\";i:3;s:3:\"spa\";}s:7:\"strings\";a:1:{s:8:\"continue\";s:9:\"Continuar\";}}s:5:\"es_GT\";a:8:{s:8:\"language\";s:5:\"es_GT\";s:7:\"version\";s:6:\"5.2.31\";s:7:\"updated\";s:19:\"2019-03-02 06:35:01\";s:12:\"english_name\";s:19:\"Spanish (Guatemala)\";s:11:\"native_name\";s:21:\"Español de Guatemala\";s:7:\"package\";s:65:\"https://downloads.wordpress.org/translation/core/5.2.31/es_GT.zip\";s:3:\"iso\";a:3:{i:1;s:2:\"es\";i:2;s:3:\"spa\";i:3;s:3:\"spa\";}s:7:\"strings\";a:1:{s:8:\"continue\";s:9:\"Continuar\";}}s:5:\"es_CR\";a:8:{s:8:\"language\";s:5:\"es_CR\";s:7:\"version\";s:5:\"7.1.5\";s:7:\"updated\";s:19:\"2026-11-17 01:55:45\";s:12:\"english_name\";s:20:\"Spanish (Costa Rica)\";s:11:\"native_name\";s:22:\"Español de Costa Rica\";s:7:\"package\";s:64:\"https://downloads.wordpress.org/translation/core/7.1.5/es_CR.zip\";s:3:\"iso\";a:3:{i:1;s:2:\"es\";i:2;s:3:\"spa\";i:3;s:3:\"spa\";}s:7:\"strings\";a:1:{s:8:\"continue\";s:9:\"Continuar\";}}s:5:\"es_ES\";a:8:{s:8:\"language\";s:5:\"es_ES\";s:7:\"version\";s:5:\"7.1.5\";s:7:\"updated\";s:19:\"2026-11-18 22:14:42\";s:12:\"english_name\";s:15:\"Spanish (Spain)\";s:11:\"native_name\";s:8:\"Español\";s:7:\"package\";s:64:\"https://downloads.wordpress.org/translation/core/7.1.5/es_ES.zip\";s:3:\"iso\";a:3:{i:1;s:2:\"es\";i:2;s:3:\"spa\";i:3;s:3:\"spa\";}s:7:\"strings\";a:1:{s:8:\"continue\";s:9:\"Continuar\";}}s:2:\"et\";a:8:{s:8:\"language\";s:2:\"et\";s:7:\"version\";s:5:\"7.1.5\";s:7:\"updated\";s:19:\"2026-11-07 16:19:04\";s:12:\"english_name\";s:8:\"Estonian\";s:11:\"native_name\";s:5:\"Eesti\";s:7:\"package\";s:61:\"https://downloads.wordpress.org/translation/core/7.1.5/et.zip\";s:3:\"iso\";a:2:{i:1;s:2:\"et\";i:2;s:3:\"est\";}s:7:\"strings\";a:1:{s:8:\"continue\";s:6:\"Jätka\";}}s:2:\"eu\";a:8:{s:8:\"language\";s:2:\"eu\";s:7:\"version\";s:6:\"6.9-RC\";s:7:\"updated\";s:19:\"2025-11-05 21:53:17\";s:12:\"english_name\";s:6:\"Basque\";s:11:\"native_name\";s:7:\"Euskara\";s:7:\"package\";s:62:\"https://downloads.wordpress.org/translation/core/6.9-RC/eu.zip\";s:3:\"iso\";a:2:{i:1;s:2:\"eu\";i:2;s:3:\"eus\";}s:7:\"strings\";a:1:{s:8:\"continue\";s:8:\"Jarraitu\";}}s:5:\"fa_IR\";a:8:{s:8:\"language\";s:5:\"fa_IR\";s:7:\"version\";s:5:\"7.1.5\";s:7:\"updated\";s:19:\"2026-11-06 22:40:50\";s:12:\"english_name\";s:7:\"Persian\";s:11:\"native_name\";s:10:\"فارسی\";s:7:\"package\";s:64:\"https://downloads.wordpress.org/translation/core/7.1.5/fa_IR.zip\";s:3:\"iso\";a:2:{i:1;s:2:\"fa\";i:2;s:3:\"fas\";}s:7:\"strings\";a:1:{s:8:\"continue\";s:10:\"ادامه\";}}s:5:\"fa_AF\";a:8:{s:8:\"language\";s:5:\"fa_AF\";s:7:\"version\";s:6:\"6.9-RC\";s:7:\"updated\";s:19:\"2025-02-14 17:29:08\";s:12:\"english_name\";s:21:\"Persian (Afghanistan)\";s:11:\"native_name\";s:31:\"(فارسی (افغانستان\";s:7:\"package\";s:65:\"https://downloads.wordpress.org/translation/core/6.9-RC/fa_AF.zip\";s:3:\"iso\";a:2:{i:1;s:2:\"fa\";i:2;s:3:\"fas\";}s:7:\"strings\";a:1:{s:8:\"continue\";s:10:\"ادامه\";}}s:2:\"fi\";a:8:{s:8:\"language\";s:2:\"fi\";s:7:\"version\";s:5:\"7.1.5\";s:7:\"updated\";s:19:\"2026-11-19 19:49:36\";s:12:\"english_name\";s:7:\"Finnish\";s:11:\"native_name\";s:5:\"Suomi\";s:7:\"package\";s:61:\"https://downloads.wordpress.org/translation/core/7.1.5/fi.zip\";s:3:\"iso\";a:2:{i:1;s:2:\"fi\";i:2;s:3:\"fin\";}s:7:\"strings\";a:1:{s:8:\"continue\";s:5:\"Jatka\";}}s:2:\"fo\";a:8:{s:8:\"language\";s:2:\"fo\";s:7:\"version\";s:5:\"7.1.5\";s:7:\"updated\";s:19:\"2026-11-26 12:16:58\";s:12:\"english_name\";s:7:\"Faroese\";s:11:\"native_name\";s:9:\"Føroyskt\";s:7:\"package\";s:61:\"https://downloads.wordpress.org/translation/core/7.1.5/fo.zip\";s:3:\"iso\";a:2:{i:1;s:2:\"fo\";i:2;s:3:\"fao\";}s:7:\"strings\";a:1:{s:8:\"continue\";s:11:\"Halt áfram\";}}s:5:\"fr_CA\";a:8:{s:8:\"language\";s:5:\"fr_CA\";s:7:\"version\";s:5:\"7.1.5\";s:7:\"updated\";s:19:\"2026-07-20 16:10:31\";s:12:\"english_name\";s:15:\"French (Canada)\";s:11:\"native_name\";s:19:\"Français du Canada\";s:7:\"package\";s:64:\"https://downloads.wordpress.org/translation/core/7.1.5/fr_CA.zip\";s:3:\"iso\";a:2:{i:1;s:2:\"fr\";i:2;s:3:\"fra\";}s:7:\"strings\";a:1:{s:8:\"continue\";s:9:\"Continuer\";}}s:5:\"fr_BE\";a:8:{s:8:\"language\";s:5:\"fr_BE\";s:7:\"version\";s:6:\"6.5.15\";s:7:\"updated\";s:19:\"2024-02-01 23:56:53\";s:12:\"english_name\";s:16:\"French (Belgium)\";s:11:\"native_name\";s:21:\"Français de Belgique\";s:7:\"package\";s:65:\"https://downloads.wordpress.org/translation/core/6.5.15/fr_BE.zip\";s:3:\"iso\";a:2:{i:1;s:2:\"fr\";i:2;s:3:\"fra\";}s:7:\"strings\";a:1:{s:8:\"continue\";s:9:\"Continuer\";}}s:5:\"fr_FR\";a:8:{s:8:\"language\";s:5:\"fr_FR\";s:7:\"version\";s:5:\"7.1.5\";s:7:\"updated\";s:19:\"2026-11-03 07:39:14\";s:12:\"english_name\";s:15:\"French (France)\";s:11:\"native_name\";s:9:\"Français\";s:7:\"package\";s:64:\"https://downloads.wordpress.org/translation/core/7.1.5/fr_FR.zip\";s:3:\"iso\";a:1:{i:1;s:2:\"fr\";}s:7:\"strings\";a:1:{s:8:\"continue\";s:9:\"Continuer\";}}s:3:\"fur\";a:8:{s:8:\"language\";s:3:\"fur\";s:7:\"version\";s:6:\"4.8.35\";s:7:\"updated\";s:19:\"2025-12-20 19:08:53\";s:12:\"english_name\";s:8:\"Friulian\";s:11:\"native_name\";s:8:\"Friulian\";s:7:\"package\";s:63:\"https://downloads.wordpress.org/translation/core/4.8.35/fur.zip\";s:3:\"iso\";a:2:{i:2;s:3:\"fur\";i:3;s:3:\"fur\";}s:7:\"strings\";a:1:{s:8:\"continue\";s:8:\"Continue\";}}s:2:\"fy\";a:8:{s:8:\"language\";s:2:\"fy\";s:7:\"version\";s:5:\"7.1.5\";s:7:\"updated\";s:19:\"2026-09-13 21:25:20\";s:12:\"english_name\";s:7:\"Frisian\";s:11:\"native_name\";s:5:\"Frysk\";s:7:\"package\";s:61:\"https://downloads.wordpress.org/translation/core/7.1.5/fy.zip\";s:3:\"iso\";a:2:{i:1;s:2:\"fy\";i:2;s:3:\"fry\";}s:7:\"strings\";a:1:{s:8:\"continue\";s:9:\"Trochgean\";}}s:2:\"gd\";a:8:{s:8:\"language\";s:2:\"gd\";s:7:\"version\";s:5:\"4.7.2\";s:7:\"updated\";s:19:\"2016-08-23 17:41:37\";s:12:\"english_name\";s:15:\"Scottish Gaelic\";s:11:\"native_name\";s:9:\"Gàidhlig\";s:7:\"package\";s:61:\"https://downloads.wordpress.org/translation/core/4.7.2/gd.zip\";s:3:\"iso\";a:3:{i:1;s:2:\"gd\";i:2;s:3:\"gla\";i:3;s:3:\"gla\";}s:7:\"strings\";a:1:{s:8:\"continue\";s:15:\"Lean air adhart\";}}s:5:\"gl_ES\";a:8:{s:8:\"language\";s:5:\"gl_ES\";s:7:\"version\";s:5:\"7.1.5\";s:7:\"updated\";s:19:\"2026-11-19 09:27:38\";s:12:\"english_name\";s:8:\"Galician\";s:11:\"native_name\";s:6:\"Galego\";s:7:\"package\";s:64:\"https://downloads.wordpress.org/translation/core/7.1.5/gl_ES.zip\";s:3:\"iso\";a:2:{i:1;s:2:\"gl\";i:2;s:3:\"glg\";}s:7:\"strings\";a:1:{s:8:\"continue\";s:9:\"Continuar\";}}s:2:\"gu\";a:8:{s:8:\"language\";s:2:\"gu\";s:7:\"version\";s:5:\"7.1.5\";s:7:\"updated\";s:19:\"2026-10-27 07:40:53\";s:12:\"english_name\";s:8:\"Gujarati\";s:11:\"native_name\";s:21:\"ગુજરાતી\";s:7:\"package\";s:61:\"https://downloads.wordpress.org/translation/core/7.1.5/gu.zip\";s:3:\"iso\";a:2:{i:1;s:2:\"gu\";i:2;s:3:\"guj\";}s:7:\"strings\";a:1:{s:8:\"continue\";s:25:\"ચાલુ રાખો\";}}s:3:\"haz\";a:8:{s:8:\"language\";s:3:\"haz\";s:7:\"version\";s:6:\"4.4.34\";s:7:\"updated\";s:19:\"2015-12-05 00:59:09\";s:12:\"english_name\";s:8:\"Hazaragi\";s:11:\"native_name\";s:15:\"هزاره گی\";s:7:\"package\";s:63:\"https://downloads.wordpress.org/translation/core/4.4.34/haz.zip\";s:3:\"iso\";a:1:{i:3;s:3:\"haz\";}s:7:\"strings\";a:1:{s:8:\"continue\";s:10:\"ادامه\";}}s:5:\"he_IL\";a:8:{s:8:\"language\";s:5:\"he_IL\";s:7:\"version\";s:6:\"6.2.16\";s:7:\"updated\";s:19:\"2024-05-04 18:39:24\";s:12:\"english_name\";s:6:\"Hebrew\";s:11:\"native_name\";s:16:\"עִבְרִית\";s:7:\"package\";s:65:\"https://downloads.wordpress.org/translation/core/6.2.16/he_IL.zip\";s:3:\"iso\";a:1:{i:1;s:2:\"he\";}s:7:\"strings\";a:1:{s:8:\"continue\";s:8:\"המשך\";}}s:5:\"hi_IN\";a:8:{s:8:\"language\";s:5:\"hi_IN\";s:7:\"version\";s:6:\"6.4.15\";s:7:\"updated\";s:19:\"2025-02-06 05:17:11\";s:12:\"english_name\";s:5:\"Hindi\";s:11:\"native_name\";s:18:\"हिन्दी\";s:7:\"package\";s:65:\"https://downloads.wordpress.org/translation/core/6.4.15/hi_IN.zip\";s:3:\"iso\";a:2:{i:1;s:2:\"hi\";i:2;s:3:\"hin\";}s:7:\"strings\";a:1:{s:8:\"continue\";s:25:\"जारी रखें\";}}s:2:\"hr\";a:8:{s:8:\"language\";s:2:\"hr\";s:7:\"version\";s:5:\"7.1.5\";s:7:\"updated\";s:19:\"2026-11-21 09:21:25\";s:12:\"english_name\";s:8:\"Croatian\";s:11:\"native_name\";s:8:\"Hrvatski\";s:7:\"package\";s:61:\"https://downloads.wordpress.org/translation/core/7.1.5/hr.zip\";s:3:\"iso\";a:2:{i:1;s:2:\"hr\";i:2;s:3:\"hrv\";}s:7:\"strings\";a:1:{s:8:\"continue\";s:7:\"Nastavi\";}}s:3:\"hsb\";a:8:{s:8:\"language\";s:3:\"hsb\";s:7:\"version\";s:6:\"6.2.16\";s:7:\"updated\";s:19:\"2023-02-22 17:37:32\";s:12:\"english_name\";s:13:\"Upper Sorbian\";s:11:\"native_name\";s:17:\"Hornjoserbšćina\";s:7:\"package\";s:63:\"https://downloads.wordpress.org/translation/core/6.2.16/hsb.zip\";s:3:\"iso\";a:2:{i:2;s:3:\"hsb\";i:3;s:3:\"hsb\";}s:7:\"strings\";a:1:{s:8:\"continue\";s:4:\"Dale\";}}s:5:\"hu_HU\";a:8:{s:8:\"language\";s:5:\"hu_HU\";s:7:\"version\";s:5:\"7.1.5\";s:7:\"updated\";s:19:\"2026-11-06 13:16:16\";s:12:\"english_name\";s:9:\"Hungarian\";s:11:\"native_name\";s:6:\"Magyar\";s:7:\"package\";s:64:\"https://downloads.wordpress.org/translation/core/7.1.5/hu_HU.zip\";s:3:\"iso\";a:2:{i:1;s:2:\"hu\";i:2;s:3:\"hun\";}s:7:\"strings\";a:1:{s:8:\"continue\";s:10:\"Folytatás\";}}s:2:\"hy\";a:8:{s:8:\"language\";s:2:\"hy\";s:7:\"version\";s:5:\"4.7.2\";s:7:\"updated\";s:19:\"2016-12-03 16:21:10\";s:12:\"english_name\";s:8:\"Armenian\";s:11:\"native_name\";s:14:\"Հայերեն\";s:7:\"package\";s:61:\"https://downloads.wordpress.org/translation/core/4.7.2/hy.zip\";s:3:\"iso\";a:2:{i:1;s:2:\"hy\";i:2;s:3:\"hye\";}s:7:\"strings\";a:1:{s:8:\"continue\";s:20:\"Շարունակել\";}}s:5:\"id_ID\";a:8:{s:8:\"language\";s:5:\"id_ID\";s:7:\"version\";s:5:\"7.0.9\";s:7:\"updated\";s:19:\"2026-07-07 08:33:25\";s:12:\"english_name\";s:10:\"Indonesian\";s:11:\"native_name\";s:16:\"Bahasa Indonesia\";s:7:\"package\";s:64:\"https://downloads.wordpress.org/translation/core/7.0.9/id_ID.zip\";s:3:\"iso\";a:2:{i:1;s:2:\"id\";i:2;s:3:\"ind\";}s:7:\"strings\";a:1:{s:8:\"continue\";s:9:\"Lanjutkan\";}}s:5:\"is_IS\";a:8:{s:8:\"language\";s:5:\"is_IS\";s:7:\"version\";s:6:\"4.9.36\";s:7:\"updated\";s:19:\"2018-12-11 10:40:02\";s:12:\"english_name\";s:9:\"Icelandic\";s:11:\"native_name\";s:9:\"Íslenska\";s:7:\"package\";s:65:\"https://downloads.wordpress.org/translation/core/4.9.36/is_IS.zip\";s:3:\"iso\";a:2:{i:1;s:2:\"is\";i:2;s:3:\"isl\";}s:7:\"strings\";a:1:{s:8:\"continue\";s:6:\"Áfram\";}}s:5:\"it_IT\";a:8:{s:8:\"language\";s:5:\"it_IT\";s:7:\"version\";s:5:\"7.1.5\";s:7:\"updated\";s:19:\"2026-11-08 17:55:33\";s:12:\"english_name\";s:7:\"Italian\";s:11:\"native_name\";s:8:\"Italiano\";s:7:\"package\";s:64:\"https://downloads.wordpress.org/translation/core/7.1.5/it_IT.zip\";s:3:\"iso\";a:2:{i:1;s:2:\"it\";i:2;s:3:\"ita\";}s:7:\"strings\";a:1:{s:8:\"continue\";s:8:\"Continua\";}}s:2:\"ja\";a:8:{s:8:\"language\";s:2:\"ja\";s:7:\"version\";s:5:\"7.1.5\";s:7:\"updated\";s:19:\"2026-11-20 13:29:25\";s:12:\"english_name\";s:8:\"Japanese\";s:11:\"native_name\";s:9:\"日本語\";s:7:\"package\";s:61:\"https://downloads.wordpress.org/translation/core/7.1.5/ja.zip\";s:3:\"iso\";a:1:{i:1;s:2:\"ja\";}s:7:\"strings\";a:1:{s:8:\"continue\";s:6:\"次へ\";}}s:5:\"jv_ID\";a:8:{s:8:\"language\";s:5:\"jv_ID\";s:7:\"version\";s:6:\"4.9.36\";s:7:\"updated\";s:19:\"2019-02-16 23:58:56\";s:12:\"english_name\";s:8:\"Javanese\";s:11:\"native_name\";s:9:\"Basa Jawa\";s:7:\"package\";s:65:\"https://downloads.wordpress.org/translation/core/4.9.36/jv_ID.zip\";s:3:\"iso\";a:2:{i:1;s:2:\"jv\";i:2;s:3:\"jav\";}s:7:\"strings\";a:1:{s:8:\"continue\";s:9:\"Nerusaké\";}}s:5:\"ka_GE\";a:8:{s:8:\"language\";s:5:\"ka_GE\";s:7:\"version\";s:5:\"7.1.5\";s:7:\"updated\";s:19:\"2026-10-01 12:07:35\";s:12:\"english_name\";s:8:\"Georgian\";s:11:\"native_name\";s:21:\"ქართული\";s:7:\"package\";s:64:\"https://downloads.wordpress.org/translation/core/7.1.5/ka_GE.zip\";s:3:\"iso\";a:2:{i:1;s:2:\"ka\";i:2;s:3:\"kat\";}s:7:\"strings\";a:1:{s:8:\"continue\";s:30:\"გაგრძელება\";}}s:3:\"kab\";a:8:{s:8:\"language\";s:3:\"kab\";s:7:\"version\";s:6:\"6.2.16\";s:7:\"updated\";s:19:\"2023-07-05 11:40:39\";s:12:\"english_name\";s:6:\"Kabyle\";s:11:\"native_name\";s:9:\"Taqbaylit\";s:7:\"package\";s:63:\"https://downloads.wordpress.org/translation/core/6.2.16/kab.zip\";s:3:\"iso\";a:2:{i:2;s:3:\"kab\";i:3;s:3:\"kab\";}s:7:\"strings\";a:1:{s:8:\"continue\";s:6:\"Kemmel\";}}s:2:\"kk\";a:8:{s:8:\"language\";s:2:\"kk\";s:7:\"version\";s:6:\"6.9-RC\";s:7:\"updated\";s:19:\"2024-07-18 02:49:24\";s:12:\"english_name\";s:6:\"Kazakh\";s:11:\"native_name\";s:19:\"Қазақ тілі\";s:7:\"package\";s:62:\"https://downloads.wordpress.org/translation/core/6.9-RC/kk.zip\";s:3:\"iso\";a:2:{i:1;s:2:\"kk\";i:2;s:3:\"kaz\";}s:7:\"strings\";a:1:{s:8:\"continue\";s:20:\"Жалғастыру\";}}s:2:\"km\";a:8:{s:8:\"language\";s:2:\"km\";s:7:\"version\";s:6:\"5.2.31\";s:7:\"updated\";s:19:\"2019-06-10 16:18:28\";s:12:\"english_name\";s:5:\"Khmer\";s:11:\"native_name\";s:27:\"ភាសាខ្មែរ\";s:7:\"package\";s:62:\"https://downloads.wordpress.org/translation/core/5.2.31/km.zip\";s:3:\"iso\";a:2:{i:1;s:2:\"km\";i:2;s:3:\"khm\";}s:7:\"strings\";a:1:{s:8:\"continue\";s:12:\"បន្ត\";}}s:2:\"kn\";a:8:{s:8:\"language\";s:2:\"kn\";s:7:\"version\";s:5:\"7.1.5\";s:7:\"updated\";s:19:\"2026-11-21 18:44:57\";s:12:\"english_name\";s:7:\"Kannada\";s:11:\"native_name\";s:15:\"ಕನ್ನಡ\";s:7:\"package\";s:61:\"https://downloads.wordpress.org/translation/core/7.1.5/kn.zip\";s:3:\"iso\";a:2:{i:1;s:2:\"kn\";i:2;s:3:\"kan\";}s:7:\"strings\";a:1:{s:8:\"continue\";s:30:\"ಮುಂದುವರಿಸು\";}}s:5:\"ko_KR\";a:8:{s:8:\"language\";s:5:\"ko_KR\";s:7:\"version\";s:5:\"7.1.5\";s:7:\"updated\";s:19:\"2026-11-20 10:49:14\";s:12:\"english_name\";s:6:\"Korean\";s:11:\"native_name\";s:9:\"한국어\";s:7:\"package\";s:64:\"https://downloads.wordpress.org/translation/core/7.1.5/ko_KR.zip\";s:3:\"iso\";a:2:{i:1;s:2:\"ko\";i:2;s:3:\"kor\";}s:7:\"strings\";a:1:{s:8:\"continue\";s:6:\"계속\";}}s:3:\"ckb\";a:8:{s:8:\"language\";s:3:\"ckb\";s:7:\"version\";s:5:\"7.1.5\";s:7:\"updated\";s:19:\"2026-11-18 22:41:53\";s:12:\"english_name\";s:16:\"Kurdish (Sorani)\";s:11:\"native_name\";s:13:\"كوردی‎\";s:7:\"package\";s:62:\"https://downloads.wordpress.org/translation/core/7.1.5/ckb.zip\";s:3:\"iso\";a:2:{i:1;s:2:\"ku\";i:3;s:3:\"ckb\";}s:7:\"strings\";a:1:{s:8:\"continue\";s:30:\"به‌رده‌وام به‌\";}}s:3:\"kmr\";a:8:{s:8:\"language\";s:3:\"kmr\";s:7:\"version\";s:5:\"7.1.5\";s:7:\"updated\";s:19:\"2026-11-21 12:40:50\";s:12:\"english_name\";s:18:\"Kurdish (Kurmanji)\";s:11:\"native_name\";s:6:\"Kurdî\";s:7:\"package\";s:62:\"https://downloads.wordpress.org/translation/core/7.1.5/kmr.zip\";s:3:\"iso\";a:2:{i:1;s:2:\"ku\";i:3;s:3:\"kmr\";}s:7:\"strings\";a:1:{s:8:\"continue\";s:8:\"Berdewam\";}}s:3:\"kir\";a:8:{s:8:\"language\";s:3:\"kir\";s:7:\"version\";s:5:\"7.0.9\";s:7:\"updated\";s:19:\"2026-03-25 22:55:12\";s:12:\"english_name\";s:6:\"Kyrgyz\";s:11:\"native_name\";s:16:\"Кыргызча\";s:7:\"package\";s:62:\"https://downloads.wordpress.org/translation/core/7.0.9/kir.zip\";s:3:\"iso\";a:3:{i:1;s:2:\"ky\";i:2;s:3:\"kir\";i:3;s:3:\"kir\";}s:7:\"strings\";a:1:{s:8:\"continue\";s:14:\"Улантуу\";}}s:2:\"lo\";a:8:{s:8:\"language\";s:2:\"lo\";s:7:\"version\";s:5:\"7.1.5\";s:7:\"updated\";s:19:\"2026-11-23 11:04:02\";s:12:\"english_name\";s:3:\"Lao\";s:11:\"native_name\";s:21:\"ພາສາລາວ\";s:7:\"package\";s:61:\"https://downloads.wordpress.org/translation/core/7.1.5/lo.zip\";s:3:\"iso\";a:2:{i:1;s:2:\"lo\";i:2;s:3:\"lao\";}s:7:\"strings\";a:1:{s:8:\"continue\";s:18:\"ຕໍ່​ໄປ\";}}s:5:\"lt_LT\";a:8:{s:8:\"language\";s:5:\"lt_LT\";s:7:\"version\";s:6:\"6.9-RC\";s:7:\"updated\";s:19:\"2025-09-27 20:51:17\";s:12:\"english_name\";s:10:\"Lithuanian\";s:11:\"native_name\";s:15:\"Lietuvių kalba\";s:7:\"package\";s:65:\"https://downloads.wordpress.org/translation/core/6.9-RC/lt_LT.zip\";s:3:\"iso\";a:2:{i:1;s:2:\"lt\";i:2;s:3:\"lit\";}s:7:\"strings\";a:1:{s:8:\"continue\";s:6:\"Tęsti\";}}s:2:\"lv\";a:8:{s:8:\"language\";s:2:\"lv\";s:7:\"version\";s:5:\"7.1.5\";s:7:\"updated\";s:19:\"2026-10-06 09:14:37\";s:12:\"english_name\";s:7:\"Latvian\";s:11:\"native_name\";s:16:\"Latviešu valoda\";s:7:\"package\";s:61:\"https://downloads.wordpress.org/translation/core/7.1.5/lv.zip\";s:3:\"iso\";a:2:{i:1;s:2:\"lv\";i:2;s:3:\"lav\";}s:7:\"strings\";a:1:{s:8:\"continue\";s:9:\"Turpināt\";}}s:5:\"mk_MK\";a:8:{s:8:\"language\";s:5:\"mk_MK\";s:7:\"version\";s:6:\"6.0.19\";s:7:\"updated\";s:19:\"2022-10-01 09:23:52\";s:12:\"english_name\";s:10:\"Macedonian\";s:11:\"native_name\";s:31:\"Македонски јазик\";s:7:\"package\";s:65:\"https://downloads.wordpress.org/translation/core/6.0.19/mk_MK.zip\";s:3:\"iso\";a:2:{i:1;s:2:\"mk\";i:2;s:3:\"mkd\";}s:7:\"strings\";a:1:{s:8:\"continue\";s:16:\"Продолжи\";}}s:5:\"ml_IN\";a:8:{s:8:\"language\";s:5:\"ml_IN\";s:7:\"version\";s:5:\"7.1.5\";s:7:\"updated\";s:19:\"2026-11-18 17:42:28\";s:12:\"english_name\";s:9:\"Malayalam\";s:11:\"native_name\";s:18:\"മലയാളം\";s:7:\"package\";s:64:\"https://downloads.wordpress.org/translation/core/7.1.5/ml_IN.zip\";s:3:\"iso\";a:2:{i:1;s:2:\"ml\";i:2;s:3:\"mal\";}s:7:\"strings\";a:1:{s:8:\"continue\";s:18:\"തുടരുക\";}}s:2:\"mn\";a:8:{s:8:\"language\";s:2:\"mn\";s:7:\"version\";s:6:\"6.5.15\";s:7:\"updated\";s:19:\"2024-06-20 17:22:06\";s:12:\"english_name\";s:9:\"Mongolian\";s:11:\"native_name\";s:12:\"Монгол\";s:7:\"package\";s:62:\"https://downloads.wordpress.org/translation/core/6.5.15/mn.zip\";s:3:\"iso\";a:2:{i:1;s:2:\"mn\";i:2;s:3:\"mon\";}s:7:\"strings\";a:1:{s:8:\"continue\";s:8:\"Continue\";}}s:2:\"mr\";a:8:{s:8:\"language\";s:2:\"mr\";s:7:\"version\";s:5:\"7.1.5\";s:7:\"updated\";s:19:\"2026-11-09 07:50:01\";s:12:\"english_name\";s:7:\"Marathi\";s:11:\"native_name\";s:15:\"मराठी\";s:7:\"package\";s:61:\"https://downloads.wordpress.org/translation/core/7.1.5/mr.zip\";s:3:\"iso\";a:2:{i:1;s:2:\"mr\";i:2;s:3:\"mar\";}s:7:\"strings\";a:1:{s:8:\"continue\";s:25:\"सुरु ठेवा\";}}s:5:\"ms_MY\";a:8:{s:8:\"language\";s:5:\"ms_MY\";s:7:\"version\";s:6:\"5.5.25\";s:7:\"updated\";s:19:\"2022-03-11 13:52:22\";s:12:\"english_name\";s:5:\"Malay\";s:11:\"native_name\";s:13:\"Bahasa Melayu\";s:7:\"package\";s:65:\"https://downloads.wordpress.org/translation/core/5.5.25/ms_MY.zip\";s:3:\"iso\";a:2:{i:1;s:2:\"ms\";i:2;s:3:\"msa\";}s:7:\"strings\";a:1:{s:8:\"continue\";s:8:\"Teruskan\";}}s:5:\"my_MM\";a:8:{s:8:\"language\";s:5:\"my_MM\";s:7:\"version\";s:5:\"7.1.5\";s:7:\"updated\";s:19:\"2026-06-03 11:12:51\";s:12:\"english_name\";s:17:\"Myanmar (Burmese)\";s:11:\"native_name\";s:15:\"ဗမာစာ\";s:7:\"package\";s:64:\"https://downloads.wordpress.org/translation/core/7.1.5/my_MM.zip\";s:3:\"iso\";a:2:{i:1;s:2:\"my\";i:2;s:3:\"mya\";}s:7:\"strings\";a:1:{s:8:\"continue\";s:54:\"ဆက်လက်လုပ်ဆောင်ပါ။\";}}s:5:\"nb_NO\";a:8:{s:8:\"language\";s:5:\"nb_NO\";s:7:\"version\";s:5:\"7.1.5\";s:7:\"updated\";s:19:\"2026-10-08 12:53:47\";s:12:\"english_name\";s:19:\"Norwegian (Bokmål)\";s:11:\"native_name\";s:13:\"Norsk bokmål\";s:7:\"package\";s:64:\"https://downloads.wordpress.org/translation/core/7.1.5/nb_NO.zip\";s:3:\"iso\";a:2:{i:1;s:2:\"nb\";i:2;s:3:\"nob\";}s:7:\"strings\";a:1:{s:8:\"continue\";s:8:\"Fortsett\";}}s:5:\"ne_NP\";a:8:{s:8:\"language\";s:5:\"ne_NP\";s:7:\"version\";s:5:\"7.1.5\";s:7:\"updated\";s:19:\"2026-11-06 10:50:15\";s:12:\"english_name\";s:6:\"Nepali\";s:11:\"native_name\";s:18:\"नेपाली\";s:7:\"package\";s:64:\"https://downloads.wordpress.org/translation/core/7.1.5/ne_NP.zip\";s:3:\"iso\";a:2:{i:1;s:2:\"ne\";i:2;s:3:\"nep\";}s:7:\"strings\";a:1:{s:8:\"continue\";s:43:\"जारी राख्नुहोस्\";}}s:12:\"nl_NL_formal\";a:8:{s:8:\"language\";s:12:\"nl_NL_formal\";s:7:\"version\";s:5:\"7.1.5\";s:7:\"updated\";s:19:\"2026-11-18 17:57:05\";s:12:\"english_name\";s:14:\"Dutch (Formal)\";s:11:\"native_name\";s:20:\"Nederlands (Formeel)\";s:7:\"package\";s:71:\"https://downloads.wordpress.org/translation/core/7.1.5/nl_NL_formal.zip\";s:3:\"iso\";a:2:{i:1;s:2:\"nl\";i:2;s:3:\"nld\";}s:7:\"strings\";a:1:{s:8:\"continue\";s:8:\"Doorgaan\";}}s:5:\"nl_NL\";a:8:{s:8:\"language\";s:5:\"nl_NL\";s:7:\"version\";s:5:\"7.1.5\";s:7:\"updated\";s:19:\"2026-11-20 10:06:27\";s:12:\"english_name\";s:5:\"Dutch\";s:11:\"native_name\";s:10:\"Nederlands\";s:7:\"package\";s:64:\"https://downloads.wordpress.org/translation/core/7.1.5/nl_NL.zip\";s:3:\"iso\";a:2:{i:1;s:2:\"nl\";i:2;s:3:\"nld\";}s:7:\"strings\";a:1:{s:8:\"continue\";s:8:\"Doorgaan\";}}s:5:\"nl_BE\";a:8:{s:8:\"language\";s:5:\"nl_BE\";s:7:\"version\";s:5:\"7.1.5\";s:7:\"updated\";s:19:\"2026-11-25 13:31:38\";s:12:\"english_name\";s:15:\"Dutch (Belgium)\";s:11:\"native_name\";s:20:\"Nederlands (België)\";s:7:\"package\";s:64:\"https://downloads.wordpress.org/translation/core/7.1.5/nl_BE.zip\";s:3:\"iso\";a:2:{i:1;s:2:\"nl\";i:2;s:3:\"nld\";}s:7:\"strings\";a:1:{s:8:\"continue\";s:8:\"Doorgaan\";}}s:5:\"nn_NO\";a:8:{s:8:\"language\";s:5:\"nn_NO\";s:7:\"version\";s:8:\"5.8-beta\";s:7:\"updated\";s:19:\"2021-03-18 10:59:16\";s:12:\"english_name\";s:19:\"Norwegian (Nynorsk)\";s:11:\"native_name\";s:13:\"Norsk nynorsk\";s:7:\"package\";s:67:\"https://downloads.wordpress.org/translation/core/5.8-beta/nn_NO.zip\";s:3:\"iso\";a:2:{i:1;s:2:\"nn\";i:2;s:3:\"nno\";}s:7:\"strings\";a:1:{s:8:\"continue\";s:9:\"Hald fram\";}}s:3:\"oci\";a:8:{s:8:\"language\";s:3:\"oci\";s:7:\"version\";s:6:\"4.8.35\";s:7:\"updated\";s:19:\"2017-08-25 10:03:08\";s:12:\"english_name\";s:7:\"Occitan\";s:11:\"native_name\";s:7:\"Occitan\";s:7:\"package\";s:63:\"https://downloads.wordpress.org/translation/core/4.8.35/oci.zip\";s:3:\"iso\";a:2:{i:1;s:2:\"oc\";i:2;s:3:\"oci\";}s:7:\"strings\";a:1:{s:8:\"continue\";s:9:\"Contunhar\";}}s:5:\"pa_IN\";a:8:{s:8:\"language\";s:5:\"pa_IN\";s:7:\"version\";s:5:\"4.7.2\";s:7:\"updated\";s:19:\"2017-01-16 05:19:43\";s:12:\"english_name\";s:15:\"Panjabi (India)\";s:11:\"native_name\";s:18:\"ਪੰਜਾਬੀ\";s:7:\"package\";s:64:\"https://downloads.wordpress.org/translation/core/4.7.2/pa_IN.zip\";s:3:\"iso\";a:2:{i:1;s:2:\"pa\";i:2;s:3:\"pan\";}s:7:\"strings\";a:1:{s:8:\"continue\";s:25:\"ਜਾਰੀ ਰੱਖੋ\";}}s:3:\"pcm\";a:8:{s:8:\"language\";s:3:\"pcm\";s:7:\"version\";s:5:\"7.1.5\";s:7:\"updated\";s:19:\"2026-08-27 10:21:48\";s:12:\"english_name\";s:15:\"Nigerian Pidgin\";s:11:\"native_name\";s:15:\"Nigerian Pidgin\";s:7:\"package\";s:62:\"https://downloads.wordpress.org/translation/core/7.1.5/pcm.zip\";s:3:\"iso\";a:1:{i:3;s:3:\"pcm\";}s:7:\"strings\";a:1:{s:8:\"continue\";s:8:\"Continue\";}}s:5:\"pl_PL\";a:8:{s:8:\"language\";s:5:\"pl_PL\";s:7:\"version\";s:5:\"7.1.5\";s:7:\"updated\";s:19:\"2026-11-24 08:56:13\";s:12:\"english_name\";s:6:\"Polish\";s:11:\"native_name\";s:6:\"Polski\";s:7:\"package\";s:64:\"https://downloads.wordpress.org/translation/core/7.1.5/pl_PL.zip\";s:3:\"iso\";a:2:{i:1;s:2:\"pl\";i:2;s:3:\"pol\";}s:7:\"strings\";a:1:{s:8:\"continue\";s:9:\"Kontynuuj\";}}s:2:\"ps\";a:8:{s:8:\"language\";s:2:\"ps\";s:7:\"version\";s:6:\"4.3.35\";s:7:\"updated\";s:19:\"2015-12-02 21:41:29\";s:12:\"english_name\";s:6:\"Pashto\";s:11:\"native_name\";s:8:\"پښتو\";s:7:\"package\";s:62:\"https://downloads.wordpress.org/translation/core/4.3.35/ps.zip\";s:3:\"iso\";a:2:{i:1;s:2:\"ps\";i:2;s:3:\"pus\";}s:7:\"strings\";a:1:{s:8:\"continue\";s:19:\"دوام ورکړه\";}}s:5:\"pt_BR\";a:8:{s:8:\"language\";s:5:\"pt_BR\";s:7:\"version\";s:5:\"7.1.5\";s:7:\"updated\";s:19:\"2026-10-30 21:07:55\";s:12:\"english_name\";s:19:\"Portuguese (Brazil)\";s:11:\"native_name\";s:20:\"Português do Brasil\";s:7:\"package\";s:64:\"https://downloads.wordpress.org/translation/core/7.1.5/pt_BR.zip\";s:3:\"iso\";a:2:{i:1;s:2:\"pt\";i:2;s:3:\"por\";}s:7:\"strings\";a:1:{s:8:\"continue\";s:9:\"Continuar\";}}s:5:\"pt_PT\";a:8:{s:8:\"language\";s:5:\"pt_PT\";s:7:\"version\";s:5:\"7.1.5\";s:7:\"updated\";s:19:\"2026-11-28 20:51:38\";s:12:\"english_name\";s:21:\"Portuguese (Portugal)\";s:11:\"native_name\";s:10:\"Português\";s:7:\"package\";s:64:\"https://downloads.wordpress.org/translation/core/7.1.5/pt_PT.zip\";s:3:\"iso\";a:1:{i:1;s:2:\"pt\";}s:7:\"strings\";a:1:{s:8:\"continue\";s:9:\"Continuar\";}}s:5:\"pt_AO\";a:8:{s:8:\"language\";s:5:\"pt_AO\";s:7:\"version\";s:6:\"6.4.15\";s:7:\"updated\";s:19:\"2023-08-21 12:15:00\";s:12:\"english_name\";s:19:\"Portuguese (Angola)\";s:11:\"native_name\";s:20:\"Português de Angola\";s:7:\"package\";s:65:\"https://downloads.wordpress.org/translation/core/6.4.15/pt_AO.zip\";s:3:\"iso\";a:1:{i:1;s:2:\"pt\";}s:7:\"strings\";a:1:{s:8:\"continue\";s:9:\"Continuar\";}}s:10:\"pt_PT_ao90\";a:8:{s:8:\"language\";s:10:\"pt_PT_ao90\";s:7:\"version\";s:5:\"7.1.5\";s:7:\"updated\";s:19:\"2026-11-17 01:13:10\";s:12:\"english_name\";s:27:\"Portuguese (Portugal, AO90)\";s:11:\"native_name\";s:17:\"Português (AO90)\";s:7:\"package\";s:69:\"https://downloads.wordpress.org/translation/core/7.1.5/pt_PT_ao90.zip\";s:3:\"iso\";a:1:{i:1;s:2:\"pt\";}s:7:\"strings\";a:1:{s:8:\"continue\";s:9:\"Continuar\";}}s:3:\"rhg\";a:8:{s:8:\"language\";s:3:\"rhg\";s:7:\"version\";s:5:\"4.7.2\";s:7:\"updated\";s:19:\"2016-03-16 13:03:18\";s:12:\"english_name\";s:8:\"Rohingya\";s:11:\"native_name\";s:8:\"Ruáinga\";s:7:\"package\";s:62:\"https://downloads.wordpress.org/translation/core/4.7.2/rhg.zip\";s:3:\"iso\";a:1:{i:3;s:3:\"rhg\";}s:7:\"strings\";a:1:{s:8:\"continue\";s:8:\"Continue\";}}s:5:\"ro_RO\";a:8:{s:8:\"language\";s:5:\"ro_RO\";s:7:\"version\";s:5:\"7.1.5\";s:7:\"updated\";s:19:\"2026-11-24 09:46:08\";s:12:\"english_name\";s:8:\"Romanian\";s:11:\"native_name\";s:8:\"Română\";s:7:\"package\";s:64:\"https://downloads.wordpress.org/translation/core/7.1.5/ro_RO.zip\";s:3:\"iso\";a:2:{i:1;s:2:\"ro\";i:2;s:3:\"ron\";}s:7:\"strings\";a:1:{s:8:\"continue\";s:9:\"Continuă\";}}s:5:\"ru_RU\";a:8:{s:8:\"language\";s:5:\"ru_RU\";s:7:\"version\";s:5:\"7.1.5\";s:7:\"updated\";s:19:\"2026-11-18 16:10:12\";s:12:\"english_name\";s:7:\"Russian\";s:11:\"native_name\";s:14:\"Русский\";s:7:\"package\";s:64:\"https://downloads.wordpress.org/translation/core/7.1.5/ru_RU.zip\";s:3:\"iso\";a:2:{i:1;s:2:\"ru\";i:2;s:3:\"rus\";}s:7:\"strings\";a:1:{s:8:\"continue\";s:20:\"Продолжить\";}}s:3:\"sah\";a:8:{s:8:\"language\";s:3:\"sah\";s:7:\"version\";s:5:\"4.7.2\";s:7:\"updated\";s:19:\"2017-01-21 02:06:41\";s:12:\"english_name\";s:5:\"Sakha\";s:11:\"native_name\";s:14:\"Сахалыы\";s:7:\"package\";s:62:\"https://downloads.wordpress.org/translation/core/4.7.2/sah.zip\";s:3:\"iso\";a:2:{i:2;s:3:\"sah\";i:3;s:3:\"sah\";}s:7:\"strings\";a:1:{s:8:\"continue\";s:12:\"Салҕаа\";}}s:3:\"snd\";a:8:{s:8:\"language\";s:3:\"snd\";s:7:\"version\";s:6:\"5.4.26\";s:7:\"updated\";s:19:\"2020-07-07 01:53:37\";s:12:\"english_name\";s:6:\"Sindhi\";s:11:\"native_name\";s:8:\"سنڌي\";s:7:\"package\";s:63:\"https://downloads.wordpress.org/translation/core/5.4.26/snd.zip\";s:3:\"iso\";a:3:{i:1;s:2:\"sd\";i:2;s:3:\"snd\";i:3;s:3:\"snd\";}s:7:\"strings\";a:1:{s:8:\"continue\";s:15:\"اڳتي هلو\";}}s:5:\"si_LK\";a:8:{s:8:\"language\";s:5:\"si_LK\";s:7:\"version\";s:5:\"4.7.2\";s:7:\"updated\";s:19:\"2016-11-12 06:00:52\";s:12:\"english_name\";s:7:\"Sinhala\";s:11:\"native_name\";s:15:\"සිංහල\";s:7:\"package\";s:64:\"https://downloads.wordpress.org/translation/core/4.7.2/si_LK.zip\";s:3:\"iso\";a:2:{i:1;s:2:\"si\";i:2;s:3:\"sin\";}s:7:\"strings\";a:1:{s:8:\"continue\";s:44:\"දිගටම කරගෙන යන්න\";}}s:5:\"sk_SK\";a:8:{s:8:\"language\";s:5:\"sk_SK\";s:7:\"version\";s:5:\"7.1.5\";s:7:\"updated\";s:19:\"2026-11-06 04:38:27\";s:12:\"english_name\";s:6:\"Slovak\";s:11:\"native_name\";s:11:\"Slovenčina\";s:7:\"package\";s:64:\"https://downloads.wordpress.org/translation/core/7.1.5/sk_SK.zip\";s:3:\"iso\";a:2:{i:1;s:2:\"sk\";i:2;s:3:\"slk\";}s:7:\"strings\";a:1:{s:8:\"continue\";s:12:\"Pokračovať\";}}s:3:\"skr\";a:8:{s:8:\"language\";s:3:\"skr\";s:7:\"version\";s:5:\"7.1.5\";s:7:\"updated\";s:19:\"2026-10-30 06:38:27\";s:12:\"english_name\";s:7:\"Saraiki\";s:11:\"native_name\";s:14:\"سرائیکی\";s:7:\"package\";s:62:\"https://downloads.wordpress.org/translation/core/7.1.5/skr.zip\";s:3:\"iso\";a:1:{i:3;s:3:\"skr\";}s:7:\"strings\";a:1:{s:8:\"continue\";s:17:\"جاری رکھو\";}}s:5:\"sl_SI\";a:8:{s:8:\"language\";s:5:\"sl_SI\";s:7:\"version\";s:5:\"7.1.5\";s:7:\"updated\";s:19:\"2026-10-19 10:42:17\";s:12:\"english_name\";s:9:\"Slovenian\";s:11:\"native_name\";s:13:\"Slovenščina\";s:7:\"package\";s:64:\"https://downloads.wordpress.org/translation/core/7.1.5/sl_SI.zip\";s:3:\"iso\";a:2:{i:1;s:2:\"sl\";i:2;s:3:\"slv\";}s:7:\"strings\";a:1:{s:8:\"continue\";s:8:\"Nadaljuj\";}}s:2:\"sq\";a:8:{s:8:\"language\";s:2:\"sq\";s:7:\"version\";s:5:\"7.1.5\";s:7:\"updated\";s:19:\"2026-11-02 10:21:09\";s:12:\"english_name\";s:8:\"Albanian\";s:11:\"native_name\";s:5:\"Shqip\";s:7:\"package\";s:61:\"https://downloads.wordpress.org/translation/core/7.1.5/sq.zip\";s:3:\"iso\";a:2:{i:1;s:2:\"sq\";i:2;s:3:\"sqi\";}s:7:\"strings\";a:1:{s:8:\"continue\";s:6:\"Vazhdo\";}}s:5:\"sr_RS\";a:8:{s:8:\"language\";s:5:\"sr_RS\";s:7:\"version\";s:5:\"7.1.5\";s:7:\"updated\";s:19:\"2026-11-18 23:19:45\";s:12:\"english_name\";s:7:\"Serbian\";s:11:\"native_name\";s:23:\"Српски језик\";s:7:\"package\";s:64:\"https://downloads.wordpress.org/translation/core/7.1.5/sr_RS.zip\";s:3:\"iso\";a:2:{i:1;s:2:\"sr\";i:2;s:3:\"srp\";}s:7:\"strings\";a:1:{s:8:\"continue\";s:14:\"Настави\";}}s:5:\"sv_SE\";a:8:{s:8:\"language\";s:5:\"sv_SE\";s:7:\"version\";s:5:\"7.1.5\";s:7:\"updated\";s:19:\"2026-11-18 20:10:13\";s:12:\"english_name\";s:7:\"Swedish\";s:11:\"native_name\";s:7:\"Svenska\";s:7:\"package\";s:64:\"https://downloads.wordpress.org/translation/core/7.1.5/sv_SE.zip\";s:3:\"iso\";a:2:{i:1;s:2:\"sv\";i:2;s:3:\"swe\";}s:7:\"strings\";a:1:{s:8:\"continue\";s:9:\"Fortsätt\";}}s:2:\"sw\";a:8:{s:8:\"language\";s:2:\"sw\";s:7:\"version\";s:6:\"6.9.12\";s:7:\"updated\";s:19:\"2026-02-21 11:17:30\";s:12:\"english_name\";s:7:\"Swahili\";s:11:\"native_name\";s:9:\"Kiswahili\";s:7:\"package\";s:62:\"https://downloads.wordpress.org/translation/core/6.9.12/sw.zip\";s:3:\"iso\";a:2:{i:1;s:2:\"sw\";i:2;s:3:\"swa\";}s:7:\"strings\";a:1:{s:8:\"continue\";s:7:\"Endelea\";}}s:3:\"szl\";a:8:{s:8:\"language\";s:3:\"szl\";s:7:\"version\";s:5:\"4.7.2\";s:7:\"updated\";s:19:\"2016-09-24 19:58:14\";s:12:\"english_name\";s:8:\"Silesian\";s:11:\"native_name\";s:17:\"Ślōnskŏ gŏdka\";s:7:\"package\";s:62:\"https://downloads.wordpress.org/translation/core/4.7.2/szl.zip\";s:3:\"iso\";a:1:{i:3;s:3:\"szl\";}s:7:\"strings\";a:1:{s:8:\"continue\";s:13:\"Kōntynuować\";}}s:5:\"ta_IN\";a:8:{s:8:\"language\";s:5:\"ta_IN\";s:7:\"version\";s:5:\"4.7.2\";s:7:\"updated\";s:19:\"2017-01-27 03:22:47\";s:12:\"english_name\";s:5:\"Tamil\";s:11:\"native_name\";s:15:\"தமிழ்\";s:7:\"package\";s:64:\"https://downloads.wordpress.org/translation/core/4.7.2/ta_IN.zip\";s:3:\"iso\";a:2:{i:1;s:2:\"ta\";i:2;s:3:\"tam\";}s:7:\"strings\";a:1:{s:8:\"continue\";s:24:\"தொடரவும்\";}}s:5:\"ta_LK\";a:8:{s:8:\"language\";s:5:\"ta_LK\";s:7:\"version\";s:6:\"4.2.39\";s:7:\"updated\";s:19:\"2015-12-03 01:07:44\";s:12:\"english_name\";s:17:\"Tamil (Sri Lanka)\";s:11:\"native_name\";s:15:\"தமிழ்\";s:7:\"package\";s:65:\"https://downloads.wordpress.org/translation/core/4.2.39/ta_LK.zip\";s:3:\"iso\";a:2:{i:1;s:2:\"ta\";i:2;s:3:\"tam\";}s:7:\"strings\";a:1:{s:8:\"continue\";s:18:\"தொடர்க\";}}s:2:\"te\";a:8:{s:8:\"language\";s:2:\"te\";s:7:\"version\";s:5:\"4.7.2\";s:7:\"updated\";s:19:\"2017-01-26 15:47:39\";s:12:\"english_name\";s:6:\"Telugu\";s:11:\"native_name\";s:18:\"తెలుగు\";s:7:\"package\";s:61:\"https://downloads.wordpress.org/translation/core/4.7.2/te.zip\";s:3:\"iso\";a:2:{i:1;s:2:\"te\";i:2;s:3:\"tel\";}s:7:\"strings\";a:1:{s:8:\"continue\";s:30:\"కొనసాగించు\";}}s:2:\"th\";a:8:{s:8:\"language\";s:2:\"th\";s:7:\"version\";s:6:\"5.8.20\";s:7:\"updated\";s:19:\"2022-06-08 04:30:30\";s:12:\"english_name\";s:4:\"Thai\";s:11:\"native_name\";s:9:\"ไทย\";s:7:\"package\";s:62:\"https://downloads.wordpress.org/translation/core/5.8.20/th.zip\";s:3:\"iso\";a:2:{i:1;s:2:\"th\";i:2;s:3:\"tha\";}s:7:\"strings\";a:1:{s:8:\"continue\";s:15:\"ต่อไป\";}}s:2:\"tl\";a:8:{s:8:\"language\";s:2:\"tl\";s:7:\"version\";s:5:\"7.1.5\";s:7:\"updated\";s:19:\"2026-11-11 14:33:37\";s:12:\"english_name\";s:7:\"Tagalog\";s:11:\"native_name\";s:7:\"Tagalog\";s:7:\"package\";s:61:\"https://downloads.wordpress.org/translation/core/7.1.5/tl.zip\";s:3:\"iso\";a:2:{i:1;s:2:\"tl\";i:2;s:3:\"tgl\";}s:7:\"strings\";a:1:{s:8:\"continue\";s:10:\"Magpatuloy\";}}s:5:\"tr_TR\";a:8:{s:8:\"language\";s:5:\"tr_TR\";s:7:\"version\";s:5:\"7.1.5\";s:7:\"updated\";s:19:\"2026-11-20 21:46:00\";s:12:\"english_name\";s:7:\"Turkish\";s:11:\"native_name\";s:8:\"Türkçe\";s:7:\"package\";s:64:\"https://downloads.wordpress.org/translation/core/7.1.5/tr_TR.zip\";s:3:\"iso\";a:2:{i:1;s:2:\"tr\";i:2;s:3:\"tur\";}s:7:\"strings\";a:1:{s:8:\"continue\";s:5:\"Devam\";}}s:5:\"tt_RU\";a:8:{s:8:\"language\";s:5:\"tt_RU\";s:7:\"version\";s:5:\"4.7.2\";s:7:\"updated\";s:19:\"2016-11-20 20:20:50\";s:12:\"english_name\";s:5:\"Tatar\";s:11:\"native_name\";s:19:\"Татар теле\";s:7:\"package\";s:64:\"https://downloads.wordpress.org/translation/core/4.7.2/tt_RU.zip\";s:3:\"iso\";a:2:{i:1;s:2:\"tt\";i:2;s:3:\"tat\";}s:7:\"strings\";a:1:{s:8:\"continue\";s:17:\"дәвам итү\";}}s:3:\"tah\";a:8:{s:8:\"language\";s:3:\"tah\";s:7:\"version\";s:5:\"4.7.2\";s:7:\"updated\";s:19:\"2016-03-06 18:39:39\";s:12:\"english_name\";s:8:\"Tahitian\";s:11:\"native_name\";s:10:\"Reo Tahiti\";s:7:\"package\";s:62:\"https://downloads.wordpress.org/translation/core/4.7.2/tah.zip\";s:3:\"iso\";a:3:{i:1;s:2:\"ty\";i:2;s:3:\"tah\";i:3;s:3:\"tah\";}s:7:\"strings\";a:1:{s:8:\"continue\";s:8:\"Continue\";}}s:5:\"ug_CN\";a:8:{s:8:\"language\";s:5:\"ug_CN\";s:7:\"version\";s:5:\"7.1.5\";s:7:\"updated\";s:19:\"2026-11-21 14:32:50\";s:12:\"english_name\";s:6:\"Uighur\";s:11:\"native_name\";s:16:\"ئۇيغۇرچە\";s:7:\"package\";s:64:\"https://downloads.wordpress.org/translation/core/7.1.5/ug_CN.zip\";s:3:\"iso\";a:2:{i:1;s:2:\"ug\";i:2;s:3:\"uig\";}s:7:\"strings\";a:1:{s:8:\"continue\";s:26:\"داۋاملاشتۇرۇش\";}}s:2:\"uk\";a:8:{s:8:\"language\";s:2:\"uk\";s:7:\"version\";s:5:\"7.0.9\";s:7:\"updated\";s:19:\"2026-11-13 08:55:10\";s:12:\"english_name\";s:9:\"Ukrainian\";s:11:\"native_name\";s:20:\"Українська\";s:7:\"package\";s:61:\"https://downloads.wordpress.org/translation/core/7.0.9/uk.zip\";s:3:\"iso\";a:2:{i:1;s:2:\"uk\";i:2;s:3:\"ukr\";}s:7:\"strings\";a:1:{s:8:\"continue\";s:20:\"Продовжити\";}}s:2:\"ur\";a:8:{s:8:\"language\";s:2:\"ur\";s:7:\"version\";s:6:\"5.4.26\";s:7:\"updated\";s:19:\"2020-04-09 11:17:33\";s:12:\"english_name\";s:4:\"Urdu\";s:11:\"native_name\";s:8:\"اردو\";s:7:\"package\";s:62:\"https://downloads.wordpress.org/translation/core/5.4.26/ur.zip\";s:3:\"iso\";a:2:{i:1;s:2:\"ur\";i:2;s:3:\"urd\";}s:7:\"strings\";a:1:{s:8:\"continue\";s:19:\"جاری رکھیں\";}}s:5:\"uz_UZ\";a:8:{s:8:\"language\";s:5:\"uz_UZ\";s:7:\"version\";s:8:\"5.8-beta\";s:7:\"updated\";s:19:\"2021-02-28 12:02:22\";s:12:\"english_name\";s:5:\"Uzbek\";s:11:\"native_name\";s:11:\"O‘zbekcha\";s:7:\"package\";s:67:\"https://downloads.wordpress.org/translation/core/5.8-beta/uz_UZ.zip\";s:3:\"iso\";a:2:{i:1;s:2:\"uz\";i:2;s:3:\"uzb\";}s:7:\"strings\";a:1:{s:8:\"continue\";s:11:\"Davom etish\";}}s:2:\"vi\";a:8:{s:8:\"language\";s:2:\"vi\";s:7:\"version\";s:5:\"7.1.5\";s:7:\"updated\";s:19:\"2026-10-04 12:24:03\";s:12:\"english_name\";s:10:\"Vietnamese\";s:11:\"native_name\";s:14:\"Tiếng Việt\";s:7:\"package\";s:61:\"https://downloads.wordpress.org/translation/core/7.1.5/vi.zip\";s:3:\"iso\";a:2:{i:1;s:2:\"vi\";i:2;s:3:\"vie\";}s:7:\"strings\";a:1:{s:8:\"continue\";s:12:\"Tiếp tục\";}}s:3:\"yor\";a:8:{s:8:\"language\";s:3:\"yor\";s:7:\"version\";s:5:\"7.1.5\";s:7:\"updated\";s:19:\"2026-10-10 18:10:05\";s:12:\"english_name\";s:6:\"Yoruba\";s:11:\"native_name\";s:8:\"Yorùbá\";s:7:\"package\";s:62:\"https://downloads.wordpress.org/translation/core/7.1.5/yor.zip\";s:3:\"iso\";a:3:{i:1;s:2:\"yo\";i:2;s:3:\"yor\";i:3;s:3:\"yor\";}s:7:\"strings\";a:1:{s:8:\"continue\";s:18:\"Tẹ̀síwájú si\";}}s:5:\"zh_CN\";a:8:{s:8:\"language\";s:5:\"zh_CN\";s:7:\"version\";s:5:\"7.1.5\";s:7:\"updated\";s:19:\"2026-11-17 10:00:57\";s:12:\"english_name\";s:15:\"Chinese (China)\";s:11:\"native_name\";s:12:\"简体中文\";s:7:\"package\";s:64:\"https://downloads.wordpress.org/translation/core/7.1.5/zh_CN.zip\";s:3:\"iso\";a:2:{i:1;s:2:\"zh\";i:2;s:3:\"zho\";}s:7:\"strings\";a:1:{s:8:\"continue\";s:6:\"继续\";}}s:5:\"zh_HK\";a:8:{s:8:\"language\";s:5:\"zh_HK\";s:7:\"version\";s:6:\"6.2.16\";s:7:\"updated\";s:19:\"2022-07-15 15:25:03\";s:12:\"english_name\";s:19:\"Chinese (Hong Kong)\";s:11:\"native_name\";s:12:\"香港中文\";s:7:\"package\";s:65:\"https://downloads.wordpress.org/translation/core/6.2.16/zh_HK.zip\";s:3:\"iso\";a:2:{i:1;s:2:\"zh\";i:2;s:3:\"zho\";}s:7:\"strings\";a:1:{s:8:\"continue\";s:6:\"繼續\";}}s:5:\"zh_TW\";a:8:{s:8:\"language\";s:5:\"zh_TW\";s:7:\"version\";s:5:\"7.1.5\";s:7:\"updated\";s:19:\"2026-11-07 16:47:28\";s:12:\"english_name\";s:16:\"Chinese (Taiwan)\";s:11:\"native_name\";s:12:\"繁體中文\";s:7:\"package\";s:64:\"https://downloads.wordpress.org/translation/core/7.1.5/zh_TW.zip\";s:3:\"iso\";a:2:{i:1;s:2:\"zh\";i:2;s:3:\"zho\";}s:7:\"strings\";a:1:{s:8:\"continue\";s:6:\"繼續\";}}}','off'),
(857,'_site_transient_timeout_theme_roots','1795966249','off'),
(858,'_site_transient_theme_roots','a:5:{s:13:\"elite-fitness\";s:7:\"/themes\";s:16:\"twentytwentyfive\";s:7:\"/themes\";s:16:\"twentytwentyfour\";s:7:\"/themes\";s:17:\"twentytwentythree\";s:7:\"/themes\";s:15:\"twentytwentytwo\";s:7:\"/themes\";}','off'),
(859,'_site_transient_timeout_wp_theme_files_patterns-c11d5f0772b02efbcf7d405f1c6c4f2c','1795967925','off'),
(860,'_site_transient_wp_theme_files_patterns-c11d5f0772b02efbcf7d405f1c6c4f2c','a:2:{s:7:\"version\";s:5:\"1.1.8\";s:8:\"patterns\";a:0:{}}','off');
/*!40000 ALTER TABLE `wp_options` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `wp_postmeta`
--

DROP TABLE IF EXISTS `wp_postmeta`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8mb4 */;
CREATE TABLE `wp_postmeta` (
  `meta_id` bigint(20) unsigned NOT NULL AUTO_INCREMENT,
  `post_id` bigint(20) unsigned NOT NULL DEFAULT 0,
  `meta_key` varchar(255) DEFAULT NULL,
  `meta_value` longtext DEFAULT NULL,
  PRIMARY KEY (`meta_id`),
  KEY `post_id` (`post_id`),
  KEY `meta_key` (`meta_key`(191))
) ENGINE=InnoDB AUTO_INCREMENT=10199 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_520_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `wp_postmeta`
--

LOCK TABLES `wp_postmeta` WRITE;
/*!40000 ALTER TABLE `wp_postmeta` DISABLE KEYS */;
INSERT INTO `wp_postmeta` VALUES
(1,2,'_wp_page_template','default'),
(2,3,'_wp_page_template','page.php'),
(3,7,'_wp_page_template','front-page.php'),
(4,8,'_wp_page_template','page-about.php'),
(5,9,'_wp_page_template','archive-ef_trainer.php'),
(6,10,'_wp_page_template','page-individual.php'),
(7,11,'_wp_page_template','archive-ef_class.php'),
(8,12,'_wp_page_template','archive-ef_package.php'),
(9,13,'_wp_page_template','archive-ef_program.php'),
(10,14,'_wp_page_template','page-trainer-detail.php'),
(11,15,'_wp_page_template','page-booking.php'),
(12,16,'_wp_page_template','archive-ef_facility.php'),
(13,17,'_wp_page_template','page-rental.php'),
(14,18,'_wp_page_template','page-membership.php'),
(15,19,'_wp_page_template','page-contact.php'),
(16,20,'_wp_page_template','archive-ef_faq.php'),
(17,22,'_menu_item_type','custom'),
(18,22,'_menu_item_menu_item_parent','0'),
(19,22,'_menu_item_object_id','22'),
(20,22,'_menu_item_object','custom'),
(21,22,'_menu_item_target',''),
(22,22,'_menu_item_classes','a:1:{i:0;s:0:\"\";}'),
(23,22,'_menu_item_xfn',''),
(24,22,'_menu_item_url','http://localhost/PROJE/'),
(25,23,'_menu_item_type','custom'),
(26,23,'_menu_item_menu_item_parent','0'),
(27,23,'_menu_item_object_id','23'),
(28,23,'_menu_item_object','custom'),
(29,23,'_menu_item_target',''),
(30,23,'_menu_item_classes','a:1:{i:0;s:0:\"\";}'),
(31,23,'_menu_item_xfn',''),
(32,23,'_menu_item_url','http://localhost/PROJE/hakkimizda/'),
(33,24,'_menu_item_type','custom'),
(34,24,'_menu_item_menu_item_parent','0'),
(35,24,'_menu_item_object_id','24'),
(36,24,'_menu_item_object','custom'),
(37,24,'_menu_item_target',''),
(38,24,'_menu_item_classes','a:1:{i:0;s:0:\"\";}'),
(39,24,'_menu_item_xfn',''),
(40,24,'_menu_item_url','http://localhost/PROJE/pt-antrenorlerimiz/'),
(41,25,'_menu_item_type','custom'),
(42,25,'_menu_item_menu_item_parent','0'),
(43,25,'_menu_item_object_id','25'),
(44,25,'_menu_item_object','custom'),
(45,25,'_menu_item_target',''),
(46,25,'_menu_item_classes','a:1:{i:0;s:0:\"\";}'),
(47,25,'_menu_item_xfn',''),
(48,25,'_menu_item_url','http://localhost/PROJE/bireysel-antrenman/'),
(49,26,'_menu_item_type','custom'),
(50,26,'_menu_item_menu_item_parent','0'),
(51,26,'_menu_item_object_id','26'),
(52,26,'_menu_item_object','custom'),
(53,26,'_menu_item_target',''),
(54,26,'_menu_item_classes','a:1:{i:0;s:0:\"\";}'),
(55,26,'_menu_item_xfn',''),
(56,26,'_menu_item_url','http://localhost/PROJE/grup-antrenmanlari/'),
(57,27,'_menu_item_type','custom'),
(58,27,'_menu_item_menu_item_parent','0'),
(59,27,'_menu_item_object_id','27'),
(60,27,'_menu_item_object','custom'),
(61,27,'_menu_item_target',''),
(62,27,'_menu_item_classes','a:1:{i:0;s:0:\"\";}'),
(63,27,'_menu_item_xfn',''),
(64,27,'_menu_item_url','http://localhost/PROJE/pt-paketleri-ve-fiyatlar/'),
(65,28,'_menu_item_type','custom'),
(66,28,'_menu_item_menu_item_parent','0'),
(67,28,'_menu_item_object_id','28'),
(68,28,'_menu_item_object','custom'),
(69,28,'_menu_item_target',''),
(70,28,'_menu_item_classes','a:1:{i:0;s:0:\"\";}'),
(71,28,'_menu_item_xfn',''),
(72,28,'_menu_item_url','http://localhost/PROJE/online-randevu/'),
(73,29,'_menu_item_type','custom'),
(74,29,'_menu_item_menu_item_parent','0'),
(75,29,'_menu_item_object_id','29'),
(76,29,'_menu_item_object','custom'),
(77,29,'_menu_item_target',''),
(78,29,'_menu_item_classes','a:1:{i:0;s:0:\"\";}'),
(79,29,'_menu_item_xfn',''),
(80,29,'_menu_item_url','http://localhost/PROJE/antrenman-programlari/'),
(81,30,'_menu_item_type','custom'),
(82,30,'_menu_item_menu_item_parent','0'),
(83,30,'_menu_item_object_id','30'),
(84,30,'_menu_item_object','custom'),
(85,30,'_menu_item_target',''),
(86,30,'_menu_item_classes','a:1:{i:0;s:0:\"\";}'),
(87,30,'_menu_item_xfn',''),
(88,30,'_menu_item_url','http://localhost/PROJE/salonlarimiz/'),
(89,31,'_menu_item_type','custom'),
(90,31,'_menu_item_menu_item_parent','0'),
(91,31,'_menu_item_object_id','31'),
(92,31,'_menu_item_object','custom'),
(93,31,'_menu_item_target',''),
(94,31,'_menu_item_classes','a:1:{i:0;s:0:\"\";}'),
(95,31,'_menu_item_xfn',''),
(96,31,'_menu_item_url','http://localhost/PROJE/salon-kiralama/'),
(97,32,'_menu_item_type','custom'),
(98,32,'_menu_item_menu_item_parent','0'),
(99,32,'_menu_item_object_id','32'),
(100,32,'_menu_item_object','custom'),
(101,32,'_menu_item_target',''),
(102,32,'_menu_item_classes','a:1:{i:0;s:0:\"\";}'),
(103,32,'_menu_item_xfn',''),
(104,32,'_menu_item_url','http://localhost/PROJE/uyelik-islemleri/'),
(105,33,'_menu_item_type','custom'),
(106,33,'_menu_item_menu_item_parent','0'),
(107,33,'_menu_item_object_id','33'),
(108,33,'_menu_item_object','custom'),
(109,33,'_menu_item_target',''),
(110,33,'_menu_item_classes','a:1:{i:0;s:0:\"\";}'),
(111,33,'_menu_item_xfn',''),
(112,33,'_menu_item_url','http://localhost/PROJE/iletisim/'),
(113,34,'_menu_item_type','custom'),
(114,34,'_menu_item_menu_item_parent','0'),
(115,34,'_menu_item_object_id','34'),
(116,34,'_menu_item_object','custom'),
(117,34,'_menu_item_target',''),
(118,34,'_menu_item_classes','a:1:{i:0;s:0:\"\";}'),
(119,34,'_menu_item_xfn',''),
(120,34,'_menu_item_url','http://localhost/PROJE/sss/'),
(121,35,'_menu_item_type','custom'),
(122,35,'_menu_item_menu_item_parent','0'),
(123,35,'_menu_item_object_id','35'),
(124,35,'_menu_item_object','custom'),
(125,35,'_menu_item_target',''),
(126,35,'_menu_item_classes','a:1:{i:0;s:0:\"\";}'),
(127,35,'_menu_item_xfn',''),
(128,35,'_menu_item_url','http://localhost/PROJE/gizlilik-politikasi/'),
(749,132,'_wp_attached_file','elite-fitness/hero-gym.jpg'),
(750,132,'_wp_attachment_metadata','a:6:{s:5:\"width\";i:1400;s:6:\"height\";i:933;s:4:\"file\";s:26:\"elite-fitness/hero-gym.jpg\";s:8:\"filesize\";i:227233;s:5:\"sizes\";a:0:{}s:10:\"image_meta\";a:13:{s:8:\"aperture\";s:1:\"0\";s:6:\"credit\";s:0:\"\";s:6:\"camera\";s:0:\"\";s:7:\"caption\";s:0:\"\";s:17:\"created_timestamp\";s:1:\"0\";s:9:\"copyright\";s:0:\"\";s:12:\"focal_length\";s:1:\"0\";s:3:\"iso\";s:1:\"0\";s:13:\"shutter_speed\";s:1:\"0\";s:5:\"title\";s:0:\"\";s:11:\"orientation\";s:1:\"0\";s:8:\"keywords\";a:0:{}s:3:\"alt\";s:0:\"\";}}'),
(751,133,'_wp_attached_file','elite-fitness/gym-interior.jpg'),
(752,133,'_wp_attachment_metadata','a:6:{s:5:\"width\";i:1400;s:6:\"height\";i:1049;s:4:\"file\";s:30:\"elite-fitness/gym-interior.jpg\";s:8:\"filesize\";i:254239;s:5:\"sizes\";a:0:{}s:10:\"image_meta\";a:13:{s:8:\"aperture\";s:1:\"0\";s:6:\"credit\";s:0:\"\";s:6:\"camera\";s:0:\"\";s:7:\"caption\";s:0:\"\";s:17:\"created_timestamp\";s:1:\"0\";s:9:\"copyright\";s:0:\"\";s:12:\"focal_length\";s:1:\"0\";s:3:\"iso\";s:1:\"0\";s:13:\"shutter_speed\";s:1:\"0\";s:5:\"title\";s:0:\"\";s:11:\"orientation\";s:1:\"0\";s:8:\"keywords\";a:0:{}s:3:\"alt\";s:0:\"\";}}'),
(753,134,'_wp_attached_file','elite-fitness/gym-equipment.jpg'),
(754,134,'_wp_attachment_metadata','a:6:{s:5:\"width\";i:1400;s:6:\"height\";i:933;s:4:\"file\";s:31:\"elite-fitness/gym-equipment.jpg\";s:8:\"filesize\";i:226871;s:5:\"sizes\";a:0:{}s:10:\"image_meta\";a:13:{s:8:\"aperture\";s:1:\"0\";s:6:\"credit\";s:0:\"\";s:6:\"camera\";s:0:\"\";s:7:\"caption\";s:0:\"\";s:17:\"created_timestamp\";s:1:\"0\";s:9:\"copyright\";s:0:\"\";s:12:\"focal_length\";s:1:\"0\";s:3:\"iso\";s:1:\"0\";s:13:\"shutter_speed\";s:1:\"0\";s:5:\"title\";s:0:\"\";s:11:\"orientation\";s:1:\"0\";s:8:\"keywords\";a:0:{}s:3:\"alt\";s:0:\"\";}}'),
(755,135,'_wp_attached_file','elite-fitness/gym-training.jpg'),
(756,135,'_wp_attachment_metadata','a:6:{s:5:\"width\";i:1400;s:6:\"height\";i:933;s:4:\"file\";s:30:\"elite-fitness/gym-training.jpg\";s:8:\"filesize\";i:331496;s:5:\"sizes\";a:0:{}s:10:\"image_meta\";a:13:{s:8:\"aperture\";s:1:\"0\";s:6:\"credit\";s:0:\"\";s:6:\"camera\";s:0:\"\";s:7:\"caption\";s:0:\"\";s:17:\"created_timestamp\";s:1:\"0\";s:9:\"copyright\";s:0:\"\";s:12:\"focal_length\";s:1:\"0\";s:3:\"iso\";s:1:\"0\";s:13:\"shutter_speed\";s:1:\"0\";s:5:\"title\";s:0:\"\";s:11:\"orientation\";s:1:\"0\";s:8:\"keywords\";a:0:{}s:3:\"alt\";s:0:\"\";}}'),
(757,136,'_wp_attached_file','elite-fitness/weights.jpg'),
(758,136,'_wp_attachment_metadata','a:6:{s:5:\"width\";i:1400;s:6:\"height\";i:933;s:4:\"file\";s:25:\"elite-fitness/weights.jpg\";s:8:\"filesize\";i:160140;s:5:\"sizes\";a:0:{}s:10:\"image_meta\";a:13:{s:8:\"aperture\";s:1:\"0\";s:6:\"credit\";s:0:\"\";s:6:\"camera\";s:0:\"\";s:7:\"caption\";s:0:\"\";s:17:\"created_timestamp\";s:1:\"0\";s:9:\"copyright\";s:0:\"\";s:12:\"focal_length\";s:1:\"0\";s:3:\"iso\";s:1:\"0\";s:13:\"shutter_speed\";s:1:\"0\";s:5:\"title\";s:0:\"\";s:11:\"orientation\";s:1:\"0\";s:8:\"keywords\";a:0:{}s:3:\"alt\";s:0:\"\";}}'),
(759,137,'_wp_attached_file','elite-fitness/fitness-studio.jpg'),
(760,137,'_wp_attachment_metadata','a:6:{s:5:\"width\";i:1400;s:6:\"height\";i:2100;s:4:\"file\";s:32:\"elite-fitness/fitness-studio.jpg\";s:8:\"filesize\";i:736259;s:5:\"sizes\";a:0:{}s:10:\"image_meta\";a:13:{s:8:\"aperture\";s:1:\"0\";s:6:\"credit\";s:0:\"\";s:6:\"camera\";s:0:\"\";s:7:\"caption\";s:0:\"\";s:17:\"created_timestamp\";s:1:\"0\";s:9:\"copyright\";s:0:\"\";s:12:\"focal_length\";s:1:\"0\";s:3:\"iso\";s:1:\"0\";s:13:\"shutter_speed\";s:1:\"0\";s:5:\"title\";s:0:\"\";s:11:\"orientation\";s:1:\"0\";s:8:\"keywords\";a:0:{}s:3:\"alt\";s:0:\"\";}}'),
(761,138,'_wp_attached_file','elite-fitness/workout.jpg'),
(762,138,'_wp_attachment_metadata','a:6:{s:5:\"width\";i:1400;s:6:\"height\";i:2027;s:4:\"file\";s:25:\"elite-fitness/workout.jpg\";s:8:\"filesize\";i:450709;s:5:\"sizes\";a:0:{}s:10:\"image_meta\";a:13:{s:8:\"aperture\";s:1:\"0\";s:6:\"credit\";s:0:\"\";s:6:\"camera\";s:0:\"\";s:7:\"caption\";s:0:\"\";s:17:\"created_timestamp\";s:1:\"0\";s:9:\"copyright\";s:0:\"\";s:12:\"focal_length\";s:1:\"0\";s:3:\"iso\";s:1:\"0\";s:13:\"shutter_speed\";s:1:\"0\";s:5:\"title\";s:0:\"\";s:11:\"orientation\";s:1:\"0\";s:8:\"keywords\";a:0:{}s:3:\"alt\";s:0:\"\";}}'),
(763,139,'_wp_attached_file','elite-fitness/hiit.jpg'),
(764,139,'_wp_attachment_metadata','a:6:{s:5:\"width\";i:1400;s:6:\"height\";i:788;s:4:\"file\";s:22:\"elite-fitness/hiit.jpg\";s:8:\"filesize\";i:147511;s:5:\"sizes\";a:0:{}s:10:\"image_meta\";a:13:{s:8:\"aperture\";s:1:\"0\";s:6:\"credit\";s:0:\"\";s:6:\"camera\";s:0:\"\";s:7:\"caption\";s:0:\"\";s:17:\"created_timestamp\";s:1:\"0\";s:9:\"copyright\";s:0:\"\";s:12:\"focal_length\";s:1:\"0\";s:3:\"iso\";s:1:\"0\";s:13:\"shutter_speed\";s:1:\"0\";s:5:\"title\";s:0:\"\";s:11:\"orientation\";s:1:\"0\";s:8:\"keywords\";a:0:{}s:3:\"alt\";s:0:\"\";}}'),
(765,140,'_wp_attached_file','elite-fitness/pilates.jpg'),
(766,140,'_wp_attachment_metadata','a:6:{s:5:\"width\";i:1400;s:6:\"height\";i:935;s:4:\"file\";s:25:\"elite-fitness/pilates.jpg\";s:8:\"filesize\";i:249774;s:5:\"sizes\";a:0:{}s:10:\"image_meta\";a:13:{s:8:\"aperture\";s:1:\"0\";s:6:\"credit\";s:0:\"\";s:6:\"camera\";s:0:\"\";s:7:\"caption\";s:0:\"\";s:17:\"created_timestamp\";s:1:\"0\";s:9:\"copyright\";s:0:\"\";s:12:\"focal_length\";s:1:\"0\";s:3:\"iso\";s:1:\"0\";s:13:\"shutter_speed\";s:1:\"0\";s:5:\"title\";s:0:\"\";s:11:\"orientation\";s:1:\"0\";s:8:\"keywords\";a:0:{}s:3:\"alt\";s:0:\"\";}}'),
(767,141,'_wp_attached_file','elite-fitness/yoga.jpg'),
(768,141,'_wp_attachment_metadata','a:6:{s:5:\"width\";i:1400;s:6:\"height\";i:933;s:4:\"file\";s:22:\"elite-fitness/yoga.jpg\";s:8:\"filesize\";i:155799;s:5:\"sizes\";a:0:{}s:10:\"image_meta\";a:13:{s:8:\"aperture\";s:1:\"0\";s:6:\"credit\";s:0:\"\";s:6:\"camera\";s:0:\"\";s:7:\"caption\";s:0:\"\";s:17:\"created_timestamp\";s:1:\"0\";s:9:\"copyright\";s:0:\"\";s:12:\"focal_length\";s:1:\"0\";s:3:\"iso\";s:1:\"0\";s:13:\"shutter_speed\";s:1:\"0\";s:5:\"title\";s:0:\"\";s:11:\"orientation\";s:1:\"0\";s:8:\"keywords\";a:0:{}s:3:\"alt\";s:0:\"\";}}'),
(769,142,'_wp_attached_file','elite-fitness/yoga-2.jpg'),
(770,142,'_wp_attachment_metadata','a:6:{s:5:\"width\";i:1400;s:6:\"height\";i:1120;s:4:\"file\";s:24:\"elite-fitness/yoga-2.jpg\";s:8:\"filesize\";i:175502;s:5:\"sizes\";a:0:{}s:10:\"image_meta\";a:13:{s:8:\"aperture\";s:1:\"0\";s:6:\"credit\";s:0:\"\";s:6:\"camera\";s:0:\"\";s:7:\"caption\";s:0:\"\";s:17:\"created_timestamp\";s:1:\"0\";s:9:\"copyright\";s:0:\"\";s:12:\"focal_length\";s:1:\"0\";s:3:\"iso\";s:1:\"0\";s:13:\"shutter_speed\";s:1:\"0\";s:5:\"title\";s:0:\"\";s:11:\"orientation\";s:1:\"0\";s:8:\"keywords\";a:0:{}s:3:\"alt\";s:0:\"\";}}'),
(771,143,'_wp_attached_file','elite-fitness/functional.jpg'),
(772,143,'_wp_attachment_metadata','a:6:{s:5:\"width\";i:1400;s:6:\"height\";i:933;s:4:\"file\";s:28:\"elite-fitness/functional.jpg\";s:8:\"filesize\";i:319234;s:5:\"sizes\";a:0:{}s:10:\"image_meta\";a:13:{s:8:\"aperture\";s:1:\"0\";s:6:\"credit\";s:0:\"\";s:6:\"camera\";s:0:\"\";s:7:\"caption\";s:0:\"\";s:17:\"created_timestamp\";s:1:\"0\";s:9:\"copyright\";s:0:\"\";s:12:\"focal_length\";s:1:\"0\";s:3:\"iso\";s:1:\"0\";s:13:\"shutter_speed\";s:1:\"0\";s:5:\"title\";s:0:\"\";s:11:\"orientation\";s:1:\"0\";s:8:\"keywords\";a:0:{}s:3:\"alt\";s:0:\"\";}}'),
(773,144,'_wp_attached_file','elite-fitness/spinning.jpg'),
(774,144,'_wp_attachment_metadata','a:6:{s:5:\"width\";i:1400;s:6:\"height\";i:935;s:4:\"file\";s:26:\"elite-fitness/spinning.jpg\";s:8:\"filesize\";i:212985;s:5:\"sizes\";a:0:{}s:10:\"image_meta\";a:13:{s:8:\"aperture\";s:1:\"0\";s:6:\"credit\";s:0:\"\";s:6:\"camera\";s:0:\"\";s:7:\"caption\";s:0:\"\";s:17:\"created_timestamp\";s:1:\"0\";s:9:\"copyright\";s:0:\"\";s:12:\"focal_length\";s:1:\"0\";s:3:\"iso\";s:1:\"0\";s:13:\"shutter_speed\";s:1:\"0\";s:5:\"title\";s:0:\"\";s:11:\"orientation\";s:1:\"0\";s:8:\"keywords\";a:0:{}s:3:\"alt\";s:0:\"\";}}'),
(775,145,'_wp_attached_file','elite-fitness/strength.jpg'),
(776,145,'_wp_attachment_metadata','a:6:{s:5:\"width\";i:1400;s:6:\"height\";i:933;s:4:\"file\";s:26:\"elite-fitness/strength.jpg\";s:8:\"filesize\";i:148071;s:5:\"sizes\";a:0:{}s:10:\"image_meta\";a:13:{s:8:\"aperture\";s:1:\"0\";s:6:\"credit\";s:0:\"\";s:6:\"camera\";s:0:\"\";s:7:\"caption\";s:0:\"\";s:17:\"created_timestamp\";s:1:\"0\";s:9:\"copyright\";s:0:\"\";s:12:\"focal_length\";s:1:\"0\";s:3:\"iso\";s:1:\"0\";s:13:\"shutter_speed\";s:1:\"0\";s:5:\"title\";s:0:\"\";s:11:\"orientation\";s:1:\"0\";s:8:\"keywords\";a:0:{}s:3:\"alt\";s:0:\"\";}}'),
(777,146,'_wp_attached_file','elite-fitness/pilates-2.jpg'),
(778,146,'_wp_attachment_metadata','a:6:{s:5:\"width\";i:1400;s:6:\"height\";i:933;s:4:\"file\";s:27:\"elite-fitness/pilates-2.jpg\";s:8:\"filesize\";i:141860;s:5:\"sizes\";a:0:{}s:10:\"image_meta\";a:13:{s:8:\"aperture\";s:1:\"0\";s:6:\"credit\";s:0:\"\";s:6:\"camera\";s:0:\"\";s:7:\"caption\";s:0:\"\";s:17:\"created_timestamp\";s:1:\"0\";s:9:\"copyright\";s:0:\"\";s:12:\"focal_length\";s:1:\"0\";s:3:\"iso\";s:1:\"0\";s:13:\"shutter_speed\";s:1:\"0\";s:5:\"title\";s:0:\"\";s:11:\"orientation\";s:1:\"0\";s:8:\"keywords\";a:0:{}s:3:\"alt\";s:0:\"\";}}'),
(779,147,'_wp_attached_file','elite-fitness/antrenor-1.jpg'),
(780,147,'_wp_attachment_metadata','a:6:{s:5:\"width\";i:800;s:6:\"height\";i:1200;s:4:\"file\";s:28:\"elite-fitness/antrenor-1.jpg\";s:8:\"filesize\";i:138057;s:5:\"sizes\";a:0:{}s:10:\"image_meta\";a:13:{s:8:\"aperture\";s:1:\"0\";s:6:\"credit\";s:0:\"\";s:6:\"camera\";s:0:\"\";s:7:\"caption\";s:0:\"\";s:17:\"created_timestamp\";s:1:\"0\";s:9:\"copyright\";s:0:\"\";s:12:\"focal_length\";s:1:\"0\";s:3:\"iso\";s:1:\"0\";s:13:\"shutter_speed\";s:1:\"0\";s:5:\"title\";s:0:\"\";s:11:\"orientation\";s:1:\"0\";s:8:\"keywords\";a:0:{}s:3:\"alt\";s:0:\"\";}}'),
(781,148,'_wp_attached_file','elite-fitness/antrenor-2.jpg'),
(782,148,'_wp_attachment_metadata','a:6:{s:5:\"width\";i:800;s:6:\"height\";i:533;s:4:\"file\";s:28:\"elite-fitness/antrenor-2.jpg\";s:8:\"filesize\";i:63338;s:5:\"sizes\";a:0:{}s:10:\"image_meta\";a:13:{s:8:\"aperture\";s:1:\"0\";s:6:\"credit\";s:0:\"\";s:6:\"camera\";s:0:\"\";s:7:\"caption\";s:0:\"\";s:17:\"created_timestamp\";s:1:\"0\";s:9:\"copyright\";s:0:\"\";s:12:\"focal_length\";s:1:\"0\";s:3:\"iso\";s:1:\"0\";s:13:\"shutter_speed\";s:1:\"0\";s:5:\"title\";s:0:\"\";s:11:\"orientation\";s:1:\"0\";s:8:\"keywords\";a:0:{}s:3:\"alt\";s:0:\"\";}}'),
(783,149,'_wp_attached_file','elite-fitness/antrenor-3.jpg'),
(784,149,'_wp_attachment_metadata','a:6:{s:5:\"width\";i:800;s:6:\"height\";i:1200;s:4:\"file\";s:28:\"elite-fitness/antrenor-3.jpg\";s:8:\"filesize\";i:169294;s:5:\"sizes\";a:0:{}s:10:\"image_meta\";a:13:{s:8:\"aperture\";s:1:\"0\";s:6:\"credit\";s:0:\"\";s:6:\"camera\";s:0:\"\";s:7:\"caption\";s:0:\"\";s:17:\"created_timestamp\";s:1:\"0\";s:9:\"copyright\";s:0:\"\";s:12:\"focal_length\";s:1:\"0\";s:3:\"iso\";s:1:\"0\";s:13:\"shutter_speed\";s:1:\"0\";s:5:\"title\";s:0:\"\";s:11:\"orientation\";s:1:\"0\";s:8:\"keywords\";a:0:{}s:3:\"alt\";s:0:\"\";}}'),
(785,150,'_wp_attached_file','elite-fitness/antrenor-4.jpg'),
(786,150,'_wp_attachment_metadata','a:6:{s:5:\"width\";i:800;s:6:\"height\";i:1199;s:4:\"file\";s:28:\"elite-fitness/antrenor-4.jpg\";s:8:\"filesize\";i:172313;s:5:\"sizes\";a:0:{}s:10:\"image_meta\";a:13:{s:8:\"aperture\";s:1:\"0\";s:6:\"credit\";s:0:\"\";s:6:\"camera\";s:0:\"\";s:7:\"caption\";s:0:\"\";s:17:\"created_timestamp\";s:1:\"0\";s:9:\"copyright\";s:0:\"\";s:12:\"focal_length\";s:1:\"0\";s:3:\"iso\";s:1:\"0\";s:13:\"shutter_speed\";s:1:\"0\";s:5:\"title\";s:0:\"\";s:11:\"orientation\";s:1:\"0\";s:8:\"keywords\";a:0:{}s:3:\"alt\";s:0:\"\";}}'),
(787,151,'_wp_attached_file','elite-fitness/antrenor-5.jpg'),
(788,151,'_wp_attachment_metadata','a:6:{s:5:\"width\";i:800;s:6:\"height\";i:1200;s:4:\"file\";s:28:\"elite-fitness/antrenor-5.jpg\";s:8:\"filesize\";i:100022;s:5:\"sizes\";a:0:{}s:10:\"image_meta\";a:13:{s:8:\"aperture\";s:1:\"0\";s:6:\"credit\";s:0:\"\";s:6:\"camera\";s:0:\"\";s:7:\"caption\";s:0:\"\";s:17:\"created_timestamp\";s:1:\"0\";s:9:\"copyright\";s:0:\"\";s:12:\"focal_length\";s:1:\"0\";s:3:\"iso\";s:1:\"0\";s:13:\"shutter_speed\";s:1:\"0\";s:5:\"title\";s:0:\"\";s:11:\"orientation\";s:1:\"0\";s:8:\"keywords\";a:0:{}s:3:\"alt\";s:0:\"\";}}'),
(789,152,'_wp_attached_file','elite-fitness/antrenor-6.jpg'),
(790,152,'_wp_attachment_metadata','a:6:{s:5:\"width\";i:800;s:6:\"height\";i:1200;s:4:\"file\";s:28:\"elite-fitness/antrenor-6.jpg\";s:8:\"filesize\";i:159386;s:5:\"sizes\";a:0:{}s:10:\"image_meta\";a:13:{s:8:\"aperture\";s:1:\"0\";s:6:\"credit\";s:0:\"\";s:6:\"camera\";s:0:\"\";s:7:\"caption\";s:0:\"\";s:17:\"created_timestamp\";s:1:\"0\";s:9:\"copyright\";s:0:\"\";s:12:\"focal_length\";s:1:\"0\";s:3:\"iso\";s:1:\"0\";s:13:\"shutter_speed\";s:1:\"0\";s:5:\"title\";s:0:\"\";s:11:\"orientation\";s:1:\"0\";s:8:\"keywords\";a:0:{}s:3:\"alt\";s:0:\"\";}}'),
(791,153,'_wp_attached_file','elite-fitness/antrenor-7.jpg'),
(792,153,'_wp_attachment_metadata','a:6:{s:5:\"width\";i:800;s:6:\"height\";i:1200;s:4:\"file\";s:28:\"elite-fitness/antrenor-7.jpg\";s:8:\"filesize\";i:101098;s:5:\"sizes\";a:0:{}s:10:\"image_meta\";a:13:{s:8:\"aperture\";s:1:\"0\";s:6:\"credit\";s:0:\"\";s:6:\"camera\";s:0:\"\";s:7:\"caption\";s:0:\"\";s:17:\"created_timestamp\";s:1:\"0\";s:9:\"copyright\";s:0:\"\";s:12:\"focal_length\";s:1:\"0\";s:3:\"iso\";s:1:\"0\";s:13:\"shutter_speed\";s:1:\"0\";s:5:\"title\";s:0:\"\";s:11:\"orientation\";s:1:\"0\";s:8:\"keywords\";a:0:{}s:3:\"alt\";s:0:\"\";}}'),
(793,154,'_wp_attached_file','elite-fitness/antrenor-8.jpg'),
(794,154,'_wp_attachment_metadata','a:6:{s:5:\"width\";i:800;s:6:\"height\";i:1200;s:4:\"file\";s:28:\"elite-fitness/antrenor-8.jpg\";s:8:\"filesize\";i:138708;s:5:\"sizes\";a:0:{}s:10:\"image_meta\";a:13:{s:8:\"aperture\";s:1:\"0\";s:6:\"credit\";s:0:\"\";s:6:\"camera\";s:0:\"\";s:7:\"caption\";s:0:\"\";s:17:\"created_timestamp\";s:1:\"0\";s:9:\"copyright\";s:0:\"\";s:12:\"focal_length\";s:1:\"0\";s:3:\"iso\";s:1:\"0\";s:13:\"shutter_speed\";s:1:\"0\";s:5:\"title\";s:0:\"\";s:11:\"orientation\";s:1:\"0\";s:8:\"keywords\";a:0:{}s:3:\"alt\";s:0:\"\";}}'),
(795,155,'_wp_attached_file','elite-fitness/antrenor-9.jpg'),
(796,155,'_wp_attachment_metadata','a:6:{s:5:\"width\";i:800;s:6:\"height\";i:1200;s:4:\"file\";s:28:\"elite-fitness/antrenor-9.jpg\";s:8:\"filesize\";i:59179;s:5:\"sizes\";a:0:{}s:10:\"image_meta\";a:13:{s:8:\"aperture\";s:1:\"0\";s:6:\"credit\";s:0:\"\";s:6:\"camera\";s:0:\"\";s:7:\"caption\";s:0:\"\";s:17:\"created_timestamp\";s:1:\"0\";s:9:\"copyright\";s:0:\"\";s:12:\"focal_length\";s:1:\"0\";s:3:\"iso\";s:1:\"0\";s:13:\"shutter_speed\";s:1:\"0\";s:5:\"title\";s:0:\"\";s:11:\"orientation\";s:1:\"0\";s:8:\"keywords\";a:0:{}s:3:\"alt\";s:0:\"\";}}'),
(797,156,'_wp_attached_file','elite-fitness/antrenor-10.jpg'),
(798,156,'_wp_attachment_metadata','a:6:{s:5:\"width\";i:800;s:6:\"height\";i:1200;s:4:\"file\";s:29:\"elite-fitness/antrenor-10.jpg\";s:8:\"filesize\";i:211081;s:5:\"sizes\";a:0:{}s:10:\"image_meta\";a:13:{s:8:\"aperture\";s:1:\"0\";s:6:\"credit\";s:0:\"\";s:6:\"camera\";s:0:\"\";s:7:\"caption\";s:0:\"\";s:17:\"created_timestamp\";s:1:\"0\";s:9:\"copyright\";s:0:\"\";s:12:\"focal_length\";s:1:\"0\";s:3:\"iso\";s:1:\"0\";s:13:\"shutter_speed\";s:1:\"0\";s:5:\"title\";s:0:\"\";s:11:\"orientation\";s:1:\"0\";s:8:\"keywords\";a:0:{}s:3:\"alt\";s:0:\"\";}}'),
(799,157,'_wp_attached_file','elite-fitness/antrenor-11.jpg'),
(800,157,'_wp_attachment_metadata','a:6:{s:5:\"width\";i:800;s:6:\"height\";i:1007;s:4:\"file\";s:29:\"elite-fitness/antrenor-11.jpg\";s:8:\"filesize\";i:85698;s:5:\"sizes\";a:0:{}s:10:\"image_meta\";a:13:{s:8:\"aperture\";s:1:\"0\";s:6:\"credit\";s:0:\"\";s:6:\"camera\";s:0:\"\";s:7:\"caption\";s:0:\"\";s:17:\"created_timestamp\";s:1:\"0\";s:9:\"copyright\";s:0:\"\";s:12:\"focal_length\";s:1:\"0\";s:3:\"iso\";s:1:\"0\";s:13:\"shutter_speed\";s:1:\"0\";s:5:\"title\";s:0:\"\";s:11:\"orientation\";s:1:\"0\";s:8:\"keywords\";a:0:{}s:3:\"alt\";s:0:\"\";}}'),
(801,158,'_wp_attached_file','elite-fitness/tesis-soyunma.jpg'),
(802,158,'_wp_attachment_metadata','a:6:{s:5:\"width\";i:1400;s:6:\"height\";i:933;s:4:\"file\";s:31:\"elite-fitness/tesis-soyunma.jpg\";s:8:\"filesize\";i:122367;s:5:\"sizes\";a:0:{}s:10:\"image_meta\";a:13:{s:8:\"aperture\";s:1:\"0\";s:6:\"credit\";s:0:\"\";s:6:\"camera\";s:0:\"\";s:7:\"caption\";s:0:\"\";s:17:\"created_timestamp\";s:1:\"0\";s:9:\"copyright\";s:0:\"\";s:12:\"focal_length\";s:1:\"0\";s:3:\"iso\";s:1:\"0\";s:13:\"shutter_speed\";s:1:\"0\";s:5:\"title\";s:0:\"\";s:11:\"orientation\";s:1:\"0\";s:8:\"keywords\";a:0:{}s:3:\"alt\";s:0:\"\";}}'),
(803,159,'_wp_attached_file','elite-fitness/tesis-kafe.jpg'),
(804,159,'_wp_attachment_metadata','a:6:{s:5:\"width\";i:1400;s:6:\"height\";i:917;s:4:\"file\";s:28:\"elite-fitness/tesis-kafe.jpg\";s:8:\"filesize\";i:353057;s:5:\"sizes\";a:0:{}s:10:\"image_meta\";a:13:{s:8:\"aperture\";s:1:\"0\";s:6:\"credit\";s:0:\"\";s:6:\"camera\";s:0:\"\";s:7:\"caption\";s:0:\"\";s:17:\"created_timestamp\";s:1:\"0\";s:9:\"copyright\";s:0:\"\";s:12:\"focal_length\";s:1:\"0\";s:3:\"iso\";s:1:\"0\";s:13:\"shutter_speed\";s:1:\"0\";s:5:\"title\";s:0:\"\";s:11:\"orientation\";s:1:\"0\";s:8:\"keywords\";a:0:{}s:3:\"alt\";s:0:\"\";}}'),
(805,160,'_wp_attached_file','elite-fitness/tesis-resepsiyon.jpg'),
(806,160,'_wp_attachment_metadata','a:6:{s:5:\"width\";i:1400;s:6:\"height\";i:934;s:4:\"file\";s:34:\"elite-fitness/tesis-resepsiyon.jpg\";s:8:\"filesize\";i:170388;s:5:\"sizes\";a:0:{}s:10:\"image_meta\";a:13:{s:8:\"aperture\";s:1:\"0\";s:6:\"credit\";s:0:\"\";s:6:\"camera\";s:0:\"\";s:7:\"caption\";s:0:\"\";s:17:\"created_timestamp\";s:1:\"0\";s:9:\"copyright\";s:0:\"\";s:12:\"focal_length\";s:1:\"0\";s:3:\"iso\";s:1:\"0\";s:13:\"shutter_speed\";s:1:\"0\";s:5:\"title\";s:0:\"\";s:11:\"orientation\";s:1:\"0\";s:8:\"keywords\";a:0:{}s:3:\"alt\";s:0:\"\";}}'),
(807,161,'_wp_attached_file','elite-fitness/tesis-otopark.jpg'),
(808,161,'_wp_attachment_metadata','a:6:{s:5:\"width\";i:1400;s:6:\"height\";i:1042;s:4:\"file\";s:31:\"elite-fitness/tesis-otopark.jpg\";s:8:\"filesize\";i:250280;s:5:\"sizes\";a:0:{}s:10:\"image_meta\";a:13:{s:8:\"aperture\";s:1:\"0\";s:6:\"credit\";s:0:\"\";s:6:\"camera\";s:0:\"\";s:7:\"caption\";s:0:\"\";s:17:\"created_timestamp\";s:1:\"0\";s:9:\"copyright\";s:0:\"\";s:12:\"focal_length\";s:1:\"0\";s:3:\"iso\";s:1:\"0\";s:13:\"shutter_speed\";s:1:\"0\";s:5:\"title\";s:0:\"\";s:11:\"orientation\";s:1:\"0\";s:8:\"keywords\";a:0:{}s:3:\"alt\";s:0:\"\";}}'),
(811,163,'_wp_attached_file','elite-fitness/trainer-action.jpg'),
(812,163,'_wp_attachment_metadata','a:6:{s:5:\"width\";i:1400;s:6:\"height\";i:933;s:4:\"file\";s:32:\"elite-fitness/trainer-action.jpg\";s:8:\"filesize\";i:198319;s:5:\"sizes\";a:0:{}s:10:\"image_meta\";a:13:{s:8:\"aperture\";s:1:\"0\";s:6:\"credit\";s:0:\"\";s:6:\"camera\";s:0:\"\";s:7:\"caption\";s:0:\"\";s:17:\"created_timestamp\";s:1:\"0\";s:9:\"copyright\";s:0:\"\";s:12:\"focal_length\";s:1:\"0\";s:3:\"iso\";s:1:\"0\";s:13:\"shutter_speed\";s:1:\"0\";s:5:\"title\";s:0:\"\";s:11:\"orientation\";s:1:\"0\";s:8:\"keywords\";a:0:{}s:3:\"alt\";s:0:\"\";}}'),
(813,164,'_ef_title','Kıdemli Kişisel Antrenör'),
(814,164,'_ef_bio','Burak Yılmaz, danışanlarının güç, dayanıklılık ve hareket kalitesini birlikte geliştirmeye odaklanır. Programlarını düzenli ölçümler ve geri bildirimlerle günceller; sürdürülebilir sonuçlar hedefler.'),
(815,164,'_ef_experience','12'),
(816,164,'_ef_education','Spor Bilimleri Fakültesi, Beden Eğitimi ve Spor Öğretmenliği (2012). Sertifikalı kuvvet antrenörü.'),
(817,164,'_ef_certificates','[]'),
(818,164,'_ef_specialties','Kaslendirme, Fonksiyonel Antrenman, Yarışma Hazırlığı'),
(819,164,'_ef_training_types','Bireysel Antrenman, Kuvvet Antrenmanı'),
(820,164,'_ef_availability','[{\"day\":\"Pazartesi\",\"start\":\"07:00\",\"end\":\"21:00\"},{\"day\":\"Çarşamba\",\"start\":\"07:00\",\"end\":\"21:00\"},{\"day\":\"Cuma\",\"start\":\"07:00\",\"end\":\"20:00\"},{\"day\":\"Cumartesi\",\"start\":\"09:00\",\"end\":\"18:00\"}]'),
(821,164,'_ef_photo_alt','Burak Yılmaz — Kıdemli Kişisel Antrenör'),
(822,164,'_ef_featured','1'),
(823,164,'_ef_order','1'),
(824,164,'_thumbnail_id','155'),
(825,165,'_ef_title','Pilates ve Core Uzmanı'),
(826,165,'_ef_bio','Elif Demir, danışanlarının güç, dayanıklılık ve hareket kalitesini birlikte geliştirmeye odaklanır. Programlarını düzenli ölçümler ve geri bildirimlerle günceller; sürdürülebilir sonuçlar hedefler.'),
(827,165,'_ef_experience','9'),
(828,165,'_ef_education','Hacettepe Üniversitesi Spor Bilimleri mezunu. Polestar Pilates ve yara bandajlama sertifikalı.'),
(829,165,'_ef_certificates','[]'),
(830,165,'_ef_specialties','Pilates, Rehabilitasyon, Kilo Verme'),
(831,165,'_ef_training_types','Bireysel Antrenman, Grup Antrenmanı'),
(832,165,'_ef_availability','[{\"day\":\"Salı\",\"start\":\"08:00\",\"end\":\"20:00\"},{\"day\":\"Perşembe\",\"start\":\"08:00\",\"end\":\"20:00\"},{\"day\":\"Cumartesi\",\"start\":\"09:00\",\"end\":\"17:00\"}]'),
(833,165,'_ef_photo_alt','Elif Demir — Pilates ve Core Uzmanı'),
(834,165,'_ef_featured','1'),
(835,165,'_ef_order','2'),
(836,165,'_thumbnail_id','157'),
(837,166,'_ef_title','Fonksiyonel Antrenman Uzmanı'),
(838,166,'_ef_bio','Can Özkan, danışanlarının güç, dayanıklılık ve hareket kalitesini birlikte geliştirmeye odaklanır. Programlarını düzenli ölçümler ve geri bildirimlerle günceller; sürdürülebilir sonuçlar hedefler.'),
(839,166,'_ef_experience','8'),
(840,166,'_ef_education','Ege Üniversitesi Spor Bilimleri. Functional Movement Screen ve TRX eğitmen belgelerine sahip.'),
(841,166,'_ef_certificates','[{\"name\":\"TRX Suspension Training\",\"issuer\":\"TRX\",\"year\":\"2020\"},{\"name\":\"FMS Level 1\",\"issuer\":\"FMS\",\"year\":\"2021\"}]'),
(842,166,'_ef_specialties','Fonksiyonel Antrenman, Kaslendirme'),
(843,166,'_ef_training_types','Bireysel Antrenman, Grup Antrenmanı'),
(844,166,'_ef_availability','[{\"day\":\"Pazartesi\",\"start\":\"09:00\",\"end\":\"22:00\"},{\"day\":\"Salı\",\"start\":\"09:00\",\"end\":\"22:00\"},{\"day\":\"Perşembe\",\"start\":\"09:00\",\"end\":\"22:00\"}]'),
(845,166,'_ef_photo_alt','Can Özkan — Fonksiyonel Antrenman Uzmanı'),
(846,166,'_ef_featured','1'),
(847,166,'_ef_order','3'),
(848,166,'_thumbnail_id','149'),
(849,167,'_ef_title','Yoga ve Esneklik Eğitmeni'),
(850,167,'_ef_bio','Zeynep Arslan, danışanlarının güç, dayanıklılık ve hareket kalitesini birlikte geliştirmeye odaklanır. Programlarını düzenli ölçümler ve geri bildirimlerle günceller; sürdürülebilir sonuçlar hedefler.'),
(851,167,'_ef_experience','7'),
(852,167,'_ef_education','RYT 500 yoga eğitmeni; nefes terapisi ve mindfulness alanında eğitim aldı.'),
(853,167,'_ef_certificates','[{\"name\":\"RYT 500\",\"issuer\":\"Yoga Alliance\",\"year\":\"2019\"},{\"name\":\"Breathwork Specialist\",\"issuer\":\"Oxygen Advantage\",\"year\":\"2022\"}]'),
(854,167,'_ef_specialties','Yoga, Rehabilitasyon'),
(855,167,'_ef_training_types','Grup Antrenmanı, Bireysel Antrenman'),
(856,167,'_ef_availability','[{\"day\":\"Pazartesi\",\"start\":\"07:00\",\"end\":\"19:00\"},{\"day\":\"Çarşamba\",\"start\":\"07:00\",\"end\":\"19:00\"},{\"day\":\"Cuma\",\"start\":\"07:00\",\"end\":\"18:00\"},{\"day\":\"Pazar\",\"start\":\"09:00\",\"end\":\"15:00\"}]'),
(857,167,'_ef_photo_alt','Zeynep Arslan — Yoga ve Esneklik Eğitmeni'),
(858,167,'_ef_featured','0'),
(859,167,'_ef_order','4'),
(860,167,'_thumbnail_id','150'),
(861,168,'_ef_title','Kardiyo ve Performans Antrenörü'),
(862,168,'_ef_bio','Mert Kaya, danışanlarının güç, dayanıklılık ve hareket kalitesini birlikte geliştirmeye odaklanır. Programlarını düzenli ölçümler ve geri bildirimlerle günceller; sürdürülebilir sonuçlar hedefler.'),
(863,168,'_ef_experience','10'),
(864,168,'_ef_education','Marmara Üniversitesi Antrenörlük Eğitimi. UTCyi ve VO2 max testleri konusunda uzmanlaşmıştır.'),
(865,168,'_ef_certificates','[{\"name\":\"Schwinn Cycling\",\"issuer\":\"Schwinn\",\"year\":\"2018\"},{\"name\":\"Precision Nutrition L1\",\"issuer\":\"Precision Nutrition\",\"year\":\"2020\"}]'),
(866,168,'_ef_specialties','Kardiyo, Kilo Verme, Yarışma Hazırlığı'),
(867,168,'_ef_training_types','Bireysel Antrenman, Grup Antrenmanı'),
(868,168,'_ef_availability','[{\"day\":\"Salı\",\"start\":\"06:30\",\"end\":\"21:00\"},{\"day\":\"Çarşamba\",\"start\":\"06:30\",\"end\":\"21:00\"},{\"day\":\"Cuma\",\"start\":\"06:30\",\"end\":\"20:00\"},{\"day\":\"Cumartesi\",\"start\":\"08:00\",\"end\":\"16:00\"}]'),
(869,168,'_ef_photo_alt','Mert Kaya — Kardiyo ve Performans Antrenörü'),
(870,168,'_ef_featured','0'),
(871,168,'_ef_order','5'),
(872,168,'_thumbnail_id','151'),
(873,169,'_ef_title','Kuvvet ve Kas Gelişimi Uzmanı'),
(874,169,'_ef_bio','Deniz Aksoy, danışanlarının güç, dayanıklılık ve hareket kalitesini birlikte geliştirmeye odaklanır. Programlarını düzenli ölçümler ve geri bildirimlerle günceller; sürdürülebilir sonuçlar hedefler.'),
(875,169,'_ef_experience','11'),
(876,169,'_ef_education','İstanbul Üniversitesi Spor Bilimleri mezunu; powerlifting ve olimpik halter alanlarında aktif eğitmen.'),
(877,169,'_ef_certificates','[{\"name\":\"IPF Powerlifting Coach\",\"issuer\":\"IPF\",\"year\":\"2017\"},{\"name\":\"ACE-CPT\",\"issuer\":\"ACE\",\"year\":\"2019\"}]'),
(878,169,'_ef_specialties','Kaslendirme, Fonksiyonel Antrenman'),
(879,169,'_ef_training_types','Bireysel Antrenman'),
(880,169,'_ef_availability','[{\"day\":\"Pazartesi\",\"start\":\"07:00\",\"end\":\"22:00\"},{\"day\":\"Salı\",\"start\":\"07:00\",\"end\":\"22:00\"},{\"day\":\"Perşembe\",\"start\":\"07:00\",\"end\":\"22:00\"},{\"day\":\"Cuma\",\"start\":\"07:00\",\"end\":\"19:00\"}]'),
(881,169,'_ef_photo_alt','Deniz Aksoy — Kuvvet ve Kas Gelişimi Uzmanı'),
(882,169,'_ef_featured','0'),
(883,169,'_ef_order','6'),
(884,169,'_thumbnail_id','152'),
(885,170,'_ef_price','1500'),
(886,170,'_ef_sessions','1'),
(887,170,'_ef_duration','60'),
(888,170,'_ef_validity','Tek kullanım'),
(889,170,'_ef_services','[{\"text\":\"Isınma ve değerlendirme\"},{\"text\":\"Kişisel antrenman\"},{\"text\":\"Antrenman sonrası gerinme\"}]'),
(890,170,'_ef_suitable','Bireysel Antrenman'),
(891,170,'_ef_featured','0'),
(892,170,'_ef_order','1'),
(893,171,'_ef_price','6500'),
(894,171,'_ef_sessions','5'),
(895,171,'_ef_duration','60'),
(896,171,'_ef_validity','30 gün'),
(897,171,'_ef_services','[{\"text\":\"Kişisel program\"},{\"text\":\"İlerleme takibi\"},{\"text\":\"Beslenme önerileri\"}]'),
(898,171,'_ef_suitable','Bireysel Antrenman'),
(899,171,'_ef_featured','0'),
(900,171,'_ef_order','2'),
(901,172,'_ef_price','12000'),
(902,172,'_ef_sessions','10'),
(903,172,'_ef_duration','60'),
(904,172,'_ef_validity','60 gün'),
(905,172,'_ef_services','[{\"text\":\"Kişisel program\"},{\"text\":\"Haftalık ilerleme takibi\"},{\"text\":\"Beslenme planı\"},{\"text\":\"Ölçüm ve analiz\"}]'),
(906,172,'_ef_suitable','Bireysel Antrenman'),
(907,172,'_ef_featured','1'),
(908,172,'_ef_order','3'),
(909,173,'_ef_price','22000'),
(910,173,'_ef_sessions','20'),
(911,173,'_ef_duration','60'),
(912,173,'_ef_validity','120 gün'),
(913,173,'_ef_services','[{\"text\":\"Tam kişisel program\"},{\"text\":\"Haftalık takip\"},{\"text\":\"Detaylı beslenme planı\"},{\"text\":\"Aylık ölçüm\"}]'),
(914,173,'_ef_suitable','Bireysel Antrenman'),
(915,173,'_ef_featured','0'),
(916,173,'_ef_order','4'),
(917,174,'_ef_price','18000'),
(918,174,'_ef_sessions','20'),
(919,174,'_ef_duration','60'),
(920,174,'_ef_validity','30 gün'),
(921,174,'_ef_services','[{\"text\":\"Sınırsız görüşme\"},{\"text\":\"Haftada 4-5 seans\"},{\"text\":\"Antrenman günlüğü\"},{\"text\":\"Öncelikli randevu\"}]'),
(922,174,'_ef_suitable','Bireysel Antrenman'),
(923,174,'_ef_featured','0'),
(924,174,'_ef_order','5'),
(925,175,'_ef_price','4500'),
(926,175,'_ef_sessions','12'),
(927,175,'_ef_duration','45'),
(928,175,'_ef_validity','30 gün'),
(929,175,'_ef_services','[{\"text\":\"12 grup dersi\"},{\"text\":\"Tüm ders kategorileri\"},{\"text\":\"Uzman eğitmen eşliği\"}]'),
(930,175,'_ef_suitable','Grup Antrenmanı'),
(931,175,'_ef_featured','0'),
(932,175,'_ef_order','6'),
(933,176,'_ef_description','Güç ve Kas Gelişimi — Haftada 4 gün, 75 dakika seanslarla sürdürülebilir gelişim.'),
(934,176,'_ef_objectives','[{\"text\":\"Maksimum kuvveti artırmak\"},{\"text\":\"Kas kütlesini verimli şekilde geliştirmek\"},{\"text\":\"Hareket kalitesini güçlendirmek\"}]'),
(935,176,'_ef_content','[{\"text\":\"Bileşik hareketlerde kuvvet gelişimi\"},{\"text\":\"Hipertri antrenman blokları\"},{\"text\":\"Core stabilite ve yardımcı kas çalışmaları\"}]'),
(936,176,'_ef_difficulty','İleri'),
(937,176,'_ef_equipment','Barbell, dambıl, kettlebells'),
(938,176,'_ef_duration','75'),
(939,176,'_ef_days','Haftada 4 gün'),
(940,176,'_ef_weekly_schedule','[{\"day\":\"Pazartesi\",\"topic\":\"Göğüs ve triceps — bench press, incline press\",\"duration\":75},{\"day\":\"Salı\",\"topic\":\"Sırt ve biceps — deadlift, row\",\"duration\":75},{\"day\":\"Perşembe\",\"topic\":\"Bacak — squat, leg press\",\"duration\":80},{\"day\":\"Cuma\",\"topic\":\"Omuz ve core — overhead press, plank\",\"duration\":65}]'),
(941,176,'_ef_suitable','Orta ve ileri seviye katılımcılar'),
(942,176,'_ef_trainer_id','164'),
(943,176,'_ef_image_alt','Güç ve Kas Gelişimi antrenman programı'),
(944,176,'_thumbnail_id','136'),
(945,177,'_ef_description','Kilo Kontrolü ve Yaşam Dönüşümü — Haftada 3-4 gün, 60 dakika seanslarla sürdürülebilir gelişim.'),
(946,177,'_ef_objectives','[{\"text\":\"Sürdürülebilir yağ kaybı\"},{\"text\":\"Metabolik hızı artırmak\"},{\"text\":\"Alışkanlık kazandırmak\"}]'),
(947,177,'_ef_content','[{\"text\":\"Kardiyo aralıkları\"},{\"text\":\"Direnç antrenmanı\"},{\"text\":\"Beslenme ve yaşam tarzı danışmanlığı\"}]'),
(948,177,'_ef_difficulty','Başlangıç'),
(949,177,'_ef_equipment','Kondisyon bisikleti, dambıl, ip'),
(950,177,'_ef_duration','60'),
(951,177,'_ef_days','Haftada 3-4 gün'),
(952,177,'_ef_weekly_schedule','[{\"day\":\"Pazartesi\",\"topic\":\"Düşük yoğunluklu kardiyo + direnç\",\"duration\":60},{\"day\":\"Çarşamba\",\"topic\":\"HIIT aralıkları\",\"duration\":45},{\"day\":\"Cuma\",\"topic\":\"Tüm vücut direnç antrenmanı\",\"duration\":60}]'),
(953,177,'_ef_suitable','Kilo vermek isteyen her seviye'),
(954,177,'_ef_trainer_id','168'),
(955,177,'_ef_image_alt','Kilo Kontrolü ve Yaşam Dönüşümü antrenman programı'),
(956,177,'_thumbnail_id','139'),
(957,178,'_ef_description','Fonksiyonel Hareket — Haftada 3 gün, 60 dakika seanslarla sürdürülebilir gelişim.'),
(958,178,'_ef_objectives','[{\"text\":\"Hareket verimliliğini artırmak\"},{\"text\":\"Dengeli kas gelişimi\"},{\"text\":\"Sakatlanma riskini azaltmak\"}]'),
(959,178,'_ef_content','[{\"text\":\"Mobilite ve stabilite\"},{\"text\":\"Çoklu düzlem hareketler\"},{\"text\":\"Kore ve denge antrenmanları\"}]'),
(960,178,'_ef_difficulty','Orta'),
(961,178,'_ef_equipment','TRX, kettlebell, medicine ball'),
(962,178,'_ef_duration','60'),
(963,178,'_ef_days','Haftada 3 gün'),
(964,178,'_ef_weekly_schedule','[{\"day\":\"Salı\",\"topic\":\"Mobilite + TRX\",\"duration\":60},{\"day\":\"Perşembe\",\"topic\":\"Kettlebell devre antrenmanı\",\"duration\":60},{\"day\":\"Cumartesi\",\"topic\":\"Fonksiyonel dayanıklılık testi\",\"duration\":70}]'),
(965,178,'_ef_suitable','Günlük yaşam performansını artırmak isteyenler'),
(966,178,'_ef_trainer_id','166'),
(967,178,'_ef_image_alt','Fonksiyonel Hareket antrenman programı'),
(968,178,'_thumbnail_id','143'),
(969,179,'_ef_description','Core ve Stabilite — Haftada 3 gün, 50 dakika seanslarla sürdürülebilir gelişim.'),
(970,179,'_ef_objectives','[{\"text\":\"Derin karın kaslarını güçlendirmek\"},{\"text\":\"Postürü düzeltmek\"},{\"text\":\"Bel ve boyun ağrısını azaltmak\"}]'),
(971,179,'_ef_content','[{\"text\":\"Nefes ve aktivasyon\"},{\"text\":\"Pilates mat egzersizleri\"},{\"text\":\"Denge ve koordinasyon çalışmaları\"}]'),
(972,179,'_ef_difficulty','Başlangıç'),
(973,179,'_ef_equipment','Mat, pilates topu, lastik bant'),
(974,179,'_ef_duration','50'),
(975,179,'_ef_days','Haftada 3 gün'),
(976,179,'_ef_weekly_schedule','[{\"day\":\"Pazartesi\",\"topic\":\"Nefes + derin core aktivasyonu\",\"duration\":50},{\"day\":\"Çarşamba\",\"topic\":\"Pilates mat serisi\",\"duration\":50},{\"day\":\"Cuma\",\"topic\":\"Denge ve stabilite devresi\",\"duration\":50}]'),
(977,179,'_ef_suitable','Bel ağrısı olanlar ve core geliştirmek isteyenler'),
(978,179,'_ef_trainer_id','165'),
(979,179,'_ef_image_alt','Core ve Stabilite antrenman programı'),
(980,179,'_thumbnail_id','140'),
(981,180,'_ef_description','Kardiyo Dayanıklılık — Haftada 4 gün, 60 dakika seanslarla sürdürülebilir gelişim.'),
(982,180,'_ef_objectives','[{\"text\":\"VO2 max kapasitesini artırmak\"},{\"text\":\"Dayanıklılığı geliştirmek\"},{\"text\":\"Kalp sağlığını desteklemek\"}]'),
(983,180,'_ef_content','[{\"text\":\"Tempolu koşu ve aralıklar\"},{\"text\":\"HRV takibi\"},{\"text\":\"Toparlanma ve esneklik\"}]'),
(984,180,'_ef_difficulty','Orta'),
(985,180,'_ef_equipment','Koşu bandı, spinning bisikleti, rower'),
(986,180,'_ef_duration','60'),
(987,180,'_ef_days','Haftada 4 gün'),
(988,180,'_ef_weekly_schedule','[{\"day\":\"Salı\",\"topic\":\"Aralıklı koşu\",\"duration\":60},{\"day\":\"Çarşamba\",\"topic\":\"Spinning dayanıklılık\",\"duration\":45},{\"day\":\"Cuma\",\"topic\":\"Rower + tempo\",\"duration\":60},{\"day\":\"Pazar\",\"topic\":\"Uzun düşük tempo\",\"duration\":75}]'),
(989,180,'_ef_suitable','Koşu ve bisiklet tutkunları'),
(990,180,'_ef_trainer_id','168'),
(991,180,'_ef_image_alt','Kardiyo Dayanıklılık antrenman programı'),
(992,180,'_thumbnail_id','144'),
(993,181,'_ef_description','Postür ve Rehabilitasyon — Haftada 2-3 gün, 45 dakika seanslarla sürdürülebilir gelişim.'),
(994,181,'_ef_objectives','[{\"text\":\"Postürü düzeltmek\"},{\"text\":\"Esnekliği artırmak\"},{\"text\":\"Ağrıyı azaltmak ve hareketi geri kazandırmak\"}]'),
(995,181,'_ef_content','[{\"text\":\"Yumuşak doku çalışması\"},{\"text\":\"Yoga ve nefes egzersizleri\"},{\"text\":\"Bireysel rehabilitasyon protokolü\"}]'),
(996,181,'_ef_difficulty','Başlangıç'),
(997,181,'_ef_equipment','Mat, foam roller, lastik bant'),
(998,181,'_ef_duration','45'),
(999,181,'_ef_days','Haftada 2-3 gün'),
(1000,181,'_ef_weekly_schedule','[{\"day\":\"Pazartesi\",\"topic\":\"Foam roller + mobilite\",\"duration\":45},{\"day\":\"Perşembe\",\"topic\":\"Yoga akışı ve nefes\",\"duration\":50},{\"day\":\"Cumartesi\",\"topic\":\"Bireysel değerlendirme\",\"duration\":45}]'),
(1001,181,'_ef_suitable','Sakatlık sonrası dönüş ve masa başı çalışanlar'),
(1002,181,'_ef_trainer_id','167'),
(1003,181,'_ef_image_alt','Postür ve Rehabilitasyon antrenman programı'),
(1004,181,'_thumbnail_id','142'),
(1005,182,'_ef_description','Yüksek yoğunluklu aralıklı antrenmanlarla kalp kapasiteni ve yağ yakımını artırır.'),
(1006,182,'_ef_difficulty','İleri'),
(1007,182,'_ef_duration','45'),
(1008,182,'_ef_capacity','16'),
(1009,182,'_ef_trainer_id','164'),
(1010,182,'_ef_schedule','[{\"day\":\"Pazartesi\",\"time\":\"19:00\"},{\"day\":\"Çarşamba\",\"time\":\"19:00\"},{\"day\":\"Cuma\",\"time\":\"18:00\"}]'),
(1011,182,'_ef_image_alt','HIIT grup antrenmanı'),
(1012,182,'_thumbnail_id','140'),
(1013,183,'_ef_description','Kontrollü hareketlerle core gücünü, esnekliğini ve postürünü geliştirir.'),
(1014,183,'_ef_difficulty','Başlangıç'),
(1015,183,'_ef_duration','50'),
(1016,183,'_ef_capacity','12'),
(1017,183,'_ef_trainer_id','165'),
(1018,183,'_ef_schedule','[{\"day\":\"Salı\",\"time\":\"10:00\"},{\"day\":\"Perşembe\",\"time\":\"18:30\"},{\"day\":\"Cumartesi\",\"time\":\"11:00\"}]'),
(1019,183,'_ef_image_alt','Pilates grup antrenmanı'),
(1020,183,'_thumbnail_id','146'),
(1021,184,'_ef_description','Nefes, denge ve esneklik odaklı sakin bir akışla zihnini ve bedenini toparlar.'),
(1022,184,'_ef_difficulty','Başlangıç'),
(1023,184,'_ef_duration','60'),
(1024,184,'_ef_capacity','18'),
(1025,184,'_ef_trainer_id','167'),
(1026,184,'_ef_schedule','[{\"day\":\"Pazartesi\",\"time\":\"08:00\"},{\"day\":\"Çarşamba\",\"time\":\"18:00\"},{\"day\":\"Pazar\",\"time\":\"10:00\"}]'),
(1027,184,'_ef_image_alt','Yoga grup antrenmanı'),
(1028,184,'_thumbnail_id','141'),
(1029,185,'_ef_description','Günlük yaşam hareketlerini güçlendiren çoklu düzlem ve denge çalışmaları.'),
(1030,185,'_ef_difficulty','Orta'),
(1031,185,'_ef_duration','55'),
(1032,185,'_ef_capacity','14'),
(1033,185,'_ef_trainer_id','166'),
(1034,185,'_ef_schedule','[{\"day\":\"Salı\",\"time\":\"19:30\"},{\"day\":\"Perşembe\",\"time\":\"07:30\"},{\"day\":\"Cumartesi\",\"time\":\"13:00\"}]'),
(1035,185,'_ef_image_alt','Functional Training grup antrenmanı'),
(1036,185,'_thumbnail_id','139'),
(1037,186,'_ef_description','Ritimli müzik eşliğinde yüksek enerjili bisiklet antrenmanı.'),
(1038,186,'_ef_difficulty','Orta'),
(1039,186,'_ef_duration','45'),
(1040,186,'_ef_capacity','20'),
(1041,186,'_ef_trainer_id','168'),
(1042,186,'_ef_schedule','[{\"day\":\"Pazartesi\",\"time\":\"07:00\"},{\"day\":\"Çarşamba\",\"time\":\"20:00\"},{\"day\":\"Cuma\",\"time\":\"19:00\"}]'),
(1043,186,'_ef_image_alt','Spinning grup antrenmanı'),
(1044,186,'_thumbnail_id','901'),
(1045,187,'_ef_description','Barbell ve dambıl ile kuvvet ve kas gelişimine odaklanan yapılandırılmış seans.'),
(1046,187,'_ef_difficulty','İleri'),
(1047,187,'_ef_duration','60'),
(1048,187,'_ef_capacity','12'),
(1049,187,'_ef_trainer_id','169'),
(1050,187,'_ef_schedule','[{\"day\":\"Salı\",\"time\":\"20:00\"},{\"day\":\"Perşembe\",\"time\":\"19:00\"},{\"day\":\"Cumartesi\",\"time\":\"10:00\"}]'),
(1051,187,'_ef_image_alt','Strength Training grup antrenmanı'),
(1052,187,'_thumbnail_id','143'),
(1053,188,'_ef_description','Ana Antrenman Salonu, üyelerimize konforlu ve güvenli bir antrenman deneyimi sunar.'),
(1054,188,'_ef_location','Kadıköy / İstanbul — Zemin Kat'),
(1055,188,'_ef_equipment','[{\"text\":\"Olimpik halter platformu\"},{\"text\":\"Dambıl seti (2–50 kg)\"},{\"text\":\"Kuvvet istasyonları\"},{\"text\":\"Ayna duvarı\"},{\"text\":\"Klima ve havalandırma\"}]'),
(1056,188,'_ef_capacity','60'),
(1057,188,'_ef_hours','06:00 – 23:00'),
(1058,188,'_ef_rental_price','850'),
(1059,188,'_ef_gallery','133,136,134'),
(1060,188,'_ef_type','Ana Salon'),
(1061,188,'_ef_image_alt','Ana Antrenman Salonu'),
(1062,188,'_thumbnail_id','133'),
(1063,189,'_ef_description','Pilates ve Yoga Stüdyosu, üyelerimize konforlu ve güvenli bir antrenman deneyimi sunar.'),
(1064,189,'_ef_location','Kadıköy / İstanbul — 1. Kat'),
(1065,189,'_ef_equipment','[{\"text\":\"Pilates reformer\"},{\"text\":\"Mat ve yardımcı ekipman\"},{\"text\":\"Yoga blokları\"},{\"text\":\"Ses sistemi\"},{\"text\":\"Doğal ışık\"}]'),
(1066,189,'_ef_capacity','16'),
(1067,189,'_ef_hours','07:00 – 22:00'),
(1068,189,'_ef_rental_price','650'),
(1069,189,'_ef_gallery','140,142'),
(1070,189,'_ef_type','Pilates Stüdyosu'),
(1071,189,'_ef_image_alt','Pilates ve Yoga Stüdyosu'),
(1072,189,'_thumbnail_id','140'),
(1073,190,'_ef_description','Kardiyo Alanı, üyelerimize konforlu ve güvenli bir antrenman deneyimi sunar.'),
(1074,190,'_ef_location','Kadıköy / İstanbul — Zemin Kat'),
(1075,190,'_ef_equipment','[{\"text\":\"Koşu bandı\"},{\"text\":\"Spinning bisikleti\"},{\"text\":\"Rower\"},{\"text\":\"Ekipman bisikleti\"},{\"text\":\"Kalp hızı takibi\"}]'),
(1076,190,'_ef_capacity','30'),
(1077,190,'_ef_hours','06:00 – 23:00'),
(1078,190,'_ef_rental_price','600'),
(1079,190,'_ef_gallery','134,144'),
(1080,190,'_ef_type','Kardiyo Alanı'),
(1081,190,'_ef_image_alt','Kardiyo Alanı'),
(1082,190,'_thumbnail_id','134'),
(1083,191,'_ef_description','Sosyal Tesis ve Dinlenme Alanı, üyelerimize konforlu ve güvenli bir antrenman deneyimi sunar.'),
(1084,191,'_ef_location','Kadıköy / İstanbul — 2. Kat'),
(1085,191,'_ef_equipment','[{\"text\":\"Soyunma odaları\"},{\"text\":\"Duş ve sauna\"},{\"text\":\"Kafe\"},{\"text\":\"Otopark\"},{\"text\":\"Resepsiyon\"}]'),
(1086,191,'_ef_capacity','80'),
(1087,191,'_ef_hours','06:00 – 23:00'),
(1088,191,'_ef_rental_price','1200'),
(1089,191,'_ef_gallery','1747,161,160,704,705'),
(1090,191,'_ef_type','Tesis'),
(1091,191,'_ef_image_alt','Sosyal Tesis ve Dinlenme Alanı'),
(1093,192,'_ef_role','Üye — Kilo Verme Programı'),
(1094,192,'_ef_rating','5'),
(1095,192,'_ef_photo_alt','Ayşe K. — üye yorumu'),
(1096,192,'_thumbnail_id','150'),
(1097,193,'_ef_role','Üye — Güç Antrenmanı'),
(1098,193,'_ef_rating','5'),
(1099,193,'_ef_photo_alt','Mehmet T. — üye yorumu'),
(1100,193,'_thumbnail_id','149'),
(1101,194,'_ef_role','Üye — Pilates'),
(1102,194,'_ef_rating','5'),
(1103,194,'_ef_photo_alt','Selin A. — üye yorumu'),
(1104,194,'_thumbnail_id','156'),
(1105,195,'_ef_role','Üye — Fonksiyonel Antrenman'),
(1106,195,'_ef_rating','4'),
(1107,195,'_ef_photo_alt','Emre D. — üye yorumu'),
(1108,195,'_thumbnail_id','151'),
(1109,196,'_ef_role','Üye — Yoga'),
(1110,196,'_ef_rating','5'),
(1111,196,'_ef_photo_alt','Gizem S. — üye yorumu'),
(1112,196,'_thumbnail_id','157'),
(1113,197,'_ef_role','Üye — Aylık PT'),
(1114,197,'_ef_rating','5'),
(1115,197,'_ef_photo_alt','Onur B. — üye yorumu'),
(1116,197,'_thumbnail_id','153'),
(1117,198,'_ef_role','Üye — Spinning'),
(1118,198,'_ef_rating','4'),
(1119,198,'_ef_photo_alt','Burcu Y. — üye yorumu'),
(1120,198,'_thumbnail_id','154'),
(1121,199,'_ef_role','Üye — Rehabilitasyon'),
(1122,199,'_ef_rating','5'),
(1123,199,'_ef_photo_alt','Kerem L. — üye yorumu'),
(1124,199,'_thumbnail_id','155'),
(1125,200,'_ef_category','Genel'),
(1126,201,'_ef_category','Genel'),
(1127,202,'_ef_category','Genel'),
(1128,203,'_ef_category','Genel'),
(1129,204,'_ef_category','Genel'),
(1130,205,'_ef_category','Genel'),
(1131,206,'_ef_category','Genel'),
(1132,207,'_ef_category','Genel'),
(1133,208,'_ef_price','1990'),
(1134,208,'_ef_duration','1 ay'),
(1135,208,'_ef_benefits','[{\"text\":\"Tüm salon alanları\"},{\"text\":\"Hafta içi 06:00–23:00\"},{\"text\":\"2 grup dersi\"},{\"text\":\"Soyunma ve duş\"}]'),
(1136,208,'_ef_featured','0'),
(1137,208,'_ef_order','1'),
(1138,209,'_ef_price','5290'),
(1139,209,'_ef_duration','3 ay'),
(1140,209,'_ef_benefits','[{\"text\":\"Tüm salon alanları\"},{\"text\":\"Haftada 4 grup dersi\"},{\"text\":\"Ücretsiz ölçüm\"},{\"text\":\"Misafir geçişi\"}]'),
(1141,209,'_ef_featured','0'),
(1142,209,'_ef_order','2'),
(1143,210,'_ef_price','9490'),
(1144,210,'_ef_duration','6 ay'),
(1145,210,'_ef_benefits','[{\"text\":\"Tüm salon alanları\"},{\"text\":\"Sınırsız grup dersi\"},{\"text\":\"Aylık ölçüm raporu\"},{\"text\":\"Kafe indirimi\"},{\"text\":\"Öncelikli randevu\"}]'),
(1146,210,'_ef_featured','1'),
(1147,210,'_ef_order','3'),
(1148,211,'_ef_price','16990'),
(1149,211,'_ef_duration','12 ay'),
(1150,211,'_ef_benefits','[{\"text\":\"Tüm salon alanları\"},{\"text\":\"Sınırsız grup dersi\"},{\"text\":\"2 kişisel antrenman seansı\"},{\"text\":\"Sauna ve kafe\"},{\"text\":\"Dondurma hakkı\"}]'),
(1151,211,'_ef_featured','0'),
(1152,211,'_ef_order','4'),
(2898,7,'_edit_lock','1795900487:1'),
(2899,14,'_edit_lock','1795885802:1'),
(3128,164,'_edit_lock','1795890379:1'),
(3129,165,'_edit_lock','1795708056:1'),
(3130,165,'_edit_last','1'),
(3131,667,'_ef_training_type','individual'),
(3132,667,'_ef_trainer_id','167'),
(3133,667,'_ef_package_id','0'),
(3134,667,'_ef_name','GHADIR'),
(3135,667,'_ef_email','ghadirmardini2004@gmail.com'),
(3136,667,'_ef_phone','055555555555'),
(3137,667,'_ef_date','2026-11-27'),
(3138,667,'_ef_time','11:30'),
(3139,667,'_ef_duration','45'),
(3140,667,'_ef_message','kdnk'),
(3141,667,'_ef_status','pending'),
(3142,667,'_ef_reference','EF-R-20261126-CCFE51'),
(3143,667,'_ef_consent','2026-11-26 18:49:24'),
(3144,668,'_ef_subtitle','Konfor ve hijyen'),
(3145,668,'_ef_image_alt','Modern Soyunma Odaları — Elite Fitness Club'),
(3146,668,'_thumbnail_id','1412'),
(3147,669,'_ef_subtitle','Antrenman sonrası rahatlama'),
(3148,669,'_ef_image_alt','Duş ve Sauna — Elite Fitness Club'),
(3149,669,'_thumbnail_id','1414'),
(3150,670,'_ef_subtitle','Kolay ulaşım'),
(3151,670,'_ef_image_alt','Otopark — Elite Fitness Club'),
(3152,670,'_thumbnail_id','1416'),
(3153,671,'_ef_subtitle','Modern ve bakımlı'),
(3154,671,'_ef_image_alt','Fitness Ekipmanları — Elite Fitness Club'),
(3155,671,'_thumbnail_id','1417'),
(3156,672,'_ef_subtitle','Sağlıklı lezzetler'),
(3157,672,'_ef_image_alt','Kafe — Elite Fitness Club'),
(3158,672,'_thumbnail_id','1418'),
(3159,673,'_ef_subtitle','Mola ve sosyalleşme'),
(3160,673,'_ef_image_alt','Dinlenme Alanları — Elite Fitness Club'),
(3161,673,'_thumbnail_id','1419'),
(3162,674,'_ef_subtitle','Karşılamadan bilgilendirmeye'),
(3163,674,'_ef_image_alt','Resepsiyon — Elite Fitness Club'),
(3164,674,'_thumbnail_id','1421'),
(3165,675,'_ef_subtitle','Geniş ve aydınlık'),
(3166,675,'_ef_image_alt','Ana Antrenman Salonu — Elite Fitness Club'),
(3167,675,'_thumbnail_id','132'),
(3168,676,'_wp_page_template','page-amenities.php'),
(3169,677,'_menu_item_type','custom'),
(3170,677,'_menu_item_menu_item_parent','0'),
(3171,677,'_menu_item_object_id','677'),
(3172,677,'_menu_item_object','custom'),
(3173,677,'_menu_item_target',''),
(3174,677,'_menu_item_classes','a:1:{i:0;s:0:\"\";}'),
(3175,677,'_menu_item_xfn',''),
(3176,677,'_menu_item_url','http://localhost/PROJE/uyelik-islemleri'),
(3177,678,'_menu_item_type','custom'),
(3178,678,'_menu_item_menu_item_parent','0'),
(3179,678,'_menu_item_object_id','678'),
(3180,678,'_menu_item_object','custom'),
(3181,678,'_menu_item_target',''),
(3182,678,'_menu_item_classes','a:1:{i:0;s:0:\"\";}'),
(3183,678,'_menu_item_xfn',''),
(3184,678,'_menu_item_url','http://localhost/PROJE/tesis-olanaklari'),
(3299,703,'_wp_attached_file','elite-fitness/dus-sauna.jpg'),
(3300,703,'_wp_attachment_metadata','a:6:{s:5:\"width\";i:1400;s:6:\"height\";i:2099;s:4:\"file\";s:27:\"elite-fitness/dus-sauna.jpg\";s:8:\"filesize\";i:358380;s:5:\"sizes\";a:0:{}s:10:\"image_meta\";a:13:{s:8:\"aperture\";s:1:\"0\";s:6:\"credit\";s:0:\"\";s:6:\"camera\";s:0:\"\";s:7:\"caption\";s:0:\"\";s:17:\"created_timestamp\";s:1:\"0\";s:9:\"copyright\";s:0:\"\";s:12:\"focal_length\";s:1:\"0\";s:3:\"iso\";s:1:\"0\";s:13:\"shutter_speed\";s:1:\"0\";s:5:\"title\";s:0:\"\";s:11:\"orientation\";s:1:\"0\";s:8:\"keywords\";a:0:{}s:3:\"alt\";s:0:\"\";}}'),
(3301,704,'_wp_attached_file','elite-fitness/kafe.jpg'),
(3302,704,'_wp_attachment_metadata','a:6:{s:5:\"width\";i:1400;s:6:\"height\";i:960;s:4:\"file\";s:22:\"elite-fitness/kafe.jpg\";s:8:\"filesize\";i:335674;s:5:\"sizes\";a:0:{}s:10:\"image_meta\";a:13:{s:8:\"aperture\";s:1:\"0\";s:6:\"credit\";s:0:\"\";s:6:\"camera\";s:0:\"\";s:7:\"caption\";s:0:\"\";s:17:\"created_timestamp\";s:1:\"0\";s:9:\"copyright\";s:0:\"\";s:12:\"focal_length\";s:1:\"0\";s:3:\"iso\";s:1:\"0\";s:13:\"shutter_speed\";s:1:\"0\";s:5:\"title\";s:0:\"\";s:11:\"orientation\";s:1:\"0\";s:8:\"keywords\";a:0:{}s:3:\"alt\";s:0:\"\";}}'),
(3303,705,'_wp_attached_file','elite-fitness/otopark.jpg'),
(3304,705,'_wp_attachment_metadata','a:6:{s:5:\"width\";i:1400;s:6:\"height\";i:937;s:4:\"file\";s:25:\"elite-fitness/otopark.jpg\";s:8:\"filesize\";i:221314;s:5:\"sizes\";a:0:{}s:10:\"image_meta\";a:13:{s:8:\"aperture\";s:1:\"0\";s:6:\"credit\";s:0:\"\";s:6:\"camera\";s:0:\"\";s:7:\"caption\";s:0:\"\";s:17:\"created_timestamp\";s:1:\"0\";s:9:\"copyright\";s:0:\"\";s:12:\"focal_length\";s:1:\"0\";s:3:\"iso\";s:1:\"0\";s:13:\"shutter_speed\";s:1:\"0\";s:5:\"title\";s:0:\"\";s:11:\"orientation\";s:1:\"0\";s:8:\"keywords\";a:0:{}s:3:\"alt\";s:0:\"\";}}'),
(3652,675,'_ef_location','Zemin Kat'),
(3653,675,'_ef_hours','06:00 – 23:00'),
(3654,675,'_ef_capacity','60 kişi'),
(3655,675,'_ef_features','[{\"text\":\"Olimpik halter platformu\"},{\"text\":\"Dambıl seti\"},{\"text\":\"Ayna duvarı\"},{\"text\":\"Klima ve havalandırma\"}]'),
(3656,674,'_ef_location','Giriş'),
(3657,674,'_ef_hours','06:00 – 23:00'),
(3658,674,'_ef_capacity','—'),
(3659,674,'_ef_features','[{\"text\":\"Üyelik işlemleri\"},{\"text\":\"Randevu yönetimi\"},{\"text\":\"Bilgilendirme\"},{\"text\":\"Misafir karşılama\"}]'),
(3660,673,'_ef_location','2. Kat'),
(3661,673,'_ef_hours','06:00 – 23:00'),
(3662,673,'_ef_capacity','40 kişi'),
(3663,673,'_ef_features','[{\"text\":\"Rahat oturma grupları\"},{\"text\":\"Sessiz alan\"},{\"text\":\"Sosyalleşme imkânı\"},{\"text\":\"Ücretsiz Wi-Fi\"}]'),
(3664,672,'_ef_location','2. Kat'),
(3665,672,'_ef_hours','07:00 – 22:00'),
(3666,672,'_ef_capacity','40 kişi'),
(3667,672,'_ef_features','[{\"text\":\"Sağlıklı atıştırmalıklar\"},{\"text\":\"Kahve ve içecekler\"},{\"text\":\"Oturma alanı\"},{\"text\":\"Üyelere özel indirim\"}]'),
(3668,671,'_ef_location','Zemin Kat'),
(3669,671,'_ef_hours','06:00 – 23:00'),
(3670,671,'_ef_capacity','60 kişi'),
(3671,671,'_ef_features','[{\"text\":\"Kuvvet makineleri\"},{\"text\":\"Serbest ağırlıklar\"},{\"text\":\"Kardiyo cihazları\"},{\"text\":\"Düzenli bakım\"}]'),
(3672,670,'_ef_location','Tesis Otoparkı'),
(3673,670,'_ef_hours','24 saat'),
(3674,670,'_ef_capacity','80 araç'),
(3675,670,'_ef_features','[{\"text\":\"Ücretsiz otopark\"},{\"text\":\"Kamera güvenliği\"},{\"text\":\"Engelli park alanları\"},{\"text\":\"Kolay giriş-çıkış\"}]'),
(3676,669,'_ef_location','Zemin Kat'),
(3677,669,'_ef_hours','06:00 – 23:00'),
(3678,669,'_ef_capacity','30 kişi'),
(3679,669,'_ef_features','[{\"text\":\"Bireysel duş kabinleri\"},{\"text\":\"Sauna\"},{\"text\":\"Sıcak su\"},{\"text\":\"Havlu ve bakım hizmeti\"}]'),
(3680,668,'_ef_location','Zemin Kat'),
(3681,668,'_ef_hours','06:00 – 23:00'),
(3682,668,'_ef_capacity','120 kişi'),
(3683,668,'_ef_features','[{\"text\":\"Kişisel dolaplar\"},{\"text\":\"Aynalı giyinme alanı\"},{\"text\":\"Düzenli temizlik ve hijyen\"},{\"text\":\"Sıcak su ve kurutma\"}]'),
(3684,175,'_thumbnail_id','144'),
(3685,174,'_thumbnail_id','140'),
(3686,173,'_thumbnail_id','143'),
(3687,172,'_thumbnail_id','132'),
(3688,171,'_thumbnail_id','136'),
(3689,170,'_thumbnail_id','135'),
(4270,901,'_wp_attached_file','elite-fitness/spinning-class.jpg'),
(4271,901,'_wp_attachment_metadata','a:6:{s:5:\"width\";i:1400;s:6:\"height\";i:933;s:4:\"file\";s:32:\"elite-fitness/spinning-class.jpg\";s:8:\"filesize\";i:230337;s:5:\"sizes\";a:0:{}s:10:\"image_meta\";a:13:{s:8:\"aperture\";s:1:\"0\";s:6:\"credit\";s:0:\"\";s:6:\"camera\";s:0:\"\";s:7:\"caption\";s:0:\"\";s:17:\"created_timestamp\";s:1:\"0\";s:9:\"copyright\";s:0:\"\";s:12:\"focal_length\";s:1:\"0\";s:3:\"iso\";s:1:\"0\";s:13:\"shutter_speed\";s:1:\"0\";s:5:\"title\";s:0:\"\";s:11:\"orientation\";s:1:\"0\";s:8:\"keywords\";a:0:{}s:3:\"alt\";s:0:\"\";}}'),
(4538,954,'_ef_name','GHADIR'),
(4539,954,'_ef_email','test1@gmail.com'),
(4540,954,'_ef_phone','055555555555'),
(4541,954,'_ef_plan_id','208'),
(4542,954,'_ef_address','test1'),
(4543,954,'_ef_status','confirmed'),
(4544,954,'_ef_reference','EF-U-20261126-1281D8'),
(4545,954,'_ef_consent','2026-11-26 20:28:44'),
(4665,980,'_ef_training_type','group'),
(4666,980,'_ef_class_id','182'),
(4667,980,'_ef_trainer_id','164'),
(4668,980,'_ef_package_id','0'),
(4669,980,'_ef_name','test2'),
(4670,980,'_ef_email','test@gmail.com'),
(4671,980,'_ef_phone','055555555555'),
(4672,980,'_ef_date','2026-11-27'),
(4673,980,'_ef_time','18:00'),
(4674,980,'_ef_duration','45'),
(4675,980,'_ef_status','confirmed'),
(4676,980,'_ef_reference','EF-G-20261126-E40AE8'),
(4677,980,'_ef_consent','2026-11-26 20:40:54'),
(4678,981,'_ef_training_type','individual'),
(4679,981,'_ef_trainer_id','168'),
(4680,981,'_ef_package_id','171'),
(4681,981,'_ef_name','tst2'),
(4682,981,'_ef_email','test@gmail.com'),
(4683,981,'_ef_phone','055555555555'),
(4684,981,'_ef_date','2026-12-26'),
(4685,981,'_ef_time','12:30'),
(4686,981,'_ef_duration','60'),
(4687,981,'_ef_message','test2'),
(4688,981,'_ef_status','rejected'),
(4689,981,'_ef_reference','EF-R-20261126-C8435C'),
(4690,981,'_ef_consent','2026-11-26 20:42:39'),
(4691,982,'_ef_training_type','individual'),
(4692,982,'_ef_trainer_id','164'),
(4693,982,'_ef_package_id','174'),
(4694,982,'_ef_name','GHADIR TEST'),
(4695,982,'_ef_email','test@gmail.com'),
(4696,982,'_ef_phone','055555555555'),
(4697,982,'_ef_date','2026-11-27'),
(4698,982,'_ef_time','10:30'),
(4699,982,'_ef_duration','60'),
(4700,982,'_ef_message','kdkdk'),
(4701,982,'_ef_status','confirmed'),
(4702,982,'_ef_reference','EF-R-20261126-A18E5D'),
(4703,982,'_ef_consent','2026-11-26 20:51:54'),
(5487,1124,'_ef_training_type','individual'),
(5488,1124,'_ef_trainer_id','167'),
(5489,1124,'_ef_package_id','171'),
(5490,1124,'_ef_name','TEST 3'),
(5491,1124,'_ef_email','test@gmail.com'),
(5492,1124,'_ef_phone','055555555555'),
(5493,1124,'_ef_date','2026-12-20'),
(5494,1124,'_ef_time','12:30'),
(5495,1124,'_ef_duration','60'),
(5496,1124,'_ef_message','TEST3'),
(5497,1124,'_ef_status','confirmed'),
(5498,1124,'_ef_reference','EF-R-20261126-7567A7'),
(5499,1124,'_ef_consent','2026-11-26 22:57:15'),
(5500,185,'_edit_lock','1795729473:1'),
(5501,169,'_edit_lock','1795966271:1'),
(5502,1124,'_ef_status_date','2026-11-29 15:18:04'),
(5503,982,'_ef_status_date','2026-11-29 14:59:38'),
(5504,981,'_ef_status_date','2026-11-29 14:59:39'),
(5505,669,'_edit_lock','1795886764:1'),
(5506,188,'_edit_lock','1795796608:1'),
(5869,189,'_edit_lock','1795798462:1'),
(5870,1214,'_edit_lock','1795799147:1'),
(5871,1214,'_wp_trash_meta_status','publish'),
(5872,1214,'_wp_trash_meta_time','1795799175'),
(5987,1239,'_ef_category','Bireysel Antrenman'),
(5988,1240,'_ef_category','Bireysel Antrenman'),
(5989,1241,'_ef_category','Bireysel Antrenman'),
(5990,1242,'_ef_category','Bireysel Antrenman'),
(5991,1243,'_ef_category','Grup Antrenmanı'),
(5992,1244,'_ef_category','Grup Antrenmanı'),
(5993,1245,'_ef_category','Grup Antrenmanı'),
(5994,1246,'_ef_category','Grup Antrenmanı'),
(6309,1317,'_ef_name','TEST 5!!!!'),
(6310,1317,'_ef_email','test@gmail.com'),
(6311,1317,'_ef_phone','055555555555'),
(6312,1317,'_ef_plan_id','210'),
(6313,1317,'_ef_address','ddd'),
(6314,1317,'_ef_status','confirmed'),
(6315,1317,'_ef_reference','EF-U-20261128-8E4284'),
(6316,1317,'_ef_consent','2026-11-28 16:44:02'),
(6431,187,'_ef_focus','Kuvvet ve kas kütlesi gelişimi'),
(6432,187,'_ef_suitable','Orta-ileri seviye; ağırlık antrenmanına alışkınlar'),
(6433,187,'_ef_equipment','Barbell, dambıl, rack'),
(6434,187,'_ef_expect','Bileşik hareketlerle kuvveti artırır, kas kütlesini geliştirir ve teknik doğruluğu eğitmen eşliğinde pekiştirir.'),
(6435,187,'_ef_objectives','[{\"text\":\"Maksimum kuvvet artışı\"},{\"text\":\"Kas kütlesi gelişimi\"},{\"text\":\"Teknik mükemmelliyet\"}]'),
(6436,187,'_ef_benefits','[{\"text\":\"Bilimsel programlama\"},{\"text\":\"Eğitmen gözetiminde güvenlik\"},{\"text\":\"Ölçülebilir ilerleme\"}]'),
(6437,187,'_ef_prepare','[{\"text\":\"Antrenman ayakkabısı ve kemer (varsa)\"},{\"text\":\"Su\"},{\"text\":\"Derse iyi ısınmış gelin\"}]'),
(6438,187,'_ef_session_parts','[{\"part\":\"Isınma ve bar mobilizasyonu\",\"duration\":\"10 dk\"},{\"part\":\"Ana kuvvet bloğu\",\"duration\":\"40 dk\"},{\"part\":\"Soğuma ve esneme\",\"duration\":\"10 dk\"}]'),
(6439,186,'_ef_focus','Kardiyo dayanıklılığı ve ritimli tempo'),
(6440,186,'_ef_suitable','Her seviye; bisiklet antrenmanını sevenler'),
(6441,186,'_ef_equipment','Spinning bisikleti, su, havlu'),
(6442,186,'_ef_expect','Müzik eşliğinde değişen direnç ve tempolarla kardiyo sistemini güçlendirir, bacak kaslarını dayanıklı hale getirir.'),
(6443,186,'_ef_objectives','[{\"text\":\"VO2 max gelişimi\"},{\"text\":\"Bacak dayanıklılığı\"},{\"text\":\"Kalori yakımı\"}]'),
(6444,186,'_ef_benefits','[{\"text\":\"Enerjik grup atmosferi\"},{\"text\":\"Yoğunluk ayarlanabilir\"},{\"text\":\"Eklem dostu kardiyo\"}]'),
(6445,186,'_ef_prepare','[{\"text\":\"Su şişesi ve havlu\"},{\"text\":\"Sıkı oturan antrenman ayakkabısı\"},{\"text\":\"Derse 10 dakika önce gelin\"}]'),
(6446,186,'_ef_session_parts','[{\"part\":\"Isınma sürüşü\",\"duration\":\"8 dk\"},{\"part\":\"Tempolu aralıklar\",\"duration\":\"29 dk\"},{\"part\":\"Soğuma sürüşü\",\"duration\":\"8 dk\"}]'),
(6447,185,'_ef_focus','Fonksiyonel hareket, denge ve koordinasyon'),
(6448,185,'_ef_suitable','Orta seviye; günlük hareket kalitesini artırmak isteyenler'),
(6449,185,'_ef_equipment','TRX, kettlebell, medicine ball'),
(6450,185,'_ef_expect','Çoklu düzlemde yapılan hareketlerle günlük yaşam hareketlerini güçlendirir, denge ve koordinasyonu geliştirir.'),
(6451,185,'_ef_objectives','[{\"text\":\"Hareket verimliliği\"},{\"text\":\"Denge ve stabilite\"},{\"text\":\"Sakatlanma riskinde azalma\"}]'),
(6452,185,'_ef_benefits','[{\"text\":\"Uygulamalı güç\"},{\"text\":\"Çeşitli ekipman deneyimi\"},{\"text\":\"Eğitmen geri bildirimi\"}]'),
(6453,185,'_ef_prepare','[{\"text\":\"Antrenman ayakkabısı\"},{\"text\":\"Su ve havlu\"},{\"text\":\"Hareket alanı bırakacak kıyafet\"}]'),
(6454,185,'_ef_session_parts','[{\"part\":\"Mobilite ve aktivasyon\",\"duration\":\"10 dk\"},{\"part\":\"Fonksiyonel devre\",\"duration\":\"35 dk\"},{\"part\":\"Soğuma\",\"duration\":\"10 dk\"}]'),
(6455,184,'_ef_focus','Esneklik, denge ve zihinsel rahatlama'),
(6456,184,'_ef_suitable','Her seviye; stres azaltmak isteyenler'),
(6457,184,'_ef_equipment','Yoga matı (varsa), blok'),
(6458,184,'_ef_expect','Nefes eşliğinde yapılan akışlarla kas esnekliğini artırır, dengeyi geliştirir ve zihni sakinleştirir.'),
(6459,184,'_ef_objectives','[{\"text\":\"Esneklik artışı\"},{\"text\":\"Denge ve koordinasyon\"},{\"text\":\"Stres azaltma\"}]'),
(6460,184,'_ef_benefits','[{\"text\":\"Zihin-beden bütünlüğü\"},{\"text\":\"Düşük tempolu iyileşme\"},{\"text\":\"Uyku kalitesinde iyileşme\"}]'),
(6461,184,'_ef_prepare','[{\"text\":\"Rahat kıyafet\"},{\"text\":\"Mat (varsa getirin)\"},{\"text\":\"Derse açık karnına gelin\"}]'),
(6462,184,'_ef_session_parts','[{\"part\":\"Nefes farkındalığı\",\"duration\":\"10 dk\"},{\"part\":\"Hatha/vinyasa akışı\",\"duration\":\"40 dk\"},{\"part\":\"Savasana ve dinlenme\",\"duration\":\"10 dk\"}]'),
(6463,183,'_ef_focus','Core stabilite, postür ve esneklik'),
(6464,183,'_ef_suitable','Her seviye; özellikle bel ağrısı ve duruş sorunu olanlar'),
(6465,183,'_ef_equipment','Mat, pilates topu, lastik bant'),
(6466,183,'_ef_expect','Kontrollü nefes ve hareketlerle derin karın kaslarını güçlendirir, omurga hizasını iyileştirir ve vücut farkındalığını artırır.'),
(6467,183,'_ef_objectives','[{\"text\":\"Core kaslarında güçlenme\"},{\"text\":\"Postür düzeltme\"},{\"text\":\"Esneklik ve denge gelişimi\"}]'),
(6468,183,'_ef_benefits','[{\"text\":\"Düşük etkili, eklem dostu\"},{\"text\":\"Bel ve boyun ağrısında rahatlama\"},{\"text\":\"Zihinsel odaklanma\"}]'),
(6469,183,'_ef_prepare','[{\"text\":\"Rahat giyim ve mat\"},{\"text\":\"Su şişesi\"},{\"text\":\"Derse tok karnına gelmeyin\"}]'),
(6470,183,'_ef_session_parts','[{\"part\":\"Nefes ve aktivasyon\",\"duration\":\"10 dk\"},{\"part\":\"Mat pilates akışı\",\"duration\":\"30 dk\"},{\"part\":\"Soğuma ve germe\",\"duration\":\"10 dk\"}]'),
(6471,182,'_ef_focus','Kardiyo dayanıklılığı ve yağ yakımı'),
(6472,182,'_ef_suitable','Orta-ileri seviye, tempolu çalışmaya alışkın kişiler'),
(6473,182,'_ef_equipment','Koşu bandı, dambıl, kettlebells'),
(6474,182,'_ef_expect','Kısa süreli yüksek yoğunluklu aralıklarla kardiyo kapasiteni artırır, kalori yakımını hızlandırır ve dayanıklılığını geliştirir.'),
(6475,182,'_ef_objectives','[{\"text\":\"Kardiyo kapasitesinde artış\"},{\"text\":\"Yağ yakımında verimlilik\"},{\"text\":\"TOPS (hızlı toparlanma) gelişimi\"}]'),
(6476,182,'_ef_benefits','[{\"text\":\"Kısa sürede yüksek verim\"},{\"text\":\"Eğitmen eşliğinde doğru tempo\"},{\"text\":\"Grup motivasyonu\"}]'),
(6477,182,'_ef_prepare','[{\"text\":\"Rahat koşu ayakkabısı\"},{\"text\":\"Su şişesi\"},{\"text\":\"Derse 10 dakika önce ısınma\"}]'),
(6478,182,'_ef_session_parts','[{\"part\":\"Isınma ve mobilite\",\"duration\":\"8 dk\"},{\"part\":\"Aralıklı HIIT blokları\",\"duration\":\"25 dk\"},{\"part\":\"Soğuma ve esneme\",\"duration\":\"7 dk\"}]'),
(6479,675,'_ef_gallery','132,133,134,2084,2085'),
(6480,675,'_ef_rules','[{\"text\":\"Salona girişte ayakkabı değiştirin; ekipmanları kullan sonrası silin.\"},{\"text\":\"Alanı kullandıktan sonra temiz ve düzenli bırakın.\"},{\"text\":\"Kurallara uymayan kullanım tesis yetkilileri tarafından durdurulabilir.\"}]'),
(6481,675,'_ef_accessibility','Salon zemininde engelsiz geçiş ve geniş hareket koridorları vardır.'),
(6482,675,'_ef_reservation','Kullanım için üyelik veya randevu yeterlidir; detaylar için resepsiyona başvurabilirsiniz.'),
(6483,675,'_ef_price','Üyelik veya günlük geçiş ile kullanılır'),
(6484,674,'_ef_gallery','1421,160'),
(6485,674,'_ef_rules','[{\"text\":\"Üyelik ve randevu işlemleri resepsiyondan yürütülür; kimlik veya başvuru numaranızı hazırlayın.\"},{\"text\":\"Alanı kullandıktan sonra temiz ve düzenli bırakın.\"},{\"text\":\"Kurallara uymayan kullanım tesis yetkilileri tarafından durdurulabilir.\"}]'),
(6486,674,'_ef_accessibility','Resepsiyon masası yer seviyesinde ve tekerlekli sandalye ile erişilebilirdir.'),
(6487,674,'_ef_reservation','Kullanım için üyelik veya randevu yeterlidir; detaylar için resepsiyona başvurabilirsiniz.'),
(6488,674,'_ef_price','Tüm saatlerde hizmet'),
(6489,674,'_ef_related_facility','191'),
(6490,673,'_ef_gallery','161,2071,2075,2077'),
(6491,673,'_ef_rules','[{\"text\":\"Alan sessiz çalışma düzeninde kullanılır; yiyecek ve içecekleri kafe alanında tüketin.\"},{\"text\":\"Alanı kullandıktan sonra temiz ve düzenli bırakın.\"},{\"text\":\"Kurallara uymayan kullanım tesis yetkilileri tarafından durdurulabilir.\"}]'),
(6492,673,'_ef_accessibility','Oturma alanlarında engelli kullanıcı için uygun masa yüksekliği mevcuttur.'),
(6493,673,'_ef_reservation','Kullanım için üyelik veya randevu yeterlidir; detaylar için resepsiyona başvurabilirsiniz.'),
(6494,673,'_ef_price','Ücretsiz — randevu gerekmez'),
(6495,673,'_ef_related_facility','191'),
(6496,672,'_ef_gallery','1418,704'),
(6497,672,'_ef_rules','[{\"text\":\"Siparişler resepsiyondan veya kafe counterından verilir; antrenman öncesi hafif tercih edin.\"},{\"text\":\"Alanı kullandıktan sonra temiz ve düzenli bırakın.\"},{\"text\":\"Kurallara uymayan kullanım tesis yetkilileri tarafından durdurulabilir.\"}]'),
(6498,672,'_ef_accessibility','Kafe girişi basamaksız, masalar arası geçiş geniştir.'),
(6499,672,'_ef_reservation','Kullanım için üyelik veya randevu yeterlidir; detaylar için resepsiyona başvurabilirsiniz.'),
(6500,672,'_ef_price','Üyelere %10 indirim'),
(6501,672,'_ef_related_facility','191'),
(6502,671,'_ef_gallery','1417,134,136,2074'),
(6503,671,'_ef_rules','[{\"text\":\"Ekipmanları kullanmadan önce temizleyin; setler arası 30 saniye uzay boş bırakın.\"},{\"text\":\"Alanı kullandıktan sonra temiz ve düzenli bırakın.\"},{\"text\":\"Kurallara uymayan kullanım tesis yetkilileri tarafından durdurulabilir.\"}]'),
(6504,671,'_ef_accessibility','Kuvvet makinelerinde engelli kullanım için ayarlanabilir oturma yüksekliği vardır.'),
(6505,671,'_ef_reservation','Kullanım için üyelik veya randevu yeterlidir; detaylar için resepsiyona başvurabilirsiniz.'),
(6506,671,'_ef_price','Üyelik paketine dahildir'),
(6507,670,'_ef_gallery','1416,705'),
(6508,670,'_ef_rules','[{\"text\":\"Park alanı tesis kullanım süresince ücretsizdir; araç içinde değerli eşya bırakmayın.\"},{\"text\":\"Alanı kullandıktan sonra temiz ve düzenli bırakın.\"},{\"text\":\"Kurallara uymayan kullanım tesis yetkilileri tarafından durdurulabilir.\"}]'),
(6509,670,'_ef_accessibility','Engelli park alanları girişe en yakın konumdadır; asansör erişimi mevcuttur.'),
(6510,670,'_ef_reservation','Kullanım için üyelik veya randevu yeterlidir; detaylar için resepsiyona başvurabilirsiniz.'),
(6511,670,'_ef_price','Ücretsiz — randevu gerekmez'),
(6512,670,'_ef_related_facility','191'),
(6513,669,'_ef_gallery','1414,1415'),
(6514,669,'_ef_rules','[{\"text\":\"Duş süresi 15 dakika ile sınırlıdır; saunada havlu kullanımı zorunludur.\"},{\"text\":\"Alanı kullandıktan sonra temiz ve düzenli bırakın.\"},{\"text\":\"Kurallara uymayan kullanım tesis yetkilileri tarafından durdurulabilir.\"}]'),
(6515,669,'_ef_accessibility','Duş alanlarında kaymaz zemin ve tutunma barları bulunur.'),
(6516,669,'_ef_reservation','Kullanım için üyelik veya randevu yeterlidir; detaylar için resepsiyona başvurabilirsiniz.'),
(6517,669,'_ef_price','Üyeler için ücretsiz — yoğun saatlerde sırada bekleme olabilir'),
(6518,668,'_ef_gallery','1412,1413,2080'),
(6519,668,'_ef_rules','[{\"text\":\"Dolap anahtarı resepsiyondan alınır; değerli eşyalarınızı yanınızda bulundurun.\"},{\"text\":\"Alanı kullandıktan sonra temiz ve düzenli bırakın.\"},{\"text\":\"Kurallara uymayan kullanım tesis yetkilileri tarafından durdurulabilir.\"}]'),
(6520,668,'_ef_accessibility','Engelli erişimine uygun geniş kapı ve yer seviyesinde dolaplar mevcuttur.'),
(6521,668,'_ef_reservation','Kullanım için üyelik veya randevu yeterlidir; detaylar için resepsiyona başvurabilirsiniz.'),
(6522,668,'_ef_price','Üyeler için ücretsiz — randevu gerekmez'),
(6837,1412,'_wp_attached_file','elite-fitness/amenity-locker-1.jpg'),
(6838,1412,'_wp_attachment_metadata','a:6:{s:5:\"width\";i:1400;s:6:\"height\";i:2100;s:4:\"file\";s:34:\"elite-fitness/amenity-locker-1.jpg\";s:8:\"filesize\";i:277872;s:5:\"sizes\";a:0:{}s:10:\"image_meta\";a:13:{s:8:\"aperture\";s:1:\"0\";s:6:\"credit\";s:0:\"\";s:6:\"camera\";s:0:\"\";s:7:\"caption\";s:0:\"\";s:17:\"created_timestamp\";s:1:\"0\";s:9:\"copyright\";s:0:\"\";s:12:\"focal_length\";s:1:\"0\";s:3:\"iso\";s:1:\"0\";s:13:\"shutter_speed\";s:1:\"0\";s:5:\"title\";s:0:\"\";s:11:\"orientation\";s:1:\"1\";s:8:\"keywords\";a:0:{}s:3:\"alt\";s:0:\"\";}}'),
(6839,1413,'_wp_attached_file','elite-fitness/amenity-locker-2.jpg'),
(6840,1413,'_wp_attachment_metadata','a:6:{s:5:\"width\";i:1400;s:6:\"height\";i:2100;s:4:\"file\";s:34:\"elite-fitness/amenity-locker-2.jpg\";s:8:\"filesize\";i:459488;s:5:\"sizes\";a:0:{}s:10:\"image_meta\";a:13:{s:8:\"aperture\";s:1:\"0\";s:6:\"credit\";s:0:\"\";s:6:\"camera\";s:0:\"\";s:7:\"caption\";s:0:\"\";s:17:\"created_timestamp\";s:1:\"0\";s:9:\"copyright\";s:0:\"\";s:12:\"focal_length\";s:1:\"0\";s:3:\"iso\";s:1:\"0\";s:13:\"shutter_speed\";s:1:\"0\";s:5:\"title\";s:0:\"\";s:11:\"orientation\";s:1:\"1\";s:8:\"keywords\";a:0:{}s:3:\"alt\";s:0:\"\";}}'),
(6841,1414,'_wp_attached_file','elite-fitness/amenity-shower-1.jpg'),
(6842,1414,'_wp_attachment_metadata','a:6:{s:5:\"width\";i:1400;s:6:\"height\";i:933;s:4:\"file\";s:34:\"elite-fitness/amenity-shower-1.jpg\";s:8:\"filesize\";i:171614;s:5:\"sizes\";a:0:{}s:10:\"image_meta\";a:13:{s:8:\"aperture\";s:1:\"0\";s:6:\"credit\";s:0:\"\";s:6:\"camera\";s:0:\"\";s:7:\"caption\";s:0:\"\";s:17:\"created_timestamp\";s:1:\"0\";s:9:\"copyright\";s:0:\"\";s:12:\"focal_length\";s:1:\"0\";s:3:\"iso\";s:1:\"0\";s:13:\"shutter_speed\";s:1:\"0\";s:5:\"title\";s:0:\"\";s:11:\"orientation\";s:1:\"1\";s:8:\"keywords\";a:0:{}s:3:\"alt\";s:0:\"\";}}'),
(6843,1415,'_wp_attached_file','elite-fitness/amenity-shower-2.jpg'),
(6844,1415,'_wp_attachment_metadata','a:6:{s:5:\"width\";i:1400;s:6:\"height\";i:2100;s:4:\"file\";s:34:\"elite-fitness/amenity-shower-2.jpg\";s:8:\"filesize\";i:272218;s:5:\"sizes\";a:0:{}s:10:\"image_meta\";a:13:{s:8:\"aperture\";s:1:\"0\";s:6:\"credit\";s:0:\"\";s:6:\"camera\";s:0:\"\";s:7:\"caption\";s:0:\"\";s:17:\"created_timestamp\";s:1:\"0\";s:9:\"copyright\";s:0:\"\";s:12:\"focal_length\";s:1:\"0\";s:3:\"iso\";s:1:\"0\";s:13:\"shutter_speed\";s:1:\"0\";s:5:\"title\";s:0:\"\";s:11:\"orientation\";s:1:\"1\";s:8:\"keywords\";a:0:{}s:3:\"alt\";s:0:\"\";}}'),
(6845,1416,'_wp_attached_file','elite-fitness/amenity-parking-1.jpg'),
(6846,1416,'_wp_attachment_metadata','a:6:{s:5:\"width\";i:1400;s:6:\"height\";i:2100;s:4:\"file\";s:35:\"elite-fitness/amenity-parking-1.jpg\";s:8:\"filesize\";i:414001;s:5:\"sizes\";a:0:{}s:10:\"image_meta\";a:13:{s:8:\"aperture\";s:1:\"0\";s:6:\"credit\";s:0:\"\";s:6:\"camera\";s:0:\"\";s:7:\"caption\";s:0:\"\";s:17:\"created_timestamp\";s:1:\"0\";s:9:\"copyright\";s:0:\"\";s:12:\"focal_length\";s:1:\"0\";s:3:\"iso\";s:1:\"0\";s:13:\"shutter_speed\";s:1:\"0\";s:5:\"title\";s:0:\"\";s:11:\"orientation\";s:1:\"1\";s:8:\"keywords\";a:0:{}s:3:\"alt\";s:0:\"\";}}'),
(6847,1417,'_wp_attached_file','elite-fitness/amenity-equipment-1.jpg'),
(6848,1417,'_wp_attachment_metadata','a:6:{s:5:\"width\";i:1400;s:6:\"height\";i:933;s:4:\"file\";s:37:\"elite-fitness/amenity-equipment-1.jpg\";s:8:\"filesize\";i:159077;s:5:\"sizes\";a:0:{}s:10:\"image_meta\";a:13:{s:8:\"aperture\";s:1:\"0\";s:6:\"credit\";s:8:\"JDgromov\";s:6:\"camera\";s:0:\"\";s:7:\"caption\";s:0:\"\";s:17:\"created_timestamp\";s:1:\"0\";s:9:\"copyright\";s:12:\"@JDstudiouae\";s:12:\"focal_length\";s:1:\"0\";s:3:\"iso\";s:1:\"0\";s:13:\"shutter_speed\";s:1:\"0\";s:5:\"title\";s:0:\"\";s:11:\"orientation\";s:1:\"1\";s:8:\"keywords\";a:0:{}s:3:\"alt\";s:0:\"\";}}'),
(6849,1418,'_wp_attached_file','elite-fitness/amenity-cafe-1.jpg'),
(6850,1418,'_wp_attachment_metadata','a:6:{s:5:\"width\";i:1400;s:6:\"height\";i:1867;s:4:\"file\";s:32:\"elite-fitness/amenity-cafe-1.jpg\";s:8:\"filesize\";i:289295;s:5:\"sizes\";a:0:{}s:10:\"image_meta\";a:13:{s:8:\"aperture\";s:1:\"0\";s:6:\"credit\";s:0:\"\";s:6:\"camera\";s:0:\"\";s:7:\"caption\";s:0:\"\";s:17:\"created_timestamp\";s:1:\"0\";s:9:\"copyright\";s:0:\"\";s:12:\"focal_length\";s:1:\"0\";s:3:\"iso\";s:1:\"0\";s:13:\"shutter_speed\";s:1:\"0\";s:5:\"title\";s:0:\"\";s:11:\"orientation\";s:1:\"1\";s:8:\"keywords\";a:0:{}s:3:\"alt\";s:0:\"\";}}'),
(6851,1419,'_wp_attached_file','elite-fitness/amenity-lounge-1.jpg'),
(6852,1419,'_wp_attachment_metadata','a:6:{s:5:\"width\";i:1400;s:6:\"height\";i:2100;s:4:\"file\";s:34:\"elite-fitness/amenity-lounge-1.jpg\";s:8:\"filesize\";i:224782;s:5:\"sizes\";a:0:{}s:10:\"image_meta\";a:13:{s:8:\"aperture\";s:1:\"0\";s:6:\"credit\";s:0:\"\";s:6:\"camera\";s:0:\"\";s:7:\"caption\";s:0:\"\";s:17:\"created_timestamp\";s:1:\"0\";s:9:\"copyright\";s:0:\"\";s:12:\"focal_length\";s:1:\"0\";s:3:\"iso\";s:1:\"0\";s:13:\"shutter_speed\";s:1:\"0\";s:5:\"title\";s:0:\"\";s:11:\"orientation\";s:1:\"1\";s:8:\"keywords\";a:0:{}s:3:\"alt\";s:0:\"\";}}'),
(6855,1421,'_wp_attached_file','elite-fitness/amenity-reception-1.jpg'),
(6856,1421,'_wp_attachment_metadata','a:6:{s:5:\"width\";i:1400;s:6:\"height\";i:935;s:4:\"file\";s:37:\"elite-fitness/amenity-reception-1.jpg\";s:8:\"filesize\";i:109755;s:5:\"sizes\";a:0:{}s:10:\"image_meta\";a:13:{s:8:\"aperture\";s:1:\"0\";s:6:\"credit\";s:0:\"\";s:6:\"camera\";s:0:\"\";s:7:\"caption\";s:0:\"\";s:17:\"created_timestamp\";s:1:\"0\";s:9:\"copyright\";s:0:\"\";s:12:\"focal_length\";s:1:\"0\";s:3:\"iso\";s:1:\"0\";s:13:\"shutter_speed\";s:1:\"0\";s:5:\"title\";s:0:\"\";s:11:\"orientation\";s:1:\"1\";s:8:\"keywords\";a:0:{}s:3:\"alt\";s:0:\"\";}}'),
(7090,673,'_edit_lock','1795964562:1'),
(7091,166,'_edit_lock','1795885829:1'),
(7454,673,'_edit_last','1'),
(8083,8,'_edit_lock','1795890311:1'),
(8084,164,'_edit_last','1'),
(8085,675,'_edit_lock','1795965341:1'),
(8086,675,'_edit_last','1'),
(8087,675,'_ef_related_facility',''),
(8397,674,'_edit_lock','1795898201:1'),
(8398,1774,'_ef_training_type','group'),
(8399,1774,'_ef_trainer_id','169'),
(8400,1774,'_ef_package_id','0'),
(8401,1774,'_ef_name','TEST TEST TEST'),
(8402,1774,'_ef_email','test@gmail.com'),
(8403,1774,'_ef_phone','055555555555'),
(8404,1774,'_ef_date','2026-11-30'),
(8405,1774,'_ef_time','07:00'),
(8406,1774,'_ef_duration','60'),
(8407,1774,'_ef_message','lkfmlm'),
(8408,1774,'_ef_status','rejected'),
(8409,1774,'_ef_reference','EF-R-20261128-9D11B1'),
(8410,1774,'_ef_consent','2026-11-28 23:39:34'),
(8411,1774,'_edit_lock','1795898352:1'),
(8412,1774,'_edit_last','1'),
(8413,13,'_edit_lock','1795900449:1'),
(8414,676,'_edit_lock','1795900545:1'),
(8415,1775,'_ef_training_type','individual'),
(8416,1775,'_ef_trainer_id','164'),
(8417,1775,'_ef_package_id','170'),
(8418,1775,'_ef_name','BUGUN TESTİ'),
(8419,1775,'_ef_email','test@gmail.com'),
(8420,1775,'_ef_phone','055555555555'),
(8421,1775,'_ef_date','2026-11-30'),
(8422,1775,'_ef_time','14:30'),
(8423,1775,'_ef_duration','60'),
(8424,1775,'_ef_message','dsd'),
(8425,1775,'_ef_status','rejected'),
(8426,1775,'_ef_reference','EF-R-20261129-491A5A'),
(8427,1775,'_ef_consent','2026-11-29 14:53:21'),
(8428,1775,'_edit_lock','1795953218:1'),
(8429,1775,'_ef_status_date','2026-11-29 15:17:56'),
(8430,1774,'_ef_status_date','2026-11-29 14:59:34'),
(8431,1317,'_ef_status_date','2026-11-29 14:59:49'),
(8432,954,'_ef_status_date','2026-11-29 14:59:51'),
(8837,980,'_ef_status_date','2026-11-29 15:18:06'),
(9336,1969,'_ef_training_type','group'),
(9337,1969,'_ef_class_id','186'),
(9338,1969,'_ef_trainer_id','168'),
(9339,1969,'_ef_package_id','0'),
(9340,1969,'_ef_name','Ddddd'),
(9341,1969,'_ef_email','eeee@gmail.com'),
(9342,1969,'_ef_phone','055555555555'),
(9343,1969,'_ef_date','2026-12-11'),
(9344,1969,'_ef_time','19:00'),
(9345,1969,'_ef_duration','45'),
(9346,1969,'_ef_status','confirmed'),
(9347,1969,'_ef_reference','EF-G-20261129-92DAF3'),
(9348,1969,'_ef_consent','2026-11-29 16:20:52'),
(9349,1969,'_ef_status_date','2026-11-29 16:21:10'),
(9467,1995,'_ef_training_type','individual'),
(9468,1995,'_ef_trainer_id','165'),
(9469,1995,'_ef_package_id','172'),
(9470,1995,'_ef_name','sonnnn'),
(9471,1995,'_ef_email','tetttt@gmail.com'),
(9472,1995,'_ef_phone','055555555555'),
(9473,1995,'_ef_date','2026-12-05'),
(9474,1995,'_ef_time','09:00'),
(9475,1995,'_ef_duration','60'),
(9476,1995,'_ef_message','cc'),
(9477,1995,'_ef_status','pending'),
(9478,1995,'_ef_reference','EF-R-20261129-6FF69B'),
(9479,1995,'_ef_consent','2026-11-29 16:44:38'),
(9682,2042,'_wp_attached_file','2026/11/yoga.jpg'),
(9683,2042,'_wp_attachment_metadata','a:6:{s:5:\"width\";i:1400;s:6:\"height\";i:933;s:4:\"file\";s:16:\"2026/11/yoga.jpg\";s:8:\"filesize\";i:155799;s:5:\"sizes\";a:0:{}s:10:\"image_meta\";a:13:{s:8:\"aperture\";s:1:\"0\";s:6:\"credit\";s:0:\"\";s:6:\"camera\";s:0:\"\";s:7:\"caption\";s:0:\"\";s:17:\"created_timestamp\";s:1:\"0\";s:9:\"copyright\";s:0:\"\";s:12:\"focal_length\";s:1:\"0\";s:3:\"iso\";s:1:\"0\";s:13:\"shutter_speed\";s:1:\"0\";s:5:\"title\";s:0:\"\";s:11:\"orientation\";s:1:\"0\";s:8:\"keywords\";a:0:{}s:3:\"alt\";s:0:\"\";}}'),
(9684,2043,'_wp_attached_file','2026/11/weights.jpg'),
(9685,2043,'_wp_attachment_metadata','a:6:{s:5:\"width\";i:1400;s:6:\"height\";i:933;s:4:\"file\";s:19:\"2026/11/weights.jpg\";s:8:\"filesize\";i:160140;s:5:\"sizes\";a:0:{}s:10:\"image_meta\";a:13:{s:8:\"aperture\";s:1:\"0\";s:6:\"credit\";s:0:\"\";s:6:\"camera\";s:0:\"\";s:7:\"caption\";s:0:\"\";s:17:\"created_timestamp\";s:1:\"0\";s:9:\"copyright\";s:0:\"\";s:12:\"focal_length\";s:1:\"0\";s:3:\"iso\";s:1:\"0\";s:13:\"shutter_speed\";s:1:\"0\";s:5:\"title\";s:0:\"\";s:11:\"orientation\";s:1:\"0\";s:8:\"keywords\";a:0:{}s:3:\"alt\";s:0:\"\";}}'),
(9686,169,'_edit_last','1'),
(9687,169,'_ef_gallery','2042,2043'),
(9808,2070,'_wp_attached_file','2026/11/free_it_certifications.png'),
(9809,2070,'_wp_attachment_metadata','a:6:{s:5:\"width\";i:630;s:6:\"height\";i:552;s:4:\"file\";s:34:\"2026/11/free_it_certifications.png\";s:8:\"filesize\";i:652186;s:5:\"sizes\";a:0:{}s:10:\"image_meta\";a:13:{s:8:\"aperture\";s:1:\"0\";s:6:\"credit\";s:0:\"\";s:6:\"camera\";s:0:\"\";s:7:\"caption\";s:0:\"\";s:17:\"created_timestamp\";s:1:\"0\";s:9:\"copyright\";s:0:\"\";s:12:\"focal_length\";s:1:\"0\";s:3:\"iso\";s:1:\"0\";s:13:\"shutter_speed\";s:1:\"0\";s:5:\"title\";s:0:\"\";s:11:\"orientation\";s:1:\"0\";s:8:\"keywords\";a:0:{}s:3:\"alt\";s:0:\"\";}}'),
(9810,2071,'_wp_attached_file','2026/11/Gorsel1.webp'),
(9811,2071,'_wp_attachment_metadata','a:6:{s:5:\"width\";i:800;s:6:\"height\";i:533;s:4:\"file\";s:20:\"2026/11/Gorsel1.webp\";s:8:\"filesize\";i:72238;s:5:\"sizes\";a:0:{}s:10:\"image_meta\";a:13:{s:8:\"aperture\";s:1:\"0\";s:6:\"credit\";s:0:\"\";s:6:\"camera\";s:0:\"\";s:7:\"caption\";s:0:\"\";s:17:\"created_timestamp\";s:1:\"0\";s:9:\"copyright\";s:0:\"\";s:12:\"focal_length\";s:1:\"0\";s:3:\"iso\";s:1:\"0\";s:13:\"shutter_speed\";s:1:\"0\";s:5:\"title\";s:0:\"\";s:11:\"orientation\";s:1:\"0\";s:8:\"keywords\";a:0:{}s:3:\"alt\";s:0:\"\";}}'),
(9812,2072,'_wp_attached_file','2026/11/images.jpg'),
(9813,2072,'_wp_attachment_metadata','a:6:{s:5:\"width\";i:739;s:6:\"height\";i:415;s:4:\"file\";s:18:\"2026/11/images.jpg\";s:8:\"filesize\";i:37913;s:5:\"sizes\";a:0:{}s:10:\"image_meta\";a:13:{s:8:\"aperture\";s:1:\"0\";s:6:\"credit\";s:0:\"\";s:6:\"camera\";s:0:\"\";s:7:\"caption\";s:0:\"\";s:17:\"created_timestamp\";s:1:\"0\";s:9:\"copyright\";s:0:\"\";s:12:\"focal_length\";s:1:\"0\";s:3:\"iso\";s:1:\"0\";s:13:\"shutter_speed\";s:1:\"0\";s:5:\"title\";s:0:\"\";s:11:\"orientation\";s:1:\"0\";s:8:\"keywords\";a:0:{}s:3:\"alt\";s:0:\"\";}}'),
(9814,2073,'_wp_attached_file','2026/11/1000_F_173896685_3Q3Vv2aCRkm9irKWD1g5BqASx6seST8L.jpg'),
(9815,2073,'_wp_attachment_metadata','a:6:{s:5:\"width\";i:1000;s:6:\"height\";i:667;s:4:\"file\";s:61:\"2026/11/1000_F_173896685_3Q3Vv2aCRkm9irKWD1g5BqASx6seST8L.jpg\";s:8:\"filesize\";i:179541;s:5:\"sizes\";a:0:{}s:10:\"image_meta\";a:13:{s:8:\"aperture\";s:1:\"0\";s:6:\"credit\";s:0:\"\";s:6:\"camera\";s:0:\"\";s:7:\"caption\";s:0:\"\";s:17:\"created_timestamp\";s:1:\"0\";s:9:\"copyright\";s:0:\"\";s:12:\"focal_length\";s:1:\"0\";s:3:\"iso\";s:1:\"0\";s:13:\"shutter_speed\";s:1:\"0\";s:5:\"title\";s:0:\"\";s:11:\"orientation\";s:1:\"0\";s:8:\"keywords\";a:0:{}s:3:\"alt\";s:0:\"\";}}'),
(9816,2074,'_wp_attached_file','2026/11/Gorsel1-1.webp'),
(9817,2074,'_wp_attachment_metadata','a:6:{s:5:\"width\";i:800;s:6:\"height\";i:533;s:4:\"file\";s:22:\"2026/11/Gorsel1-1.webp\";s:8:\"filesize\";i:72238;s:5:\"sizes\";a:0:{}s:10:\"image_meta\";a:13:{s:8:\"aperture\";s:1:\"0\";s:6:\"credit\";s:0:\"\";s:6:\"camera\";s:0:\"\";s:7:\"caption\";s:0:\"\";s:17:\"created_timestamp\";s:1:\"0\";s:9:\"copyright\";s:0:\"\";s:12:\"focal_length\";s:1:\"0\";s:3:\"iso\";s:1:\"0\";s:13:\"shutter_speed\";s:1:\"0\";s:5:\"title\";s:0:\"\";s:11:\"orientation\";s:1:\"0\";s:8:\"keywords\";a:0:{}s:3:\"alt\";s:0:\"\";}}'),
(9818,2075,'_wp_attached_file','2026/11/homegyminteriordesign4_68de63fe51310.jpg'),
(9819,2075,'_wp_attachment_metadata','a:6:{s:5:\"width\";i:1366;s:6:\"height\";i:912;s:4:\"file\";s:48:\"2026/11/homegyminteriordesign4_68de63fe51310.jpg\";s:8:\"filesize\";i:373742;s:5:\"sizes\";a:0:{}s:10:\"image_meta\";a:13:{s:8:\"aperture\";s:1:\"0\";s:6:\"credit\";s:12:\"Shutterstock\";s:6:\"camera\";s:0:\"\";s:7:\"caption\";s:0:\"\";s:17:\"created_timestamp\";s:1:\"0\";s:9:\"copyright\";s:76:\"Copyright (c) 2025 Shutterstock AI/Shutterstock.  No use without permission.\";s:12:\"focal_length\";s:1:\"0\";s:3:\"iso\";s:1:\"0\";s:13:\"shutter_speed\";s:1:\"0\";s:5:\"title\";s:65:\"Beautiful,Hotel,Luxury,Modern,Brown,Apartment,Gym,Interior,Design\";s:11:\"orientation\";s:1:\"0\";s:8:\"keywords\";a:1:{i:0;s:86:\"generative,ai generated image,ai generated,ai image,ai,shutterstock.ai,generated image\";}s:3:\"alt\";s:0:\"\";}}'),
(9820,668,'_edit_lock','1795964747:1'),
(9821,2076,'_wp_attached_file','2026/11/OTOPARK_KATI-17.avif'),
(9822,2076,'_wp_attachment_metadata','a:6:{s:5:\"width\";i:989;s:6:\"height\";i:700;s:4:\"file\";s:28:\"2026/11/OTOPARK_KATI-17.avif\";s:8:\"filesize\";i:15234;s:5:\"sizes\";a:0:{}s:10:\"image_meta\";a:13:{s:8:\"aperture\";s:1:\"0\";s:6:\"credit\";s:0:\"\";s:6:\"camera\";s:0:\"\";s:7:\"caption\";s:0:\"\";s:17:\"created_timestamp\";s:1:\"0\";s:9:\"copyright\";s:0:\"\";s:12:\"focal_length\";s:1:\"0\";s:3:\"iso\";s:1:\"0\";s:13:\"shutter_speed\";s:1:\"0\";s:5:\"title\";s:0:\"\";s:11:\"orientation\";s:1:\"0\";s:8:\"keywords\";a:0:{}s:3:\"alt\";s:0:\"\";}}'),
(9823,2077,'_wp_attached_file','2026/11/images-1.jpg'),
(9824,2077,'_wp_attachment_metadata','a:6:{s:5:\"width\";i:739;s:6:\"height\";i:415;s:4:\"file\";s:20:\"2026/11/images-1.jpg\";s:8:\"filesize\";i:37913;s:5:\"sizes\";a:0:{}s:10:\"image_meta\";a:13:{s:8:\"aperture\";s:1:\"0\";s:6:\"credit\";s:0:\"\";s:6:\"camera\";s:0:\"\";s:7:\"caption\";s:0:\"\";s:17:\"created_timestamp\";s:1:\"0\";s:9:\"copyright\";s:0:\"\";s:12:\"focal_length\";s:1:\"0\";s:3:\"iso\";s:1:\"0\";s:13:\"shutter_speed\";s:1:\"0\";s:5:\"title\";s:0:\"\";s:11:\"orientation\";s:1:\"0\";s:8:\"keywords\";a:0:{}s:3:\"alt\";s:0:\"\";}}'),
(9825,2078,'_wp_attached_file','2026/11/images-2.jpg'),
(9826,2078,'_wp_attachment_metadata','a:6:{s:5:\"width\";i:739;s:6:\"height\";i:415;s:4:\"file\";s:20:\"2026/11/images-2.jpg\";s:8:\"filesize\";i:37913;s:5:\"sizes\";a:0:{}s:10:\"image_meta\";a:13:{s:8:\"aperture\";s:1:\"0\";s:6:\"credit\";s:0:\"\";s:6:\"camera\";s:0:\"\";s:7:\"caption\";s:0:\"\";s:17:\"created_timestamp\";s:1:\"0\";s:9:\"copyright\";s:0:\"\";s:12:\"focal_length\";s:1:\"0\";s:3:\"iso\";s:1:\"0\";s:13:\"shutter_speed\";s:1:\"0\";s:5:\"title\";s:0:\"\";s:11:\"orientation\";s:1:\"0\";s:8:\"keywords\";a:0:{}s:3:\"alt\";s:0:\"\";}}'),
(9827,2079,'_wp_attached_file','2026/11/1000_F_173896685_3Q3Vv2aCRkm9irKWD1g5BqASx6seST8L-1.jpg'),
(9828,2079,'_wp_attachment_metadata','a:6:{s:5:\"width\";i:1000;s:6:\"height\";i:667;s:4:\"file\";s:63:\"2026/11/1000_F_173896685_3Q3Vv2aCRkm9irKWD1g5BqASx6seST8L-1.jpg\";s:8:\"filesize\";i:179541;s:5:\"sizes\";a:0:{}s:10:\"image_meta\";a:13:{s:8:\"aperture\";s:1:\"0\";s:6:\"credit\";s:0:\"\";s:6:\"camera\";s:0:\"\";s:7:\"caption\";s:0:\"\";s:17:\"created_timestamp\";s:1:\"0\";s:9:\"copyright\";s:0:\"\";s:12:\"focal_length\";s:1:\"0\";s:3:\"iso\";s:1:\"0\";s:13:\"shutter_speed\";s:1:\"0\";s:5:\"title\";s:0:\"\";s:11:\"orientation\";s:1:\"0\";s:8:\"keywords\";a:0:{}s:3:\"alt\";s:0:\"\";}}'),
(9829,2080,'_wp_attached_file','2026/11/7e85b8b98aae2171967915efa15e4edd.jpg'),
(9830,2080,'_wp_attachment_metadata','a:6:{s:5:\"width\";i:736;s:6:\"height\";i:545;s:4:\"file\";s:44:\"2026/11/7e85b8b98aae2171967915efa15e4edd.jpg\";s:8:\"filesize\";i:70058;s:5:\"sizes\";a:0:{}s:10:\"image_meta\";a:13:{s:8:\"aperture\";s:1:\"0\";s:6:\"credit\";s:0:\"\";s:6:\"camera\";s:0:\"\";s:7:\"caption\";s:0:\"\";s:17:\"created_timestamp\";s:1:\"0\";s:9:\"copyright\";s:0:\"\";s:12:\"focal_length\";s:1:\"0\";s:3:\"iso\";s:1:\"0\";s:13:\"shutter_speed\";s:1:\"0\";s:5:\"title\";s:0:\"\";s:11:\"orientation\";s:1:\"0\";s:8:\"keywords\";a:0:{}s:3:\"alt\";s:0:\"\";}}'),
(9831,668,'_edit_last','1'),
(9832,668,'_ef_related_facility',''),
(9833,671,'_edit_lock','1795965530:1'),
(9834,671,'_edit_last','1'),
(9835,671,'_ef_related_facility',''),
(9836,2083,'_wp_attached_file','2026/11/7e85b8b98aae2171967915efa15e4edd-1.jpg'),
(9837,2083,'_wp_attachment_metadata','a:6:{s:5:\"width\";i:736;s:6:\"height\";i:545;s:4:\"file\";s:46:\"2026/11/7e85b8b98aae2171967915efa15e4edd-1.jpg\";s:8:\"filesize\";i:70058;s:5:\"sizes\";a:0:{}s:10:\"image_meta\";a:13:{s:8:\"aperture\";s:1:\"0\";s:6:\"credit\";s:0:\"\";s:6:\"camera\";s:0:\"\";s:7:\"caption\";s:0:\"\";s:17:\"created_timestamp\";s:1:\"0\";s:9:\"copyright\";s:0:\"\";s:12:\"focal_length\";s:1:\"0\";s:3:\"iso\";s:1:\"0\";s:13:\"shutter_speed\";s:1:\"0\";s:5:\"title\";s:0:\"\";s:11:\"orientation\";s:1:\"0\";s:8:\"keywords\";a:0:{}s:3:\"alt\";s:0:\"\";}}'),
(9838,2084,'_wp_attached_file','2026/11/salon.jpg'),
(9839,2084,'_wp_attachment_metadata','a:6:{s:5:\"width\";i:471;s:6:\"height\";i:260;s:4:\"file\";s:17:\"2026/11/salon.jpg\";s:8:\"filesize\";i:26409;s:5:\"sizes\";a:0:{}s:10:\"image_meta\";a:13:{s:8:\"aperture\";s:1:\"0\";s:6:\"credit\";s:0:\"\";s:6:\"camera\";s:0:\"\";s:7:\"caption\";s:0:\"\";s:17:\"created_timestamp\";s:1:\"0\";s:9:\"copyright\";s:0:\"\";s:12:\"focal_length\";s:1:\"0\";s:3:\"iso\";s:1:\"0\";s:13:\"shutter_speed\";s:1:\"0\";s:5:\"title\";s:0:\"\";s:11:\"orientation\";s:1:\"0\";s:8:\"keywords\";a:0:{}s:3:\"alt\";s:0:\"\";}}'),
(9840,2085,'_wp_attached_file','2026/11/pngtree-contemporary-fitness-zone-with-cutting-edge-equipment-3d-rendered-gym-interior-image_3902206.jpg'),
(9841,2085,'_wp_attachment_metadata','a:6:{s:5:\"width\";i:640;s:6:\"height\";i:359;s:4:\"file\";s:112:\"2026/11/pngtree-contemporary-fitness-zone-with-cutting-edge-equipment-3d-rendered-gym-interior-image_3902206.jpg\";s:8:\"filesize\";i:37318;s:5:\"sizes\";a:0:{}s:10:\"image_meta\";a:13:{s:8:\"aperture\";s:1:\"0\";s:6:\"credit\";s:0:\"\";s:6:\"camera\";s:0:\"\";s:7:\"caption\";s:0:\"\";s:17:\"created_timestamp\";s:1:\"0\";s:9:\"copyright\";s:0:\"\";s:12:\"focal_length\";s:1:\"0\";s:3:\"iso\";s:1:\"0\";s:13:\"shutter_speed\";s:1:\"0\";s:5:\"title\";s:0:\"\";s:11:\"orientation\";s:1:\"0\";s:8:\"keywords\";a:0:{}s:3:\"alt\";s:0:\"\";}}');
/*!40000 ALTER TABLE `wp_postmeta` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `wp_posts`
--

DROP TABLE IF EXISTS `wp_posts`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8mb4 */;
CREATE TABLE `wp_posts` (
  `ID` bigint(20) unsigned NOT NULL AUTO_INCREMENT,
  `post_author` bigint(20) unsigned NOT NULL DEFAULT 0,
  `post_date` datetime NOT NULL DEFAULT '0000-00-00 00:00:00',
  `post_date_gmt` datetime NOT NULL DEFAULT '0000-00-00 00:00:00',
  `post_content` longtext NOT NULL,
  `post_title` text NOT NULL,
  `post_excerpt` text NOT NULL,
  `post_status` varchar(20) NOT NULL DEFAULT 'publish',
  `comment_status` varchar(20) NOT NULL DEFAULT 'open',
  `ping_status` varchar(20) NOT NULL DEFAULT 'open',
  `post_password` varchar(255) NOT NULL DEFAULT '',
  `post_name` varchar(200) NOT NULL DEFAULT '',
  `to_ping` text NOT NULL,
  `pinged` text NOT NULL,
  `post_modified` datetime NOT NULL DEFAULT '0000-00-00 00:00:00',
  `post_modified_gmt` datetime NOT NULL DEFAULT '0000-00-00 00:00:00',
  `post_content_filtered` longtext NOT NULL,
  `post_parent` bigint(20) unsigned NOT NULL DEFAULT 0,
  `guid` varchar(255) NOT NULL DEFAULT '',
  `menu_order` int(11) NOT NULL DEFAULT 0,
  `post_type` varchar(20) NOT NULL DEFAULT 'post',
  `post_mime_type` varchar(100) NOT NULL DEFAULT '',
  `comment_count` bigint(20) NOT NULL DEFAULT 0,
  PRIMARY KEY (`ID`),
  KEY `post_name` (`post_name`(191)),
  KEY `type_status_date` (`post_type`,`post_status`,`post_date`,`ID`),
  KEY `post_parent` (`post_parent`),
  KEY `post_author` (`post_author`),
  KEY `type_status_author` (`post_type`,`post_status`,`post_author`)
) ENGINE=InnoDB AUTO_INCREMENT=2161 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_520_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `wp_posts`
--

LOCK TABLES `wp_posts` WRITE;
/*!40000 ALTER TABLE `wp_posts` DISABLE KEYS */;
INSERT INTO `wp_posts` VALUES
(1,1,'2026-11-26 16:00:39','2026-11-26 13:00:39','<!-- wp:paragraph -->\n<p>WordPress&#8217;e hoş geldiniz. Bu sizin ilk yazınız. Bu yazıyı düzenleyin ya da silin. Sonra yazmaya başlayın!</p>\n<!-- /wp:paragraph -->','Merhaba dünya!','','publish','open','open','','merhaba-dunya','','','2026-11-26 16:00:39','2026-11-26 13:00:39','',0,'http://localhost/PROJE/?p=1',0,'post','',1),
(2,1,'2026-11-26 16:00:39','2026-11-26 13:00:39','<!-- wp:paragraph -->\n<p>Bu bir örnek sayfadır. Bir blog yazısından farklıdır çünkü belirli bir yerde sabit olarak kalır ve temanızın gezinme menüsünde görüntülenir (çoğu tema destekler). Bir çok insan potansiyel ziyaretçilerini karşılamak için bir Hakkında sayfası kullanır. Şuna benzeyen bir şey olabilir:</p>\n<!-- /wp:paragraph -->\n\n<!-- wp:quote -->\n<blockquote class=\"wp-block-quote\">\n<!-- wp:paragraph -->\n<p>Merhaba! Gündüzleri bisikletli kurye, geceleri ise hevesli bir aktörüm, burası da benim sitem. İstanbul&#8217;da yaşıyorum, Bıdık isminde harika bir köpeğim var ve pi&#241;a colada içmeyi seviyorum. (Ve yağmura yakalanmayı.)</p>\n<!-- /wp:paragraph -->\n</blockquote>\n<!-- /wp:quote -->\n\n<!-- wp:paragraph -->\n<p>…ya da bunun gibi bir şeyler:</p>\n<!-- /wp:paragraph -->\n\n<!-- wp:quote -->\n<blockquote class=\"wp-block-quote\">\n<!-- wp:paragraph -->\n<p>XYZ firması 1971 yılında kurulmuştur ve kurulduğundan bu yana kaliteli şeyler üretmektedir. Gotham şehrinde konuşlanmış olan XYZ firması 2.000 üzerinde çalışanı ile Gotham şehri için her şeyin en iyisini yapmaya çalışmaktadır.</p>\n<!-- /wp:paragraph -->\n</blockquote>\n<!-- /wp:quote -->\n\n<!-- wp:paragraph -->\n<p>Yeni bir WordPress kullanıcısı olarak öncelikle <a href=\"http://localhost/PROJE/wp-admin/\">Başlangıç ekranına</a> gidip bu sayfayı silerek kendi sayfalarınızı oluşturmalısınız. İyi eğlenceler!</p>\n<!-- /wp:paragraph -->','Örnek sayfa','','publish','closed','open','','ornek-sayfa','','','2026-11-26 16:00:39','2026-11-26 13:00:39','',0,'http://localhost/PROJE/?page_id=2',0,'page','',0),
(3,1,'2026-11-26 16:00:39','2026-11-26 13:00:39','﻿<h2>KVKK Aydınlatma Metni</h2>\n<p>Bu aydınlatma metni, 6698 sayılı Kişisel Verilerin Korunması Kanunu (“KVKK”) uyarınca, veri sorumlusu sıfatıyla Elite Fitness Club tarafından kişisel verilerinizin işlenmesine ilişkin olarak hazırlanmıştır.</p>\n<h3>1. Veri Sorumlusu</h3>\n<p>Elite Fitness Club, Atatürk Caddesi No: 128, Kadıköy / İstanbul adresinde faaliyet göstermektedir. İletişim: info@elitefitnessclub.com, +90 216 555 01 01.</p>\n<h3>2. İşlenen Kişisel Veriler</h3>\n<p>Randevu, grup dersi kaydı, salon kiralama, üyelik başvurusu ve iletişim formları aracılığıyla ad soyad, e-posta adresi, telefon numarası, başvuru içeriği, tercih edilen tarih ve saat bilgileri ile açık rıza kaydınız işlenir.</p>\n<h3>3. İşleme Amacı</h3>\n<p>Verileriniz; randevu ve rezervasyon taleplerinizin oluşturulması, müsaitlik ve kapasite kontrolünün yapılması, üyelik başvurularınızın değerlendirilmesi, hizmetlerimiz hakkında bilgilendirilmeniz ve yasal yükümlülüklerimizin yerine getirilmesi amaçlarıyla işlenir.</p>\n<h3>4. Hukuki Sebep ve Açık Rıza</h3>\n<p>Formlarımızda yer alan açık rıza kutusunu işaretlemeniz, kişisel verilerinizin yukarıda belirtilen amaçlarla işlenmesine yönelik açık rızanızı oluşturur. Rızanızı dilediğiniz zaman geri çekebilirsiniz.</p>\n<h3>5. Saklama Süresi</h3>\n<p>Verileriniz, ilgili hizmetin sunulması ve yasal saklama süreleri çerçevesinde muhafaza edilir; süre sonunda güvenli şekilde silinir veya anonimleştirilir.</p>\n<h3>6. Üçüncü Kişilere Aktarım</h3>\n<p>Verileriniz, hizmet sunumu için gerekli olan teknik altyapı sağlayıcıları dışında üçüncü kişilerle paylaşılmaz. Yasal zorunluluk hâlinde yetkili kurumlarla paylaşılabilir.</p>\n<h3>7. Veri Sahibi Hakları</h3>\n<p>KVKK’nın 11. maddesi uyarınca; verilerinizin işlenip işlenmediğini öğrenme, işlenmişse bilgi talep etme, eksik veya yanlış verilerin düzeltilmesini isteme, silinmesini veya anonimleştirilmesini talep etme haklarına sahipsiniz. Taleplerinizi info@elitefitnessclub.com adresine iletebilirsiniz.</p>\n<h3>8. Çerezler</h3>\n<p>Sitemizde erişilebilirlik tercihlerinizi hatırlamak için tarayıcınızın yerel depolaması (localStorage) kullanılır. Analiz veya reklam amaçlı üçüncü taraf çerezleri kullanılmamaktadır.</p>\n<h3>9. Değişiklikler</h3>\n<p>Bu metin gerektiğinde güncellenir. Güncel sürüm her zaman bu sayfada yayınlanır.</p>\r\n','Gizlilik Politikası','','publish','closed','open','','gizlilik-politikasi','','','2026-11-26 17:42:03','2026-11-26 14:42:03','',0,'http://localhost/PROJE/?page_id=3',0,'page','',0),
(4,0,'2026-11-26 16:00:39','2026-11-26 13:00:39','<!-- wp:page-list /-->','Gezinme','','publish','closed','closed','','navigation','','','2026-11-26 16:00:39','2026-11-26 13:00:39','',0,'http://localhost/PROJE/2026/11/26/navigation/',0,'wp_navigation','',0),
(5,1,'2026-11-26 16:00:55','0000-00-00 00:00:00','','Otomatik taslak','','auto-draft','open','open','','','','','2026-11-26 16:00:55','0000-00-00 00:00:00','',0,'http://localhost/PROJE/?p=5',0,'post','',0),
(6,0,'2026-11-26 17:26:36','2026-11-26 14:26:36','<!-- wp:heading -->\n<h2 class=\"wp-block-heading\">Biz kimiz</h2>\n<!-- /wp:heading -->\n<!-- wp:paragraph -->\n<p><strong class=\"privacy-policy-tutorial\">Önerilen metin: </strong>Sitemizin adresi: http://localhost/PROJE.</p>\n<!-- /wp:paragraph -->\n<!-- wp:heading -->\n<h2 class=\"wp-block-heading\">Yorumlar</h2>\n<!-- /wp:heading -->\n<!-- wp:paragraph -->\n<p><strong class=\"privacy-policy-tutorial\">Önerilen metin: </strong>Ziyaretçiler sitede yorum yaptığında, yorum formunda görüntülenen verilerin yanında istenmeyen yorumların algılanmasına yardımcı olacak ziyaretçi IP adresi ve tarayıcı bilgilerini de toplarız.</p>\n<!-- /wp:paragraph -->\n<!-- wp:paragraph -->\n<p>Gravatar hizmetine, kullanıp kullanmadığınızı görmek için e-posta adresinizden oluşturulmuş anonimleştirilmiş bir metin (karma olarak da adlandırılır) gönderilebilir. Gravatar hizmetinin gizlilik ilkesi şu adreste bulunabilir: https://automattic.com/privacy/. Yorumunuzun onaylanmasından sonra profil görseliniz yorumunuzla birlikte herkese görüntülenir.</p>\n<!-- /wp:paragraph -->\n<!-- wp:heading -->\n<h2 class=\"wp-block-heading\">Ortamlar</h2>\n<!-- /wp:heading -->\n<!-- wp:paragraph -->\n<p><strong class=\"privacy-policy-tutorial\">Önerilen metin: </strong>Sitenize görselleri yüklüyorsanız, gömülmüş konum verileri (EXIF GPS) bulunan görseller yüklemekten kaçınmalısınız. Site ziyaretçileri, sitedeki görselleri indirip içindeki konum bilgilerini öğrenebilir.</p>\n<!-- /wp:paragraph -->\n<!-- wp:heading -->\n<h2 class=\"wp-block-heading\">Çerezler</h2>\n<!-- /wp:heading -->\n<!-- wp:paragraph -->\n<p><strong class=\"privacy-policy-tutorial\">Önerilen metin: </strong>Sitemizde bir yorum yaparsanız, adınızın, e-posta adresinizin ve site adresinizin çerezlere kaydedilmesini seçebilirsiniz. Bunlar size kolaylık sağlamak içindir. Böylece başka bir yorum yaptığınızda bilgilerinizi yeniden yazmanız gerekmez. Bu çerezler bir yıl saklanır.</p>\n<!-- /wp:paragraph -->\n<!-- wp:paragraph -->\n<p>Oturum açma sayfamızı ziyaret ederseniz, tarayıcınızın çerezleri kabul edip etmediğini belirlemek için geçici bir çerez ayarlayacağız. Bu çerezde herhangi bir kişisel veri bulunmaz ve tarayıcınızı kapattığınızda yok edilir.</p>\n<!-- /wp:paragraph -->\n<!-- wp:paragraph -->\n<p>Oturum açtığınızda, oturum açma bilgilerinizi ve ekran görüntüleme seçiminizi kaydetmek için birkaç çerez kaydedeceğiz. Oturum açma çerezleri iki gün ve ekran seçenekleri çerezleri bir yıl boyunca tutulur. &quot;Beni hatırla&quot; seçeneğini seçerseniz, oturumunuz iki hafta boyunca etkin kalır. Hesabınızın oturumunu kapatırsanz, oturum açma çerezleri kaldırılır.</p>\n<!-- /wp:paragraph -->\n<!-- wp:paragraph -->\n<p>Bir yazıyı düzenler ya da yayınlarsanız tarayıcınıza ek bir çerez kaydedilir. Bu çerezde herhangi bir kişisel veri bulunmaz ve yalnızca düzenlediğiniz yazının kimliği bulunur. 1 gün sonra zaman aşımına uğrar.</p>\n<!-- /wp:paragraph -->\n<!-- wp:heading -->\n<h2 class=\"wp-block-heading\">Diğer sitelerden gömülen içerik</h2>\n<!-- /wp:heading -->\n<!-- wp:paragraph -->\n<p><strong class=\"privacy-policy-tutorial\">Önerilen metin: </strong>Bu sitedeki yazılarda gömülü içerik (videolar, görseller, yazılar gibi) bulunabilir. Diğer sitelerden gömülen içerikler, ziyaretçi diğer siteyi ziyaret ettiğindeki ile aynı şekilde davranır.</p>\n<!-- /wp:paragraph -->\n<!-- wp:paragraph -->\n<p>Bu siteler sizin hakkınızda veriler toplayabilir, çerezler kullanabilir, üçüncü taraflarca gömülmüş izlemeler yapabilir ve gömülü içeriklerle etkileşiminizi izleyebilir. Bir hesabınız varsa ve bu sitede oturum açtıysanız, gömülen içerikle etkleşiminiz izlenebilir.</p>\n<!-- /wp:paragraph -->\n<!-- wp:heading -->\n<h2 class=\"wp-block-heading\">Verinizi kimlerle paylaşıyoruz</h2>\n<!-- /wp:heading -->\n<!-- wp:paragraph -->\n<p><strong class=\"privacy-policy-tutorial\">Önerilen metin: </strong>Parola sıfırlama isteğinde bulunduğunuzda, IP adresiniz sıfırlama e-postasına eklenir.</p>\n<!-- /wp:paragraph -->\n<!-- wp:heading -->\n<h2 class=\"wp-block-heading\">Verilerinizi ne süreyle tutuyoruz</h2>\n<!-- /wp:heading -->\n<!-- wp:paragraph -->\n<p><strong class=\"privacy-policy-tutorial\">Önerilen metin: </strong>Bir yorum yaparsanız, yorum ve üst verileri süresiz olarak saklanır. Böylece, sonraki yorumlarınızı onay sırasına almak yerine otomatik olarak tanıyabilir ve onaylayabiliriz.</p>\n<!-- /wp:paragraph -->\n<!-- wp:paragraph -->\n<p>Sitemizde hesap açan kullanıcılar için (varsa) kullanıcı profilinde verdikleri kişisel bilgileri de saklarız. Tüm kullanıcılar kişisel bilgilerini istedikleri zaman görebilir, düzenleyebilir ya da silebilir (kullanıcı adını değiştirmek dışında). Site yöneticileri de bu bilgileri görebilir ve düzenleyebilir.</p>\n<!-- /wp:paragraph -->\n<!-- wp:heading -->\n<h2 class=\"wp-block-heading\">Verileriniz üzerindeki haklarınız neler</h2>\n<!-- /wp:heading -->\n<!-- wp:paragraph -->\n<p><strong class=\"privacy-policy-tutorial\">Önerilen metin: </strong>Bu sitede bir hesabınız veya yorumlarınız varsa, bize verdiğiniz veriler ile birlikte, hakkınızda tuttuğumuz kişisel verileri dosya olarak dışa aktarmak isteyebilirsiniz. Ayrıca, sizinle ilgili tuttuğumuz tüm kişisel verilerin silinmesini de isteyebilirsiniz. Silinecek veriler, idari, yasal veya güvenlik amaçlarıyla tutmak zorunda olduğumuz verileri kapsamaz.</p>\n<!-- /wp:paragraph -->\n<!-- wp:heading -->\n<h2 class=\"wp-block-heading\">Verilerinizin gönderildiği yer</h2>\n<!-- /wp:heading -->\n<!-- wp:paragraph -->\n<p><strong class=\"privacy-policy-tutorial\">Önerilen metin: </strong>Ziyaretçi yorumları otomatik istenmeyen yorum algılama hizmeti ile kontrol edilebilir.</p>\n<!-- /wp:paragraph -->\n','Gizlilik Politikası','','inherit','closed','closed','','3-revision-v1','','','2026-11-26 17:26:36','2026-11-26 14:26:36','',3,'http://localhost/PROJE/?p=6',0,'revision','',0),
(7,0,'2026-11-26 17:26:36','2026-11-26 14:26:36','Elite Fitness Club’a hoş geldin. Gücünü keşfet, sınırlarını aş.','Ana Sayfa','','publish','closed','closed','','ana-sayfa','','','2026-11-26 17:26:36','2026-11-26 14:26:36','',0,'http://localhost/PROJE/ana-sayfa/',0,'page','',0),
(8,0,'2026-11-26 17:26:36','2026-11-26 14:26:36','Hikâyemiz, değerlerimiz ve ekibimiz hakkında daha fazlasını keşfet.','Hakkımızda','','publish','closed','closed','','hakkimizda','','','2026-11-26 17:26:36','2026-11-26 14:26:36','',0,'http://localhost/PROJE/hakkimizda/',0,'page','',0),
(9,0,'2026-11-26 17:26:36','2026-11-26 14:26:36','Alanında uzman sertifikalı antrenörlerimizle tanış.','PT Antrenörlerimiz','','publish','closed','closed','','pt-antrenorlerimiz','','','2026-11-26 17:26:36','2026-11-26 14:26:36','',0,'http://localhost/PROJE/pt-antrenorlerimiz/',0,'page','',0),
(10,0,'2026-11-26 17:26:36','2026-11-26 14:26:36','Tamamen sana özel hazırlanan bireysel antrenman programları.','Bireysel Antrenman','','publish','closed','closed','','bireysel-antrenman','','','2026-11-26 17:26:36','2026-11-26 14:26:36','',0,'http://localhost/PROJE/bireysel-antrenman/',0,'page','',0),
(11,0,'2026-11-26 17:26:36','2026-11-26 14:26:36','Enerjisi yüksek, uzman eğitmenli grup dersleri.','Grup Antrenmanları','','publish','closed','closed','','grup-antrenmanlari','','','2026-11-26 17:26:36','2026-11-26 14:26:36','',0,'http://localhost/PROJE/grup-antrenmanlari/',0,'page','',0),
(12,0,'2026-11-26 17:26:36','2026-11-26 14:26:36','İhtiyacına uygun PT paketlerini incele ve seç.','PT Paketleri ve Fiyatlar','','publish','closed','closed','','pt-paketleri-ve-fiyatlar','','','2026-11-26 17:26:36','2026-11-26 14:26:36','',0,'http://localhost/PROJE/pt-paketleri-ve-fiyatlar/',0,'page','',0),
(13,0,'2026-11-26 17:26:36','2026-11-26 14:26:36','Hedefine yönelik yapılandırılmış antrenman programları.','Antrenman Programları','','publish','closed','closed','','antrenman-programlari','','','2026-11-26 17:26:36','2026-11-26 14:26:36','',0,'http://localhost/PROJE/antrenman-programlari/',0,'page','',0),
(14,0,'2026-11-26 17:26:36','2026-11-26 14:26:36','Antrenör profillerini, uzmanlıklarını ve uygunluk takvimlerini incele.','Antrenör Detayları','','publish','closed','closed','','antrenor-detaylari','','','2026-11-26 17:26:36','2026-11-26 14:26:36','',0,'http://localhost/PROJE/antrenor-detaylari/',0,'page','',0),
(15,0,'2026-11-26 17:26:36','2026-11-26 14:26:36','Antrenörünü, paketini ve uygun saatini seç; randevunu dakikalar içinde oluştur.','Online Randevu','','publish','closed','closed','','online-randevu','','','2026-11-26 17:26:36','2026-11-26 14:26:36','',0,'http://localhost/PROJE/online-randevu/',0,'page','',0),
(16,0,'2026-11-26 17:26:36','2026-11-26 14:26:36','Modern ekipmanlarla donatılmış salonlarımızı ve tesislerimizi keşfet.','Salonlarımız','','publish','closed','closed','','salonlarimiz','','','2026-11-26 17:26:36','2026-11-26 14:26:36','',0,'http://localhost/PROJE/salonlarimiz/',0,'page','',0),
(17,0,'2026-11-26 17:26:36','2026-11-26 14:26:36','Antrenman veya etkinliğin için salonumuzu kirala.','Salon Kiralama','','publish','closed','closed','','salon-kiralama','','','2026-11-26 17:26:36','2026-11-26 14:26:36','',0,'http://localhost/PROJE/salon-kiralama/',0,'page','',0),
(18,0,'2026-11-26 17:26:36','2026-11-26 14:26:36','Üyelik paketlerimizi incele ve başvurunu oluştur.','Üyelik İşlemleri','','publish','closed','closed','','uyelik-islemleri','','','2026-11-26 17:26:36','2026-11-26 14:26:36','',0,'http://localhost/PROJE/uyelik-islemleri/',0,'page','',0),
(19,0,'2026-11-26 17:26:36','2026-11-26 14:26:36','Bize ulaş, sorularını sor, randevu veya üyelik hakkında bilgi al.','İletişim','','publish','closed','closed','','iletisim','','','2026-11-26 17:26:36','2026-11-26 14:26:36','',0,'http://localhost/PROJE/iletisim/',0,'page','',0),
(20,0,'2026-11-26 17:26:36','2026-11-26 14:26:36','En çok merak edilen soruların yanıtları.','Sıkça Sorulan Sorular','','publish','closed','closed','','sss','','','2026-11-26 17:26:36','2026-11-26 14:26:36','',0,'http://localhost/PROJE/sss/',0,'page','',0),
(21,0,'2026-11-26 17:26:36','2026-11-26 14:26:36','Kişisel verilerinin korunması ve KVKK aydınlatma metni.','Gizlilik Politikası','','inherit','closed','closed','','3-revision-v1','','','2026-11-26 17:26:36','2026-11-26 14:26:36','',3,'http://localhost/PROJE/?p=21',0,'revision','',0),
(22,0,'2026-11-26 17:26:36','2026-11-26 14:26:36','','Ana Sayfa','','publish','closed','closed','','ana-sayfa','','','2026-11-26 17:26:36','2026-11-26 14:26:36','',0,'http://localhost/PROJE/2026/11/26/ana-sayfa/',0,'nav_menu_item','',0),
(23,0,'2026-11-26 17:26:36','2026-11-26 14:26:36','','Hakkımızda','','publish','closed','closed','','hakkimizda','','','2026-11-26 17:26:36','2026-11-26 14:26:36','',0,'http://localhost/PROJE/2026/11/26/hakkimizda/',2,'nav_menu_item','',0),
(24,0,'2026-11-26 17:26:36','2026-11-26 14:26:36','','PT Antrenörlerimiz','','publish','closed','closed','','pt-antrenorlerimiz','','','2026-11-26 17:26:36','2026-11-26 14:26:36','',0,'http://localhost/PROJE/2026/11/26/pt-antrenorlerimiz/',3,'nav_menu_item','',0),
(25,0,'2026-11-26 17:26:36','2026-11-26 14:26:36','','Bireysel Antrenman','','publish','closed','closed','','bireysel-antrenman','','','2026-11-26 17:26:36','2026-11-26 14:26:36','',0,'http://localhost/PROJE/2026/11/26/bireysel-antrenman/',4,'nav_menu_item','',0),
(26,0,'2026-11-26 17:26:36','2026-11-26 14:26:36','','Grup Antrenmanları','','publish','closed','closed','','grup-antrenmanlari','','','2026-11-26 17:26:36','2026-11-26 14:26:36','',0,'http://localhost/PROJE/2026/11/26/grup-antrenmanlari/',5,'nav_menu_item','',0),
(27,0,'2026-11-26 17:26:36','2026-11-26 14:26:36','','PT Paketleri','','publish','closed','closed','','pt-paketleri','','','2026-11-26 17:26:36','2026-11-26 14:26:36','',0,'http://localhost/PROJE/2026/11/26/pt-paketleri/',6,'nav_menu_item','',0),
(28,0,'2026-11-26 17:26:36','2026-11-26 14:26:36','','Online Randevu','','publish','closed','closed','','online-randevu','','','2026-11-26 17:26:36','2026-11-26 14:26:36','',0,'http://localhost/PROJE/2026/11/26/online-randevu/',7,'nav_menu_item','',0),
(29,0,'2026-11-26 17:26:36','2026-11-26 14:26:36','','Antrenman Programları','','publish','closed','closed','','antrenman-programlari','','','2026-11-26 17:26:36','2026-11-26 14:26:36','',0,'http://localhost/PROJE/2026/11/26/antrenman-programlari/',0,'nav_menu_item','',0),
(30,0,'2026-11-26 17:26:36','2026-11-26 14:26:36','','Salonlarımız','','publish','closed','closed','','salonlarimiz','','','2026-11-26 17:26:36','2026-11-26 14:26:36','',0,'http://localhost/PROJE/2026/11/26/salonlarimiz/',2,'nav_menu_item','',0),
(31,0,'2026-11-26 17:26:36','2026-11-26 14:26:36','','Salon Kiralama','','publish','closed','closed','','salon-kiralama','','','2026-11-26 17:26:36','2026-11-26 14:26:36','',0,'http://localhost/PROJE/2026/11/26/salon-kiralama/',3,'nav_menu_item','',0),
(32,0,'2026-11-26 17:26:36','2026-11-26 14:26:36','','Üyelik İşlemleri','','publish','closed','closed','','uyelik-islemleri','','','2026-11-26 17:26:36','2026-11-26 14:26:36','',0,'http://localhost/PROJE/2026/11/26/uyelik-islemleri/',4,'nav_menu_item','',0),
(33,0,'2026-11-26 17:26:36','2026-11-26 14:26:36','','İletişim','','publish','closed','closed','','iletisim','','','2026-11-26 17:26:36','2026-11-26 14:26:36','',0,'http://localhost/PROJE/2026/11/26/iletisim/',5,'nav_menu_item','',0),
(34,0,'2026-11-26 17:26:36','2026-11-26 14:26:36','','Sıkça Sorulan Sorular','','publish','closed','closed','','sikca-sorulan-sorular','','','2026-11-26 17:26:36','2026-11-26 14:26:36','',0,'http://localhost/PROJE/2026/11/26/sikca-sorulan-sorular/',6,'nav_menu_item','',0),
(35,0,'2026-11-26 17:26:36','2026-11-26 14:26:36','','Gizlilik Politikası','','publish','closed','closed','','gizlilik-politikasi','','','2026-11-26 17:26:36','2026-11-26 14:26:36','',0,'http://localhost/PROJE/2026/11/26/gizlilik-politikasi/',7,'nav_menu_item','',0),
(132,0,'2026-11-26 17:37:37','2026-11-26 14:37:37','','Hero gym','','inherit','open','closed','','hero-gym','','','2026-11-26 17:37:37','2026-11-26 14:37:37','',0,'http://localhost/PROJE/wp-content/uploads/elite-fitness/hero-gym.jpg',0,'attachment','image/jpeg',0),
(133,0,'2026-11-26 17:37:37','2026-11-26 14:37:37','','Gym interior','','inherit','open','closed','','gym-interior','','','2026-11-26 17:37:37','2026-11-26 14:37:37','',0,'http://localhost/PROJE/wp-content/uploads/elite-fitness/gym-interior.jpg',0,'attachment','image/jpeg',0),
(134,0,'2026-11-26 17:37:38','2026-11-26 14:37:38','','Gym equipment','','inherit','open','closed','','gym-equipment','','','2026-11-26 17:37:38','2026-11-26 14:37:38','',0,'http://localhost/PROJE/wp-content/uploads/elite-fitness/gym-equipment.jpg',0,'attachment','image/jpeg',0),
(135,0,'2026-11-26 17:37:38','2026-11-26 14:37:38','','Gym training','','inherit','open','closed','','gym-training','','','2026-11-26 17:37:38','2026-11-26 14:37:38','',0,'http://localhost/PROJE/wp-content/uploads/elite-fitness/gym-training.jpg',0,'attachment','image/jpeg',0),
(136,0,'2026-11-26 17:37:38','2026-11-26 14:37:38','','Weights','','inherit','open','closed','','weights','','','2026-11-26 17:37:38','2026-11-26 14:37:38','',0,'http://localhost/PROJE/wp-content/uploads/elite-fitness/weights.jpg',0,'attachment','image/jpeg',0),
(137,0,'2026-11-26 17:37:38','2026-11-26 14:37:38','','Fitness studio','','inherit','open','closed','','fitness-studio','','','2026-11-26 17:37:38','2026-11-26 14:37:38','',0,'http://localhost/PROJE/wp-content/uploads/elite-fitness/fitness-studio.jpg',0,'attachment','image/jpeg',0),
(138,0,'2026-11-26 17:37:38','2026-11-26 14:37:38','','Workout','','inherit','open','closed','','workout','','','2026-11-26 17:37:38','2026-11-26 14:37:38','',0,'http://localhost/PROJE/wp-content/uploads/elite-fitness/workout.jpg',0,'attachment','image/jpeg',0),
(139,0,'2026-11-26 17:37:38','2026-11-26 14:37:38','','Hiit','','inherit','open','closed','','hiit','','','2026-11-26 17:37:38','2026-11-26 14:37:38','',0,'http://localhost/PROJE/wp-content/uploads/elite-fitness/hiit.jpg',0,'attachment','image/jpeg',0),
(140,0,'2026-11-26 17:37:38','2026-11-26 14:37:38','','Pilates','','inherit','open','closed','','pilates','','','2026-11-26 17:37:38','2026-11-26 14:37:38','',0,'http://localhost/PROJE/wp-content/uploads/elite-fitness/pilates.jpg',0,'attachment','image/jpeg',0),
(141,0,'2026-11-26 17:37:38','2026-11-26 14:37:38','','Yoga','','inherit','open','closed','','yoga','','','2026-11-26 17:37:38','2026-11-26 14:37:38','',0,'http://localhost/PROJE/wp-content/uploads/elite-fitness/yoga.jpg',0,'attachment','image/jpeg',0),
(142,0,'2026-11-26 17:37:38','2026-11-26 14:37:38','','Yoga 2','','inherit','open','closed','','yoga-2','','','2026-11-26 17:37:38','2026-11-26 14:37:38','',0,'http://localhost/PROJE/wp-content/uploads/elite-fitness/yoga-2.jpg',0,'attachment','image/jpeg',0),
(143,0,'2026-11-26 17:37:38','2026-11-26 14:37:38','','Functional','','inherit','open','closed','','functional','','','2026-11-26 17:37:38','2026-11-26 14:37:38','',0,'http://localhost/PROJE/wp-content/uploads/elite-fitness/functional.jpg',0,'attachment','image/jpeg',0),
(144,0,'2026-11-26 17:37:38','2026-11-26 14:37:38','','Spinning','','inherit','open','closed','','spinning','','','2026-11-26 17:37:38','2026-11-26 14:37:38','',0,'http://localhost/PROJE/wp-content/uploads/elite-fitness/spinning.jpg',0,'attachment','image/jpeg',0),
(145,0,'2026-11-26 17:37:38','2026-11-26 14:37:38','','Strength','','inherit','open','closed','','strength','','','2026-11-26 17:37:38','2026-11-26 14:37:38','',0,'http://localhost/PROJE/wp-content/uploads/elite-fitness/strength.jpg',0,'attachment','image/jpeg',0),
(146,0,'2026-11-26 17:37:38','2026-11-26 14:37:38','','Pilates 2','','inherit','open','closed','','pilates-2','','','2026-11-26 17:37:38','2026-11-26 14:37:38','',0,'http://localhost/PROJE/wp-content/uploads/elite-fitness/pilates-2.jpg',0,'attachment','image/jpeg',0),
(147,0,'2026-11-26 17:37:38','2026-11-26 14:37:38','','Antrenor 1','','inherit','open','closed','','antrenor-1','','','2026-11-26 17:37:38','2026-11-26 14:37:38','',0,'http://localhost/PROJE/wp-content/uploads/elite-fitness/antrenor-1.jpg',0,'attachment','image/jpeg',0),
(148,0,'2026-11-26 17:37:38','2026-11-26 14:37:38','','Antrenor 2','','inherit','open','closed','','antrenor-2','','','2026-11-26 17:37:38','2026-11-26 14:37:38','',0,'http://localhost/PROJE/wp-content/uploads/elite-fitness/antrenor-2.jpg',0,'attachment','image/jpeg',0),
(149,0,'2026-11-26 17:37:38','2026-11-26 14:37:38','','Antrenor 3','','inherit','open','closed','','antrenor-3','','','2026-11-26 17:37:38','2026-11-26 14:37:38','',0,'http://localhost/PROJE/wp-content/uploads/elite-fitness/antrenor-3.jpg',0,'attachment','image/jpeg',0),
(150,0,'2026-11-26 17:37:38','2026-11-26 14:37:38','','Antrenor 4','','inherit','open','closed','','antrenor-4','','','2026-11-26 17:37:38','2026-11-26 14:37:38','',0,'http://localhost/PROJE/wp-content/uploads/elite-fitness/antrenor-4.jpg',0,'attachment','image/jpeg',0),
(151,0,'2026-11-26 17:37:38','2026-11-26 14:37:38','','Antrenor 5','','inherit','open','closed','','antrenor-5','','','2026-11-26 17:37:38','2026-11-26 14:37:38','',0,'http://localhost/PROJE/wp-content/uploads/elite-fitness/antrenor-5.jpg',0,'attachment','image/jpeg',0),
(152,0,'2026-11-26 17:37:38','2026-11-26 14:37:38','','Antrenor 6','','inherit','open','closed','','antrenor-6','','','2026-11-26 17:37:38','2026-11-26 14:37:38','',0,'http://localhost/PROJE/wp-content/uploads/elite-fitness/antrenor-6.jpg',0,'attachment','image/jpeg',0),
(153,0,'2026-11-26 17:37:38','2026-11-26 14:37:38','','Antrenor 7','','inherit','open','closed','','antrenor-7','','','2026-11-26 17:37:38','2026-11-26 14:37:38','',0,'http://localhost/PROJE/wp-content/uploads/elite-fitness/antrenor-7.jpg',0,'attachment','image/jpeg',0),
(154,0,'2026-11-26 17:37:38','2026-11-26 14:37:38','','Antrenor 8','','inherit','open','closed','','antrenor-8','','','2026-11-26 17:37:38','2026-11-26 14:37:38','',0,'http://localhost/PROJE/wp-content/uploads/elite-fitness/antrenor-8.jpg',0,'attachment','image/jpeg',0),
(155,0,'2026-11-26 17:37:38','2026-11-26 14:37:38','','Antrenor 9','','inherit','open','closed','','antrenor-9','','','2026-11-26 17:37:38','2026-11-26 14:37:38','',0,'http://localhost/PROJE/wp-content/uploads/elite-fitness/antrenor-9.jpg',0,'attachment','image/jpeg',0),
(156,0,'2026-11-26 17:37:38','2026-11-26 14:37:38','','Antrenor 10','','inherit','open','closed','','antrenor-10','','','2026-11-26 17:37:38','2026-11-26 14:37:38','',0,'http://localhost/PROJE/wp-content/uploads/elite-fitness/antrenor-10.jpg',0,'attachment','image/jpeg',0),
(157,0,'2026-11-26 17:37:38','2026-11-26 14:37:38','','Antrenor 11','','inherit','open','closed','','antrenor-11','','','2026-11-26 17:37:38','2026-11-26 14:37:38','',0,'http://localhost/PROJE/wp-content/uploads/elite-fitness/antrenor-11.jpg',0,'attachment','image/jpeg',0),
(158,0,'2026-11-26 17:37:38','2026-11-26 14:37:38','','Tesis soyunma','','inherit','open','closed','','tesis-soyunma','','','2026-11-26 17:37:38','2026-11-26 14:37:38','',0,'http://localhost/PROJE/wp-content/uploads/elite-fitness/tesis-soyunma.jpg',0,'attachment','image/jpeg',0),
(159,0,'2026-11-26 17:37:38','2026-11-26 14:37:38','','Tesis kafe','','inherit','open','closed','','tesis-kafe','','','2026-11-26 17:37:38','2026-11-26 14:37:38','',0,'http://localhost/PROJE/wp-content/uploads/elite-fitness/tesis-kafe.jpg',0,'attachment','image/jpeg',0),
(160,0,'2026-11-26 17:37:38','2026-11-26 14:37:38','','Tesis resepsiyon','','inherit','open','closed','','tesis-resepsiyon','','','2026-11-26 17:37:38','2026-11-26 14:37:38','',0,'http://localhost/PROJE/wp-content/uploads/elite-fitness/tesis-resepsiyon.jpg',0,'attachment','image/jpeg',0),
(161,0,'2026-11-26 17:37:38','2026-11-26 14:37:38','','Tesis otopark','','inherit','open','closed','','tesis-otopark','','','2026-11-26 17:37:38','2026-11-26 14:37:38','',0,'http://localhost/PROJE/wp-content/uploads/elite-fitness/tesis-otopark.jpg',0,'attachment','image/jpeg',0),
(163,0,'2026-11-26 17:37:38','2026-11-26 14:37:38','','Trainer action','','inherit','open','closed','','trainer-action','','','2026-11-26 17:37:38','2026-11-26 14:37:38','',0,'http://localhost/PROJE/wp-content/uploads/elite-fitness/trainer-action.jpg',0,'attachment','image/jpeg',0),
(164,1,'2026-11-26 17:37:38','2026-11-26 14:37:38','<p>Burak Yılmaz, Elite Fitness Club’ta 12 yıllık deneyimiyle kıdemli kişisel antrenör olarak çalışıyor. Her antrenmanı bilimsel temellere ve kişisel hedeflere göre planlıyor.</p>','Burak Yılmaz','','publish','closed','closed','','burak-yilmaz','','','2026-11-28 21:26:10','2026-11-28 18:26:10','',0,'http://localhost/PROJE/antrenor/burak-yilmaz/',1,'ef_trainer','',0),
(165,1,'2026-11-26 17:37:38','2026-11-26 14:37:38','<p>Elif Demir, Elite Fitness Club’ta 9 yıllık deneyimiyle pilates ve core uzmanı olarak çalışıyor. Her antrenmanı bilimsel temellere ve kişisel hedeflere göre planlıyor.</p>','Elif Demir','','publish','closed','closed','','elif-demir','','','2026-11-26 18:46:38','2026-11-26 15:46:38','',0,'http://localhost/PROJE/antrenor/elif-demir/',2,'ef_trainer','',0),
(166,0,'2026-11-26 17:37:38','2026-11-26 14:37:38','<p>Can Özkan, Elite Fitness Club’ta 8 yıllık deneyimiyle fonksiyonel antrenman uzmanı olarak çalışıyor. Her antrenmanı bilimsel temellere ve kişisel hedeflere göre planlıyor.</p>','Can Özkan','','publish','closed','closed','','can-ozkan','','','2026-11-26 17:37:38','2026-11-26 14:37:38','',0,'http://localhost/PROJE/antrenor/can-ozkan/',3,'ef_trainer','',0),
(167,0,'2026-11-26 17:37:38','2026-11-26 14:37:38','<p>Zeynep Arslan, Elite Fitness Club’ta 7 yıllık deneyimiyle yoga ve esneklik eğitmeni olarak çalışıyor. Her antrenmanı bilimsel temellere ve kişisel hedeflere göre planlıyor.</p>','Zeynep Arslan','','publish','closed','closed','','zeynep-arslan','','','2026-11-26 17:37:38','2026-11-26 14:37:38','',0,'http://localhost/PROJE/antrenor/zeynep-arslan/',4,'ef_trainer','',0),
(168,0,'2026-11-26 17:37:38','2026-11-26 14:37:38','<p>Mert Kaya, Elite Fitness Club’ta 10 yıllık deneyimiyle kardiyo ve performans antrenörü olarak çalışıyor. Her antrenmanı bilimsel temellere ve kişisel hedeflere göre planlıyor.</p>','Mert Kaya','','publish','closed','closed','','mert-kaya','','','2026-11-26 17:37:38','2026-11-26 14:37:38','',0,'http://localhost/PROJE/antrenor/mert-kaya/',5,'ef_trainer','',0),
(169,1,'2026-11-26 17:37:38','2026-11-26 14:37:38','<p>Deniz Aksoy, Elite Fitness Club’ta 11 yıllık deneyimiyle kuvvet ve kas gelişimi uzmanı olarak çalışıyor. Her antrenmanı bilimsel temellere ve kişisel hedeflere göre planlıyor.</p>','Deniz Aksoy','','publish','closed','closed','','deniz-aksoy','','','2026-11-29 17:46:47','2026-11-29 14:46:47','',0,'http://localhost/PROJE/antrenor/deniz-aksoy/',6,'ef_trainer','',0),
(170,0,'2026-11-26 17:37:38','2026-11-26 14:37:38','<p>Tek Seans ile hedeflerine düzenli ve güvenli şekilde ilerle. Uzman antrenörün eşliğinde her seans senin ihtiyaçlarına göre uyarlanır.</p>','Tek Seans','','publish','closed','closed','','tek-seans','','','2026-11-26 17:37:38','2026-11-26 14:37:38','',0,'http://localhost/PROJE/pt-paketi/tek-seans/',1,'ef_package','',0),
(171,0,'2026-11-26 17:37:38','2026-11-26 14:37:38','<p>5 Seans Paketi ile hedeflerine düzenli ve güvenli şekilde ilerle. Uzman antrenörün eşliğinde her seans senin ihtiyaçlarına göre uyarlanır.</p>','5 Seans Paketi','','publish','closed','closed','','5-seans-paketi','','','2026-11-26 17:37:38','2026-11-26 14:37:38','',0,'http://localhost/PROJE/pt-paketi/5-seans-paketi/',2,'ef_package','',0),
(172,0,'2026-11-26 17:37:38','2026-11-26 14:37:38','<p>10 Seans Paketi ile hedeflerine düzenli ve güvenli şekilde ilerle. Uzman antrenörün eşliğinde her seans senin ihtiyaçlarına göre uyarlanır.</p>','10 Seans Paketi','','publish','closed','closed','','10-seans-paketi','','','2026-11-26 17:37:38','2026-11-26 14:37:38','',0,'http://localhost/PROJE/pt-paketi/10-seans-paketi/',3,'ef_package','',0),
(173,0,'2026-11-26 17:37:38','2026-11-26 14:37:38','<p>20 Seans Paketi ile hedeflerine düzenli ve güvenli şekilde ilerle. Uzman antrenörün eşliğinde her seans senin ihtiyaçlarına göre uyarlanır.</p>','20 Seans Paketi','','publish','closed','closed','','20-seans-paketi','','','2026-11-26 17:37:38','2026-11-26 14:37:38','',0,'http://localhost/PROJE/pt-paketi/20-seans-paketi/',4,'ef_package','',0),
(174,0,'2026-11-26 17:37:38','2026-11-26 14:37:38','<p>Aylık PT Paketi ile hedeflerine düzenli ve güvenli şekilde ilerle. Uzman antrenörün eşliğinde her seans senin ihtiyaçlarına göre uyarlanır.</p>','Aylık PT Paketi','','publish','closed','closed','','aylik-pt-paketi','','','2026-11-26 17:37:38','2026-11-26 14:37:38','',0,'http://localhost/PROJE/pt-paketi/aylik-pt-paketi/',5,'ef_package','',0),
(175,0,'2026-11-26 17:37:38','2026-11-26 14:37:38','<p>Grup Antrenmanı Paketi ile hedeflerine düzenli ve güvenli şekilde ilerle. Uzman antrenörün eşliğinde her seans senin ihtiyaçlarına göre uyarlanır.</p>','Grup Antrenmanı Paketi','','publish','closed','closed','','grup-antrenmani-paketi','','','2026-11-26 17:37:38','2026-11-26 14:37:38','',0,'http://localhost/PROJE/pt-paketi/grup-antrenmani-paketi/',6,'ef_package','',0),
(176,0,'2026-11-26 17:37:38','2026-11-26 14:37:38','<p>Güç ve Kas Gelişimi programı, uzman eğitmenlerimiz eşliğinde hedeflerine ulaşman için yapılandırılmış bir antrenman yol haritasıdır.</p>','Güç ve Kas Gelişimi','','publish','closed','closed','','guc-ve-kas-gelisimi','','','2026-11-26 17:37:38','2026-11-26 14:37:38','',0,'http://localhost/PROJE/program/guc-ve-kas-gelisimi/',1,'ef_program','',0),
(177,0,'2026-11-26 17:37:38','2026-11-26 14:37:38','<p>Kilo Kontrolü ve Yaşam Dönüşümü programı, uzman eğitmenlerimiz eşliğinde hedeflerine ulaşman için yapılandırılmış bir antrenman yol haritasıdır.</p>','Kilo Kontrolü ve Yaşam Dönüşümü','','publish','closed','closed','','kilo-kontrolu-ve-yasam-donusumu','','','2026-11-26 17:37:38','2026-11-26 14:37:38','',0,'http://localhost/PROJE/program/kilo-kontrolu-ve-yasam-donusumu/',2,'ef_program','',0),
(178,0,'2026-11-26 17:37:38','2026-11-26 14:37:38','<p>Fonksiyonel Hareket programı, uzman eğitmenlerimiz eşliğinde hedeflerine ulaşman için yapılandırılmış bir antrenman yol haritasıdır.</p>','Fonksiyonel Hareket','','publish','closed','closed','','fonksiyonel-hareket','','','2026-11-26 17:37:38','2026-11-26 14:37:38','',0,'http://localhost/PROJE/program/fonksiyonel-hareket/',3,'ef_program','',0),
(179,0,'2026-11-26 17:37:38','2026-11-26 14:37:38','<p>Core ve Stabilite programı, uzman eğitmenlerimiz eşliğinde hedeflerine ulaşman için yapılandırılmış bir antrenman yol haritasıdır.</p>','Core ve Stabilite','','publish','closed','closed','','core-ve-stabilite','','','2026-11-26 17:37:38','2026-11-26 14:37:38','',0,'http://localhost/PROJE/program/core-ve-stabilite/',4,'ef_program','',0),
(180,0,'2026-11-26 17:37:38','2026-11-26 14:37:38','<p>Kardiyo Dayanıklılık programı, uzman eğitmenlerimiz eşliğinde hedeflerine ulaşman için yapılandırılmış bir antrenman yol haritasıdır.</p>','Kardiyo Dayanıklılık','','publish','closed','closed','','kardiyo-dayaniklilik','','','2026-11-26 17:37:38','2026-11-26 14:37:38','',0,'http://localhost/PROJE/program/kardiyo-dayaniklilik/',5,'ef_program','',0),
(181,0,'2026-11-26 17:37:38','2026-11-26 14:37:38','<p>Postür ve Rehabilitasyon programı, uzman eğitmenlerimiz eşliğinde hedeflerine ulaşman için yapılandırılmış bir antrenman yol haritasıdır.</p>','Postür ve Rehabilitasyon','','publish','closed','closed','','postur-ve-rehabilitasyon','','','2026-11-26 17:37:38','2026-11-26 14:37:38','',0,'http://localhost/PROJE/program/postur-ve-rehabilitasyon/',6,'ef_program','',0),
(182,0,'2026-11-26 17:37:38','2026-11-26 14:37:38','<p>Yüksek yoğunluklu aralıklı antrenmanlarla kalp kapasiteni ve yağ yakımını artırır.</p>','HIIT','','publish','closed','closed','','hiit','','','2026-11-26 17:37:38','2026-11-26 14:37:38','',0,'http://localhost/PROJE/grup-dersi/hiit/',1,'ef_class','',0),
(183,0,'2026-11-26 17:37:38','2026-11-26 14:37:38','<p>Kontrollü hareketlerle core gücünü, esnekliğini ve postürünü geliştirir.</p>','Pilates','','publish','closed','closed','','pilates','','','2026-11-26 17:37:38','2026-11-26 14:37:38','',0,'http://localhost/PROJE/grup-dersi/pilates/',2,'ef_class','',0),
(184,0,'2026-11-26 17:37:38','2026-11-26 14:37:38','<p>Nefes, denge ve esneklik odaklı sakin bir akışla zihnini ve bedenini toparlar.</p>','Yoga','','publish','closed','closed','','yoga','','','2026-11-26 17:37:38','2026-11-26 14:37:38','',0,'http://localhost/PROJE/grup-dersi/yoga/',3,'ef_class','',0),
(185,0,'2026-11-26 17:37:38','2026-11-26 14:37:38','<p>Günlük yaşam hareketlerini güçlendiren çoklu düzlem ve denge çalışmaları.</p>','Functional Training','','publish','closed','closed','','functional-training','','','2026-11-26 17:37:38','2026-11-26 14:37:38','',0,'http://localhost/PROJE/grup-dersi/functional-training/',4,'ef_class','',0),
(186,0,'2026-11-26 17:37:38','2026-11-26 14:37:38','<p>Ritimli müzik eşliğinde yüksek enerjili bisiklet antrenmanı.</p>','Spinning','','publish','closed','closed','','spinning','','','2026-11-26 17:37:38','2026-11-26 14:37:38','',0,'http://localhost/PROJE/grup-dersi/spinning/',5,'ef_class','',0),
(187,0,'2026-11-26 17:37:38','2026-11-26 14:37:38','<p>Barbell ve dambıl ile kuvvet ve kas gelişimine odaklanan yapılandırılmış seans.</p>','Strength Training','','publish','closed','closed','','strength-training','','','2026-11-26 17:37:38','2026-11-26 14:37:38','',0,'http://localhost/PROJE/grup-dersi/strength-training/',6,'ef_class','',0),
(188,0,'2026-11-26 17:37:38','2026-11-26 14:37:38','<p>Ana Antrenman Salonu — Kadıköy / İstanbul — Zemin Kat. 60 kişi kapasiteli, modern ekipmanlarla donatılmış alanımız.</p>','Ana Antrenman Salonu','','publish','closed','closed','','ana-antrenman-salonu','','','2026-11-26 17:37:38','2026-11-26 14:37:38','',0,'http://localhost/PROJE/salon/ana-antrenman-salonu/',1,'ef_facility','',0),
(189,0,'2026-11-26 17:37:38','2026-11-26 14:37:38','<p>Pilates ve Yoga Stüdyosu — Kadıköy / İstanbul — 1. Kat. 16 kişi kapasiteli, modern ekipmanlarla donatılmış alanımız.</p>','Pilates ve Yoga Stüdyosu','','publish','closed','closed','','pilates-ve-yoga-studyosu','','','2026-11-26 17:37:38','2026-11-26 14:37:38','',0,'http://localhost/PROJE/salon/pilates-ve-yoga-studyosu/',2,'ef_facility','',0),
(190,0,'2026-11-26 17:37:38','2026-11-26 14:37:38','<p>Kardiyo Alanı — Kadıköy / İstanbul — Zemin Kat. 30 kişi kapasiteli, modern ekipmanlarla donatılmış alanımız.</p>','Kardiyo Alanı','','publish','closed','closed','','kardiyo-alani','','','2026-11-26 17:37:38','2026-11-26 14:37:38','',0,'http://localhost/PROJE/salon/kardiyo-alani/',3,'ef_facility','',0),
(191,0,'2026-11-26 17:37:38','2026-11-26 14:37:38','<p>Sosyal Tesis ve Dinlenme Alanı — Kadıköy / İstanbul — 2. Kat. 80 kişi kapasiteli, modern ekipmanlarla donatılmış alanımız.</p>','Sosyal Tesis ve Dinlenme Alanı','','publish','closed','closed','','sosyal-tesis-ve-dinlenme-alani','','','2026-11-26 17:37:38','2026-11-26 14:37:38','',0,'http://localhost/PROJE/salon/sosyal-tesis-ve-dinlenme-alani/',4,'ef_facility','',0),
(192,0,'2026-11-26 17:37:38','2026-11-26 14:37:38','<p>Elite Fitness Club’ta 8 ayda 18 kilo verdim. Antrenörüm programı her hafta benimle birlikte güncelledi; kendimi hiç yalnız hissetmedim.</p>','Ayşe K.','','publish','closed','closed','','ayse-k','','','2026-11-26 17:37:38','2026-11-26 14:37:38','',0,'http://localhost/PROJE/yorum/ayse-k/',1,'ef_testimonial','',0),
(193,0,'2026-11-26 17:37:38','2026-11-26 14:37:38','<p>Bench press derecem 6 ayda 40 kg arttı. Programın bilimsel yaklaşımı ve tesisin ekipman kalitesi fark yaratıyor.</p>','Mehmet T.','','publish','closed','closed','','mehmet-t','','','2026-11-26 17:37:38','2026-11-26 14:37:38','',0,'http://localhost/PROJE/yorum/mehmet-t/',2,'ef_testimonial','',0),
(194,0,'2026-11-26 17:37:38','2026-11-26 14:37:38','<p>Bel ağrım azaldı, duruşum düzeldi. Haftada iki pilates seansı hayatımı değiştirdi.</p>','Selin A.','','publish','closed','closed','','selin-a','','','2026-11-26 17:37:38','2026-11-26 14:37:38','',0,'http://localhost/PROJE/yorum/selin-a/',3,'ef_testimonial','',0),
(195,0,'2026-11-26 17:37:38','2026-11-26 14:37:38','<p>Grup antrenmanlarının enerjisi muhteşem. TRX ve kettlebell çalışmaları benim için en verimli seanslar.</p>','Emre D.','','publish','closed','closed','','emre-d','','','2026-11-26 17:37:38','2026-11-26 14:37:38','',0,'http://localhost/PROJE/yorum/emre-d/',4,'ef_testimonial','',0),
(196,0,'2026-11-26 17:37:38','2026-11-26 14:37:38','<p>Sabah yoga sınıfı güne çok iyi başlamamı sağlıyor. Eğitmenimize ve atmosfere bayılıyorum.</p>','Gizem S.','','publish','closed','closed','','gizem-s','','','2026-11-26 17:37:38','2026-11-26 14:37:38','',0,'http://localhost/PROJE/yorum/gizem-s/',5,'ef_testimonial','',0),
(197,0,'2026-11-26 17:37:38','2026-11-26 14:37:38','<p>Aylık PT paketiyle haftada 4 seans yapıyorum. Ölçüm raporlarını görmek motivasyonumu sürekli yüksek tutuyor.</p>','Onur B.','','publish','closed','closed','','onur-b','','','2026-11-26 17:37:38','2026-11-26 14:37:38','',0,'http://localhost/PROJE/yorum/onur-b/',6,'ef_testimonial','',0),
(198,0,'2026-11-26 17:37:38','2026-11-26 14:37:38','<p>Müzik, ışık ve eğitmen enerjisi spinningi alışkanlık haline getirdi. Kondisyonum gözle görülür arttı.</p>','Burcu Y.','','publish','closed','closed','','burcu-y','','','2026-11-26 17:37:38','2026-11-26 14:37:38','',0,'http://localhost/PROJE/yorum/burcu-y/',7,'ef_testimonial','',0),
(199,0,'2026-11-26 17:37:38','2026-11-26 14:37:38','<p>Sakatlık sonrası dönüşümde çok destek oldular. Program bireysel olarak düzenlendi, şimdi tamamen iyiyim.</p>','Kerem L.','','publish','closed','closed','','kerem-l','','','2026-11-26 17:37:38','2026-11-26 14:37:38','',0,'http://localhost/PROJE/yorum/kerem-l/',8,'ef_testimonial','',0),
(200,0,'2026-11-26 17:37:38','2026-11-26 14:37:38','<p>Online Randevu sayfasından antrenman türünü, eğitmenini, paketini ve uygun tarih-saatini seçerek randevunu oluşturabilirsin. Talebin yönetici onayına düştüğünde sana e-posta ile bilgi verilir.</p>','Randevumu nasıl oluşturabilirim?','','publish','closed','closed','','randevumu-nasil-olusturabilirim','','','2026-11-26 17:37:38','2026-11-26 14:37:38','',0,'http://localhost/PROJE/sss/randevumu-nasil-olusturabilirim/',1,'ef_faq','',0),
(201,0,'2026-11-26 17:37:38','2026-11-26 14:37:38','<p>Hayır. Aynı eğitmen için aynı tarih ve saat aralığında yalnızca bir randevu oluşturulabilir. Bekleyen ve onaylanmış randevular yer tutar; reddedilenler yer bırakır.</p>','Aynı saate ikinci bir randevu alabilir miyim?','','publish','closed','closed','','ayni-saate-ikinci-bir-randevu-alabilir-miyim','','','2026-11-26 17:37:38','2026-11-26 14:37:38','',0,'http://localhost/PROJE/sss/ayni-saate-ikinci-bir-randevu-alabilir-miyim/',2,'ef_faq','',0),
(202,0,'2026-11-26 17:37:38','2026-11-26 14:37:38','<p>İlk seansta sağlık geçmişin, hedeflerin ve mevcut fitness seviyen değerlendirilir. Ölçümler alınır ve sana özel antrenman planının ilk adımları belirlenir.</p>','İlk seansta ne yapılır?','','publish','closed','closed','','ilk-seansta-ne-yapilir','','','2026-11-26 17:37:38','2026-11-26 14:37:38','',0,'http://localhost/PROJE/sss/ilk-seansta-ne-yapilir/',3,'ef_faq','',0),
(203,0,'2026-11-26 17:37:38','2026-11-26 14:37:38','<p>Paketler belirtilen geçerlilik süresi içinde kullanılabilir. Randevuları takvimdeki müsait saatlere göre planlayabilirsin.</p>','Paketlerimi istediğim zaman kullanabilir miyim?','','publish','closed','closed','','paketlerimi-istedigim-zaman-kullanabilir-miyim','','','2026-11-26 17:37:38','2026-11-26 14:37:38','',0,'http://localhost/PROJE/sss/paketlerimi-istedigim-zaman-kullanabilir-miyim/',4,'ef_faq','',0),
(204,0,'2026-11-26 17:37:38','2026-11-26 14:37:38','<p>Grup derslerine katılmak için üyelik gerekmez. Ders detay sayfasından kayıt oluşturabilir, yerini onaylatabilirsin.</p>','Grup dersine kayıt olmak için üye olmam gerekiyor mu?','','publish','closed','closed','','grup-dersine-kayit-olmak-icin-uye-olmam-gerekiyor-mu','','','2026-11-26 17:37:38','2026-11-26 14:37:38','',0,'http://localhost/PROJE/sss/grup-dersine-kayit-olmak-icin-uye-olmam-gerekiyor-mu/',5,'ef_faq','',0),
(205,0,'2026-11-26 17:37:38','2026-11-26 14:37:38','<p>Salon kiralama formunda ad soyad, iletişim bilgileri, tesis, tarih, başlangıç-bitiş saati ve katılımcı sayısı gerekir. Talebin onaylandığında bilgilendirilirsin.</p>','Salon kiralamak için hangi bilgiler gerekiyor?','','publish','closed','closed','','salon-kiralamak-icin-hangi-bilgiler-gerekiyor','','','2026-11-26 17:37:38','2026-11-26 14:37:38','',0,'http://localhost/PROJE/sss/salon-kiralamak-icin-hangi-bilgiler-gerekiyor/',6,'ef_faq','',0),
(206,0,'2026-11-26 17:37:38','2026-11-26 14:37:38','<p>Üyelik başvuruları yönetici tarafından incelenir. Onaylanana kadar üyeliğin “başvuru aldı” durumundadır; onay sonrası e-posta ile bilgilendirilirsin.</p>','Üyelik başvurum ne zaman aktif olur?','','publish','closed','closed','','uyelik-basvurum-ne-zaman-aktif-olur','','','2026-11-26 17:37:38','2026-11-26 14:37:38','',0,'http://localhost/PROJE/sss/uyelik-basvurum-ne-zaman-aktif-olur/',7,'ef_faq','',0),
(207,0,'2026-11-26 17:37:38','2026-11-26 14:37:38','<p>Randevunu seanstan en az 2 saat önce iptal edebilir veya erteleyebilirsin. Aynı gün iptallerinde eğitmen uygunluğu çerçevesinde yeniden planlama yapılır.</p>','İptal ve erteleme politikası nasıl?','','publish','closed','closed','','iptal-ve-erteleme-politikasi-nasil','','','2026-11-26 17:37:38','2026-11-26 14:37:38','',0,'http://localhost/PROJE/sss/iptal-ve-erteleme-politikasi-nasil/',8,'ef_faq','',0),
(208,0,'2026-11-26 17:37:38','2026-11-26 14:37:38','<p>Aylık Üyelik avantajlarını keşfet ve başvurunu oluştur. Başvurun yönetici onayına alınır.</p>','Aylık Üyelik','','publish','closed','closed','','aylik-uyelik','','','2026-11-26 17:37:38','2026-11-26 14:37:38','',0,'http://localhost/PROJE/uyelik-plani/aylik-uyelik/',1,'ef_membership_plan','',0),
(209,0,'2026-11-26 17:37:38','2026-11-26 14:37:38','<p>3 Aylık Üyelik avantajlarını keşfet ve başvurunu oluştur. Başvurun yönetici onayına alınır.</p>','3 Aylık Üyelik','','publish','closed','closed','','3-aylik-uyelik','','','2026-11-26 17:37:38','2026-11-26 14:37:38','',0,'http://localhost/PROJE/uyelik-plani/3-aylik-uyelik/',2,'ef_membership_plan','',0),
(210,0,'2026-11-26 17:37:38','2026-11-26 14:37:38','<p>6 Aylık Üyelik avantajlarını keşfet ve başvurunu oluştur. Başvurun yönetici onayına alınır.</p>','6 Aylık Üyelik','','publish','closed','closed','','6-aylik-uyelik','','','2026-11-26 17:37:38','2026-11-26 14:37:38','',0,'http://localhost/PROJE/uyelik-plani/6-aylik-uyelik/',3,'ef_membership_plan','',0),
(211,0,'2026-11-26 17:37:38','2026-11-26 14:37:38','<p>Yıllık Üyelik avantajlarını keşfet ve başvurunu oluştur. Başvurun yönetici onayına alınır.</p>','Yıllık Üyelik','','publish','closed','closed','','yillik-uyelik','','','2026-11-26 17:37:38','2026-11-26 14:37:38','',0,'http://localhost/PROJE/uyelik-plani/yillik-uyelik/',4,'ef_membership_plan','',0),
(212,0,'2026-11-26 17:42:03','2026-11-26 14:42:03','﻿<h2>KVKK Aydınlatma Metni</h2>\n<p>Bu aydınlatma metni, 6698 sayılı Kişisel Verilerin Korunması Kanunu (“KVKK”) uyarınca, veri sorumlusu sıfatıyla Elite Fitness Club tarafından kişisel verilerinizin işlenmesine ilişkin olarak hazırlanmıştır.</p>\n<h3>1. Veri Sorumlusu</h3>\n<p>Elite Fitness Club, Atatürk Caddesi No: 128, Kadıköy / İstanbul adresinde faaliyet göstermektedir. İletişim: info@elitefitnessclub.com, +90 216 555 01 01.</p>\n<h3>2. İşlenen Kişisel Veriler</h3>\n<p>Randevu, grup dersi kaydı, salon kiralama, üyelik başvurusu ve iletişim formları aracılığıyla ad soyad, e-posta adresi, telefon numarası, başvuru içeriği, tercih edilen tarih ve saat bilgileri ile açık rıza kaydınız işlenir.</p>\n<h3>3. İşleme Amacı</h3>\n<p>Verileriniz; randevu ve rezervasyon taleplerinizin oluşturulması, müsaitlik ve kapasite kontrolünün yapılması, üyelik başvurularınızın değerlendirilmesi, hizmetlerimiz hakkında bilgilendirilmeniz ve yasal yükümlülüklerimizin yerine getirilmesi amaçlarıyla işlenir.</p>\n<h3>4. Hukuki Sebep ve Açık Rıza</h3>\n<p>Formlarımızda yer alan açık rıza kutusunu işaretlemeniz, kişisel verilerinizin yukarıda belirtilen amaçlarla işlenmesine yönelik açık rızanızı oluşturur. Rızanızı dilediğiniz zaman geri çekebilirsiniz.</p>\n<h3>5. Saklama Süresi</h3>\n<p>Verileriniz, ilgili hizmetin sunulması ve yasal saklama süreleri çerçevesinde muhafaza edilir; süre sonunda güvenli şekilde silinir veya anonimleştirilir.</p>\n<h3>6. Üçüncü Kişilere Aktarım</h3>\n<p>Verileriniz, hizmet sunumu için gerekli olan teknik altyapı sağlayıcıları dışında üçüncü kişilerle paylaşılmaz. Yasal zorunluluk hâlinde yetkili kurumlarla paylaşılabilir.</p>\n<h3>7. Veri Sahibi Hakları</h3>\n<p>KVKK’nın 11. maddesi uyarınca; verilerinizin işlenip işlenmediğini öğrenme, işlenmişse bilgi talep etme, eksik veya yanlış verilerin düzeltilmesini isteme, silinmesini veya anonimleştirilmesini talep etme haklarına sahipsiniz. Taleplerinizi info@elitefitnessclub.com adresine iletebilirsiniz.</p>\n<h3>8. Çerezler</h3>\n<p>Sitemizde erişilebilirlik tercihlerinizi hatırlamak için tarayıcınızın yerel depolaması (localStorage) kullanılır. Analiz veya reklam amaçlı üçüncü taraf çerezleri kullanılmamaktadır.</p>\n<h3>9. Değişiklikler</h3>\n<p>Bu metin gerektiğinde güncellenir. Güncel sürüm her zaman bu sayfada yayınlanır.</p>\r\n','Gizlilik Politikası','','inherit','closed','closed','','3-revision-v1','','','2026-11-26 17:42:03','2026-11-26 14:42:03','',3,'http://localhost/PROJE/?p=212',0,'revision','',0),
(617,1,'2026-11-26 18:29:32','2026-11-26 15:29:32','{\"version\": 3, \"isGlobalStylesUserThemeJSON\": true }','Custom Styles','','publish','closed','closed','','wp-global-styles-elite-fitness','','','2026-11-26 18:29:32','2026-11-26 15:29:32','',0,'http://localhost/PROJE/2026/11/26/wp-global-styles-elite-fitness/',0,'wp_global_styles','',0),
(618,1,'2026-11-26 18:30:17','2026-11-26 15:30:17','{\"version\": 3, \"isGlobalStylesUserThemeJSON\": true }','Custom Styles','','publish','closed','closed','','wp-global-styles-twentytwentyfive','','','2026-11-26 18:30:17','2026-11-26 15:30:17','',0,'http://localhost/PROJE/2026/11/26/wp-global-styles-twentytwentyfive/',0,'wp_global_styles','',0),
(667,1,'2026-11-26 18:49:24','2026-11-26 15:49:24','kdnk','Randevu — GHADIR — Zeynep Arslan','','publish','open','closed','','randevu-ghadir-zeynep-arslan','','','2026-11-26 18:49:24','2026-11-26 15:49:24','',0,'http://localhost/PROJE/?ef_booking=randevu-ghadir-zeynep-arslan',0,'ef_booking','',0),
(668,1,'2026-11-26 18:55:43','2026-11-26 15:55:43','<p>Aydınlık, hijyenik ve kişisel dolaplarla donatılmış soyunma alanlarımız antrenman öncesi ve sonrası konforunu sağlar.</p>','Modern Soyunma Odaları','','publish','closed','closed','','modern-soyunma-odalari','','','2026-11-29 18:05:47','2026-11-29 15:05:47','',0,'http://localhost/PROJE/tesis-olanagi/modern-soyunma-odalari/',1,'ef_amenity','',0),
(669,0,'2026-11-26 18:55:43','2026-11-26 15:55:43','<p>Temiz duş alanları ve sauna ile antrenman sonrası kaslarını rahatlat, günü yenilenmiş tamamla.</p>','Duş ve Sauna','','publish','closed','closed','','dus-ve-sauna','','','2026-11-26 18:55:43','2026-11-26 15:55:43','',0,'http://localhost/PROJE/tesis-olanagi/dus-ve-sauna/',2,'ef_amenity','',0),
(670,0,'2026-11-26 18:55:43','2026-11-26 15:55:43','<p>Tesisimize ait ücretsiz otopark ile antrenmanına arabayla da rahatça gelebilirsin.</p>','Otopark','','publish','closed','closed','','otopark','','','2026-11-26 18:55:43','2026-11-26 15:55:43','',0,'http://localhost/PROJE/tesis-olanagi/otopark/',3,'ef_amenity','',0),
(671,1,'2026-11-26 18:55:43','2026-11-26 15:55:43','<p>Kuvvet, kardiyo ve fonksiyonel antrenman için düzenli bakımı yapılan profesyonel ekipmanlar.</p>','Fitness Ekipmanları','','publish','closed','closed','','fitness-ekipmanlari','','','2026-11-29 18:06:34','2026-11-29 15:06:34','',0,'http://localhost/PROJE/tesis-olanagi/fitness-ekipmanlari/',4,'ef_amenity','',0),
(672,0,'2026-11-26 18:55:43','2026-11-26 15:55:43','<p>Antrenman öncesi ve sonrası sağlıklı atıştırmalıklar, kahve ve içeceklerle dolu kafe alanımız.</p>','Kafe','','publish','closed','closed','','kafe','','','2026-11-26 18:55:43','2026-11-26 15:55:43','',0,'http://localhost/PROJE/tesis-olanagi/kafe/',5,'ef_amenity','',0),
(673,1,'2026-11-26 18:55:43','2026-11-26 15:55:43','<p>Antrenmanlar arasında dinlenmek, arkadaşlarınla sohbet etmek için hazırlanmış rahat oturma alanları.</p>','Dinlenme Alanları','','publish','closed','closed','','dinlenme-alanlari','','','2026-11-29 18:02:41','2026-11-29 15:02:41','',0,'http://localhost/PROJE/tesis-olanagi/dinlenme-alanlari/',6,'ef_amenity','',0),
(674,0,'2026-11-26 18:55:43','2026-11-26 15:55:43','<p>Deneyimli ekibimiz üyelik, randevu ve tesis kullanımı hakkında sana yardımcı olur.</p>','Resepsiyon','','publish','closed','closed','','resepsiyon','','','2026-11-26 18:55:43','2026-11-26 15:55:43','',0,'http://localhost/PROJE/tesis-olanagi/resepsiyon/',7,'ef_amenity','',0),
(675,1,'2026-11-26 18:55:43','2026-11-26 15:55:43','<p>Doğal ışık alan, geniş ve modern tasarımıyla motive edici ana antrenman salonumuz.</p>','Ana Antrenman Salonu','','publish','closed','closed','','ana-antrenman-salonu','','','2026-11-29 18:15:30','2026-11-29 15:15:30','',0,'http://localhost/PROJE/tesis-olanagi/ana-antrenman-salonu/',8,'ef_amenity','',0),
(676,0,'2026-11-26 18:55:43','2026-11-26 15:55:43','Modern soyunma odaları, duş ve sauna, otopark, fitness ekipmanları, kafe, dinlenme alanları ve resepsiyon ile antrenman deneyimini tamamlayan tesis olanaklarımızı keşfet.','Tesis Olanakları','','publish','closed','closed','','tesis-olanaklari','','','2026-11-26 18:55:43','2026-11-26 15:55:43','',0,'http://localhost/PROJE/tesis-olanaklari/',0,'page','',0),
(677,0,'2026-11-26 18:55:44','2026-11-26 15:55:44','','Üyelik İşlemleri','','publish','closed','closed','','uyelik-islemleri-2','','','2026-11-26 18:55:44','2026-11-26 15:55:44','',0,'http://localhost/PROJE/2026/11/26/uyelik-islemleri-2/',8,'nav_menu_item','',0),
(678,0,'2026-11-26 18:55:44','2026-11-26 15:55:44','','Tesis Olanakları','','publish','closed','closed','','tesis-olanaklari','','','2026-11-26 18:55:44','2026-11-26 15:55:44','',0,'http://localhost/PROJE/2026/11/26/tesis-olanaklari/',9,'nav_menu_item','',0),
(703,0,'2026-11-26 19:01:43','2026-11-26 16:01:43','','Dus sauna','','inherit','open','closed','','dus-sauna','','','2026-11-26 19:01:43','2026-11-26 16:01:43','',0,'http://localhost/PROJE/wp-content/uploads/elite-fitness/dus-sauna.jpg',0,'attachment','image/jpeg',0),
(704,0,'2026-11-26 19:02:10','2026-11-26 16:02:10','','Kafe','','inherit','open','closed','','kafe-2','','','2026-11-26 19:02:10','2026-11-26 16:02:10','',0,'http://localhost/PROJE/wp-content/uploads/elite-fitness/kafe.jpg',0,'attachment','image/jpeg',0),
(705,0,'2026-11-26 19:02:10','2026-11-26 16:02:10','','Otopark','','inherit','open','closed','','otopark-2','','','2026-11-26 19:02:10','2026-11-26 16:02:10','',0,'http://localhost/PROJE/wp-content/uploads/elite-fitness/otopark.jpg',0,'attachment','image/jpeg',0),
(901,0,'2026-11-26 20:17:43','2026-11-26 17:17:43','','Spinning class','','inherit','open','closed','','spinning-class','','','2026-11-26 20:17:43','2026-11-26 17:17:43','',0,'http://localhost/PROJE/wp-content/uploads/elite-fitness/spinning-class.jpg',0,'attachment','image/jpeg',0),
(954,1,'2026-11-26 20:28:44','2026-11-26 17:28:44','test1','Üyelik Başvurusu — GHADIR','','publish','open','closed','','uyelik-basvurusu-ghadir','','','2026-11-26 20:28:44','2026-11-26 17:28:44','',0,'http://localhost/PROJE/?ef_membership=uyelik-basvurusu-ghadir',0,'ef_membership','',0),
(980,1,'2026-11-26 20:40:54','2026-11-26 17:40:54','','Grup Kaydı — test2 — HIIT','','publish','open','closed','','grup-kaydi-test2-hiit','','','2026-11-26 20:40:54','2026-11-26 17:40:54','',0,'http://localhost/PROJE/?ef_booking=grup-kaydi-test2-hiit',0,'ef_booking','',0),
(981,1,'2026-11-26 20:42:39','2026-11-26 17:42:39','test2','Randevu — tst2 — Mert Kaya','','publish','open','closed','','randevu-tst2-mert-kaya','','','2026-11-26 20:42:39','2026-11-26 17:42:39','',0,'http://localhost/PROJE/?ef_booking=randevu-tst2-mert-kaya',0,'ef_booking','',0),
(982,1,'2026-11-26 20:51:54','2026-11-26 17:51:54','kdkdk','Randevu — GHADIR TEST — Burak Yılmaz','','publish','open','closed','','randevu-ghadir-test-burak-yilmaz','','','2026-11-26 20:51:54','2026-11-26 17:51:54','',0,'http://localhost/PROJE/?ef_booking=randevu-ghadir-test-burak-yilmaz',0,'ef_booking','',0),
(1124,1,'2026-11-26 22:57:15','2026-11-26 19:57:15','TEST3','Randevu — TEST 3 — Zeynep Arslan','','publish','open','closed','','randevu-test-3-zeynep-arslan','','','2026-11-26 22:57:15','2026-11-26 19:57:15','',0,'http://localhost/PROJE/?ef_booking=randevu-test-3-zeynep-arslan',0,'ef_booking','',0),
(1214,1,'2026-11-27 20:06:15','2026-11-27 17:06:15','{\n    \"elite-fitness::contact_email\": {\n        \"value\": \"ghadirmardini5@gmail.com\",\n        \"type\": \"theme_mod\",\n        \"user_id\": 1,\n        \"date_modified_gmt\": \"2026-11-27 17:05:33\"\n    }\n}','','','trash','closed','closed','','6f718fd7-e80b-48b8-a564-283b5d20baa6','','','2026-11-27 20:06:15','2026-11-27 17:06:15','',0,'http://localhost/PROJE/?p=1214',0,'customize_changeset','',0),
(1239,1,'2026-11-27 20:15:21','2026-11-27 17:15:21','<p>Bireysel antrenmanda program tamamen size özel hazırlanır ve eğitmen yalnızca sizinle çalışır. Grup antrenmanında aynı dersi birden fazla kişi, eğitmen yönetiminde birlikte yapar.</p>','Bireysel antrenman ile grup antrenmanı arasındaki fark nedir?','','publish','closed','closed','','bireysel-antrenman-ile-grup-antrenmani-arasindaki-fark-nedir','','','2026-11-27 20:15:21','2026-11-27 17:15:21','',0,'http://localhost/PROJE/sss/bireysel-antrenman-ile-grup-antrenmani-arasindaki-fark-nedir/',9,'ef_faq','',0),
(1240,1,'2026-11-27 20:15:21','2026-11-27 17:15:21','<p>Hedefinize göre değişir. Tek seansla başlayıp programı deneyebilir, düzenli ilerleme için 5, 10 veya 20 seanslık paketleri tercih edebilirsiniz.</p>','Kaç seans almam gerekiyor?','','publish','closed','closed','','kac-seans-almam-gerekiyor','','','2026-11-27 20:15:21','2026-11-27 17:15:21','',0,'http://localhost/PROJE/sss/kac-seans-almam-gerekiyor/',10,'ef_faq','',0),
(1241,1,'2026-11-27 20:15:21','2026-11-27 17:15:21','<p>Evet. 30, 45, 60 veya 90 dakikalık seçeneklerden size uygun olanı belirleyebilirsiniz; eğitmenin uygun saatleri takvimde görünür.</p>','Seans süresini değiştirebilir miyim?','','publish','closed','closed','','seans-suresini-degistirebilir-miyim','','','2026-11-27 20:15:21','2026-11-27 17:15:21','',0,'http://localhost/PROJE/sss/seans-suresini-degistirebilir-miyim/',11,'ef_faq','',0),
(1242,1,'2026-11-27 20:15:21','2026-11-27 17:15:21','<p>Randevunuzu seanstan en az 2 saat önce iptal edebilir veya erteleyebilirsiniz. Aynı saat başka bir üyeye açılır.</p>','Randevumu iptal edebilir miyim?','','publish','closed','closed','','randevumu-iptal-edebilir-miyim','','','2026-11-27 20:15:21','2026-11-27 17:15:21','',0,'http://localhost/PROJE/sss/randevumu-iptal-edebilir-miyim/',12,'ef_faq','',0),
(1243,1,'2026-11-27 20:15:21','2026-11-27 17:15:21','<p>Hayır. Grup dersi kaydı ayrı bir işlemdir; ders detay sayfasından ad ve iletişim bilgilerinizle kayıt oluşturabilirsiniz.</p>','Derse katılmak için üye olmam gerekiyor mu?','','publish','closed','closed','','derse-katilmak-icin-uye-olmam-gerekiyor-mu','','','2026-11-27 20:15:21','2026-11-27 17:15:21','',0,'http://localhost/PROJE/sss/derse-katilmak-icin-uye-olmam-gerekiyor-mu/',13,'ef_faq','',0),
(1244,1,'2026-11-27 20:15:21','2026-11-27 17:15:21','<p>Kontenjan dolunca yeni kayıt otomatik reddedilir. Reddedilen veya iptal edilen kayıtlar yer bırakır; başka bir seans seçebilirsiniz.</p>','Kapasite doluysa ne olur?','','publish','closed','closed','','kapasite-doluysa-ne-olur','','','2026-11-27 20:15:21','2026-11-27 17:15:21','',0,'http://localhost/PROJE/sss/kapasite-doluysa-ne-olur/',14,'ef_faq','',0),
(1245,1,'2026-11-27 20:15:21','2026-11-27 17:15:21','<p>Ders kartlarında zorluk seviyesi ve açıklama bulunur. Başlangıç seviyesi temel hareketleri öğretir; orta ve ileri seviyeler tempo ve karmaşıklığı artırır.</p>','Hangi seviyeye uygun bir ders seçmeliyim?','','publish','closed','closed','','hangi-seviyeye-uygun-bir-ders-secmeliyim','','','2026-11-27 20:15:21','2026-11-27 17:15:21','',0,'http://localhost/PROJE/sss/hangi-seviyeye-uygun-bir-ders-secmeliyim/',15,'ef_faq','',0),
(1246,1,'2026-11-27 20:15:21','2026-11-27 17:15:21','<p>Rahat spor kıyafeti, antrenman ayakkabısı, su ve havlu getirin. Pilates ve yoga için matınız varsa yanınızda bulundurmanız önerilir.</p>','Derse ne getirmeliyim?','','publish','closed','closed','','derse-ne-getirmeliyim','','','2026-11-27 20:15:21','2026-11-27 17:15:21','',0,'http://localhost/PROJE/sss/derse-ne-getirmeliyim/',16,'ef_faq','',0),
(1317,1,'2026-11-28 16:44:02','2026-11-28 13:44:02','ddd','Üyelik Başvurusu — TEST 5!!!!','','publish','open','closed','','uyelik-basvurusu-test-5','','','2026-11-28 16:44:02','2026-11-28 13:44:02','',0,'http://localhost/PROJE/?ef_membership=uyelik-basvurusu-test-5',0,'ef_membership','',0),
(1412,0,'2026-11-28 18:33:41','2026-11-28 15:33:41','','Amenity locker 1','','inherit','open','closed','','amenity-locker-1','','','2026-11-28 18:33:41','2026-11-28 15:33:41','',0,'http://localhost/PROJE/wp-content/uploads/elite-fitness/amenity-locker-1.jpg',0,'attachment','image/jpeg',0),
(1413,0,'2026-11-28 18:33:41','2026-11-28 15:33:41','','Amenity locker 2','','inherit','open','closed','','amenity-locker-2','','','2026-11-28 18:33:41','2026-11-28 15:33:41','',0,'http://localhost/PROJE/wp-content/uploads/elite-fitness/amenity-locker-2.jpg',0,'attachment','image/jpeg',0),
(1414,0,'2026-11-28 18:33:41','2026-11-28 15:33:41','','Amenity shower 1','','inherit','open','closed','','amenity-shower-1','','','2026-11-28 18:33:41','2026-11-28 15:33:41','',0,'http://localhost/PROJE/wp-content/uploads/elite-fitness/amenity-shower-1.jpg',0,'attachment','image/jpeg',0),
(1415,0,'2026-11-28 18:33:41','2026-11-28 15:33:41','','Amenity shower 2','','inherit','open','closed','','amenity-shower-2','','','2026-11-28 18:33:41','2026-11-28 15:33:41','',0,'http://localhost/PROJE/wp-content/uploads/elite-fitness/amenity-shower-2.jpg',0,'attachment','image/jpeg',0),
(1416,0,'2026-11-28 18:33:41','2026-11-28 15:33:41','','Amenity parking 1','','inherit','open','closed','','amenity-parking-1','','','2026-11-28 18:33:41','2026-11-28 15:33:41','',0,'http://localhost/PROJE/wp-content/uploads/elite-fitness/amenity-parking-1.jpg',0,'attachment','image/jpeg',0),
(1417,0,'2026-11-28 18:33:41','2026-11-28 15:33:41','','Amenity equipment 1','','inherit','open','closed','','amenity-equipment-1','','','2026-11-28 18:33:41','2026-11-28 15:33:41','',0,'http://localhost/PROJE/wp-content/uploads/elite-fitness/amenity-equipment-1.jpg',0,'attachment','image/jpeg',0),
(1418,0,'2026-11-28 18:33:41','2026-11-28 15:33:41','','Amenity cafe 1','','inherit','open','closed','','amenity-cafe-1','','','2026-11-28 18:33:41','2026-11-28 15:33:41','',0,'http://localhost/PROJE/wp-content/uploads/elite-fitness/amenity-cafe-1.jpg',0,'attachment','image/jpeg',0),
(1419,0,'2026-11-28 18:33:41','2026-11-28 15:33:41','','Amenity lounge 1','','inherit','open','closed','','amenity-lounge-1','','','2026-11-28 18:33:41','2026-11-28 15:33:41','',0,'http://localhost/PROJE/wp-content/uploads/elite-fitness/amenity-lounge-1.jpg',0,'attachment','image/jpeg',0),
(1421,0,'2026-11-28 18:33:41','2026-11-28 15:33:41','','Amenity reception 1','','inherit','open','closed','','amenity-reception-1','','','2026-11-28 18:33:41','2026-11-28 15:33:41','',0,'http://localhost/PROJE/wp-content/uploads/elite-fitness/amenity-reception-1.jpg',0,'attachment','image/jpeg',0),
(1559,1,'2026-11-28 20:27:50','2026-11-28 17:27:50','<p>Antrenmanlar arasında dinlenmek, arkadaşlarınla sohbet etmek için hazırlanmış rahat oturma alanları.</p>','Dinlenme Alanları','','inherit','closed','closed','','673-revision-v1','','','2026-11-28 20:27:50','2026-11-28 17:27:50','',673,'http://localhost/PROJE/?p=1559',0,'revision','',0),
(1700,1,'2026-11-28 21:26:10','2026-11-28 18:26:10','<p>Burak Yılmaz, Elite Fitness Club’ta 12 yıllık deneyimiyle kıdemli kişisel antrenör olarak çalışıyor. Her antrenmanı bilimsel temellere ve kişisel hedeflere göre planlıyor.</p>','Burak Yılmaz','','inherit','closed','closed','','164-revision-v1','','','2026-11-28 21:26:10','2026-11-28 18:26:10','',164,'http://localhost/PROJE/?p=1700',0,'revision','',0),
(1701,1,'2026-11-28 21:41:39','2026-11-28 18:41:39','<p>Doğal ışık alan, geniş ve modern tasarımıyla motive edici ana antrenman salonumuz.</p>','Ana Antrenman Salonu','','inherit','closed','closed','','675-revision-v1','','','2026-11-28 21:41:39','2026-11-28 18:41:39','',675,'http://localhost/PROJE/?p=1701',0,'revision','',0),
(1773,1,'2026-11-28 23:36:22','2026-11-28 20:36:22','<p>Deneyimli ekibimiz üyelik, randevu ve tesis kullanımı hakkında sana yardımcı olur.</p>\n\n<!-- wp:paragraph -->\n<p></p>\n<!-- /wp:paragraph -->','Resepsiyon','','inherit','closed','closed','','674-autosave-v1','','','2026-11-28 23:36:22','2026-11-28 20:36:22','',674,'http://localhost/PROJE/?p=1773',0,'revision','',0),
(1774,1,'2026-11-28 23:39:34','2026-11-28 20:39:34','lkfmlm','Randevu — TEST TEST TEST — Deniz Aksoy','','publish','open','closed','','randevu-test-test-test-deniz-aksoy','','','2026-11-28 23:41:26','2026-11-28 20:41:26','',0,'http://localhost/PROJE/?ef_booking=randevu-test-test-test-deniz-aksoy',0,'ef_booking','',0),
(1775,1,'2026-11-29 14:53:21','2026-11-29 11:53:21','dsd','Randevu — BUGUN TESTİ — Burak Yılmaz','','publish','open','closed','','randevu-bugun-testi-burak-yilmaz','','','2026-11-29 14:53:21','2026-11-29 11:53:21','',0,'http://localhost/PROJE/?ef_booking=randevu-bugun-testi-burak-yilmaz',0,'ef_booking','',0),
(1776,1,'2026-11-29 14:56:02','0000-00-00 00:00:00','','Otomatik taslak','','auto-draft','open','closed','','','','','2026-11-29 14:56:02','0000-00-00 00:00:00','',0,'http://localhost/PROJE/?post_type=ef_booking&p=1776',0,'ef_booking','',0),
(1969,1,'2026-11-29 16:20:52','2026-11-29 13:20:52','','Grup Kaydı — Ddddd — Spinning','','publish','open','closed','','grup-kaydi-ddddd-spinning','','','2026-11-29 16:20:52','2026-11-29 13:20:52','',0,'http://localhost/PROJE/?ef_booking=grup-kaydi-ddddd-spinning',0,'ef_booking','',0),
(1995,1,'2026-11-29 16:44:38','2026-11-29 13:44:38','cc','Randevu — sonnnn — Elif Demir','','publish','open','closed','','randevu-sonnnn-elif-demir','','','2026-11-29 16:44:38','2026-11-29 13:44:38','',0,'http://localhost/PROJE/?ef_booking=randevu-sonnnn-elif-demir',0,'ef_booking','',0),
(2042,1,'2026-11-29 17:46:40','2026-11-29 14:46:40','','yoga','','inherit','open','closed','','yoga-3','','','2026-11-29 17:46:40','2026-11-29 14:46:40','',169,'http://localhost/PROJE/wp-content/uploads/2026/11/yoga.jpg',0,'attachment','image/jpeg',0),
(2043,1,'2026-11-29 17:46:40','2026-11-29 14:46:40','','weights','','inherit','open','closed','','weights-2','','','2026-11-29 17:46:40','2026-11-29 14:46:40','',169,'http://localhost/PROJE/wp-content/uploads/2026/11/weights.jpg',0,'attachment','image/jpeg',0),
(2044,1,'2026-11-29 17:46:46','2026-11-29 14:46:46','<p>Deniz Aksoy, Elite Fitness Club’ta 11 yıllık deneyimiyle kuvvet ve kas gelişimi uzmanı olarak çalışıyor. Her antrenmanı bilimsel temellere ve kişisel hedeflere göre planlıyor.</p>','Deniz Aksoy','','inherit','closed','closed','','169-revision-v1','','','2026-11-29 17:46:46','2026-11-29 14:46:46','',169,'http://localhost/PROJE/?p=2044',0,'revision','',0),
(2070,1,'2026-11-29 17:52:41','2026-11-29 14:52:41','','free_it_certifications','','inherit','open','closed','','free_it_certifications','','','2026-11-29 17:52:41','2026-11-29 14:52:41','',673,'http://localhost/PROJE/wp-content/uploads/2026/11/free_it_certifications.png',0,'attachment','image/png',0),
(2071,1,'2026-11-29 17:55:39','2026-11-29 14:55:39','','Gorsel1','','inherit','open','closed','','gorsel1','','','2026-11-29 17:55:39','2026-11-29 14:55:39','',673,'http://localhost/PROJE/wp-content/uploads/2026/11/Gorsel1.webp',0,'attachment','image/webp',0),
(2072,1,'2026-11-29 17:56:18','2026-11-29 14:56:18','','images','','inherit','open','closed','','images','','','2026-11-29 17:56:18','2026-11-29 14:56:18','',673,'http://localhost/PROJE/wp-content/uploads/2026/11/images.jpg',0,'attachment','image/jpeg',0),
(2073,1,'2026-11-29 17:56:26','2026-11-29 14:56:26','','1000_F_173896685_3Q3Vv2aCRkm9irKWD1g5BqASx6seST8L','','inherit','open','closed','','1000_f_173896685_3q3vv2acrkm9irkwd1g5bqasx6sest8l','','','2026-11-29 17:56:26','2026-11-29 14:56:26','',673,'http://localhost/PROJE/wp-content/uploads/2026/11/1000_F_173896685_3Q3Vv2aCRkm9irKWD1g5BqASx6seST8L.jpg',0,'attachment','image/jpeg',0),
(2074,1,'2026-11-29 17:56:33','2026-11-29 14:56:33','','Gorsel1','','inherit','open','closed','','gorsel1-2','','','2026-11-29 17:56:33','2026-11-29 14:56:33','',673,'http://localhost/PROJE/wp-content/uploads/2026/11/Gorsel1-1.webp',0,'attachment','image/webp',0),
(2075,1,'2026-11-29 17:56:44','2026-11-29 14:56:44','','homegyminteriordesign4_68de63fe51310','','inherit','open','closed','','homegyminteriordesign4_68de63fe51310','','','2026-11-29 17:56:44','2026-11-29 14:56:44','',673,'http://localhost/PROJE/wp-content/uploads/2026/11/homegyminteriordesign4_68de63fe51310.jpg',0,'attachment','image/jpeg',0),
(2076,1,'2026-11-29 18:00:51','2026-11-29 15:00:51','','soyunma odası','','inherit','open','closed','','otopark_kati-17','','','2026-11-29 18:01:08','2026-11-29 15:01:08','',668,'http://localhost/PROJE/wp-content/uploads/2026/11/OTOPARK_KATI-17.avif',0,'attachment','image/avif',0),
(2077,1,'2026-11-29 18:02:31','2026-11-29 15:02:31','','images','','inherit','open','closed','','images-2','','','2026-11-29 18:02:31','2026-11-29 15:02:31','',673,'http://localhost/PROJE/wp-content/uploads/2026/11/images-1.jpg',0,'attachment','image/jpeg',0),
(2078,1,'2026-11-29 18:04:50','2026-11-29 15:04:50','','images','','inherit','open','closed','','images-3','','','2026-11-29 18:04:50','2026-11-29 15:04:50','',668,'http://localhost/PROJE/wp-content/uploads/2026/11/images-2.jpg',0,'attachment','image/jpeg',0),
(2079,1,'2026-11-29 18:04:58','2026-11-29 15:04:58','','1000_F_173896685_3Q3Vv2aCRkm9irKWD1g5BqASx6seST8L','','inherit','open','closed','','1000_f_173896685_3q3vv2acrkm9irkwd1g5bqasx6sest8l-2','','','2026-11-29 18:04:58','2026-11-29 15:04:58','',668,'http://localhost/PROJE/wp-content/uploads/2026/11/1000_F_173896685_3Q3Vv2aCRkm9irKWD1g5BqASx6seST8L-1.jpg',0,'attachment','image/jpeg',0),
(2080,1,'2026-11-29 18:05:36','2026-11-29 15:05:36','','7e85b8b98aae2171967915efa15e4edd','','inherit','open','closed','','7e85b8b98aae2171967915efa15e4edd','','','2026-11-29 18:05:36','2026-11-29 15:05:36','',668,'http://localhost/PROJE/wp-content/uploads/2026/11/7e85b8b98aae2171967915efa15e4edd.jpg',0,'attachment','image/jpeg',0),
(2081,1,'2026-11-29 18:05:46','2026-11-29 15:05:46','<p>Aydınlık, hijyenik ve kişisel dolaplarla donatılmış soyunma alanlarımız antrenman öncesi ve sonrası konforunu sağlar.</p>','Modern Soyunma Odaları','','inherit','closed','closed','','668-revision-v1','','','2026-11-29 18:05:46','2026-11-29 15:05:46','',668,'http://localhost/PROJE/?p=2081',0,'revision','',0),
(2082,1,'2026-11-29 18:06:34','2026-11-29 15:06:34','<p>Kuvvet, kardiyo ve fonksiyonel antrenman için düzenli bakımı yapılan profesyonel ekipmanlar.</p>','Fitness Ekipmanları','','inherit','closed','closed','','671-revision-v1','','','2026-11-29 18:06:34','2026-11-29 15:06:34','',671,'http://localhost/PROJE/?p=2082',0,'revision','',0),
(2083,1,'2026-11-29 18:14:55','2026-11-29 15:14:55','','7e85b8b98aae2171967915efa15e4edd','','inherit','open','closed','','7e85b8b98aae2171967915efa15e4edd-2','','','2026-11-29 18:14:55','2026-11-29 15:14:55','',675,'http://localhost/PROJE/wp-content/uploads/2026/11/7e85b8b98aae2171967915efa15e4edd-1.jpg',0,'attachment','image/jpeg',0),
(2084,1,'2026-11-29 18:15:11','2026-11-29 15:15:11','','salon','','inherit','open','closed','','salon','','','2026-11-29 18:15:11','2026-11-29 15:15:11','',675,'http://localhost/PROJE/wp-content/uploads/2026/11/salon.jpg',0,'attachment','image/jpeg',0),
(2085,1,'2026-11-29 18:15:25','2026-11-29 15:15:25','','pngtree-contemporary-fitness-zone-with-cutting-edge-equipment-3d-rendered-gym-interior-image_3902206','','inherit','open','closed','','pngtree-contemporary-fitness-zone-with-cutting-edge-equipment-3d-rendered-gym-interior-image_3902206','','','2026-11-29 18:15:25','2026-11-29 15:15:25','',675,'http://localhost/PROJE/wp-content/uploads/2026/11/pngtree-contemporary-fitness-zone-with-cutting-edge-equipment-3d-rendered-gym-interior-image_3902206.jpg',0,'attachment','image/jpeg',0);
/*!40000 ALTER TABLE `wp_posts` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `wp_term_relationships`
--

DROP TABLE IF EXISTS `wp_term_relationships`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8mb4 */;
CREATE TABLE `wp_term_relationships` (
  `object_id` bigint(20) unsigned NOT NULL DEFAULT 0,
  `term_taxonomy_id` bigint(20) unsigned NOT NULL DEFAULT 0,
  `term_order` int(11) NOT NULL DEFAULT 0,
  PRIMARY KEY (`object_id`,`term_taxonomy_id`),
  KEY `term_taxonomy_id` (`term_taxonomy_id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_520_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `wp_term_relationships`
--

LOCK TABLES `wp_term_relationships` WRITE;
/*!40000 ALTER TABLE `wp_term_relationships` DISABLE KEYS */;
INSERT INTO `wp_term_relationships` VALUES
(1,1,0),
(22,2,0),
(23,2,0),
(24,2,0),
(25,2,0),
(26,2,0),
(27,2,0),
(28,2,0),
(29,3,0),
(30,3,0),
(31,3,0),
(32,3,0),
(33,3,0),
(34,3,0),
(35,3,0),
(164,4,0),
(164,6,0),
(164,11,0),
(165,5,0),
(165,7,0),
(165,10,0),
(166,4,0),
(166,6,0),
(167,8,0),
(167,10,0),
(168,5,0),
(168,9,0),
(168,11,0),
(169,4,0),
(169,6,0),
(176,14,0),
(177,12,0),
(178,13,0),
(179,12,0),
(180,13,0),
(181,12,0),
(182,14,0),
(182,15,0),
(183,12,0),
(183,16,0),
(184,12,0),
(184,17,0),
(185,13,0),
(185,18,0),
(186,13,0),
(186,19,0),
(187,14,0),
(187,20,0),
(617,21,0),
(618,22,0),
(677,2,0),
(678,2,0);
/*!40000 ALTER TABLE `wp_term_relationships` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `wp_term_taxonomy`
--

DROP TABLE IF EXISTS `wp_term_taxonomy`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8mb4 */;
CREATE TABLE `wp_term_taxonomy` (
  `term_taxonomy_id` bigint(20) unsigned NOT NULL AUTO_INCREMENT,
  `term_id` bigint(20) unsigned NOT NULL DEFAULT 0,
  `taxonomy` varchar(32) NOT NULL DEFAULT '',
  `description` longtext NOT NULL,
  `parent` bigint(20) unsigned NOT NULL DEFAULT 0,
  `count` bigint(20) NOT NULL DEFAULT 0,
  PRIMARY KEY (`term_taxonomy_id`),
  UNIQUE KEY `term_id_taxonomy` (`term_id`,`taxonomy`),
  KEY `taxonomy` (`taxonomy`)
) ENGINE=InnoDB AUTO_INCREMENT=23 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_520_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `wp_term_taxonomy`
--

LOCK TABLES `wp_term_taxonomy` WRITE;
/*!40000 ALTER TABLE `wp_term_taxonomy` DISABLE KEYS */;
INSERT INTO `wp_term_taxonomy` VALUES
(1,1,'category','',0,1),
(2,2,'nav_menu','',0,9),
(3,3,'nav_menu','',0,7),
(4,4,'ef_specialty','',0,3),
(5,5,'ef_specialty','',0,2),
(6,6,'ef_specialty','',0,3),
(7,7,'ef_specialty','',0,1),
(8,8,'ef_specialty','',0,1),
(9,9,'ef_specialty','',0,1),
(10,10,'ef_specialty','',0,2),
(11,11,'ef_specialty','',0,2),
(12,12,'ef_difficulty','',0,5),
(13,13,'ef_difficulty','',0,4),
(14,14,'ef_difficulty','',0,3),
(15,15,'ef_class_category','',0,1),
(16,16,'ef_class_category','',0,1),
(17,17,'ef_class_category','',0,1),
(18,18,'ef_class_category','',0,1),
(19,19,'ef_class_category','',0,1),
(20,20,'ef_class_category','',0,1),
(21,21,'wp_theme','',0,1),
(22,22,'wp_theme','',0,1);
/*!40000 ALTER TABLE `wp_term_taxonomy` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `wp_termmeta`
--

DROP TABLE IF EXISTS `wp_termmeta`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8mb4 */;
CREATE TABLE `wp_termmeta` (
  `meta_id` bigint(20) unsigned NOT NULL AUTO_INCREMENT,
  `term_id` bigint(20) unsigned NOT NULL DEFAULT 0,
  `meta_key` varchar(255) DEFAULT NULL,
  `meta_value` longtext DEFAULT NULL,
  PRIMARY KEY (`meta_id`),
  KEY `term_id` (`term_id`),
  KEY `meta_key` (`meta_key`(191))
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_520_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `wp_termmeta`
--

LOCK TABLES `wp_termmeta` WRITE;
/*!40000 ALTER TABLE `wp_termmeta` DISABLE KEYS */;
/*!40000 ALTER TABLE `wp_termmeta` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `wp_terms`
--

DROP TABLE IF EXISTS `wp_terms`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8mb4 */;
CREATE TABLE `wp_terms` (
  `term_id` bigint(20) unsigned NOT NULL AUTO_INCREMENT,
  `name` varchar(200) NOT NULL DEFAULT '',
  `slug` varchar(200) NOT NULL DEFAULT '',
  `term_group` bigint(10) NOT NULL DEFAULT 0,
  PRIMARY KEY (`term_id`),
  KEY `slug` (`slug`(191)),
  KEY `name` (`name`(191))
) ENGINE=InnoDB AUTO_INCREMENT=23 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_520_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `wp_terms`
--

LOCK TABLES `wp_terms` WRITE;
/*!40000 ALTER TABLE `wp_terms` DISABLE KEYS */;
INSERT INTO `wp_terms` VALUES
(1,'Genel','genel',0),
(2,'Elite Ana Menü','elite-ana-menu',0),
(3,'Elite Alt Menü','elite-alt-menu',0),
(4,'Kaslendirme','kaslendirme',0),
(5,'Kilo Verme','kilo-verme',0),
(6,'Fonksiyonel Antrenman','fonksiyonel-antrenman',0),
(7,'Pilates','pilates',0),
(8,'Yoga','yoga',0),
(9,'Kardiyo','kardiyo',0),
(10,'Rehabilitasyon','rehabilitasyon',0),
(11,'Yarışma Hazırlığı','yarisma-hazirligi',0),
(12,'Başlangıç','baslangic',0),
(13,'Orta','orta',0),
(14,'İleri','ileri',0),
(15,'HIIT','hiit',0),
(16,'Pilates','pilates',0),
(17,'Yoga','yoga',0),
(18,'Functional Training','functional-training',0),
(19,'Spinning','spinning',0),
(20,'Strength Training','strength-training',0),
(21,'elite-fitness','elite-fitness',0),
(22,'twentytwentyfive','twentytwentyfive',0);
/*!40000 ALTER TABLE `wp_terms` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `wp_usermeta`
--

DROP TABLE IF EXISTS `wp_usermeta`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8mb4 */;
CREATE TABLE `wp_usermeta` (
  `umeta_id` bigint(20) unsigned NOT NULL AUTO_INCREMENT,
  `user_id` bigint(20) unsigned NOT NULL DEFAULT 0,
  `meta_key` varchar(255) DEFAULT NULL,
  `meta_value` longtext DEFAULT NULL,
  PRIMARY KEY (`umeta_id`),
  KEY `user_id` (`user_id`),
  KEY `meta_key` (`meta_key`(191))
) ENGINE=InnoDB AUTO_INCREMENT=59 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_520_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `wp_usermeta`
--

LOCK TABLES `wp_usermeta` WRITE;
/*!40000 ALTER TABLE `wp_usermeta` DISABLE KEYS */;
INSERT INTO `wp_usermeta` VALUES
(1,1,'nickname','ben'),
(2,1,'first_name',''),
(3,1,'last_name',''),
(4,1,'description',''),
(5,1,'rich_editing','true'),
(6,1,'syntax_highlighting','true'),
(7,1,'infinite_scrolling','true'),
(8,1,'comment_shortcuts','false'),
(9,1,'admin_color','modern'),
(10,1,'use_ssl','0'),
(11,1,'show_admin_bar_front','true'),
(12,1,'locale',''),
(13,1,'wp_capabilities','a:1:{s:13:\"administrator\";b:1;}'),
(14,1,'wp_user_level','10'),
(15,1,'dismissed_wp_pointers',''),
(16,1,'show_welcome_panel','1'),
(17,1,'session_tokens','a:6:{s:64:\"81106910d9b009141a73e85ce1d314bb38628ad56fd5105338b252e15e01f46e\";a:4:{s:10:\"expiration\";i:1796907651;s:2:\"ip\";s:3:\"::1\";s:2:\"ua\";s:111:\"Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/158.0.0.0 Safari/537.36\";s:5:\"login\";i:1795698051;}s:64:\"b86e568a885ee7ae97a03aab51625721722c4b7a00ff9b124b5c119770d2e429\";a:4:{s:10:\"expiration\";i:1796917122;s:2:\"ip\";s:3:\"::1\";s:2:\"ua\";s:81:\"Mozilla/5.0 (Windows NT; Windows NT 10.0; en-US) WindowsPowerShell/5.1.26100.9818\";s:5:\"login\";i:1795707522;}s:64:\"9a3b67b82cf98991bb45de108ee1a0a9d4d70ea8542db857821a40ba40f7b0d1\";a:4:{s:10:\"expiration\";i:1796917150;s:2:\"ip\";s:3:\"::1\";s:2:\"ua\";s:81:\"Mozilla/5.0 (Windows NT; Windows NT 10.0; en-US) WindowsPowerShell/5.1.26100.9818\";s:5:\"login\";i:1795707550;}s:64:\"19cb83e13fe50ad848abf2c1d195d74d7b8b7dce903dc000dbe83256c0b792e0\";a:4:{s:10:\"expiration\";i:1796917179;s:2:\"ip\";s:3:\"::1\";s:2:\"ua\";s:81:\"Mozilla/5.0 (Windows NT; Windows NT 10.0; en-US) WindowsPowerShell/5.1.26100.9818\";s:5:\"login\";i:1795707579;}s:64:\"ad6ebf0de39476ce4e96cd0115d6aa46a8064d45feb8e9767830f1c5cef4d4c2\";a:4:{s:10:\"expiration\";i:1796917204;s:2:\"ip\";s:3:\"::1\";s:2:\"ua\";s:81:\"Mozilla/5.0 (Windows NT; Windows NT 10.0; en-US) WindowsPowerShell/5.1.26100.9818\";s:5:\"login\";i:1795707604;}s:64:\"7017ec10762b3936330547be4922385897eb2390d28ed4780153aea06fd1b8f0\";a:4:{s:10:\"expiration\";i:1797173164;s:2:\"ip\";s:3:\"::1\";s:2:\"ua\";s:116:\"Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/152.0.7977.167 Safari/537.36\";s:5:\"login\";i:1795963564;}}'),
(18,1,'wp_dashboard_quick_press_last_post_id','5'),
(49,1,'wp_user-settings','libraryContent=browse'),
(50,1,'wp_user-settings-time','1795707994'),
(51,1,'wp_persisted_preferences','a:4:{s:4:\"core\";a:4:{s:26:\"isComplementaryAreaVisible\";b:1;s:24:\"enableChoosePatternModal\";b:1;s:10:\"editorMode\";s:6:\"visual\";s:10:\"openPanels\";a:4:{i:0;s:11:\"post-status\";i:1;s:26:\"taxonomy-panel-egitim_turu\";i:2;s:29:\"taxonomy-panel-uzmanlik_alani\";i:3;s:27:\"taxonomy-panel-ef_specialty\";}}s:14:\"core/edit-post\";a:3:{s:12:\"welcomeGuide\";b:0;s:19:\"metaBoxesMainIsOpen\";b:1;s:23:\"metaBoxesMainOpenHeight\";i:503;}s:9:\"_modified\";s:24:\"2026-11-29T15:15:17.788Z\";s:14:\"core/edit-site\";a:2:{s:12:\"welcomeGuide\";b:0;s:16:\"welcomeGuidePage\";b:0;}}'),
(52,1,'meta-box-order_ef_amenity','a:3:{s:6:\"normal\";s:11:\"ef_meta_box\";s:8:\"advanced\";s:0:\"\";s:4:\"side\";s:0:\"\";}'),
(53,1,'nav_menu_recently_edited','3'),
(54,1,'managenav-menuscolumnshidden','a:5:{i:0;s:11:\"link-target\";i:1;s:11:\"css-classes\";i:2;s:3:\"xfn\";i:3;s:11:\"description\";i:4;s:15:\"title-attribute\";}'),
(55,1,'metaboxhidden_nav-menus','a:13:{i:0;s:24:\"add-post-type-ef_trainer\";i:1;s:24:\"add-post-type-ef_package\";i:2;s:24:\"add-post-type-ef_program\";i:3;s:22:\"add-post-type-ef_class\";i:4;s:25:\"add-post-type-ef_facility\";i:5;s:28:\"add-post-type-ef_testimonial\";i:6;s:20:\"add-post-type-ef_faq\";i:7;s:24:\"add-post-type-ef_amenity\";i:8;s:32:\"add-post-type-ef_membership_plan\";i:9;s:12:\"add-post_tag\";i:10;s:16:\"add-ef_specialty\";i:11;s:17:\"add-ef_difficulty\";i:12;s:21:\"add-ef_class_category\";}'),
(56,1,'meta-box-order_ef_trainer','a:3:{s:6:\"normal\";s:0:\"\";s:8:\"advanced\";s:11:\"ef_meta_box\";s:4:\"side\";s:14:\"ef_preview_box\";}'),
(57,1,'closedpostboxes_ef_amenity','a:0:{}'),
(58,1,'metaboxhidden_ef_amenity','a:1:{i:0;s:11:\"ef_meta_box\";}');
/*!40000 ALTER TABLE `wp_usermeta` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `wp_users`
--

DROP TABLE IF EXISTS `wp_users`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8mb4 */;
CREATE TABLE `wp_users` (
  `ID` bigint(20) unsigned NOT NULL AUTO_INCREMENT,
  `user_login` varchar(60) NOT NULL DEFAULT '',
  `user_pass` varchar(255) NOT NULL DEFAULT '',
  `user_nicename` varchar(50) NOT NULL DEFAULT '',
  `user_email` varchar(100) NOT NULL DEFAULT '',
  `user_url` varchar(100) NOT NULL DEFAULT '',
  `user_registered` datetime NOT NULL DEFAULT '0000-00-00 00:00:00',
  `user_activation_key` varchar(255) NOT NULL DEFAULT '',
  `user_status` int(11) NOT NULL DEFAULT 0,
  `display_name` varchar(250) NOT NULL DEFAULT '',
  PRIMARY KEY (`ID`),
  KEY `user_login_key` (`user_login`),
  KEY `user_nicename` (`user_nicename`),
  KEY `user_email` (`user_email`)
) ENGINE=InnoDB AUTO_INCREMENT=4 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_520_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `wp_users`
--

LOCK TABLES `wp_users` WRITE;
/*!40000 ALTER TABLE `wp_users` DISABLE KEYS */;
INSERT INTO `wp_users` VALUES
(1,'ben','$wp$2y$10$idaNE1mt9LGIMcid73a7COSEvndz1dTUZCjYOvGjhfREB4/0jSWfW','ben','ghadirmardini2004@gmail.com','http://localhost/PROJE','2026-11-26 13:00:39','',0,'ben');
/*!40000 ALTER TABLE `wp_users` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Final view structure for view `ef_grup_kayitlari`
--

/*!50001 DROP VIEW IF EXISTS `ef_grup_kayitlari`*/;
/*!50001 SET @saved_cs_client          = @@character_set_client */;
/*!50001 SET @saved_cs_results         = @@character_set_results */;
/*!50001 SET @saved_col_connection     = @@collation_connection */;
/*!50001 SET character_set_client      = utf8mb4 */;
/*!50001 SET character_set_results     = utf8mb4 */;
/*!50001 SET collation_connection      = utf8mb4_general_ci */;
/*!50001 CREATE ALGORITHM=UNDEFINED */
/*!50013 DEFINER=`root`@`localhost` SQL SECURITY DEFINER */
/*!50001 VIEW `ef_grup_kayitlari` AS select `p`.`ID` AS `kayit_id`,max(case when `m`.`meta_key` = '_ef_reference' then `m`.`meta_value` end) AS `referans_no`,max(case when `m`.`meta_key` = '_ef_name' then `m`.`meta_value` end) AS `ad_soyad`,max(case when `m`.`meta_key` = '_ef_email' then `m`.`meta_value` end) AS `e_posta`,max(case when `m`.`meta_key` = '_ef_class_id' then `m`.`meta_value` end) AS `ders_id`,max(case when `m`.`meta_key` = '_ef_date' then `m`.`meta_value` end) AS `tarih`,max(case when `m`.`meta_key` = '_ef_time' then `m`.`meta_value` end) AS `saat`,max(case when `m`.`meta_key` = '_ef_status' then `m`.`meta_value` end) AS `durum`,`p`.`post_date` AS `olusturulma` from (`wp_posts` `p` left join `wp_postmeta` `m` on(`m`.`post_id` = `p`.`ID`)) where `p`.`post_type` = 'ef_booking' and `p`.`post_status` = 'publish' and exists(select 1 from `wp_postmeta` `x` where `x`.`post_id` = `p`.`ID` and `x`.`meta_key` = '_ef_class_id' limit 1) group by `p`.`ID`,`p`.`post_date` */;
/*!50001 SET character_set_client      = @saved_cs_client */;
/*!50001 SET character_set_results     = @saved_cs_results */;
/*!50001 SET collation_connection      = @saved_col_connection */;

--
-- Final view structure for view `ef_mesajlar`
--

/*!50001 DROP VIEW IF EXISTS `ef_mesajlar`*/;
/*!50001 SET @saved_cs_client          = @@character_set_client */;
/*!50001 SET @saved_cs_results         = @@character_set_results */;
/*!50001 SET @saved_col_connection     = @@collation_connection */;
/*!50001 SET character_set_client      = utf8mb4 */;
/*!50001 SET character_set_results     = utf8mb4 */;
/*!50001 SET collation_connection      = utf8mb4_general_ci */;
/*!50001 CREATE ALGORITHM=UNDEFINED */
/*!50013 DEFINER=`root`@`localhost` SQL SECURITY DEFINER */
/*!50001 VIEW `ef_mesajlar` AS select `p`.`ID` AS `mesaj_id`,max(case when `m`.`meta_key` = '_ef_name' then `m`.`meta_value` end) AS `ad_soyad`,max(case when `m`.`meta_key` = '_ef_email' then `m`.`meta_value` end) AS `e_posta`,max(case when `m`.`meta_key` = '_ef_subject' then `m`.`meta_value` end) AS `konu`,`p`.`post_content` AS `mesaj`,max(case when `m`.`meta_key` = '_ef_status' then `m`.`meta_value` end) AS `durum`,`p`.`post_date` AS `olusturulma` from (`wp_posts` `p` left join `wp_postmeta` `m` on(`m`.`post_id` = `p`.`ID`)) where `p`.`post_type` = 'ef_message' and `p`.`post_status` = 'publish' group by `p`.`ID`,`p`.`post_date`,`p`.`post_content` */;
/*!50001 SET character_set_client      = @saved_cs_client */;
/*!50001 SET character_set_results     = @saved_cs_results */;
/*!50001 SET collation_connection      = @saved_col_connection */;

--
-- Final view structure for view `ef_randevular`
--

/*!50001 DROP VIEW IF EXISTS `ef_randevular`*/;
/*!50001 SET @saved_cs_client          = @@character_set_client */;
/*!50001 SET @saved_cs_results         = @@character_set_results */;
/*!50001 SET @saved_col_connection     = @@collation_connection */;
/*!50001 SET character_set_client      = utf8mb4 */;
/*!50001 SET character_set_results     = utf8mb4 */;
/*!50001 SET collation_connection      = utf8mb4_general_ci */;
/*!50001 CREATE ALGORITHM=UNDEFINED */
/*!50013 DEFINER=`root`@`localhost` SQL SECURITY DEFINER */
/*!50001 VIEW `ef_randevular` AS select `p`.`ID` AS `randevu_id`,max(case when `m`.`meta_key` = '_ef_reference' then `m`.`meta_value` end) AS `referans_no`,max(case when `m`.`meta_key` = '_ef_name' then `m`.`meta_value` end) AS `ad_soyad`,max(case when `m`.`meta_key` = '_ef_email' then `m`.`meta_value` end) AS `e_posta`,max(case when `m`.`meta_key` = '_ef_phone' then `m`.`meta_value` end) AS `telefon`,max(case when `m`.`meta_key` = '_ef_trainer_id' then `m`.`meta_value` end) AS `antrenor_id`,max(case when `m`.`meta_key` = '_ef_package_id' then `m`.`meta_value` end) AS `paket_id`,max(case when `m`.`meta_key` = '_ef_date' then `m`.`meta_value` end) AS `tarih`,max(case when `m`.`meta_key` = '_ef_time' then `m`.`meta_value` end) AS `saat`,max(case when `m`.`meta_key` = '_ef_duration' then `m`.`meta_value` end) AS `sure_dk`,max(case when `m`.`meta_key` = '_ef_status' then `m`.`meta_value` end) AS `durum`,max(case when `m`.`meta_key` = '_ef_consent' then `m`.`meta_value` end) AS `kvkk_onay_zamani`,`p`.`post_date` AS `olusturulma` from (`wp_posts` `p` left join `wp_postmeta` `m` on(`m`.`post_id` = `p`.`ID`)) where `p`.`post_type` = 'ef_booking' and `p`.`post_status` = 'publish' group by `p`.`ID`,`p`.`post_date` */;
/*!50001 SET character_set_client      = @saved_cs_client */;
/*!50001 SET character_set_results     = @saved_cs_results */;
/*!50001 SET collation_connection      = @saved_col_connection */;

--
-- Final view structure for view `ef_salon_kiralama`
--

/*!50001 DROP VIEW IF EXISTS `ef_salon_kiralama`*/;
/*!50001 SET @saved_cs_client          = @@character_set_client */;
/*!50001 SET @saved_cs_results         = @@character_set_results */;
/*!50001 SET @saved_col_connection     = @@collation_connection */;
/*!50001 SET character_set_client      = utf8mb4 */;
/*!50001 SET character_set_results     = utf8mb4 */;
/*!50001 SET collation_connection      = utf8mb4_general_ci */;
/*!50001 CREATE ALGORITHM=UNDEFINED */
/*!50013 DEFINER=`root`@`localhost` SQL SECURITY DEFINER */
/*!50001 VIEW `ef_salon_kiralama` AS select `p`.`ID` AS `kiralama_id`,max(case when `m`.`meta_key` = '_ef_reference' then `m`.`meta_value` end) AS `referans_no`,max(case when `m`.`meta_key` = '_ef_name' then `m`.`meta_value` end) AS `ad_soyad`,max(case when `m`.`meta_key` = '_ef_email' then `m`.`meta_value` end) AS `e_posta`,max(case when `m`.`meta_key` = '_ef_facility_id' then `m`.`meta_value` end) AS `salon_id`,max(case when `m`.`meta_key` = '_ef_date' then `m`.`meta_value` end) AS `tarih`,max(case when `m`.`meta_key` = '_ef_start_time' then `m`.`meta_value` end) AS `baslangic`,max(case when `m`.`meta_key` = '_ef_end_time' then `m`.`meta_value` end) AS `bitis`,max(case when `m`.`meta_key` = '_ef_participants' then `m`.`meta_value` end) AS `katilimci`,max(case when `m`.`meta_key` = '_ef_status' then `m`.`meta_value` end) AS `durum`,`p`.`post_date` AS `olusturulma` from (`wp_posts` `p` left join `wp_postmeta` `m` on(`m`.`post_id` = `p`.`ID`)) where `p`.`post_type` = 'ef_rental' and `p`.`post_status` = 'publish' group by `p`.`ID`,`p`.`post_date` */;
/*!50001 SET character_set_client      = @saved_cs_client */;
/*!50001 SET character_set_results     = @saved_cs_results */;
/*!50001 SET collation_connection      = @saved_col_connection */;

--
-- Final view structure for view `ef_uyelik_basvurulari`
--

/*!50001 DROP VIEW IF EXISTS `ef_uyelik_basvurulari`*/;
/*!50001 SET @saved_cs_client          = @@character_set_client */;
/*!50001 SET @saved_cs_results         = @@character_set_results */;
/*!50001 SET @saved_col_connection     = @@collation_connection */;
/*!50001 SET character_set_client      = utf8mb4 */;
/*!50001 SET character_set_results     = utf8mb4 */;
/*!50001 SET collation_connection      = utf8mb4_general_ci */;
/*!50001 CREATE ALGORITHM=UNDEFINED */
/*!50013 DEFINER=`root`@`localhost` SQL SECURITY DEFINER */
/*!50001 VIEW `ef_uyelik_basvurulari` AS select `p`.`ID` AS `basvuru_id`,max(case when `m`.`meta_key` = '_ef_reference' then `m`.`meta_value` end) AS `referans_no`,max(case when `m`.`meta_key` = '_ef_name' then `m`.`meta_value` end) AS `ad_soyad`,max(case when `m`.`meta_key` = '_ef_email' then `m`.`meta_value` end) AS `e_posta`,max(case when `m`.`meta_key` = '_ef_plan_id' then `m`.`meta_value` end) AS `plan_id`,max(case when `m`.`meta_key` = '_ef_phone' then `m`.`meta_value` end) AS `telefon`,max(case when `m`.`meta_key` = '_ef_status' then `m`.`meta_value` end) AS `durum`,`p`.`post_date` AS `olusturulma` from (`wp_posts` `p` left join `wp_postmeta` `m` on(`m`.`post_id` = `p`.`ID`)) where `p`.`post_type` = 'ef_membership' and `p`.`post_status` = 'publish' group by `p`.`ID`,`p`.`post_date` */;
/*!50001 SET character_set_client      = @saved_cs_client */;
/*!50001 SET character_set_results     = @saved_cs_results */;
/*!50001 SET collation_connection      = @saved_col_connection */;
/*!40103 SET TIME_ZONE=@OLD_TIME_ZONE */;

/*!40101 SET SQL_MODE=@OLD_SQL_MODE */;
/*!40014 SET FOREIGN_KEY_CHECKS=@OLD_FOREIGN_KEY_CHECKS */;
/*!40014 SET UNIQUE_CHECKS=@OLD_UNIQUE_CHECKS */;
/*!40101 SET CHARACTER_SET_CLIENT=@OLD_CHARACTER_SET_CLIENT */;
/*!40101 SET CHARACTER_SET_RESULTS=@OLD_CHARACTER_SET_RESULTS */;
/*!40101 SET COLLATION_CONNECTION=@OLD_COLLATION_CONNECTION */;
/*!40111 SET SQL_NOTES=@OLD_SQL_NOTES */;

-- Dump completed on 2026-11-29 18:31:25
