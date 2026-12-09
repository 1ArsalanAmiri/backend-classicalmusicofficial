-- MySQL dump 10.13  Distrib 8.0.46, for Linux (x86_64)
--
-- Host: localhost    Database: mirzaprobot
-- ------------------------------------------------------
-- Server version	8.0.46-0ubuntu0.24.04.5

/*!40101 SET @OLD_CHARACTER_SET_CLIENT=@@CHARACTER_SET_CLIENT */;
/*!40101 SET @OLD_CHARACTER_SET_RESULTS=@@CHARACTER_SET_RESULTS */;
/*!40101 SET @OLD_COLLATION_CONNECTION=@@COLLATION_CONNECTION */;
/*!50503 SET NAMES utf8mb4 */;
/*!40103 SET @OLD_TIME_ZONE=@@TIME_ZONE */;
/*!40103 SET TIME_ZONE='+00:00' */;
/*!40014 SET @OLD_UNIQUE_CHECKS=@@UNIQUE_CHECKS, UNIQUE_CHECKS=0 */;
/*!40014 SET @OLD_FOREIGN_KEY_CHECKS=@@FOREIGN_KEY_CHECKS, FOREIGN_KEY_CHECKS=0 */;
/*!40101 SET @OLD_SQL_MODE=@@SQL_MODE, SQL_MODE='NO_AUTO_VALUE_ON_ZERO' */;
/*!40111 SET @OLD_SQL_NOTES=@@SQL_NOTES, SQL_NOTES=0 */;

--
-- Table structure for table `admin`
--

DROP TABLE IF EXISTS `admin`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `admin` (
  `id_admin` varchar(500) COLLATE utf8mb4_unicode_ci NOT NULL,
  `username` varchar(1000) COLLATE utf8mb4_unicode_ci NOT NULL,
  `password` varchar(1000) COLLATE utf8mb4_unicode_ci NOT NULL,
  `rule` varchar(500) COLLATE utf8mb4_unicode_ci NOT NULL,
  PRIMARY KEY (`id_admin`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `admin`
--

LOCK TABLES `admin` WRITE;
/*!40000 ALTER TABLE `admin` DISABLE KEYS */;
INSERT INTO `admin` VALUES ('6195761783','6195761783','$2y$12$oE76jpTfA5DHjmzGm7ju.ugQdWvgCchQL6NoXzqceFhD8nWnSVLtu','administrator');
/*!40000 ALTER TABLE `admin` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `affiliates`
--

DROP TABLE IF EXISTS `affiliates`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `affiliates` (
  `description` text CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci,
  `status_commission` varchar(200) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `Discount` varchar(200) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `price_Discount` varchar(200) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `porsant_one_buy` varchar(100) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `id_media` varchar(300) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `affiliates`
--

LOCK TABLES `affiliates` WRITE;
/*!40000 ALTER TABLE `affiliates` DISABLE KEYS */;
INSERT INTO `affiliates` VALUES ('اعصابت کیری نمیشه هی میری ازین چنلا کانفیگ رایگان برمیداری؟😡\n🌍 سرورهای مولتی‌لوکیشن با بهترین کیفیتی که دیدی!\nاتصال سریع، پایدار و خوراک DoomScrolling، Gooning، Gaming و Stream!\n━━━━━━━━━━━━━━━━━━\n✨ ویژگی‌های سرویس:\n⚡️ سرعت کیری بالا \n🌐 10 تا کشور تو یه سرویس (کشورای خفن نه آفریقا و اسرائیل)\n👥 هرچند تا کاربر میخوای بهش وصل کن\n📱 هم روی گوشیت ازش استفاده کن، هم سیستمت، هم لپتاپ یا آیپدت\n📊 میتونی از ۱۰ گیگ تا ۱۰٬۰۰۰ گیگ انتخاب کنی هیچی جلوتو نمیگیره\n💸 ترافیکتم نیم‌بهاست روی سرورهای من\n🛡 امنیت داری و نمیرم ببینم تو چه سایتایی چرخیدی یا کتگوری موردعلاقت چیه\n💰 قیمتام با توجه به این کیفیت خدایی مفته\n🔄 ناراضی هم بودی پولتو برگشت میزنم (سرش باهات چونه نمیزنم)\n🎧 پشتیبانی ۲۴ ساعته و ۷ روز هفته (حتی تعطیلی های رسمی)\n\n✅ با دعوت دوستاتون هم میتونید 50 درصد تخفیف دریافت کنید.♻️','offcommission','offDiscountaffiliates','0','on_buy_porsant','AgACAgQAAxkBAAIurGrtKE3wVQ9CZGCJRcA78HLTtFIjAAIhDmsbPlZxU5KEWHjtyuOLAQADAgADeQADPQQ');
/*!40000 ALTER TABLE `affiliates` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `app`
--

DROP TABLE IF EXISTS `app`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `app` (
  `id` int unsigned NOT NULL AUTO_INCREMENT,
  `name` varchar(200) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL,
  `link` varchar(200) COLLATE utf8mb4_unicode_ci NOT NULL,
  PRIMARY KEY (`id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `app`
--

LOCK TABLES `app` WRITE;
/*!40000 ALTER TABLE `app` DISABLE KEYS */;
/*!40000 ALTER TABLE `app` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `botsaz`
--

DROP TABLE IF EXISTS `botsaz`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `botsaz` (
  `id` int unsigned NOT NULL AUTO_INCREMENT,
  `id_user` varchar(200) COLLATE utf8mb4_unicode_ci NOT NULL,
  `bot_token` varchar(200) COLLATE utf8mb4_unicode_ci NOT NULL,
  `admin_ids` text COLLATE utf8mb4_unicode_ci NOT NULL,
  `username` varchar(200) COLLATE utf8mb4_unicode_ci NOT NULL,
  `setting` text COLLATE utf8mb4_unicode_ci,
  `hide_panel` json NOT NULL,
  `webhook_secret` varchar(200) COLLATE utf8mb4_unicode_ci NOT NULL DEFAULT '',
  `time` varchar(200) COLLATE utf8mb4_unicode_ci NOT NULL,
  PRIMARY KEY (`id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `botsaz`
--

LOCK TABLES `botsaz` WRITE;
/*!40000 ALTER TABLE `botsaz` DISABLE KEYS */;
/*!40000 ALTER TABLE `botsaz` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `cancel_service`
--

DROP TABLE IF EXISTS `cancel_service`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `cancel_service` (
  `id` int unsigned NOT NULL AUTO_INCREMENT,
  `id_user` varchar(500) COLLATE utf8mb4_unicode_ci NOT NULL,
  `username` varchar(1000) COLLATE utf8mb4_unicode_ci NOT NULL,
  `description` text CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL,
  `status` varchar(1000) COLLATE utf8mb4_unicode_ci NOT NULL,
  PRIMARY KEY (`id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `cancel_service`
--

LOCK TABLES `cancel_service` WRITE;
/*!40000 ALTER TABLE `cancel_service` DISABLE KEYS */;
/*!40000 ALTER TABLE `cancel_service` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `card_number`
--

DROP TABLE IF EXISTS `card_number`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `card_number` (
  `cardnumber` varchar(500) COLLATE utf8mb4_unicode_ci NOT NULL,
  `namecard` varchar(1000) COLLATE utf8mb4_unicode_ci NOT NULL,
  PRIMARY KEY (`cardnumber`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `card_number`
--

LOCK TABLES `card_number` WRITE;
/*!40000 ALTER TABLE `card_number` DISABLE KEYS */;
INSERT INTO `card_number` VALUES ('6219861901768530','ارسلان امیری');
/*!40000 ALTER TABLE `card_number` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `category`
--

DROP TABLE IF EXISTS `category`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `category` (
  `id` int unsigned NOT NULL AUTO_INCREMENT,
  `remark` varchar(500) CHARACTER SET utf8mb4 COLLATE utf8mb4_bin NOT NULL,
  `display_order` int NOT NULL DEFAULT '0',
  PRIMARY KEY (`id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_bin;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `category`
--

LOCK TABLES `category` WRITE;
/*!40000 ALTER TABLE `category` DISABLE KEYS */;
/*!40000 ALTER TABLE `category` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `channels`
--

DROP TABLE IF EXISTS `channels`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `channels` (
  `remark` varchar(200) COLLATE utf8mb4_unicode_ci NOT NULL,
  `linkjoin` varchar(200) COLLATE utf8mb4_unicode_ci NOT NULL,
  `link` varchar(200) COLLATE utf8mb4_unicode_ci NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `channels`
--

LOCK TABLES `channels` WRITE;
/*!40000 ALTER TABLE `channels` DISABLE KEYS */;
INSERT INTO `channels` VALUES ('کانال ما','https://t.me/ArsalanVPN_channel','@ArsalanVPN_Channel');
/*!40000 ALTER TABLE `channels` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `config`
--

DROP TABLE IF EXISTS `config`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `config` (
  `scope` varchar(20) COLLATE utf8mb4_unicode_ci NOT NULL,
  `name` varchar(191) COLLATE utf8mb4_unicode_ci NOT NULL,
  `value` mediumtext CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci,
  PRIMARY KEY (`scope`,`name`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `config`
--

LOCK TABLES `config` WRITE;
/*!40000 ALTER TABLE `config` DISABLE KEYS */;
INSERT INTO `config` VALUES ('pay','apiiranpay','0'),('pay','apiiranpay4','0'),('pay','apinowpayment','0'),('pay','apiternado','0'),('pay','autoconfirmcart','offauto'),('pay','cardnumber','603700000000'),('pay','CartDirect','ArsalanVPN_Support'),('pay','Cartstatus','oncard'),('pay','Cartstatuspv','offcardpv'),('pay','cashbacknowpayment','0'),('pay','chashbackaqaypardokht','0'),('pay','chashbackcart','0'),('pay','chashbackiranpay1','0'),('pay','chashbackiranpay2','0'),('pay','chashbackiranpay3','0'),('pay','chashbackiranpay4','0'),('pay','chashbackperfect','0'),('pay','chashbackplisio','0'),('pay','chashbackstar','0'),('pay','chashbackvariza','0'),('pay','chashbackzarinpal','0'),('pay','checkpaycartfirst','offpayverify'),('pay','dailylimitiranpay4','0'),('pay','digistatus','offdigi'),('pay','endpointiranpay4','0'),('pay','Exception_auto_cart','{}'),('pay','feestatusternado','offfeeternado'),('pay','feeternado','0'),('pay','helpaqayepardakht','2'),('pay','helpcart','2'),('pay','helpiranpay1','2'),('pay','helpiranpay2','2'),('pay','helpiranpay3','2'),('pay','helpiranpay4','2'),('pay','helpnowpayment','2'),('pay','helpofflinearze','2'),('pay','helpperfectmony','2'),('pay','helpplisio','2'),('pay','helpstar','2'),('pay','helpvariza','2'),('pay','helpzarinpal','2'),('pay','marchent_floypay','0'),('pay','marchent_tronseller','0'),('pay','maxbalance','{\"f\":\"1000000\",\"n\":\"1000000\",\"n2\":\"1000000\"}'),('pay','maxbalanceaqayepardakht','1000000'),('pay','maxbalancecart','1000000'),('pay','maxbalancedigitaltron','1000000'),('pay','maxbalanceiranpay','1000000'),('pay','maxbalanceiranpay1','1000000'),('pay','maxbalanceiranpay2','1000000'),('pay','maxbalanceiranpay4','1000000'),('pay','maxbalancenowpayment','1000000'),('pay','maxbalancepaynotverify','1000000'),('pay','maxbalanceperfect','1000000'),('pay','maxbalanceplisio','1000000'),('pay','maxbalancestar','1000000'),('pay','maxbalancevariza','1000000'),('pay','maxbalancezarinpal','1000000'),('pay','merchant_id_aqayepardakht','0'),('pay','merchant_zarinpal','0'),('pay','minbalance','{\"f\":\"20000\",\"n\":\"20000\",\"n2\":\"20000\"}'),('pay','minbalanceaqayepardakht','20000'),('pay','minbalancecart','20000'),('pay','minbalancedigitaltron','20000'),('pay','minbalanceiranpay','20000'),('pay','minbalanceiranpay1','20000'),('pay','minbalanceiranpay2','20000'),('pay','minbalanceiranpay4','20000'),('pay','minbalancenowpayment','20000'),('pay','minbalancepaynotverify','20000'),('pay','minbalanceperfect','20000'),('pay','minbalanceplisio','20000'),('pay','minbalancestar','50'),('pay','minbalancevariza','20000'),('pay','minbalancezarinpal','20000'),('pay','namecard','تنظیم نشده'),('pay','nowpaymentstatus','offnowpayment'),('pay','statusaqayepardakht','offaqayepardakht'),('pay','statusiranpay3','offiranpay3'),('pay','statusiranpay4','offiranpay4'),('pay','statusnowpayment','0'),('pay','statusstar','1'),('pay','statusSwapWallet','offSwapinoBot'),('pay','statustarnado','offternado'),('pay','variza_api_token','0'),('pay','variza_status','offvariza'),('pay','variza_webhook_secret','0'),('pay','walletaddress','0'),('pay','zarinpalstatus','offzarinpal'),('setting','affiliatespercentage','0'),('setting','agentreqprice','0'),('setting','alert_balance','0'),('setting','api_token',''),('setting','balance_value_alert','10000'),('setting','Bot_Status','botstatuson'),('setting','btn_status_extned',NULL),('setting','bulkbuy','onbulk'),('setting','categoryhelp','0'),('setting','Channel_Report','-1003741213632'),('setting','cron_status','{\"day\":true,\"volume\":true,\"remove\":true,\"remove_volume\":false,\"test\":true,\"on_hold\":false,\"uptime_node\":false,\"uptime_panel\":false}'),('setting','cronvolumere','5'),('setting','daywarn','2'),('setting','Debtsettlement','0'),('setting','Dice','0'),('setting','get_number','offAuthenticationphone'),('setting','id_support','ArsalanVPN_Support'),('setting','inlinebtnmain','offinline'),('setting','iran_number','offAuthenticationiran'),('setting','keyboardmain','{\"keyboard\":[[{\"text\":\"text_sell\",\"style\":\"success\"}],[{\"text\":\"text_usertest\",\"style\":\"danger\"}],[{\"text\":\"text_Purchased_services\",\"style\":\"primary\"},{\"text\":\"accountwallet\",\"style\":\"primary\"}],[{\"text\":\"text_affiliates\",\"style\":\"success\"}],[{\"text\":\"text_support\",\"style\":\"primary\"},{\"text\":\"text_help\",\"style\":\"primary\"}],[{\"text\":\"text_agentpanel\",\"style\":\"success\"},{\"text\":\"text_requestagent\",\"style\":\"success\"}]]}'),('setting','limit_usertest_all','1'),('setting','limitnumber','{\"free\":100,\"all\":100}'),('setting','linkappstatus','0'),('setting','Lottery_prize','{\"one\":\"0\",\"tow\":\"0\",\"theree\":\"0\"}'),('setting','Lotteryagent','0'),('setting','NotUser','offnotuser'),('setting','numbercount','0'),('setting','on_hold_day','4'),('setting','removedayc','0'),('setting','roll_Status','rolleoff'),('setting','scorestatus','0'),('setting','showcard','1'),('setting','status_keyboard_config','0'),('setting','statuscategory','offcategory'),('setting','statuscategorygenral','offcategorys'),('setting','statuscopycart','0'),('setting','statusfirstwheel','0'),('setting','statuslimitchangeloc','1'),('setting','statusnamecustom','offnamecustom'),('setting','statusnewuser','onnewuser'),('setting','statusnoteforf','0'),('setting','statussupportpv','offpvsupport'),('setting','statusterffh',NULL),('setting','text_edit',NULL),('setting','timeauto_not_verify','1'),('setting','verifybucodeuser','offverify'),('setting','verifystart','offverify'),('setting','volumewarn','2'),('setting','webhook_secret','9a0a1c71378b0938ff49aa81c742c115cbb4390baa43f63d'),('setting','wheelـluck_price','0'),('setting','wheelagent','0'),('shop','backserviecstatus','off'),('shop','chashbackextend','0'),('shop','chashbackextend_agent','{\"n\":0,\"n2\":0}'),('shop','configshow','onconfig'),('shop','customtimepricef','4000'),('shop','customtimepricen','4000'),('shop','customtimepricen2','4000'),('shop','customvolmef','4000'),('shop','customvolmen','4000'),('shop','customvolmen2','4000'),('shop','minbalancebuybulk','0'),('shop','statuschangeservice','onstatus'),('shop','statusdirectpabuy','ondirectbuy'),('shop','statusdisorder','offdisorder'),('shop','statusextra','offextra'),('shop','statusshowprice','onshowprice'),('shop','statustimeextra','ontimeextraa'),('topic','backupfile','11'),('topic','buyreport','2'),('topic','errorreport','6'),('topic','otherreport','5'),('topic','otherservice','3'),('topic','paymentreport','7'),('topic','porsantreport','8'),('topic','reportcron','10'),('topic','reportnight','9'),('topic','reporttest','4');
/*!40000 ALTER TABLE `config` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `departman`
--

DROP TABLE IF EXISTS `departman`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `departman` (
  `id` int unsigned NOT NULL AUTO_INCREMENT,
  `idsupport` varchar(200) COLLATE utf8mb4_unicode_ci NOT NULL,
  `name_departman` varchar(600) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL,
  PRIMARY KEY (`id`),
  UNIQUE KEY `uniq_departman_entry` (`idsupport`(100),`name_departman`(150))
) ENGINE=InnoDB AUTO_INCREMENT=2 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `departman`
--

LOCK TABLES `departman` WRITE;
/*!40000 ALTER TABLE `departman` DISABLE KEYS */;
INSERT INTO `departman` VALUES (1,'6195761783','☎️ بخش عمومی');
/*!40000 ALTER TABLE `departman` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `discount`
--

DROP TABLE IF EXISTS `discount`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `discount` (
  `id` int unsigned NOT NULL AUTO_INCREMENT,
  `code` varchar(2000) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `price` varchar(200) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `limituse` varchar(200) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `limitused` varchar(200) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  PRIMARY KEY (`id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `discount`
--

LOCK TABLES `discount` WRITE;
/*!40000 ALTER TABLE `discount` DISABLE KEYS */;
/*!40000 ALTER TABLE `discount` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `discountsell`
--

DROP TABLE IF EXISTS `discountsell`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `discountsell` (
  `id` int unsigned NOT NULL AUTO_INCREMENT,
  `codeDiscount` varchar(1000) COLLATE utf8mb4_unicode_ci NOT NULL,
  `price` varchar(200) COLLATE utf8mb4_unicode_ci NOT NULL,
  `limitDiscount` varchar(500) COLLATE utf8mb4_unicode_ci NOT NULL,
  `agent` varchar(500) COLLATE utf8mb4_unicode_ci NOT NULL,
  `usefirst` varchar(100) COLLATE utf8mb4_unicode_ci NOT NULL,
  `useuser` varchar(100) COLLATE utf8mb4_unicode_ci NOT NULL,
  `code_product` varchar(100) COLLATE utf8mb4_unicode_ci NOT NULL,
  `code_panel` varchar(100) COLLATE utf8mb4_unicode_ci NOT NULL,
  `time` varchar(100) COLLATE utf8mb4_unicode_ci NOT NULL,
  `type` varchar(100) COLLATE utf8mb4_unicode_ci NOT NULL,
  `usedDiscount` varchar(500) COLLATE utf8mb4_unicode_ci NOT NULL,
  PRIMARY KEY (`id`)
) ENGINE=InnoDB AUTO_INCREMENT=2 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `discountsell`
--

LOCK TABLES `discountsell` WRITE;
/*!40000 ALTER TABLE `discountsell` DISABLE KEYS */;
/*!40000 ALTER TABLE `discountsell` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `giftcodeconsumed`
--

DROP TABLE IF EXISTS `giftcodeconsumed`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `giftcodeconsumed` (
  `id` int unsigned NOT NULL AUTO_INCREMENT,
  `code` varchar(2000) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `id_user` varchar(200) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  PRIMARY KEY (`id`)
) ENGINE=InnoDB AUTO_INCREMENT=2 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `giftcodeconsumed`
--

LOCK TABLES `giftcodeconsumed` WRITE;
/*!40000 ALTER TABLE `giftcodeconsumed` DISABLE KEYS */;
/*!40000 ALTER TABLE `giftcodeconsumed` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `help`
--

DROP TABLE IF EXISTS `help`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `help` (
  `id` int unsigned NOT NULL AUTO_INCREMENT,
  `name_os` varchar(500) CHARACTER SET utf8mb4 COLLATE utf8mb4_bin DEFAULT NULL,
  `Media_os` varchar(5000) COLLATE utf8mb4_unicode_ci NOT NULL,
  `type_Media_os` varchar(500) COLLATE utf8mb4_unicode_ci NOT NULL,
  `category` text CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL,
  `Description_os` text CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL,
  PRIMARY KEY (`id`)
) ENGINE=InnoDB AUTO_INCREMENT=2 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `help`
--

LOCK TABLES `help` WRITE;
/*!40000 ALTER TABLE `help` DISABLE KEYS */;
INSERT INTO `help` VALUES (1,'آموزش اتصال با V2box','BAACAgQAAxkDAAIi_mro0VGjj-eW8l6-_PDmIq_6C1aAAAJAIgACNKYBUWJ9KVLEwTU3PQQ','video','0','🚀 راهنمای اتصال سرویس در V2Box  ( برای اندروید و ایفون )\n\n1️⃣ لینک Subscription را کپی کنید.\n\n2️⃣ وارد برنامه V2Box شوید.\n\n3️⃣ از پایین صفحه وارد بخش Configs شوید.\n\n4️⃣ در قسمت بالا سمت راست، روی علامت ( + ) کلیک کنید.\n\n5️⃣ گزینه Import V2Ray URI from Clipboard را انتخاب کنید.\n\n6️⃣ سرورها به برنامه اضافه خواهند شد. یکی از سرورها را انتخاب کرده و روی Connect بزنید.\n\n⚠️ پیشنهاد می‌شود لینک Subscription را به صورت روزانه بروزرسانی کنید تا جدیدترین سرورها و بروزرسانی‌ها را دریافت نمایید.');
/*!40000 ALTER TABLE `help` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `invoice`
--

DROP TABLE IF EXISTS `invoice`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `invoice` (
  `id_invoice` varchar(200) COLLATE utf8mb4_unicode_ci NOT NULL,
  `id_user` varchar(200) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `username` varchar(200) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `Service_location` varchar(200) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `time_sell` varchar(200) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `name_product` varchar(200) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `price_product` varchar(200) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `Volume` varchar(200) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `Service_time` varchar(200) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `uuid` text COLLATE utf8mb4_unicode_ci,
  `note` varchar(500) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `user_info` text COLLATE utf8mb4_unicode_ci,
  `bottype` varchar(200) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `refral` varchar(100) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `time_cron` varchar(100) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `notifctions` text COLLATE utf8mb4_unicode_ci NOT NULL,
  `Status` varchar(200) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `id_payment` varchar(20) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `payable_amount` varchar(20) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `discount_code` varchar(200) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  PRIMARY KEY (`id_invoice`),
  KEY `idx_invoice_id_payment` (`id_payment`),
  KEY `idx_invoice_id_user` (`id_user`(100)),
  KEY `idx_invoice_username` (`username`(150)),
  KEY `idx_invoice_status` (`Status`(100)),
  KEY `idx_invoice_location` (`Service_location`(150)),
  CONSTRAINT `fk_invoice_payment_report` FOREIGN KEY (`id_payment`) REFERENCES `payment_report` (`id_order`) ON DELETE SET NULL ON UPDATE CASCADE
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `invoice`
--

LOCK TABLES `invoice` WRITE;
/*!40000 ALTER TABLE `invoice` DISABLE KEYS */;
INSERT INTO `invoice` VALUES ('01625c76','7454979493','8369161_unknown_101','تانل / Multi Location 🇩🇪🇺🇸🇹🇷🇳🇱🇦🇪','1795442244','15 گیگ - یک ماهه ⏳✅','60000','15','29',NULL,NULL,NULL,NULL,'0','1795519217','{\"volume\":false,\"time\":false}','active','b5d6760c5d','60000',NULL),('041ab95a','8397321384','unknown_101','تانل / Multi Location 🇩🇪🇺🇸🇹🇷🇳🇱🇦🇪','1794413973','15 گیگ - یک ماهه ⏳✅','60000','15','29',NULL,NULL,NULL,NULL,'0','1795518137','{\"volume\":false,\"time\":false}','active','638fbadf52','60000',NULL),('04a397a1','7267614146','heliiaaaaam_100','تانل / Multi Location 🇩🇪🇺🇸🇹🇷🇳🇱🇦🇪','1795115950','سرویس تست','0','200','12',NULL,NULL,NULL,NULL,NULL,NULL,'{\"volume\":false,\"time\":false}','active',NULL,NULL,NULL),('055a2b6b','1456554657','5201933_unknown_100','تانل / Multi Location 🇩🇪🇺🇸🇹🇷🇳🇱🇦🇪','1794247231','سرویس تست','0','200','12',NULL,NULL,NULL,NULL,NULL,NULL,'{\"volume\":false,\"time\":false}','active',NULL,NULL,NULL),('0ac1540d','6029285046','tiresalemanager_100','تانل / Multi Location 🇩🇪🇺🇸🇹🇷🇳🇱🇦🇪','1794392326','نامحدود یک ماهه ⏳✅','400000','1000','30',NULL,NULL,NULL,NULL,'0','1795517477','{\"volume\":false,\"time\":false}','active','b9c1f94a7b','400000',NULL),('0ffc4647','444137336','nb_npm_100','تانل / Multi Location 🇩🇪🇺🇸🇹🇷🇳🇱🇦🇪','1795499134','سرویس تست','0','200','12',NULL,NULL,NULL,NULL,NULL,NULL,'{\"volume\":false,\"time\":false}','active',NULL,NULL,NULL),('10b7068f','7082580298','amirali064_100','تانل / Multi Location 🇩🇪🇺🇸🇹🇷🇳🇱🇦🇪','1794199752','سرویس تست','0','200','12',NULL,NULL,NULL,NULL,NULL,NULL,'{\"volume\":false,\"time\":false}','active',NULL,NULL,NULL),('11866512','1007368757','alireza_ramzaniiiii_100','تانل / Multi Location 🇩🇪🇺🇸🇹🇷🇳🇱🇦🇪','1795466179','سرویس تست','0','200','12',NULL,NULL,NULL,NULL,NULL,NULL,'{\"volume\":false,\"time\":false}','disabled',NULL,NULL,NULL),('14cb0da5','478419089','3324220_unknown_100','تانل / Multi Location 🇩🇪🇺🇸🇹🇷🇳🇱🇦🇪','1795112029','سرویس تست','0','200','12',NULL,NULL,NULL,NULL,NULL,NULL,'{\"volume\":false,\"time\":false}','active',NULL,NULL,NULL),('18aefaf9','1823773990','mehdi4296_101','تانل / Multi Location 🇩🇪🇺🇸🇹🇷🇳🇱🇦🇪','1795020500','25 گیگ - یک ماهه ⏳✅','90000','25','30',NULL,NULL,NULL,NULL,'0','1795518677','{\"volume\":false,\"time\":false}','active','7c0a4c6190','90000',NULL),('194047e6','6810117756','kiarash025_100','تانل / Multi Location 🇩🇪🇺🇸🇹🇷🇳🇱🇦🇪','1794444448','سرویس تست','0','200','12',NULL,NULL,NULL,NULL,NULL,NULL,'{\"volume\":false,\"time\":false}','active',NULL,NULL,NULL),('19b771db','8990820721','abolfazl1300p_100','تانل / Multi Location 🇩🇪🇺🇸🇹🇷🇳🇱🇦🇪','1795441259','سرویس تست','0','200','12',NULL,NULL,NULL,NULL,NULL,NULL,'{\"volume\":false,\"time\":false}','disabled',NULL,NULL,NULL),('1c62f1b4','5733127885','mrmakaniii_100','تانل / Multi Location 🇩🇪🇺🇸🇹🇷🇳🇱🇦🇪','1794046811','سرویس تست','0','200','12',NULL,NULL,NULL,NULL,NULL,NULL,'{\"volume\":false,\"time\":false}','active',NULL,NULL,NULL),('2363d2bd','137453849','ahmadi876d_100','تانل / Multi Location 🇩🇪🇺🇸🇹🇷🇳🇱🇦🇪','1794922340','سرویس تست','0','200','12',NULL,NULL,NULL,NULL,NULL,NULL,'{\"volume\":false,\"time\":false}','active',NULL,NULL,NULL),('28c7631c','6839627993','ygvfvd_100','تانل / Multi Location 🇩🇪🇺🇸🇹🇷🇳🇱🇦🇪','1794220779','سرویس تست','0','200','12',NULL,NULL,NULL,NULL,NULL,NULL,'{\"volume\":false,\"time\":false}','active',NULL,NULL,NULL),('2a0ec001','7805323518','elina_hmz_100','تانل / Multi Location 🇩🇪🇺🇸🇹🇷🇳🇱🇦🇪','1795289120','25 گیگ - یک ماهه ⏳✅','90000','25','30',NULL,NULL,NULL,NULL,'0','1795518741','{\"volume\":false,\"time\":false}','active','509c88a837','90000',NULL),('2a820fc6','7683918604','iliyam_2006_100','تانل / Multi Location 🇩🇪🇺🇸🇹🇷🇳🇱🇦🇪','1795514078','سرویس تست','0','200','12',NULL,NULL,NULL,NULL,NULL,NULL,'{\"volume\":false,\"time\":false}','disabled',NULL,NULL,NULL),('2c390afa','8187580775','m0hamad_kian_100','تانل / Multi Location 🇩🇪🇺🇸🇹🇷🇳🇱🇦🇪','1795458036','سرویس تست','0','200','12',NULL,NULL,NULL,NULL,NULL,NULL,'{\"volume\":false,\"time\":false}','active',NULL,NULL,NULL),('3270e34e','8679931309','2395652_unknown_100','تانل / Multi Location 🇩🇪🇺🇸🇹🇷🇳🇱🇦🇪','1795028533','سرویس تست','0','200','12',NULL,NULL,NULL,NULL,NULL,NULL,'{\"volume\":false,\"time\":false}','active',NULL,NULL,NULL),('362d5c00','7889982255','2882427_unknown_101','تانل / Multi Location 🇩🇪🇺🇸🇹🇷🇳🇱🇦🇪','1795163668','15 گیگ - یک ماهه ⏳✅','60000','15','29',NULL,NULL,NULL,NULL,'0','1795518017','{\"volume\":false,\"time\":false}','active','991bcf1abf','60000',NULL),('3652b7a4','5079091635','3618668_unknown_100','تانل / Multi Location 🇩🇪🇺🇸🇹🇷🇳🇱🇦🇪','1795105594','15 گیگ - یک ماهه ⏳✅','60000','15','29',NULL,NULL,NULL,NULL,'0','1795517957','{\"volume\":false,\"time\":false}','active','a7dd21bc40','60000',NULL),('38328c72','8441106928','saghi_mavadd_100','تانل / Multi Location 🇩🇪🇺🇸🇹🇷🇳🇱🇦🇪','1795463154','سرویس تست','0','200','12',NULL,NULL,NULL,NULL,NULL,NULL,'{\"volume\":false,\"time\":false}','disabled',NULL,NULL,NULL),('3b30dc6f','6247785679','3809616_unknown_101','تانل / Multi Location 🇩🇪🇺🇸🇹🇷🇳🇱🇦🇪','1795298998','25 گیگ - یک ماهه ⏳✅','90000','25','30',NULL,NULL,NULL,NULL,'0','1795518740','{\"volume\":false,\"time\":false}','active','53046131b4','90000',NULL),('3e2e83a0','1100984858','aaravos222_100','تانل / Multi Location 🇩🇪🇺🇸🇹🇷🇳🇱🇦🇪','1795448733','سرویس تست','0','200','12',NULL,NULL,NULL,NULL,NULL,NULL,'{\"volume\":false,\"time\":false}','disabled',NULL,NULL,NULL),('3f38d26e','6672213784','4136374_unknown_100','تانل / Multi Location 🇩🇪🇺🇸🇹🇷🇳🇱🇦🇪','1794932456','15 گیگ - یک ماهه ⏳✅','60000','15','29',NULL,NULL,NULL,NULL,'0','1795518077','{\"volume\":false,\"time\":false}','active','05447ea08e','60000',NULL),('4358d3c6','7889982255','8658774_unknown_100','تانل / Multi Location 🇩🇪🇺🇸🇹🇷🇳🇱🇦🇪','1795158553','سرویس تست','0','200','12',NULL,NULL,NULL,NULL,NULL,NULL,'{\"volume\":false,\"time\":false}','active',NULL,NULL,NULL),('45c55374','114115783','reall4lso_100','تانل / Multi Location 🇩🇪🇺🇸🇹🇷🇳🇱🇦🇪','1794405332','15 گیگ - یک ماهه ⏳✅','60000','15','29',NULL,NULL,NULL,NULL,'0','1795518259','{\"volume\":false,\"time\":false}','active','8985a82593','60000',NULL),('463eb13e','609951129','kenzo_hmd_100','تانل / Multi Location 🇩🇪🇺🇸🇹🇷🇳🇱🇦🇪','1794081490','سرویس تست','0','200','12',NULL,NULL,NULL,NULL,NULL,NULL,'{\"volume\":false,\"time\":false}','active',NULL,NULL,NULL),('49413092','8530204410','armin_nti_101','تانل / Multi Location 🇩🇪🇺🇸🇹🇷🇳🇱🇦🇪','1794985002','15 گیگ - یک ماهه ⏳✅','60000','15','29',NULL,NULL,NULL,NULL,'0','1795518738','{\"volume\":true,\"time\":false}','active','71bc0aa989','60000',NULL),('4d9c0bb0','8397321384','1276500_unknown_100','تانل / Multi Location 🇩🇪🇺🇸🇹🇷🇳🇱🇦🇪','1794413875','سرویس تست','0','200','12',NULL,NULL,NULL,NULL,NULL,NULL,'{\"volume\":false,\"time\":false}','active',NULL,NULL,NULL),('4f4e568e','149283759','kavehset_100','تانل / Multi Location 🇩🇪🇺🇸🇹🇷🇳🇱🇦🇪','1795366924','سرویس تست','0','200','12',NULL,NULL,NULL,NULL,NULL,NULL,'{\"volume\":false,\"time\":false}','active',NULL,NULL,NULL),('501ef734','8281226070','author_ffg_100','تانل / Multi Location 🇩🇪🇺🇸🇹🇷🇳🇱🇦🇪','1794082358','سرویس تست','0','200','12',NULL,NULL,NULL,NULL,NULL,NULL,'{\"volume\":false,\"time\":false}','active',NULL,NULL,NULL),('51eb189c','8462999541','aran_area_100','تانل / Multi Location 🇩🇪🇺🇸🇹🇷🇳🇱🇦🇪','1794845386','15 گیگ - یک ماهه ⏳✅','60000','15','29',NULL,NULL,NULL,NULL,'0','1795518378','{\"volume\":false,\"time\":false}','active','110685b853','60000',NULL),('52f0fbd1','16003646','soad13_66_100','تانل / Multi Location 🇩🇪🇺🇸🇹🇷🇳🇱🇦🇪','1795015299','15 گیگ - یک ماهه ⏳✅','60000','15','29',NULL,NULL,NULL,NULL,'0','1795518258','{\"volume\":false,\"time\":false}','active','bf122711ad','60000',NULL),('588b9b9d','109113525','4828075_fatemehghasemeh_100','تانل / Multi Location 🇩🇪🇺🇸🇹🇷🇳🇱🇦🇪','1794843228','نامحدود یک ماهه ⏳✅','400000','1000','30',NULL,NULL,NULL,NULL,'0','1795518498','{\"volume\":false,\"time\":false}','active','933dc6a71c','400000',NULL),('5a4b7e4d','5540578844','6285374_unknown_100','تانل / Multi Location 🇩🇪🇺🇸🇹🇷🇳🇱🇦🇪','1794269023','سرویس تست','0','200','12',NULL,NULL,NULL,NULL,NULL,NULL,'{\"volume\":false,\"time\":false}','active',NULL,NULL,NULL),('5acf4ee8','8533416956','amirali3160_100','تانل / Multi Location 🇩🇪🇺🇸🇹🇷🇳🇱🇦🇪','1794249935','سرویس تست','0','200','12',NULL,NULL,NULL,NULL,NULL,NULL,'{\"volume\":false,\"time\":false}','active',NULL,NULL,NULL),('5de40603','7494737463','9706570_unknown_100','تانل / Multi Location 🇩🇪🇺🇸🇹🇷🇳🇱🇦🇪','1794599212','سرویس تست','0','200','12',NULL,NULL,NULL,NULL,NULL,NULL,'{\"volume\":false,\"time\":false}','active',NULL,NULL,NULL),('5e2f5899','5961402040','tanazfh7_100','تانل / Multi Location 🇩🇪🇺🇸🇹🇷🇳🇱🇦🇪','1794468480','سرویس تست','0','200','12',NULL,NULL,NULL,NULL,NULL,NULL,'{\"volume\":false,\"time\":false}','active',NULL,NULL,NULL),('60ba9a8c','224466143','a_amr79_100','تانل / Multi Location 🇩🇪🇺🇸🇹🇷🇳🇱🇦🇪','1794985791','سرویس تست','0','200','12',NULL,NULL,NULL,NULL,NULL,NULL,'{\"volume\":false,\"time\":false}','active',NULL,NULL,NULL),('618480e5','8367021409','7584625_unknown_101','تانل / Multi Location 🇩🇪🇺🇸🇹🇷🇳🇱🇦🇪','1795090820','15 گیگ - یک ماهه ⏳✅','60000','15','29',NULL,NULL,NULL,NULL,'0','1795517657','{\"volume\":false,\"time\":false}','active','2498a85d8d','60000',NULL),('63311577','6614552827','kianaaghy_100','تانل / Multi Location 🇩🇪🇺🇸🇹🇷🇳🇱🇦🇪','1794527166','سرویس تست','0','200','12',NULL,NULL,NULL,NULL,NULL,NULL,'{\"volume\":false,\"time\":false}','active',NULL,NULL,NULL),('6492d6f0','1746199436','trasherxzo_100','تانل / Multi Location 🇩🇪🇺🇸🇹🇷🇳🇱🇦🇪','1795443969','سرویس تست','0','200','12',NULL,NULL,NULL,NULL,NULL,NULL,'{\"volume\":false,\"time\":false}','disabled',NULL,NULL,NULL),('6880ebbe','78382456','mmaarraall_100','تانل / Multi Location 🇩🇪🇺🇸🇹🇷🇳🇱🇦🇪','1795369791','25 گیگ - یک ماهه ⏳✅','90000','25','30',NULL,NULL,NULL,NULL,'0','1795518317','{\"volume\":false,\"time\":false}','active','88305965d8','90000',NULL),('68fc0ea1','1341401200','prv_abol_0_101','تانل / Multi Location 🇩🇪🇺🇸🇹🇷🇳🇱🇦🇪','1794934795','15 گیگ - یک ماهه ⏳✅','60000','15','29',NULL,NULL,NULL,NULL,'0','1795518379','{\"volume\":false,\"time\":false}','active','7f8c7e6f90','60000',NULL),('6acc040a','5631735503','giggle_99_100','تانل / Multi Location 🇩🇪🇺🇸🇹🇷🇳🇱🇦🇪','1794556451','سرویس تست','0','200','12',NULL,NULL,NULL,NULL,NULL,NULL,'{\"volume\":false,\"time\":false}','active',NULL,NULL,NULL),('6fc722e5','250343779','hamed_3304_100','تانل / Multi Location 🇩🇪🇺🇸🇹🇷🇳🇱🇦🇪','1795196392','سرویس تست','0','200','12',NULL,NULL,NULL,NULL,NULL,NULL,'{\"volume\":false,\"time\":false}','active',NULL,NULL,NULL),('724ad9ba','2107790022','diaco_699_100','تانل / Multi Location 🇩🇪🇺🇸🇹🇷🇳🇱🇦🇪','1795089764','سرویس تست','0','200','12',NULL,NULL,NULL,NULL,NULL,NULL,'{\"volume\":false,\"time\":false}','active',NULL,NULL,NULL),('75a64c33','832486435','mr_heleychi_100','تانل / Multi Location 🇩🇪🇺🇸🇹🇷🇳🇱🇦🇪','1794988777','25 گیگ - یک ماهه ⏳✅','90000','25','30',NULL,NULL,NULL,NULL,'0','1795518742','{\"volume\":false,\"time\":false}','active','2c996f4104','90000',NULL),('7667bcce','6371792441','speed13129_100','تانل / Multi Location 🇩🇪🇺🇸🇹🇷🇳🇱🇦🇪','1794242989','سرویس تست','0','200','12',NULL,NULL,NULL,NULL,NULL,NULL,'{\"volume\":false,\"time\":false}','active',NULL,NULL,NULL),('7b745dca','9111421002','darking_wait_100','تانل / Multi Location 🇩🇪🇺🇸🇹🇷🇳🇱🇦🇪','1795106191','15 گیگ - یک ماهه ⏳✅','60000','15','29',NULL,NULL,NULL,NULL,'0','1795518438','{\"volume\":false,\"time\":false}','active',NULL,NULL,NULL),('7f45b8e7','7816794256','artuiyi_100','تانل / Multi Location 🇩🇪🇺🇸🇹🇷🇳🇱🇦🇪','1795460176','سرویس تست','0','200','12',NULL,NULL,NULL,NULL,NULL,NULL,'{\"volume\":false,\"time\":false}','disabled',NULL,NULL,NULL),('83b0dc15','5473540670','mamali4335_100','تانل / Multi Location 🇩🇪🇺🇸🇹🇷🇳🇱🇦🇪','1795112500','سرویس تست','0','200','12',NULL,NULL,NULL,NULL,NULL,NULL,'{\"volume\":false,\"time\":false}','active',NULL,NULL,NULL),('84162030','286009923','eliamhm0_100','تانل / Multi Location 🇩🇪🇺🇸🇹🇷🇳🇱🇦🇪','1795510748','سرویس تست','0','200','12',NULL,NULL,NULL,NULL,NULL,NULL,'{\"volume\":false,\"time\":false}','disabled',NULL,NULL,NULL),('8c7cb969','57489273','neda_n6370_100','تانل / Multi Location 🇩🇪🇺🇸🇹🇷🇳🇱🇦🇪','1794086676','سرویس تست','0','200','12',NULL,NULL,NULL,NULL,NULL,NULL,'{\"volume\":false,\"time\":false}','active',NULL,NULL,NULL),('8d755bf3','8804202067','unknown_100','تانل / Multi Location 🇩🇪🇺🇸🇹🇷🇳🇱🇦🇪','1795481066','سرویس تست','0','200','12',NULL,NULL,NULL,NULL,NULL,NULL,'{\"volume\":false,\"time\":false}','active',NULL,NULL,NULL),('8dd9732e','5914279639','salehchp_100','تانل / Multi Location 🇩🇪🇺🇸🇹🇷🇳🇱🇦🇪','1795472687','سرویس تست','0','200','12',NULL,NULL,NULL,NULL,NULL,NULL,'{\"volume\":false,\"time\":false}','active',NULL,NULL,NULL),('9006b7b4','6261067701','3805229_unknown_100','تانل / Multi Location 🇩🇪🇺🇸🇹🇷🇳🇱🇦🇪','1794854387','سرویس تست','0','200','12',NULL,NULL,NULL,NULL,NULL,NULL,'{\"volume\":false,\"time\":false}','active',NULL,NULL,NULL),('907a99e6','200541400','mahd3831_100','تانل / Multi Location 🇩🇪🇺🇸🇹🇷🇳🇱🇦🇪','1795499985','سرویس تست','0','200','12',NULL,NULL,NULL,NULL,NULL,NULL,'{\"volume\":false,\"time\":false}','disabled',NULL,NULL,NULL),('956b969c','7420032028','ela_emi_100','تانل / Multi Location 🇩🇪🇺🇸🇹🇷🇳🇱🇦🇪','1794258839','سرویس تست','0','200','12',NULL,NULL,NULL,NULL,NULL,NULL,'{\"volume\":false,\"time\":false}','active',NULL,NULL,NULL),('976b4fb9','8007211615','malekk_786_100','تانل / Multi Location 🇩🇪🇺🇸🇹🇷🇳🇱🇦🇪','1794472425','سرویس تست','0','200','12',NULL,NULL,NULL,NULL,NULL,NULL,'{\"volume\":false,\"time\":false}','active',NULL,NULL,NULL),('976df43a','1511128020','amirherobit_100','تانل / Multi Location 🇩🇪🇺🇸🇹🇷🇳🇱🇦🇪','1794528709','سرویس تست','0','200','12',NULL,NULL,NULL,NULL,NULL,NULL,'{\"volume\":false,\"time\":false}','active',NULL,NULL,NULL),('a062ad56','8825557285','9518714_nominatking_100','تانل / Multi Location 🇩🇪🇺🇸🇹🇷🇳🇱🇦🇪','1794313727','سرویس تست','0','200','12',NULL,NULL,NULL,NULL,NULL,NULL,'{\"volume\":false,\"time\":false}','active',NULL,NULL,NULL),('a167709b','6362110902','wnwbsnkddkfn_100','تانل / Multi Location 🇩🇪🇺🇸🇹🇷🇳🇱🇦🇪','1795116851','سرویس تست','0','200','12',NULL,NULL,NULL,NULL,NULL,NULL,'{\"volume\":false,\"time\":false}','active',NULL,NULL,NULL),('a61328a1','718989369','2496599_unknown_100','تانل / Multi Location 🇩🇪🇺🇸🇹🇷🇳🇱🇦🇪','1794484800','سرویس تست','0','200','12',NULL,NULL,NULL,NULL,NULL,NULL,'{\"volume\":false,\"time\":false}','active',NULL,NULL,NULL),('a81daf66','8248719267','9616019_unknown_101','تانل / Multi Location 🇩🇪🇺🇸🇹🇷🇳🇱🇦🇪','1794755935','15 گیگ - یک ماهه ⏳✅','60000','15','29',NULL,NULL,NULL,NULL,'0','1795517837','{\"volume\":false,\"time\":false}','active','705a7c4eab','60000',NULL),('ac9d40aa','109069909','nazilaz60_100','تانل / Multi Location 🇩🇪🇺🇸🇹🇷🇳🇱🇦🇪','1795513870','سرویس تست','0','200','12',NULL,NULL,NULL,NULL,NULL,NULL,'{\"volume\":false,\"time\":false}','active',NULL,NULL,NULL),('af86dd8f','7317084330','saeery_100','تانل / Multi Location 🇩🇪🇺🇸🇹🇷🇳🇱🇦🇪','1794393436','سرویس تست','0','200','12',NULL,NULL,NULL,NULL,NULL,NULL,'{\"volume\":false,\"time\":false}','active',NULL,NULL,NULL),('b7437bf2','5323978016','ali2612n_100','تانل / Multi Location 🇩🇪🇺🇸🇹🇷🇳🇱🇦🇪','1795195315','سرویس تست','0','200','12',NULL,NULL,NULL,NULL,NULL,NULL,'{\"volume\":false,\"time\":false}','active',NULL,NULL,NULL),('bc245975','1823773990','mehdi4296_100','تانل / Multi Location 🇩🇪🇺🇸🇹🇷🇳🇱🇦🇪','1794415950','15 گیگ - یک ماهه ⏳✅','60000','15','29',NULL,NULL,NULL,NULL,'0','1795518678','{\"volume\":true,\"time\":false}','active','15c2c00058','60000',NULL),('bc7b4ad1','5592540471','5375510_unknown_100','تانل / Multi Location 🇩🇪🇺🇸🇹🇷🇳🇱🇦🇪','1794440519','سرویس تست','0','200','12',NULL,NULL,NULL,NULL,NULL,NULL,'{\"volume\":false,\"time\":false}','active',NULL,NULL,NULL),('bd61a5bb','385738086','ameerem2_100','تانل / Multi Location 🇩🇪🇺🇸🇹🇷🇳🇱🇦🇪','1794952907','سرویس تست','0','200','12',NULL,NULL,NULL,NULL,NULL,NULL,'{\"volume\":false,\"time\":false}','active',NULL,NULL,NULL),('be2bb3da','5284200193','liittle_moon_100','تانل / Multi Location 🇩🇪🇺🇸🇹🇷🇳🇱🇦🇪','1795167180','15 گیگ - یک ماهه ⏳✅','60000','200','12',NULL,NULL,NULL,NULL,NULL,'1795518679','{\"volume\":false,\"time\":false}','active',NULL,NULL,NULL),('bfd8ebda','6084332175','o78980_100','تانل / Multi Location 🇩🇪🇺🇸🇹🇷🇳🇱🇦🇪','1795459216','سرویس تست','0','200','12',NULL,NULL,NULL,NULL,NULL,NULL,'{\"volume\":false,\"time\":false}','disabled',NULL,NULL,NULL),('c14084f3','6584715462','samansaliar_100','تانل / Multi Location 🇩🇪🇺🇸🇹🇷🇳🇱🇦🇪','1795466130','سرویس تست','0','200','12',NULL,NULL,NULL,NULL,NULL,NULL,'{\"volume\":false,\"time\":false}','active',NULL,NULL,NULL),('c158c10e','16003646','soad13_66_101','تانل / Multi Location 🇩🇪🇺🇸🇹🇷🇳🇱🇦🇪','1795379822','15 گیگ - یک ماهه ⏳✅','60000','15','29',NULL,NULL,NULL,NULL,'0','1795517537','{\"volume\":false,\"time\":false}','active','7caa291057','60000',NULL),('c2faf5c2','1269820621','amirhjilani_100','تانل / Multi Location 🇩🇪🇺🇸🇹🇷🇳🇱🇦🇪','1794944229','25 گیگ - یک ماهه ⏳✅','90000','25','30',NULL,NULL,NULL,NULL,'0','1795518680','{\"volume\":false,\"time\":false}','active','dee84beb34','90000',NULL),('c6cf7b4b','1007368757','alireza_ramzaniiiii_101','تانل / Multi Location 🇩🇪🇺🇸🇹🇷🇳🇱🇦🇪','1795510660','15 گیگ - یک ماهه ⏳✅','90000','15','29',NULL,NULL,NULL,NULL,'0','1795518260','{\"volume\":false,\"time\":false}','active','6deca9db82','90000',NULL),('c9b5de8e','122611202','8505980_abdul_samad_ghafouri_101','تانل / Multi Location 🇩🇪🇺🇸🇹🇷🇳🇱🇦🇪','1794684541','25 گیگ - یک ماهه ⏳✅','90000','25','30',NULL,NULL,NULL,NULL,'0','1795517897','{\"volume\":false,\"time\":false}','active','def3b3a3e2','90000',NULL),('cae378e0','64003076','8359569_unknown_101','تانل / Multi Location 🇩🇪🇺🇸🇹🇷🇳🇱🇦🇪','1795248262','15 گیگ - یک ماهه ⏳✅','60000','15','29',NULL,NULL,NULL,NULL,'0','1795518739','{\"volume\":false,\"time\":false}','active','7fe313b4fe','60000',NULL),('cbbbae72','7961825893','na_k0012_100','تانل / Multi Location 🇩🇪🇺🇸🇹🇷🇳🇱🇦🇪','1794224738','سرویس تست','0','200','12',NULL,NULL,NULL,NULL,NULL,NULL,'{\"volume\":false,\"time\":false}','active',NULL,NULL,NULL),('d01c9d10','7907422124','4039981_unknown_100','تانل / Multi Location 🇩🇪🇺🇸🇹🇷🇳🇱🇦🇪','1794756530','سرویس تست','0','200','12',NULL,NULL,NULL,NULL,NULL,NULL,'{\"volume\":false,\"time\":false}','active',NULL,NULL,NULL),('d127af4d','8142822203','fatmehpourmodheji_100','تانل / Multi Location 🇩🇪🇺🇸🇹🇷🇳🇱🇦🇪','1794817281','15 گیگ - یک ماهه ⏳✅','60000','15','29',NULL,NULL,NULL,NULL,'0','1795518437','{\"volume\":false,\"time\":false}','active','e2db6dcd27','60000',NULL),('d5af610b','8671232970','amirmamad11_100','تانل / Multi Location 🇩🇪🇺🇸🇹🇷🇳🇱🇦🇪','1794170055','سرویس تست','0','200','12',NULL,NULL,NULL,NULL,NULL,NULL,'{\"volume\":false,\"time\":false}','active',NULL,NULL,NULL),('d9e903fa','5337695381','sayanseraj_100','تانل / Multi Location 🇩🇪🇺🇸🇹🇷🇳🇱🇦🇪','1793990966','سرویس تست','0','300','12',NULL,NULL,NULL,NULL,NULL,NULL,'{\"volume\":false,\"time\":false}','active',NULL,NULL,NULL),('dd71ced1','5032170747','4152280_unknown_100','تانل / Multi Location 🇩🇪🇺🇸🇹🇷🇳🇱🇦🇪','1794829510','سرویس تست','0','200','12',NULL,NULL,NULL,NULL,NULL,NULL,'{\"volume\":false,\"time\":false}','active',NULL,NULL,NULL),('e2a8251a','1821751777','9757929_sahar_ansarii_101','تانل / Multi Location 🇩🇪🇺🇸🇹🇷🇳🇱🇦🇪','1794065646','15 گیگ - یک ماهه ⏳✅','60000','15','29',NULL,NULL,NULL,NULL,'0','1795518557','{\"volume\":true,\"time\":false}','active','f9c8bde9e8','60000',NULL),('e39fbfb6','8995941719','hast_2010_100','تانل / Multi Location 🇩🇪🇺🇸🇹🇷🇳🇱🇦🇪','1794170933','سرویس تست','0','200','12',NULL,NULL,NULL,NULL,NULL,NULL,'{\"volume\":false,\"time\":false}','active',NULL,NULL,NULL),('e424d309','8005131494','itsftme_es_100','تانل / Multi Location 🇩🇪🇺🇸🇹🇷🇳🇱🇦🇪','1794211849','سرویس تست','0','200','12',NULL,NULL,NULL,NULL,NULL,NULL,'{\"volume\":false,\"time\":false}','active',NULL,NULL,NULL),('e4853ecc','1518894181','alireza_taie_101','تانل / Multi Location 🇩🇪🇺🇸🇹🇷🇳🇱🇦🇪','1794463512','15 گیگ - یک ماهه ⏳✅','60000','15','29',NULL,NULL,NULL,NULL,'0','1795518497','{\"volume\":false,\"time\":false}','active','c1f7ea27ee','60000',NULL),('e5a33349','8363114008','8941657_unknown_100','تانل / Multi Location 🇩🇪🇺🇸🇹🇷🇳🇱🇦🇪','1795381768','سرویس تست','0','200','12',NULL,NULL,NULL,NULL,NULL,NULL,'{\"volume\":false,\"time\":false}','disabled',NULL,NULL,NULL),('e6457fcc','200541400','mahd3831_101','تانل / Multi Location 🇩🇪🇺🇸🇹🇷🇳🇱🇦🇪','1795501555','15 گیگ - یک ماهه ⏳✅','90000','15','29',NULL,NULL,NULL,NULL,'0','1795517838','{\"volume\":false,\"time\":false}','active','5b23f6a1be','90000',NULL),('e7bf89a0','7328560291','alireza_hhhhh_100','تانل / Multi Location 🇩🇪🇺🇸🇹🇷🇳🇱🇦🇪','1794845311','سرویس تست','0','200','12',NULL,NULL,NULL,NULL,NULL,NULL,'{\"volume\":false,\"time\":false}','active',NULL,NULL,NULL),('e986288f','7430205029','ihwna1387_100','تانل / Multi Location 🇩🇪🇺🇸🇹🇷🇳🇱🇦🇪','1795474525','سرویس تست','0','200','12',NULL,NULL,NULL,NULL,NULL,NULL,'{\"volume\":false,\"time\":false}','active',NULL,NULL,NULL),('e98ca503','226531614','itsalireza79_101','تانل / Multi Location 🇩🇪🇺🇸🇹🇷🇳🇱🇦🇪','1795429421','25 گیگ - یک ماهه ⏳✅','90000','25','30',NULL,NULL,NULL,NULL,'0','1795516337','{\"volume\":false,\"time\":false}','active','c85519d7a3','90000',NULL),('ea3b3836','7408271775','soogggi_100','تانل / Multi Location 🇩🇪🇺🇸🇹🇷🇳🇱🇦🇪','1795382824','سرویس تست','0','200','12',NULL,NULL,NULL,NULL,NULL,NULL,'{\"volume\":false,\"time\":false}','disabled',NULL,NULL,NULL),('ec0b58fe','1372336992','7171142_unknown_100','تانل / Multi Location 🇩🇪🇺🇸🇹🇷🇳🇱🇦🇪','1794207335','سرویس تست','0','200','12',NULL,NULL,NULL,NULL,NULL,NULL,'{\"volume\":false,\"time\":false}','active',NULL,NULL,NULL),('ecce7124','6195761783','9686952_arsalanvpn_support_101','تانل / Multi Location 🇩🇪🇺🇸🇹🇷🇳🇱🇦🇪','1795175811','نامحدود یک ماهه ⏳✅','400000','1000','30',NULL,NULL,NULL,NULL,'0','1795518737','{\"volume\":false,\"time\":false}','active','11f0829a26','380000',NULL),('efc9e7dd','122611202','abdul_samad_ghafouri_102','تانل / Multi Location 🇩🇪🇺🇸🇹🇷🇳🇱🇦🇪','1794689373','50 گیگ - یک ماهه ⏳✅','200000','50','30',NULL,NULL,NULL,NULL,'0','1795518617','{\"volume\":false,\"time\":false}','active','6edf7308cd','200000',NULL),('f44c2f7a','95946879','rezasafarir_100','تانل / Multi Location 🇩🇪🇺🇸🇹🇷🇳🇱🇦🇪','1795100512','15 گیگ - یک ماهه ⏳✅','60000','15','29',NULL,NULL,NULL,NULL,'0','1795518197','{\"volume\":false,\"time\":false}','active','6f180fa068','60000',NULL),('f6605d02','5874038746','mmd1_1_100','تانل / Multi Location 🇩🇪🇺🇸🇹🇷🇳🇱🇦🇪','1795378183','15 گیگ - یک ماهه ⏳✅','60000','15','29',NULL,NULL,NULL,NULL,'0','1795518738','{\"volume\":false,\"time\":false}','active','ef83b96aac','60000',NULL),('f7b21474','8202934152','asxdccuu_100','تانل / Multi Location 🇩🇪🇺🇸🇹🇷🇳🇱🇦🇪','1794317001','سرویس تست','0','200','12',NULL,NULL,NULL,NULL,NULL,NULL,'{\"volume\":false,\"time\":false}','active',NULL,NULL,NULL);
/*!40000 ALTER TABLE `invoice` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `logs_api`
--

DROP TABLE IF EXISTS `logs_api`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `logs_api` (
  `id` int unsigned NOT NULL AUTO_INCREMENT,
  `header` json DEFAULT NULL,
  `data` json DEFAULT NULL,
  `ip` varchar(200) COLLATE utf8mb4_unicode_ci NOT NULL,
  `time` varchar(200) COLLATE utf8mb4_unicode_ci NOT NULL,
  `actions` varchar(200) COLLATE utf8mb4_unicode_ci NOT NULL,
  PRIMARY KEY (`id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `logs_api`
--

LOCK TABLES `logs_api` WRITE;
/*!40000 ALTER TABLE `logs_api` DISABLE KEYS */;
/*!40000 ALTER TABLE `logs_api` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `manualsell`
--

DROP TABLE IF EXISTS `manualsell`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `manualsell` (
  `id` int unsigned NOT NULL AUTO_INCREMENT,
  `codepanel` varchar(100) COLLATE utf8mb4_unicode_ci NOT NULL,
  `codeproduct` varchar(100) COLLATE utf8mb4_unicode_ci NOT NULL,
  `namerecord` varchar(200) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL,
  `username` varchar(500) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `contentrecord` text CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL,
  `status` varchar(200) COLLATE utf8mb4_unicode_ci NOT NULL,
  PRIMARY KEY (`id`),
  KEY `idx_manualsell_codepanel` (`codepanel`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `manualsell`
--

LOCK TABLES `manualsell` WRITE;
/*!40000 ALTER TABLE `manualsell` DISABLE KEYS */;
/*!40000 ALTER TABLE `manualsell` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `marzban_panel`
--

DROP TABLE IF EXISTS `marzban_panel`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `marzban_panel` (
  `id` int unsigned NOT NULL AUTO_INCREMENT,
  `code_panel` varchar(200) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `name_panel` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_bin DEFAULT NULL,
  `status` varchar(500) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `url_panel` varchar(2000) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `username_panel` varchar(200) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `password_panel` text CHARACTER SET utf8mb4 COLLATE utf8mb4_bin,
  `agent` varchar(200) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `sublink` varchar(500) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `config` varchar(500) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `MethodUsername` varchar(700) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `TestAccount` varchar(100) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `limit_panel` varchar(100) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `namecustom` varchar(100) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `Methodextend` varchar(100) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `conecton` varchar(100) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `linksubx` varchar(1000) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `inboundid` varchar(100) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `type` varchar(100) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `inboundstatus` varchar(100) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `inbound_deactive` varchar(100) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `time_usertest` varchar(100) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `val_usertest` varchar(100) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `secret_code` varchar(200) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `priceChangeloc` varchar(200) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `priceextravolume` varchar(500) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `pricecustomvolume` varchar(500) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `pricecustomtime` varchar(500) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `priceextratime` varchar(500) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `mainvolume` varchar(500) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `maxvolume` varchar(500) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `maintime` varchar(500) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `maxtime` varchar(500) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `status_extend` varchar(100) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `datelogin` text COLLATE utf8mb4_unicode_ci,
  `proxies` text COLLATE utf8mb4_unicode_ci,
  `inbounds` text COLLATE utf8mb4_unicode_ci,
  `subvip` varchar(60) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `changeloc` varchar(60) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `on_hold_test` varchar(60) COLLATE utf8mb4_unicode_ci NOT NULL,
  `version_panel` varchar(60) COLLATE utf8mb4_unicode_ci NOT NULL,
  `customvolume` text COLLATE utf8mb4_unicode_ci,
  `hide_user` text COLLATE utf8mb4_unicode_ci,
  `display_order` int NOT NULL DEFAULT '0',
  PRIMARY KEY (`id`),
  KEY `idx_panel_name` (`name_panel`(150)),
  KEY `idx_panel_code` (`code_panel`(100))
) ENGINE=InnoDB AUTO_INCREMENT=2 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `marzban_panel`
--

LOCK TABLES `marzban_panel` WRITE;
/*!40000 ALTER TABLE `marzban_panel` DISABLE KEYS */;
INSERT INTO `marzban_panel` VALUES (1,'efce','تانل / Multi Location 🇩🇪🇺🇸🇹🇷🇳🇱🇦🇪','active','https://d3.clmusic.ir:8080/z5URMzAmqAVdFFfmIL','null','rfCygq2Bldw7xnOr9TIdL0stF2zuFAHstM0sVbLlQ2hc7zGJ','all','onsublink','offconfig','usernameSequential','ONTestAccount','Unlimited','Unknown','resetVolumeTime','offconecton','https://d3.clmusic.ir:2096/sub','1','x-ui_single','offinbounddisable','1','12','200',NULL,NULL,'{\"f\":\"4000\",\"n\":\"4000\",\"n2\":\"4000\"}','{\"f\":\"4000\",\"n\":\"4000\",\"n2\":\"4000\"}','{\"f\":\"4000\",\"n\":\"4000\",\"n2\":\"4000\"}','{\"f\":\"4000\",\"n\":\"4000\",\"n2\":\"4000\"}','{\"f\":\"1\",\"n\":\"1\",\"n2\":\"1\"}','{\"f\":\"1000\",\"n\":\"1000\",\"n2\":\"1000\"}','{\"f\":\"1\",\"n\":\"1\",\"n2\":\"1\"}','{\"f\":\"1000\",\"n\":\"1000\",\"n2\":\"1000\"}','on_extend',NULL,NULL,'[1,8,15,19,20,21,22,23]','offsubvip','offchangeloc','1','0','{\"f\":\"0\",\"n\":\"0\",\"n2\":\"0\"}',NULL,1);
/*!40000 ALTER TABLE `marzban_panel` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `payment_report`
--

DROP TABLE IF EXISTS `payment_report`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `payment_report` (
  `id` int unsigned NOT NULL AUTO_INCREMENT,
  `id_user` varchar(200) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `id_order` varchar(80) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `time` varchar(200) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `at_updated` varchar(200) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `price` varchar(200) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `dec_not_confirmed` text CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci,
  `Payment_Method` varchar(400) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `payment_Status` varchar(100) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `bottype` varchar(300) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `message_id` int DEFAULT NULL,
  `id_invoice` varchar(1000) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  PRIMARY KEY (`id`),
  KEY `idx_payreport_id_order` (`id_order`),
  KEY `idx_payreport_id_user` (`id_user`(100)),
  KEY `idx_payreport_status` (`payment_Status`)
) ENGINE=InnoDB AUTO_INCREMENT=66 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `payment_report`
--

LOCK TABLES `payment_report` WRITE;
/*!40000 ALTER TABLE `payment_report` DISABLE KEYS */;
INSERT INTO `payment_report` VALUES (6,'1821751777','f9c8bde9e8','2026/11/07 19:04:10','2026/11/07 19:10:03','60000',NULL,'cart to cart','paid',NULL,12455,NULL),(7,'308353326','5c2639a5d2','2026/11/08 21:05:00','2026/11/08 21:06:24','300000',NULL,'cart to cart','paid',NULL,12557,NULL),(16,'6029285046','b9c1f94a7b','2026/11/11 13:48:50','2026/11/11 13:51:14','400000',NULL,'cart to cart','paid',NULL,13133,NULL),(17,'114115783','8985a82593','2026/11/11 17:25:35','2026/11/11 17:25:56','60000',NULL,'cart to cart','paid',NULL,13166,NULL),(18,'8397321384','638fbadf52','2026/11/11 19:49:46','2026/11/11 19:50:55','60000',NULL,'cart to cart','paid',NULL,13186,NULL),(19,'1823773990','15c2c00058','2026/11/11 20:22:39','2026/11/11 20:24:16','60000',NULL,'cart to cart','paid',NULL,13204,NULL),(20,'1518894181','c1f7ea27ee','2026/11/12 09:35:14','2026/11/12 09:37:02','60000',NULL,'cart to cart','paid',NULL,13290,NULL),(23,'122611202','def3b3a3e2','2026/11/14 22:59:04','2026/11/14 22:59:25','90000',NULL,'cart to cart','paid',NULL,13706,NULL),(24,'122611202','6edf7308cd','2026/11/15 00:19:37','2026/11/15 00:20:38','200000',NULL,'cart to cart','paid',NULL,13719,NULL),(25,'8248719267','705a7c4eab','2026/11/15 18:48:58','2026/11/15 18:50:28','60000',NULL,'cart to cart','paid',NULL,13776,NULL),(26,'8142822203','e2db6dcd27','2026/11/16 11:51:27','2026/11/16 11:52:17','60000',NULL,'cart to cart','paid',NULL,13809,NULL),(28,'109113525','933dc6a71c','2026/11/16 19:03:50','2026/11/16 21:34:07','400000',NULL,'cart to cart','paid',NULL,13841,NULL),(29,'8462999541','110685b853','2026/11/16 19:39:49',NULL,'60000','{\"id\":\"8678190145761373030\",\"from\":{\"id\":8462999541,\"is_bot\":false,\"first_name\":\"\\u3164\\ud835\\udcfc\\ud835\\uddc1\\ud835\\uddbe\\ud835\\uddc5\\ud835\\uddbd\\ud835\\uddc8\",\"username\":\"Aran_area\",\"language_code\":\"en\",\"is_premium\":true},\"currency\":\"XTR\",\"total_amount\":13,\"invoice_payload\":\"110685b853\"}{\"currency\":\"XTR\",\"total_amount\":13,\"invoice_payload\":\"110685b853\",\"telegram_payment_charge_id\":\"stxzVd_cj8tCpI7hhTF5NZV47495_QdDESVkOZPXBT5bvl4511PeH_DkhEJ734JFedPqW_xP6UnTsgBLeuLSbiS4VvCzbv5HMlUk5VvVGvo9MXZN4EdMUMa38KBbFJU-cmv\",\"provider_payment_charge_id\":\"8462999541_394\"}','Star Telegram','paid',NULL,13863,NULL),(30,'1821751777','c2d5d3e139','2026/11/16 23:34:01',NULL,'60000','{\"id\":\"7824364303877196279\",\"from\":{\"id\":1821751777,\"is_bot\":false,\"first_name\":\"Sahar\",\"username\":\"sahar_ansarii\",\"language_code\":\"en\"},\"currency\":\"XTR\",\"total_amount\":13,\"invoice_payload\":\"c2d5d3e139\"}{\"currency\":\"XTR\",\"total_amount\":13,\"invoice_payload\":\"c2d5d3e139\",\"telegram_payment_charge_id\":\"stxvkO1hc1hLrNVupZff6Be-DW0Q_hdunbBYbsjkqGgDhjLd_BYcvMU4vkAwk9YZwxjL3-4pS4ie7Iwh_YjFadCTkvTqEhggmNuq9EbBPi-wAUJX_N5bK6iPnLLgoG--NyV\",\"provider_payment_charge_id\":\"1821751777_2\"}','Star Telegram','paid',NULL,13936,NULL),(31,'6672213784','05447ea08e','2026/11/17 19:50:59','2026/11/17 19:54:14','60000',NULL,'cart to cart','paid',NULL,14043,NULL),(32,'1341401200','7f8c7e6f90','2026/11/17 20:30:01','2026/11/17 20:33:58','60000',NULL,'cart to cart','paid',NULL,14057,NULL),(33,'1269820621','dee84beb34','2026/11/17 23:07:14','2026/11/17 23:10:00','90000',NULL,'cart to cart','paid',NULL,14091,NULL),(34,'8530204410','71bc0aa989','2026/11/18 10:26:44','2026/11/18 10:27:58','60000',NULL,'cart to cart','paid',NULL,14196,NULL),(35,'832486435','2c996f4104','2026/11/18 11:29:39','2026/11/18 11:31:24','90000',NULL,'cart to cart','paid',NULL,14223,NULL),(37,'8812333385','3d7802bde8','2026/11/18 17:16:41','2026/11/18 17:21:32','60000','متاسفانه رسیدتون معتبر نیست، لطفا رسید واقعی ارسال کنید.','cart to cart','reject',NULL,14295,NULL),(38,'16003646','bf122711ad','2026/11/18 18:51:46','2026/11/18 18:53:51','60000',NULL,'cart to cart','paid',NULL,14328,NULL),(39,'1823773990','7c0a4c6190','2026/11/18 20:18:23','2026/11/18 20:20:51','90000',NULL,'cart to cart','paid',NULL,14355,NULL),(40,'7250499876','a6640782f3','2026/11/18 21:09:38','2026/11/18 21:12:17','90000',NULL,'cart to cart','paid',NULL,14368,NULL),(41,'8367021409','2498a85d8d','2026/11/19 15:50:23','2026/11/19 15:51:14','60000',NULL,'cart to cart','paid',NULL,14582,NULL),(42,'95946879','6f180fa068','2026/11/19 18:31:58','2026/11/19 18:37:13','60000',NULL,'cart to cart','paid',NULL,14630,NULL),(43,'9111421002','4e01c5a71b','2026/11/19 18:53:24',NULL,'60000',NULL,'add balance by admin','paid',NULL,NULL,NULL),(44,'5079091635','a7dd21bc40','2026/11/19 19:56:38','2026/11/19 19:58:13','60000',NULL,'cart to cart','paid',NULL,14807,NULL),(47,'7889982255','991bcf1abf','2026/11/20 12:04:31','2026/11/20 12:06:14','60000',NULL,'cart to cart','paid',NULL,15032,NULL),(48,'5284200193','065e61b0e6','2026/11/20 14:03:42','2026/11/20 14:05:52','60000',NULL,'cart to cart','paid',NULL,15068,NULL),(50,'6195761783','11f0829a26','2026/11/20 15:26:52','2026/11/20 15:26:57','380000',NULL,'cart to cart','paid',NULL,15111,NULL),(51,'8493863171','525c7f1f80','2026/11/20 21:27:46','2026/11/20 21:30:35','90000','رسید فیک ارسال نکنید لطفاً','cart to cart','reject',NULL,15194,NULL),(53,'64003076','7fe313b4fe','2026/11/21 11:34:27','2026/11/21 11:37:43','60000',NULL,'cart to cart','paid',NULL,15286,NULL),(54,'7805323518','509c88a837','2026/11/21 22:55:23','2026/11/21 22:56:49','90000',NULL,'cart to cart','paid',NULL,15384,NULL),(55,'6247785679','53046131b4','2026/11/22 01:40:24','2026/11/22 01:42:29','90000',NULL,'cart to cart','paid',NULL,15413,NULL),(56,'78382456','88305965d8','2026/11/22 21:19:53','2026/11/22 21:21:25','90000',NULL,'cart to cart','paid',NULL,15486,NULL),(57,'78382456','bd33ab49cd','2026/11/22 21:23:20',NULL,'90000',NULL,'cart to cart','expire',NULL,15505,NULL),(58,'5874038746','ef83b96aac','2026/11/22 23:39:46','2026/11/22 23:41:42','60000',NULL,'cart to cart','paid',NULL,15523,NULL),(59,'16003646','7caa291057','2026/11/23 00:07:05','2026/11/23 00:08:42','60000',NULL,'cart to cart','paid',NULL,15535,NULL),(60,'226531614','c85519d7a3','2026/11/23 13:53:44','2026/11/23 13:55:16','90000',NULL,'cart to cart','paid',NULL,15656,NULL),(61,'7454979493','b5d6760c5d','2026/11/23 17:27:27','2026/11/23 17:29:50','60000',NULL,'cart to cart','paid',NULL,15672,NULL),(62,'5737414011','36083d51f6','2026/11/24 00:15:55',NULL,'20000',NULL,'cart to cart','Unpaid',NULL,15805,NULL),(63,'5737414011','666f1e39f4','2026/11/24 00:16:17','2026/11/24 00:16:30','20000','k','cart to cart','reject',NULL,15813,NULL),(64,'200541400','5b23f6a1be','2026/11/24 09:55:57','2026/11/24 09:57:39','90000',NULL,'cart to cart','paid',NULL,15919,NULL),(65,'1007368757','6deca9db82','2026/11/24 12:27:42','2026/11/24 12:33:02','90000',NULL,'cart to cart','paid',NULL,15954,NULL);
/*!40000 ALTER TABLE `payment_report` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `product`
--

DROP TABLE IF EXISTS `product`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `product` (
  `id` int unsigned NOT NULL AUTO_INCREMENT,
  `code_product` varchar(200) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `name_product` varchar(1000) CHARACTER SET utf8mb4 COLLATE utf8mb4_bin DEFAULT NULL,
  `price_product` varchar(2000) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `Volume_constraint` varchar(2000) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `Location` varchar(200) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `Service_time` varchar(200) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `agent` varchar(100) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `note` text COLLATE utf8mb4_unicode_ci,
  `data_limit_reset` varchar(200) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `one_buy_status` varchar(20) COLLATE utf8mb4_unicode_ci NOT NULL,
  `inbounds` text COLLATE utf8mb4_unicode_ci,
  `proxies` text COLLATE utf8mb4_unicode_ci,
  `category` varchar(400) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `hide_panel` text COLLATE utf8mb4_unicode_ci NOT NULL,
  `status_product` varchar(20) COLLATE utf8mb4_unicode_ci NOT NULL DEFAULT 'active',
  `display_order` int NOT NULL DEFAULT '0',
  `limit_ip` int NOT NULL DEFAULT '0',
  PRIMARY KEY (`id`),
  KEY `idx_product_code` (`code_product`(50)),
  KEY `idx_product_location` (`Location`(100))
) ENGINE=InnoDB AUTO_INCREMENT=6 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `product`
--

LOCK TABLES `product` WRITE;
/*!40000 ALTER TABLE `product` DISABLE KEYS */;
INSERT INTO `product` VALUES (1,'30db','15 گیگ - یک ماهه ⏳✅','90000','15','تانل / Multi Location 🇩🇪🇺🇸🇹🇷🇳🇱🇦🇪','29','f','','no_reset','0',NULL,NULL,'','{}','active',1,0),(2,'4224','25 گیگ - یک ماهه ⏳✅','135000','25','تانل / Multi Location 🇩🇪🇺🇸🇹🇷🇳🇱🇦🇪','30','f','','no_reset','0',NULL,NULL,'','{}','active',2,0),(3,'4cdf','50 گیگ - یک ماهه ⏳✅','250000','50','تانل / Multi Location 🇩🇪🇺🇸🇹🇷🇳🇱🇦🇪','30','f','','no_reset','0',NULL,NULL,'','{}','active',3,0),(4,'1e44','نامحدود یک ماهه ⏳✅','390000','1000','تانل / Multi Location 🇩🇪🇺🇸🇹🇷🇳🇱🇦🇪','30','f','','no_reset','0',NULL,NULL,'','{}','active',4,0);
/*!40000 ALTER TABLE `product` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `reagent_report`
--

DROP TABLE IF EXISTS `reagent_report`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `reagent_report` (
  `id` int unsigned NOT NULL AUTO_INCREMENT,
  `user_id` bigint NOT NULL,
  `get_gift` tinyint(1) NOT NULL,
  `time` varchar(50) COLLATE utf8mb4_bin NOT NULL,
  `reagent` varchar(30) COLLATE utf8mb4_bin NOT NULL,
  PRIMARY KEY (`id`),
  UNIQUE KEY `user_id` (`user_id`)
) ENGINE=InnoDB AUTO_INCREMENT=36 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_bin;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `reagent_report`
--

LOCK TABLES `reagent_report` WRITE;
/*!40000 ALTER TABLE `reagent_report` DISABLE KEYS */;
INSERT INTO `reagent_report` VALUES (1,6343620816,1,'2026/11/06 05:04:34','6195761783'),(2,9053592052,0,'2026/11/06 06:05:05','8970752124'),(3,1442124001,0,'2026/11/09 13:46:52','437526084'),(4,957077428,0,'2026/11/09 13:48:05','437526084'),(5,8727096383,0,'2026/11/09 14:07:54','6839627993'),(6,8991924572,0,'2026/11/09 14:08:19','6839627993'),(7,5918333417,0,'2026/11/09 14:12:30','6839627993'),(8,5832546052,0,'2026/11/12 01:11:53','5737414011'),(9,6209586244,0,'2026/11/13 18:11:11','5961402040'),(10,7494737463,0,'2026/11/13 23:16:33','1107965762'),(11,6479913363,0,'2026/11/13 23:18:10','1107965762'),(12,6874513635,0,'2026/11/13 23:18:47','1107965762'),(13,7907422124,0,'2026/11/15 18:57:58','8248719267'),(14,8962702127,0,'2026/11/17 19:12:13','6933451533'),(15,8202525773,0,'2026/11/17 19:14:32','6933451533'),(16,7211487913,0,'2026/11/17 19:16:25','6933451533'),(17,7314497350,0,'2026/11/18 10:19:15','8530204410'),(18,7741658438,0,'2026/11/18 10:20:53','8530204410'),(19,8717679026,0,'2026/11/18 12:35:29','224466143'),(20,8679931309,0,'2026/11/18 22:31:52','6687742747'),(21,7711741313,0,'2026/11/18 22:32:38','6687742747'),(22,6806290385,0,'2026/11/19 14:01:03','9111421002'),(23,8334982306,0,'2026/11/19 14:02:02','9111421002'),(24,6060557312,0,'2026/11/19 14:11:20','9111421002'),(25,8510891504,0,'2026/11/19 15:32:10','2107790022'),(26,8175982523,0,'2026/11/19 16:26:23','9111421002'),(27,5273998521,0,'2026/11/19 19:22:55','905418112'),(28,7196566152,0,'2026/11/19 19:24:32','905418112'),(29,2137536119,0,'2026/11/20 23:15:10','8461396914'),(30,8532627809,0,'2026/11/21 10:28:30','8295126816'),(31,7041726656,0,'2026/11/21 13:34:17','7359399099'),(32,5564340102,0,'2026/11/22 15:29:23','6310843907'),(33,8110773136,0,'2026/11/24 04:18:21','8804202067'),(34,8276206177,0,'2026/11/24 04:18:32','8804202067'),(35,8545815964,0,'2026/11/24 04:18:42','8804202067');
/*!40000 ALTER TABLE `reagent_report` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `requestagent`
--

DROP TABLE IF EXISTS `requestagent`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `requestagent` (
  `id` varchar(500) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL,
  `username` varchar(500) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL,
  `time` varchar(500) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL,
  `Description` varchar(500) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL,
  `status` varchar(500) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL,
  `type` varchar(500) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL,
  `price` varchar(100) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  PRIMARY KEY (`id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `requestagent`
--

LOCK TABLES `requestagent` WRITE;
/*!40000 ALTER TABLE `requestagent` DISABLE KEYS */;
INSERT INTO `requestagent` VALUES ('16003646','soad13_66','1795380860','پرداخت کردم','reject','None','0');
/*!40000 ALTER TABLE `requestagent` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `service_other`
--

DROP TABLE IF EXISTS `service_other`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `service_other` (
  `id` int unsigned NOT NULL AUTO_INCREMENT,
  `id_user` varchar(500) COLLATE utf8mb4_unicode_ci NOT NULL,
  `username` varchar(1000) COLLATE utf8mb4_unicode_ci NOT NULL,
  `value` varchar(1000) COLLATE utf8mb4_unicode_ci NOT NULL,
  `time` varchar(200) COLLATE utf8mb4_unicode_ci NOT NULL,
  `price` varchar(200) COLLATE utf8mb4_unicode_ci NOT NULL,
  `type` varchar(1000) COLLATE utf8mb4_unicode_ci NOT NULL,
  `status` varchar(200) COLLATE utf8mb4_unicode_ci NOT NULL,
  `output` text COLLATE utf8mb4_unicode_ci NOT NULL,
  `payable_amount` varchar(20) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `id_payment` varchar(20) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  PRIMARY KEY (`id`),
  KEY `idx_serviceother_id_payment` (`id_payment`),
  KEY `idx_serviceother_username` (`username`(150)),
  KEY `idx_serviceother_type` (`type`(100)),
  CONSTRAINT `fk_service_other_payment_report` FOREIGN KEY (`id_payment`) REFERENCES `payment_report` (`id_order`) ON DELETE SET NULL ON UPDATE CASCADE
) ENGINE=InnoDB AUTO_INCREMENT=3 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `service_other`
--

LOCK TABLES `service_other` WRITE;
/*!40000 ALTER TABLE `service_other` DISABLE KEYS */;
INSERT INTO `service_other` VALUES (1,'1821751777','9757929_sahar_ansarii_101','{\"volumebuy\":\"15\",\"Service_time\":\"29\",\"oldvolume\":16106127360,\"oldtime\":1796571805,\"code_product\":\"30db\",\"id_order\":\"dc9a\"}','2026/11/16 23:33:57','60000','extend_user','paid','{\"status\":true,\"data\":{\"success\":true,\"msg\":\"Inbound client has been updated.\",\"obj\":null}}','60000','c2d5d3e139'),(2,'5284200193','liittle_moon_100','{\"volumebuy\":\"15\",\"Service_time\":\"29\",\"oldvolume\":209715200,\"oldtime\":1795210666.017,\"code_product\":\"30db\",\"id_order\":\"f7af\"}','2026/11/20 14:03:36','60000','extend_user','paid','{\"status\":true,\"data\":{\"success\":true,\"msg\":\"Inbound client has been updated.\",\"obj\":null}}','60000','065e61b0e6');
/*!40000 ALTER TABLE `service_other` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `support_message`
--

DROP TABLE IF EXISTS `support_message`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `support_message` (
  `id` int unsigned NOT NULL AUTO_INCREMENT,
  `Tracking` varchar(100) COLLATE utf8mb4_unicode_ci NOT NULL,
  `idsupport` varchar(100) COLLATE utf8mb4_unicode_ci NOT NULL,
  `iduser` varchar(100) COLLATE utf8mb4_unicode_ci NOT NULL,
  `name_departman` varchar(600) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL,
  `text` text CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL,
  `result` text CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL,
  `time` varchar(200) COLLATE utf8mb4_unicode_ci NOT NULL,
  `status` enum('Answered','Pending','Unseen','Customerresponse','close') CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL,
  PRIMARY KEY (`id`)
) ENGINE=InnoDB AUTO_INCREMENT=15 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `support_message`
--

LOCK TABLES `support_message` WRITE;
/*!40000 ALTER TABLE `support_message` DISABLE KEYS */;
INSERT INTO `support_message` VALUES (1,'61c5d839','6195761783','903477747','☎️ بخش عمومی','سلام من اشتراک خریدم و کانفینگ هام را میخوام ندارمشون','','2026/11/06 13:01:36','Unseen'),(2,'075b6b5f','6195761783','1126778552','☎️ بخش عمومی','بارتو بستیا\nمنتظرم خیلی پولدار شی (که بزودی میشی) و واسم خونه بخری','سپاس همچنین','2026/11/08 19:30:01','Answered'),(3,'58644e15','6195761783','308353326','☎️ بخش عمومی','سلام پرداخت انجام دادم 50 گیگ یک ماهه سرویس نداد','پیوی پیام دادم بهتون مهندس','2026/11/08 21:08:06','Answered'),(4,'5fb247d7','6195761783','109113525','☎️ بخش عمومی','سلام چرا دوباره قطعه ؟','','2026/11/08 21:26:13','Unseen'),(5,'72a91ea0','6195761783','437526084','☎️ بخش عمومی','سلام کانفیگ ها چند کاربره هستند؟','سلام وقت بخیر، محدودیت کاربر نداریم','2026/11/09 13:57:39','Answered'),(6,'88a55537','6195761783','8397321384','☎️ بخش عمومی','میشه سریع تر رسیدد من رو بررسی کنی','','2026/11/11 20:04:55','Unseen'),(7,'4f9e4202','6195761783','8462999541','☎️ بخش عمومی','سلام من کانفیگ گرفتم، ولی سرعتش خیلی پایینه چندتا باز هم خاموش روشن کردم ولی هیچ تغییر نکرد خیلی کند کار می‌کنه چیکار کنم؟ \nلینک اتصالم:\nhttps://d3.clmusic.ir:2096/sub/0a3d185d74ef783f','','2026/11/16 19:52:53','Unseen'),(8,'f5db793d','6195761783','9111421002','☎️ بخش عمومی','سلام \nچرا بخش 3دعوت 15گیگ کانفیگ غیر فعال هست لطفاً فعال کنید','موجودیتون افزایش پیدا کرد. موفق باشید.💎','2026/11/19 18:41:13','Answered'),(9,'83333820','6195761783','9111421002','☎️ بخش عمومی','خیلی ممنون','🙏🏻❤️','2026/11/19 20:06:17','Answered'),(10,'c325c146','6195761783','64003076','☎️ بخش عمومی','ظاهرا چت جی پی تی و کلاد رو نمیتونه پشتیبانی کنه\nاگر میتونه که مشکل رو رفع کنین\nاگر نمیتونه که موقع خرید این نکته رو لازمه ذکر کنین','سلام لطفا به پشتیبانی پیام مستقیم پیوی بدید تا راهنماییتون کنم','2026/11/21 12:10:43','Answered'),(11,'8e149c17','6195761783','64003076','☎️ بخش عمومی','به من پیام دادین به پشتیبانی پیام پی وی بده در حالیکه آی دی پشتیبانی وجود نداره','@ArsalanVPN_Support','2026/11/21 13:18:24','Answered'),(12,'579cf227','6195761783','16003646','☎️ بخش عمومی','سلام وقتتون بخیر من پرداخت کردم کانفیگ بفرستید','','2026/11/23 00:23:48','Answered'),(13,'283b33d4','6195761783','7454979493','☎️ بخش عمومی','سلام داداش واریز کردم برات ، الان باید چیکار کنم ؟','','2026/11/23 17:32:07','Answered'),(14,'a13ad156','6195761783','8367021409','☎️ بخش عمومی','سلام فیلتراتون کار نمیکنن','به پشتیبانی پیام بدید راهنماییتون کنم\n@ArsalanVpn_support','2026/11/24 11:15:57','Answered');
/*!40000 ALTER TABLE `support_message` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `user`
--

DROP TABLE IF EXISTS `user`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `user` (
  `id` varchar(500) COLLATE utf8mb4_unicode_ci NOT NULL,
  `limit_usertest` int NOT NULL,
  `roll_Status` tinyint(1) NOT NULL,
  `username` varchar(500) COLLATE utf8mb4_unicode_ci NOT NULL,
  `Processing_value` text CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL,
  `Processing_value_one` text CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL,
  `Processing_value_tow` text CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL,
  `Processing_value_four` text CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL,
  `step` varchar(500) COLLATE utf8mb4_unicode_ci NOT NULL,
  `description_blocking` text CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci,
  `number` varchar(300) COLLATE utf8mb4_unicode_ci NOT NULL,
  `Balance` int NOT NULL,
  `User_Status` varchar(500) COLLATE utf8mb4_unicode_ci NOT NULL,
  `pagenumber` int NOT NULL,
  `message_count` varchar(100) COLLATE utf8mb4_unicode_ci NOT NULL,
  `last_message_time` varchar(100) COLLATE utf8mb4_unicode_ci NOT NULL,
  `agent` varchar(100) COLLATE utf8mb4_unicode_ci NOT NULL,
  `affiliatescount` varchar(100) COLLATE utf8mb4_unicode_ci NOT NULL,
  `affiliates` varchar(100) COLLATE utf8mb4_unicode_ci NOT NULL,
  `namecustom` varchar(300) COLLATE utf8mb4_unicode_ci NOT NULL,
  `number_username` varchar(300) COLLATE utf8mb4_unicode_ci NOT NULL,
  `register` varchar(100) COLLATE utf8mb4_unicode_ci NOT NULL,
  `verify` varchar(100) COLLATE utf8mb4_unicode_ci NOT NULL,
  `cardpayment` varchar(100) COLLATE utf8mb4_unicode_ci NOT NULL,
  `codeInvitation` varchar(100) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `pricediscount` varchar(100) COLLATE utf8mb4_unicode_ci DEFAULT '0',
  `hide_mini_app_instruction` varchar(20) COLLATE utf8mb4_unicode_ci DEFAULT '0',
  `maxbuyagent` varchar(100) COLLATE utf8mb4_unicode_ci DEFAULT '0',
  `joinchannel` varchar(100) COLLATE utf8mb4_unicode_ci DEFAULT '0',
  `checkstatus` varchar(50) COLLATE utf8mb4_unicode_ci DEFAULT '0',
  `bottype` text COLLATE utf8mb4_unicode_ci,
  `score` int DEFAULT '0',
  `limitchangeloc` varchar(50) COLLATE utf8mb4_unicode_ci DEFAULT '0',
  `status_cron` varchar(20) COLLATE utf8mb4_unicode_ci DEFAULT '1',
  `expire` varchar(100) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `token` varchar(100) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `lang` varchar(5) COLLATE utf8mb4_unicode_ci DEFAULT 'fa',
  `low_balance_alert_sent` tinyint(1) DEFAULT NULL,
  PRIMARY KEY (`id`),
  KEY `idx_user_affiliates` (`affiliates`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `user`
--

LOCK TABLES `user` WRITE;
/*!40000 ALTER TABLE `user` DISABLE KEYS */;
INSERT INTO `user` VALUES ('1007368757',0,0,'alireza_ramzaniiiii','0','none','none','none','home',NULL,'none',0,'Active',1,'2','1795510948','f','0','0','none','102','1795466160','1','1','96ed62a1e67b','0','0','0','0','0',NULL,0,'0','1',NULL,NULL,'fa',NULL),('1076714446',0,0,'Yasiness05','{\"name_panel\":\"\\u062a\\u0627\\u0646\\u0644 \\/ Multi Location \\ud83c\\udde9\\ud83c\\uddea\\ud83c\\uddfa\\ud83c\\uddf8\\ud83c\\uddf9\\ud83c\\uddf7\\ud83c\\uddf3\\ud83c\\uddf1\\ud83c\\udde6\\ud83c\\uddea\"}','1e44','yasiness05_100','0','home',NULL,'none',0,'Active',1,'1','1795274150','f','0','0','none','101','1795254239','1','1','779a83bdc40c','0','0','0','0','0',NULL,0,'0','1',NULL,NULL,'fa',NULL),('1077141338',0,0,'NOT_USERNAME','','','','','home',NULL,'none',0,'Active',1,'1','1794467078','f','0','0','none','101','1794467017','1','1','ceec58fe8257','0','0','0','0','0',NULL,0,'0','1',NULL,NULL,'fa',0),('109069909',0,0,'Nazilaz60','','','','','home',NULL,'none',0,'Active',1,'3','1795513845','f','0','0','none','101','1795513845','1','1','577682e2c4aa','0','0','0','0','0',NULL,0,'0','1',NULL,NULL,'fa',NULL),('109113525',1,0,'fatemehghasemeh','0','none','none','none','home',NULL,'none',0,'Active',1,'1','1794852246','f','0','0','none','101','1794159851','1','1','91ee2692e192','0','0','0','0','0',NULL,0,'0','1',NULL,NULL,'fa',0),('1100984858',0,0,'aaravos222','','','','','home',NULL,'none',0,'Active',1,'1','1795471617','f','0','0','none','101','1795448726','1','1','fad45fc54afb','0','0','0','0','0',NULL,0,'0','1',NULL,NULL,'fa',NULL),('1103814778',0,0,'hediye_asr','','','','','home',NULL,'none',0,'Active',1,'7','1795169795','f','0','0','none','101','1795169795','1','1','cffa616c0c75','0','0','0','0','0',NULL,0,'0','1',NULL,NULL,'fa',0),('110649698',0,0,'Alirezataiee','0','0','0','0','home',NULL,'none',0,'Active',1,'2','1794461759','f','0','0','none','101','1794461759','1','1','aefd92073ca8','0','0','0','0','0',NULL,0,'0','1',NULL,NULL,'fa',0),('110778491',1,0,'AlirezaaSamimi','{\"name_panel\":\"\\u062a\\u0627\\u0646\\u0644 \\/ Multi Location \\ud83c\\udde9\\ud83c\\uddea\\ud83c\\uddfa\\ud83c\\uddf8\\ud83c\\uddf9\\ud83c\\uddf7\\ud83c\\uddf3\\ud83c\\uddf1\\ud83c\\udde6\\ud83c\\uddea\"}','','','','none',NULL,'none',0,'Active',1,'3','1795514535','f','0','0','none','100','1795514535','1','1','57dc9a02b28f','0','0','0','0','0',NULL,0,'0','1',NULL,NULL,'fa',NULL),('1107965762',0,0,'Saeid6924','0','0','0','0','home',NULL,'none',0,'Active',1,'1','1794599719','f','3','0','none','101','1794598846','1','1','ef69f3e44147','0','0','0','0','0',NULL,0,'0','1',NULL,NULL,'fa',0),('1125293063',0,0,'naciiiimyyy','','','','','home',NULL,'none',0,'Active',1,'3','1794390525','f','0','0','none','101','1794390525','1','1','8bf526ee7258','0','0','0','0','0',NULL,0,'0','1',NULL,NULL,'fa',0),('1126778552',1,0,'EqSuni','{\"iddeparteman\":\"1\"}','0','0','0','home',NULL,'none',0,'Active',1,'5','1794153558','f','0','0','none','100','1794153558','1','1','55062bd55af6','0','0','0','0','0',NULL,0,'0','1',NULL,NULL,'fa',0),('1130418306',0,0,'adia_noorani','0','0','0','0','home',NULL,'none',0,'Active',1,'1','1794340956','f','0','0','none','101','1794340869','1','1','8f61b5b03c8d','0','0','0','0','0',NULL,0,'0','1',NULL,NULL,'fa',0),('114115783',1,0,'reall4lso','0','none','none','none','home',NULL,'none',0,'Active',1,'2','1794526375','f','0','0','none','101','1794405326','1','1','6f1725a3dc25','0','0','0','0','0',NULL,0,'0','1',NULL,NULL,'fa',0),('1143151032',0,0,'NOT_USERNAME','{\"name_panel\":\"\\u062a\\u0627\\u0646\\u0644 \\/ Multi Location \\ud83c\\udde9\\ud83c\\uddea\\ud83c\\uddfa\\ud83c\\uddf8\\ud83c\\uddf9\\ud83c\\uddf7\\ud83c\\uddf3\\ud83c\\uddf1\\ud83c\\udde6\\ud83c\\uddea\"}','','','','home',NULL,'none',0,'Active',1,'2','1794985097','f','0','0','none','101','1794983166','1','1','4f145185d23a','0','0','0','0','0',NULL,0,'0','1',NULL,NULL,'fa',0),('115911115',1,0,'raminazmodeh','','','','','none',NULL,'none',0,'Active',1,'1','1795164201','f','0','0','none','100','1795164201','1','1','ead5761b5120','0','0','0','0','0',NULL,0,'0','1',NULL,NULL,'fa',0),('1169325625',0,0,'jjaav','{\"name_panel\":\"\\u062a\\u0627\\u0646\\u0644 \\/ Multi Location \\ud83c\\udde9\\ud83c\\uddea\\ud83c\\uddfa\\ud83c\\uddf8\\ud83c\\uddf9\\ud83c\\uddf7\\ud83c\\uddf3\\ud83c\\uddf1\\ud83c\\udde6\\ud83c\\uddea\"}','30db','jjaav_101','0','getuseragnetservice',NULL,'none',0,'Active',1,'2','1794646749','f','0','0','none','101','1794216318','1','1','ebb0f075169f','0','0','0','0','0',NULL,0,'0','1',NULL,NULL,'fa',0),('1191752645',0,0,'MR_IMAN13','','','','','home',NULL,'none',0,'Active',1,'3','1794968694','f','0','0','none','101','1794968694','1','1','f97d24b87302','0','0','0','0','0',NULL,0,'0','1',NULL,NULL,'fa',0),('1222523451',1,0,'Imatow','','','','','none',NULL,'none',0,'Active',1,'1','1794257981','f','0','0','none','100','1794257981','1','1','ee6c193ccf8c','0','0','0','0','0',NULL,0,'0','1',NULL,NULL,'fa',0),('122611202',0,0,'Abdul_Samad_Ghafouri','0','none','none','none','home',NULL,'none',0,'Active',1,'1','1794689437','f','0','0','none','103','1794601314','1','1','a792dcdf109b','0','0','0','0','0',NULL,0,'0','1',NULL,NULL,'fa',0),('1243468387',0,0,'Dang_ng','','','','','home',NULL,'none',0,'Active',1,'4','1795296892','f','0','0','none','101','1795296892','1','1','b00a35c34a3a','0','0','0','0','0',NULL,0,'0','1',NULL,NULL,'fa',NULL),('1269820621',1,0,'amirhjilani','0','none','none','none','home',NULL,'none',0,'Active',1,'2','1794944390','f','0','0','none','101','1794944181','1','1','6e0b95a03b36','0','0','0','0','0',NULL,0,'0','1',NULL,NULL,'fa',0),('1300845306',0,0,'razer_06','0','0','0','0','home',NULL,'none',0,'Active',1,'8','1793931563','f','0','0','none','101','1793931494','1','1','1ab2ed676877','0','0','0','0','0',NULL,0,'0','1',NULL,NULL,'fa',0),('1303199037',0,0,'Hsisstd','','','','','home',NULL,'none',0,'Active',1,'3','1795264911','f','0','0','none','101','1795264911','1','1','c88ca1559e44','0','0','0','0','0',NULL,0,'0','1',NULL,NULL,'fa',NULL),('1303984893',0,0,'thearman666','','','','','home',NULL,'none',0,'Active',1,'5','1794966108','f','0','0','none','101','1794966108','1','1','0fbb4f6461ba','0','0','0','0','0',NULL,0,'0','1',NULL,NULL,'fa',0),('1331061394',0,0,'x_alireza','','','','','home',NULL,'none',0,'Active',1,'1','1794845272','f','0','0','none','101','1794844441','1','1','143694be0604','0','0','0','0','0',NULL,0,'0','1',NULL,NULL,'fa',0),('1338802086',0,0,'Niayesh_abp','','','','','home',NULL,'none',0,'Active',1,'4','1794481600','f','0','0','none','101','1794481600','1','1','ef17b07ccbb6','0','0','0','0','0',NULL,0,'0','1',NULL,NULL,'fa',0),('1341401200',0,0,'Prv_abol_0','{\"name_panel\":\"\\u062a\\u0627\\u0646\\u0644 \\/ Multi Location \\ud83c\\udde9\\ud83c\\uddea\\ud83c\\uddfa\\ud83c\\uddf8\\ud83c\\uddf9\\ud83c\\uddf7\\ud83c\\uddf3\\ud83c\\uddf1\\ud83c\\udde6\\ud83c\\uddea\"}','0','0','تانل / Multi Location 🇩🇪🇺🇸🇹🇷🇳🇱🇦🇪','home',NULL,'none',0,'Active',1,'4','1795216187','f','0','0','none','102','1794919625','1','1','47dd991cc158','0','0','0','0','0',NULL,0,'0','1',NULL,NULL,'fa',0),('1372336992',0,0,'NOT_USERNAME','','','','','home',NULL,'none',0,'Active',1,'3','1794207315','f','0','0','none','101','1794207315','1','1','4b31f10564df','0','0','0','0','0',NULL,0,'0','1',NULL,NULL,'fa',0),('1372596071',0,0,'Alirez0l','','','','','home',NULL,'none',0,'Active',1,'5','1794331619','f','0','0','none','101','1794331619','1','1','9d5a8cbe6205','0','0','0','0','0',NULL,0,'0','1',NULL,NULL,'fa',0),('137351032',0,0,'amirhosein_111','{\"name_panel\":\"\\u062a\\u0627\\u0646\\u0644 \\/ Multi Location \\ud83c\\udde9\\ud83c\\uddea\\ud83c\\uddfa\\ud83c\\uddf8\\ud83c\\uddf9\\ud83c\\uddf7\\ud83c\\uddf3\\ud83c\\uddf1\\ud83c\\udde6\\ud83c\\uddea\"}','0','0','0','home',NULL,'none',0,'Active',1,'3','1795460430','f','0','0','none','101','1794950211','1','1','de7d3cf80160','0','0','0','0','0',NULL,0,'0','1',NULL,NULL,'fa',0),('1373788892',0,0,'Mat9027','{\"name_panel\":\"\\u062a\\u0627\\u0646\\u0644 \\/ Multi Location \\ud83c\\udde9\\ud83c\\uddea\\ud83c\\uddfa\\ud83c\\uddf8\\ud83c\\uddf9\\ud83c\\uddf7\\ud83c\\uddf3\\ud83c\\uddf1\\ud83c\\udde6\\ud83c\\uddea\"}','0','0','0','home',NULL,'none',0,'Active',1,'3','1795016107','f','0','0','none','101','1793985830','1','1','37ae5357eef8','0','0','0','0','0',NULL,0,'0','1',NULL,NULL,'fa',0),('137453849',0,0,'Ahmadi876d','','','','','home',NULL,'none',0,'Active',1,'1','1794922392','f','0','0','none','101','1794921197','1','1','fa88be3a4202','0','0','0','0','0',NULL,0,'0','1',NULL,NULL,'fa',0),('139917805',0,0,'link_tik_admin','','','','','home',NULL,'none',0,'Active',1,'3','1794485058','f','0','0','none','101','1794485058','1','1','bd436833390f','0','0','0','0','0',NULL,0,'0','1',NULL,NULL,'fa',0),('1414675099',1,0,'NOT_USERNAME','','','','','none',NULL,'none',0,'Active',1,'2','1795112636','f','0','0','none','100','1795112636','1','1','6f0f7d3100c3','0','0','0','0','0',NULL,0,'0','1',NULL,NULL,'fa',0),('1442124001',1,0,'DARABESH','','','','','none',NULL,'none',0,'Active',1,'5','1794219412','f','0','437526084','none','100','1794219412','1','1','68d5266df944','0','0','0','0','0',NULL,0,'0','1',NULL,NULL,'fa',0),('145507608',1,0,'Cyber_EZ','','','','','none',NULL,'none',0,'Active',1,'2','1795090231','f','0','0','none','100','1795090231','1','1','05e11edc0529','0','0','0','0','0',NULL,0,'0','1',NULL,NULL,'fa',0),('1456554657',0,0,'NOT_USERNAME','','','','','home',NULL,'none',0,'Active',1,'6','1794247215','f','0','0','none','101','1794247215','1','1','f37750fe6d5a','0','0','0','0','0',NULL,0,'0','1',NULL,NULL,'fa',0),('1489025613',0,0,'Amir_mouhamad','','','','','home',NULL,'none',0,'Active',1,'3','1794432114','f','0','0','none','101','1794432114','1','1','08dc5fd7dcd1','0','0','0','0','0',NULL,0,'0','1',NULL,NULL,'fa',0),('149283759',0,0,'Kavehset','0','0','0','0','home',NULL,'none',0,'Active',1,'2','1795366920','f','0','0','none','101','1795366920','1','1','cd54daf93b1a','0','0','0','0','0',NULL,0,'0','1',NULL,NULL,'fa',NULL),('1511128020',0,0,'amirherobit','','','','','home',NULL,'none',0,'Active',1,'3','1794528702','f','0','0','none','101','1794528702','1','1','ef05fb947c17','0','0','0','0','0',NULL,0,'0','1',NULL,NULL,'fa',0),('1518894181',0,0,'alireza_taie','0','none','none','none','home',NULL,'none',0,'Active',1,'2','1794463577','f','0','0','none','102','1794460852','1','1','706d4119add2','0','0','0','0','0',NULL,0,'0','1',NULL,NULL,'fa',0),('16003646',1,0,'soad13_66','{\"iddeparteman\":\"1\"}','none','none','none','home',NULL,'none',0,'Active',1,'1','1795381086','f','0','0','none','102','1795015198','1','1','213a1693e813','0','0','0','0','0',NULL,0,'0','1',NULL,NULL,'fa',0),('1635249904',0,0,'Majidi08','0','0','0','0','home',NULL,'none',0,'Active',1,'2','1795201728','f','0','0','none','101','1794854426','1','1','8522a3289398','0','0','0','0','0',NULL,0,'0','1',NULL,NULL,'fa',0),('168131971',0,0,'Mahdighasemi4','{\"name_panel\":\"\\u062a\\u0627\\u0646\\u0644 \\/ Multi Location \\ud83c\\udde9\\ud83c\\uddea\\ud83c\\uddfa\\ud83c\\uddf8\\ud83c\\uddf9\\ud83c\\uddf7\\ud83c\\uddf3\\ud83c\\uddf1\\ud83c\\udde6\\ud83c\\uddea\"}','','','','home',NULL,'none',0,'Active',1,'1','1795468580','f','0','0','none','101','1794994894','1','1','f28488e6c22f','0','0','0','0','0',NULL,0,'0','1',NULL,NULL,'fa',0),('1684093811',1,0,'Mamadkh01','','','','','none',NULL,'none',0,'Active',1,'1','1795104096','f','0','0','none','100','1795104096','1','1','e3adb760f35e','0','0','0','0','0',NULL,0,'0','1',NULL,NULL,'fa',0),('1701198735',0,0,'Mohamadhhelm','{\"name_panel\":\"\\u062a\\u0627\\u0646\\u0644 \\/ Multi Location \\ud83c\\udde9\\ud83c\\uddea\\ud83c\\uddfa\\ud83c\\uddf8\\ud83c\\uddf9\\ud83c\\uddf7\\ud83c\\uddf3\\ud83c\\uddf1\\ud83c\\udde6\\ud83c\\uddea\"}','1e44','mohamadhhelm_100','','home',NULL,'none',0,'Active',1,'1','1794268093','f','0','0','none','101','1794267998','1','1','42bfa1cecee0','0','0','0','0','0',NULL,0,'0','1',NULL,NULL,'fa',0),('1746199436',0,0,'TrasherXzo','{\"name_panel\":\"\\u062a\\u0627\\u0646\\u0644 \\/ Multi Location \\ud83c\\udde9\\ud83c\\uddea\\ud83c\\uddfa\\ud83c\\uddf8\\ud83c\\uddf9\\ud83c\\uddf7\\ud83c\\uddf3\\ud83c\\uddf1\\ud83c\\udde6\\ud83c\\uddea\"}','','','','home',NULL,'none',0,'Active',1,'1','1795444602','f','0','0','none','101','1795443949','1','1','a293cfe937c2','0','0','0','0','0',NULL,0,'0','1',NULL,NULL,'fa',NULL),('1761695585',1,0,'HAMiD1D','','','','','none',NULL,'none',0,'Active',1,'1','1795084236','f','0','0','none','100','1795084236','1','1','9f8013ef2ab9','0','0','0','0','0',NULL,0,'0','1',NULL,NULL,'fa',0),('1770940240',1,0,'he_ro4','0','0','0','0','home',NULL,'none',0,'Active',1,'1','1794664901','f','0','0','none','100','1794664901','1','1','29ae4787d951','0','0','0','0','0',NULL,0,'0','1',NULL,NULL,'fa',0),('1821751777',0,0,'sahar_ansarii','{\"id_invoice\":\"e2a8251a\"}','0','0','تانل / Multi Location 🇩🇪🇺🇸🇹🇷🇳🇱🇦🇪','home',NULL,'none',0,'Active',1,'3','1795424358','f','0','0','none','102','1794042877','1','1','a87d386a4975','0','0','0','0','0',NULL,0,'0','1',NULL,NULL,'fa',0),('1823773990',1,0,'Mehdi4296','0','none','none','none','home',NULL,'none',0,'Active',1,'2','1795020636','f','0','0','none','102','1794415921','1','1','3477575278ce','0','0','0','0','0',NULL,0,'0','1',NULL,NULL,'fa',0),('1850119488',0,0,'uffendr','','','','','home',NULL,'none',0,'Active',1,'3','1794571218','f','0','0','none','101','1794571218','1','1','ada36388c7e5','0','0','0','0','0',NULL,0,'0','1',NULL,NULL,'fa',0),('1923436204',0,0,'Fallenhellierr','','','','','home',NULL,'none',0,'Active',1,'3','1794011736','f','0','0','none','101','1794011736','1','1','bd121604c948','0','0','0','0','0',NULL,0,'0','1',NULL,NULL,'fa',0),('1990366480',1,0,'Vlonevampir3','90000','575c2079','vlonevampir3_100','','get_step_payment_buy',NULL,'none',0,'Active',1,'4','1795113564','f','0','0','none','100','1793998331','1','1','f183aa59f91c','0','0','0','0','0',NULL,0,'0','1',NULL,NULL,'fa',0),('200541400',0,0,'Mahd3831','0','none','none','none','home',NULL,'none',0,'Active',1,'4','1795502924','f','0','0','none','102','1795499981','1','1','03fd1d71f42f','0','0','0','0','0',NULL,0,'0','1',NULL,NULL,'fa',NULL),('20219226',0,0,'sweeet123','','','','','home',NULL,'none',0,'Active',1,'1','1794333032','f','0','0','none','101','1794219601','1','1','280ddb1fff69','0','0','0','0','0',NULL,0,'0','1',NULL,NULL,'fa',0),('2050301585',0,0,'serrriii','','','','','home',NULL,'none',0,'Active',1,'3','1795130557','f','0','0','none','101','1795130557','1','1','2f3e1f149623','0','0','0','0','0',NULL,0,'0','1',NULL,NULL,'fa',0),('2077994041',0,0,'Ali_Sanaei_1994','0','0','0','0','home',NULL,'none',0,'Active',1,'2','1794393006','f','0','0','none','101','1794392237','1','1','94e84f3be244','0','0','0','0','0',NULL,0,'0','1',NULL,NULL,'fa',0),('2107790022',0,0,'Diaco_699','{\"name_panel\":\"\\u062a\\u0627\\u0646\\u0644 \\/ Multi Location \\ud83c\\udde9\\ud83c\\uddea\\ud83c\\uddfa\\ud83c\\uddf8\\ud83c\\uddf9\\ud83c\\uddf7\\ud83c\\uddf3\\ud83c\\uddf1\\ud83c\\udde6\\ud83c\\uddea\"}','','','','home',NULL,'none',0,'Active',1,'2','1795089757','f','1','0','none','101','1795089658','1','1','a7d4b822d572','0','0','0','0','0',NULL,0,'0','1',NULL,NULL,'fa',0),('2119000854',0,0,'OMID_G1_7','60000','1508e373','omid_g1_7_101','','home',NULL,'none',0,'Active',1,'4','1795009493','f','0','0','none','101','1795008530','1','1','e570a04bfc4e','0','0','0','0','0',NULL,0,'0','1',NULL,NULL,'fa',0),('2137536119',1,0,'ngfdhgsjki','','','','','none',NULL,'none',0,'Active',1,'1','1795203909','f','0','8461396914','none','100','1795203909','1','1','11ec5b83d04c','0','0','0','0','0',NULL,0,'0','1',NULL,NULL,'fa',0),('224466143',0,0,'A_amr79','{\"name_panel\":\"\\u062a\\u0627\\u0646\\u0644 \\/ Multi Location \\ud83c\\udde9\\ud83c\\uddea\\ud83c\\uddfa\\ud83c\\uddf8\\ud83c\\uddf9\\ud83c\\uddf7\\ud83c\\uddf3\\ud83c\\uddf1\\ud83c\\udde6\\ud83c\\uddea\"}','0','0','0','home',NULL,'none',0,'Active',1,'3','1794992820','f','1','0','none','101','1794985764','1','1','c0a5a0f44121','0','0','0','0','0',NULL,0,'0','1',NULL,NULL,'fa',0),('226531614',0,0,'itsalireza79','itsalireza79_101','none','none','تانل / Multi Location 🇩🇪🇺🇸🇹🇷🇳🇱🇦🇪','home',NULL,'none',0,'Active',1,'1','1795459053','f','0','0','none','102','1794853529','1','1','9f2899bded2c','0','0','0','0','0',NULL,0,'0','1',NULL,NULL,'fa',0),('250343779',0,0,'hamed_3304','','','','','home',NULL,'none',0,'Active',1,'3','1795196385','f','0','0','none','101','1795196385','1','1','d3667dc7733f','0','0','0','0','0',NULL,0,'0','1',NULL,NULL,'fa',0),('274700393',0,0,'mostafa_safariamiri','','','','','home',NULL,'none',0,'Active',1,'2','1795121211','f','0','0','none','101','1795121145','1','1','743370f2abe8','0','0','0','0','0',NULL,0,'0','1',NULL,NULL,'fa',0),('286009923',0,0,'EliaMhm0','{\"name_panel\":\"\\u062a\\u0627\\u0646\\u0644 \\/ Multi Location \\ud83c\\udde9\\ud83c\\uddea\\ud83c\\uddfa\\ud83c\\uddf8\\ud83c\\uddf9\\ud83c\\uddf7\\ud83c\\uddf3\\ud83c\\uddf1\\ud83c\\udde6\\ud83c\\uddea\"}','','','','home',NULL,'none',0,'Active',1,'1','1795513796','f','0','0','none','101','1795510726','1','1','afea8f5baa3d','0','0','0','0','0',NULL,0,'0','1',NULL,NULL,'fa',NULL),('300641669',0,0,'nimadryaei','{\"name_panel\":\"\\u062a\\u0627\\u0646\\u0644 \\/ Multi Location \\ud83c\\udde9\\ud83c\\uddea\\ud83c\\uddfa\\ud83c\\uddf8\\ud83c\\uddf9\\ud83c\\uddf7\\ud83c\\uddf3\\ud83c\\uddf1\\ud83c\\udde6\\ud83c\\uddea\"}','4cdf','nimadryaei_101','0','getcodesellDiscount',NULL,'none',0,'Active',1,'4','1794339948','f','0','0','none','101','1794339825','1','1','b25c285f3881','0','0','0','0','0',NULL,0,'0','1',NULL,NULL,'fa',0),('308353326',1,0,'Ramin284','58644e15','4224','ramin284_100','none','getextuserfors',NULL,'none',300000,'Active',1,'1','1794159559','f','0','0','none','100','1794144173','1','1','71daba138be0','0','0','0','0','0',NULL,0,'0','1',NULL,NULL,'fa',0),('336554836',0,0,'Rasool138221','','','','','home',NULL,'none',0,'Active',1,'3','1794832764','f','0','0','none','101','1794832764','1','1','363be6104611','0','0','0','0','0',NULL,0,'0','1',NULL,NULL,'fa',0),('374536343',0,0,'NOT_USERNAME','0','0','0','0','home',NULL,'none',0,'Active',1,'4','1794578049','f','0','0','none','101','1794578049','1','1','3687bb33b240','0','0','0','0','0',NULL,0,'0','1',NULL,NULL,'fa',0),('385738086',0,0,'Ameerem2','{\"name_panel\":\"\\u062a\\u0627\\u0646\\u0644 \\/ Multi Location \\ud83c\\udde9\\ud83c\\uddea\\ud83c\\uddfa\\ud83c\\uddf8\\ud83c\\uddf9\\ud83c\\uddf7\\ud83c\\uddf3\\ud83c\\uddf1\\ud83c\\udde6\\ud83c\\uddea\"}','0','0','0','home',NULL,'none',0,'Active',1,'3','1794952888','f','0','0','none','101','1794952888','1','1','c02fb036c93a','0','0','0','0','0',NULL,0,'0','1',NULL,NULL,'fa',0),('394025901',0,0,'fatemehyo1','','','','','home',NULL,'none',0,'Active',1,'2','1794694370','f','0','0','none','101','1794693997','1','1','096e299783f8','0','0','0','0','0',NULL,0,'0','1',NULL,NULL,'fa',0),('437526084',1,0,'HADJAMIR','{\"iddeparteman\":\"1\"}','0','0','0','home',NULL,'none',0,'Active',1,'7','1794220009','f','2','0','none','100','1794219350','1','1','f2e8b1cce3bf','0','0','0','0','0',NULL,0,'0','1',NULL,NULL,'fa',0),('444137336',0,0,'nb_npm','{\"name_panel\":\"\\u062a\\u0627\\u0646\\u0644 \\/ Multi Location \\ud83c\\udde9\\ud83c\\uddea\\ud83c\\uddfa\\ud83c\\uddf8\\ud83c\\uddf9\\ud83c\\uddf7\\ud83c\\uddf3\\ud83c\\uddf1\\ud83c\\udde6\\ud83c\\uddea\"}','','','','home',NULL,'none',0,'Active',1,'4','1795499111','f','0','0','none','101','1795499111','1','1','b0519f113c39','0','0','0','0','0',NULL,0,'0','1',NULL,NULL,'fa',NULL),('469858044',1,0,'mmdkaa','','','','','none',NULL,'none',0,'Active',1,'2','1794425809','f','0','0','none','100','1794425809','1','1','bac652c42f40','0','0','0','0','0',NULL,0,'0','1',NULL,NULL,'fa',0),('478419089',0,0,'NOT_USERNAME','{\"name_panel\":\"\\u062a\\u0627\\u0646\\u0644 \\/ Multi Location \\ud83c\\udde9\\ud83c\\uddea\\ud83c\\uddfa\\ud83c\\uddf8\\ud83c\\uddf9\\ud83c\\uddf7\\ud83c\\uddf3\\ud83c\\uddf1\\ud83c\\udde6\\ud83c\\uddea\"}','','','','home',NULL,'none',0,'Active',1,'4','1795112020','f','0','0','none','101','1795112020','1','1','c2cf3302578a','0','0','0','0','0',NULL,0,'0','1',NULL,NULL,'fa',0),('5032170747',0,0,'NOT_USERNAME','0','0','0','0','home',NULL,'none',0,'Active',1,'3','1794829506','f','0','0','none','101','1794829506','1','1','1249e650ae07','0','0','0','0','0',NULL,0,'0','1',NULL,NULL,'fa',0),('5079091635',1,0,'NOT_USERNAME','0','none','none','none','home',NULL,'none',0,'Active',1,'3','1795105662','f','0','0','none','101','1795105561','1','1','83cfe4d3579f','0','0','0','0','0',NULL,0,'0','1',NULL,NULL,'fa',0),('5102954537',0,0,'am1r_gh1','','','','','home',NULL,'none',0,'Active',1,'6','1795309771','f','0','0','none','101','1795309771','1','1','02934e65a4a2','0','0','0','0','0',NULL,0,'0','1',NULL,NULL,'fa',NULL),('5273998521',0,0,'NOT_USERNAME','','','','','home',NULL,'none',0,'Active',1,'1','1795103743','f','0','905418112','none','101','1795103575','1','1','0e7808e1c46d','0','0','0','0','0',NULL,0,'0','1',NULL,NULL,'fa',0),('5275608670',0,0,'Vggvxsfkkx','','','','','home',NULL,'none',0,'Active',1,'3','1794525995','f','0','0','none','101','1794525995','1','1','31f11d9cb193','0','0','0','0','0',NULL,0,'0','1',NULL,NULL,'fa',0),('5284200193',0,0,'Liittle_moon','liittle_moon_100','0','0','تانل / Multi Location 🇩🇪🇺🇸🇹🇷🇳🇱🇦🇪','home',NULL,'none',0,'Active',1,'2','1795272791','f','0','0','none','101','1795167158','1','1','9088aacb4d4c','0','0','0','0','0',NULL,0,'0','1',NULL,NULL,'fa',0),('531717748',1,0,'Mahi_sea','0','0','0','0','home',NULL,'none',0,'Active',1,'5','1794170322','f','0','0','none','100','1794170322','1','1','6d8b0aec0e7e','0','0','0','0','0',NULL,0,'0','1',NULL,NULL,'fa',0),('5323978016',0,0,'ali2612n','0','0','0','0','home',NULL,'none',0,'Active',1,'4','1795195276','f','0','0','none','101','1795195276','1','1','b53e3e3f9e76','0','0','0','0','0',NULL,0,'0','1',NULL,NULL,'fa',0),('5337695381',0,0,'Sayanseraj','{\"name_panel\":\"\\u062a\\u0627\\u0646\\u0644 \\/ Multi Location \\ud83c\\udde9\\ud83c\\uddea\\ud83c\\uddfa\\ud83c\\uddf8\\ud83c\\uddf9\\ud83c\\uddf7\\ud83c\\uddf3\\ud83c\\uddf1\\ud83c\\udde6\\ud83c\\uddea\"}','30db','sayanseraj_101','OFF1000_60000','payment',NULL,'none',0,'Active',1,'6','1793990963','f','0','0','none','101','1793990963','1','1','2116b3ec6606','0','0','0','0','0',NULL,0,'0','1',NULL,NULL,'fa',0),('5348466611',1,0,'NOT_USERNAME','','','','','none',NULL,'none',0,'Active',1,'1','1794734592','f','0','0','none','100','1794734592','1','1','c682418380ea','0','0','0','0','0',NULL,0,'0','1',NULL,NULL,'fa',0),('5473540670',0,0,'Mamali4335','','','','','home',NULL,'none',0,'Active',1,'2','1795112532','f','0','0','none','101','1795112469','1','1','bc62f9d67ed3','0','0','0','0','0',NULL,0,'0','1',NULL,NULL,'fa',0),('5508829069',0,0,'Jsjkslss882','0','0','0','0','home',NULL,'none',0,'Active',1,'2','1795498594','f','0','0','none','101','1794722063','1','1','1ca21ba05f37','0','0','0','0','0',NULL,0,'0','1',NULL,NULL,'fa',0),('5529528311',1,0,'mobile_fekri1402','0','0','0','0','home',NULL,'none',0,'Active',1,'5','1794556352','f','0','0','none','100','1794556352','1','1','1e265532a29a','0','0','0','0','0',NULL,0,'0','1',NULL,NULL,'fa',0),('5540578844',0,0,'NOT_USERNAME','','','','','home',NULL,'none',0,'Active',1,'2','1794269008','f','0','0','none','101','1794268908','1','1','40b0f3ff3668','0','0','0','0','0',NULL,0,'0','1',NULL,NULL,'fa',0),('5564340102',1,0,'pouya1486','','','','','none',NULL,'none',0,'Active',1,'5','1795348763','f','0','6310843907','none','100','1795348763','1','1','ba957dd822c2','0','0','0','0','0',NULL,0,'0','1',NULL,NULL,'fa',NULL),('5592540471',0,0,'NOT_USERNAME','','','','','home',NULL,'none',0,'Active',1,'1','1794440880','f','0','0','none','101','1794440489','1','1','6364a4c35040','0','0','0','0','0',NULL,0,'0','1',NULL,NULL,'fa',0),('5631735503',0,0,'Giggle_99','0','0','0','0','home',NULL,'none',0,'Active',1,'2','1794556439','f','0','0','none','101','1794556439','1','1','b15630201206','0','0','0','0','0',NULL,0,'0','1',NULL,NULL,'fa',0),('5651036112',1,0,'Sara_2_00_3','','','','','none',NULL,'none',0,'Active',1,'1','1795171277','f','0','0','none','100','1795171277','1','1','988f1e40ab42','0','0','0','0','0',NULL,0,'0','1',NULL,NULL,'fa',0),('5662238182',0,0,'haniiishw1','0','0','0','0','home',NULL,'none',0,'Active',1,'2','1794340501','f','0','0','none','101','1794330615','1','1','c9cc26cf52f6','0','0','0','0','0',NULL,0,'0','1',NULL,NULL,'fa',0),('5663305249',1,0,'azimiihamed','400000','fa58a7c7','azimiihamed_100','','home',NULL,'none',0,'Active',1,'5','1794315875','f','0','0','none','100','1794315875','1','1','cdce9fbd3b81','0','0','0','0','0',NULL,0,'0','1',NULL,NULL,'fa',0),('5733127885',0,0,'mrmakaniii','0','0','0','0','home',NULL,'none',0,'Active',1,'2','1794046897','f','0','0','none','101','1794046807','1','1','8d267e8cdec3','0','0','0','0','0',NULL,0,'0','1',NULL,NULL,'fa',0),('5735596122',0,0,'TRXOGRL','','','','','home',NULL,'none',0,'Active',1,'3','1795110724','f','0','0','none','101','1795110724','1','1','8fc38c1affb4','0','0','0','0','0',NULL,0,'0','1',NULL,NULL,'fa',0),('5737414011',1,0,'imnotarsalan','666f1e39f4','0','0','0','home',NULL,'none',0,'Active',1,'13','1795466736','f','1','0','none','100','1794312662','1','1','a91519970b71','0','0','0','0','0',NULL,0,'0','1',NULL,NULL,'fa',0),('57489273',0,0,'neda_n6370','0','0','0','0','home',NULL,'none',0,'Active',1,'4','1794086669','f','0','0','none','101','1794086669','1','1','5e322ffba9aa','0','0','0','0','0',NULL,0,'0','1',NULL,NULL,'fa',0),('5792887709',1,0,'saj_8878','','','','','none',NULL,'none',0,'Active',1,'1','1795117129','f','0','0','none','100','1795117129','1','1','e5c102abd8ca','0','0','0','0','0',NULL,0,'0','1',NULL,NULL,'fa',0),('5816228486',1,0,'pariyasolati','{\"name_panel\":\"\\u062a\\u0627\\u0646\\u0644 \\/ Multi Location \\ud83c\\udde9\\ud83c\\uddea\\ud83c\\uddfa\\ud83c\\uddf8\\ud83c\\uddf9\\ud83c\\uddf7\\ud83c\\uddf3\\ud83c\\uddf1\\ud83c\\udde6\\ud83c\\uddea\"}','','','','none',NULL,'none',0,'Active',1,'1','1794341859','f','0','0','none','100','1794341859','1','1','ed86054724af','0','0','0','0','0',NULL,0,'0','1',NULL,NULL,'fa',0),('5832546052',1,0,'imarsalan1','0','0','0','0','home',NULL,'none',0,'Active',1,'1','1795078815','f','0','5737414011','none','100','1794128616','1','1','b9b9b2337af4','0','0','0','0','0',NULL,0,'0','1',NULL,NULL,'fa',0),('5874038746',1,0,'Mmd1_1','0','none','none','none','home',NULL,'none',0,'Active',1,'2','1795378296','f','0','0','none','101','1795378168','1','1','fa01752b6d68','0','0','0','0','0',NULL,0,'0','1',NULL,NULL,'fa',NULL),('5904411246',0,0,'NOT_USERNAME','','','','','home',NULL,'none',0,'Active',1,'1','1795082995','f','0','0','none','101','1795082931','1','1','ce4c518288e1','0','0','0','0','0',NULL,0,'0','1',NULL,NULL,'fa',0),('5914279639',0,0,'SALehchp','','','','','home',NULL,'none',0,'Active',1,'5','1795472677','f','0','0','none','101','1795472677','1','1','2d2dbe00e667','0','0','0','0','0',NULL,0,'0','1',NULL,NULL,'fa',NULL),('5918333417',1,0,'rezaalizadeh190','','','','','none',NULL,'none',0,'Active',1,'1','1794220950','f','0','6839627993','none','100','1794220950','1','1','a15ee6de06d6','0','0','0','0','0',NULL,0,'0','1',NULL,NULL,'fa',0),('592390113',1,0,'MOHAMROOS','','','','','none',NULL,'none',0,'Active',1,'2','1795308913','f','0','0','none','100','1795308913','1','1','1c1da1d082c3','0','0','0','0','0',NULL,0,'0','1',NULL,NULL,'fa',NULL),('5931526582',0,0,'yasin1998m','','','','','home',NULL,'none',0,'Active',1,'3','1794270261','f','0','0','none','101','1794270261','1','1','73c87bcc6b0f','0','0','0','0','0',NULL,0,'0','1',NULL,NULL,'fa',0),('594498879',0,0,'NOT_USERNAME','','','','','home',NULL,'none',0,'Active',1,'4','1794597149','f','0','0','none','101','1794597066','1','1','f30e15d9bb44','0','0','0','0','0',NULL,0,'0','1',NULL,NULL,'fa',0),('5961402040',0,0,'tanazfh7','','','','','home',NULL,'none',0,'Active',1,'1','1794580921','f','1','0','none','101','1794468195','1','1','65e08865d870','0','0','0','0','0',NULL,0,'0','1',NULL,NULL,'fa',0),('598250338',0,0,'ashkan_2299','','','','','home',NULL,'none',0,'Active',1,'3','1795122632','f','0','0','none','101','1795122331','1','1','54e70779baf8','0','0','0','0','0',NULL,0,'0','1',NULL,NULL,'fa',0),('6029285046',1,0,'tiresalemanager','0','none','none','none','home',NULL,'none',0,'Active',1,'3','1794392450','f','0','0','none','101','1794392237','1','1','9011bfeb8f2b','0','0','0','0','0',NULL,0,'0','1',NULL,NULL,'fa',0),('6059461568',1,0,'roz_vn','','','','','none',NULL,'none',0,'Active',1,'2','1795446263','f','0','0','none','100','1795446263','1','1','4268a1ee6c02','0','0','0','0','0',NULL,0,'0','1',NULL,NULL,'fa',NULL),('6060557312',1,0,'Pep_W','','','','','none',NULL,'none',0,'Active',1,'4','1795084880','f','0','9111421002','none','100','1795084880','1','1','491c4c7d6626','0','0','0','0','0',NULL,0,'0','1',NULL,NULL,'fa',0),('6084332175',0,0,'O78980','','','','','home',NULL,'none',0,'Active',1,'3','1795459195','f','0','0','none','101','1795459195','1','1','2afbc244ac29','0','0','0','0','0',NULL,0,'0','1',NULL,NULL,'fa',NULL),('609951129',0,0,'Kenzo_hmd','','','','','home',NULL,'none',0,'Active',1,'4','1794081480','f','0','0','none','101','1794081480','1','1','8f1c5802f161','0','0','0','0','0',NULL,0,'0','1',NULL,NULL,'fa',0),('6195761783',0,0,'ArsalanVpn_support','a13ad156','666f1e39f4','0','0','home',NULL,'none',0,'Active',1,'1','1795511004','f','1','0','none','102','1793921631','1','1','699bb057e23c','0','0','0','0','0',NULL,0,'0','1',NULL,NULL,'fa',0),('6209586244',1,0,'tannaazfh','','','','','none',NULL,'none',0,'Active',1,'3','1794580871','f','0','5961402040','none','100','1794580871','1','1','419b31011a4c','0','0','0','0','0',NULL,0,'0','1',NULL,NULL,'fa',0),('6211689707',1,0,'MoonsMistress','','','','','none',NULL,'none',0,'Active',1,'1','1794314247','f','0','0','none','100','1794314247','1','1','348e111f9745','0','0','0','0','0',NULL,0,'0','1',NULL,NULL,'fa',0),('6220887136',0,0,'Time_rull','0','0','0','0','home',NULL,'none',0,'Active',1,'1','1794853668','f','0','0','none','101','1794853559','1','1','42a3737ad476','0','0','0','0','0',NULL,0,'0','1',NULL,NULL,'fa',0),('6233974441',0,0,'NOT_USERNAME','{\"name_panel\":\"\\u062a\\u0627\\u0646\\u0644 \\/ Multi Location \\ud83c\\udde9\\ud83c\\uddea\\ud83c\\uddfa\\ud83c\\uddf8\\ud83c\\uddf9\\ud83c\\uddf7\\ud83c\\uddf3\\ud83c\\uddf1\\ud83c\\udde6\\ud83c\\uddea\"}','0','0','0','home',NULL,'none',0,'Active',1,'1','1794686473','f','0','0','none','101','1794226791','1','1','0c46cc288d9d','0','0','0','0','0',NULL,0,'0','1',NULL,NULL,'fa',0),('6247785679',0,0,'NOT_USERNAME','0','none','none','none','home',NULL,'none',0,'Active',1,'2','1795299123','f','0','0','none','102','1795298838','1','1','59a135df19b4','0','0','0','0','0',NULL,0,'0','1',NULL,NULL,'fa',NULL),('6261067701',0,0,'NOT_USERNAME','','','','','home',NULL,'none',0,'Active',1,'2','1794854457','f','0','0','none','101','1794854371','1','1','24d83c7ddef5','0','0','0','0','0',NULL,0,'0','1',NULL,NULL,'fa',0),('6275901229',0,0,'mmd_tmo','','','','','home',NULL,'none',0,'Active',1,'1','1794485024','f','0','0','none','101','1794482251','1','1','f8852eefd5f0','0','0','0','0','0',NULL,0,'0','1',NULL,NULL,'fa',0),('6303855496',0,0,'Ayhan_abdolahzade','0','0','0','0','home',NULL,'none',0,'Active',1,'1','1794502751','f','0','0','none','101','1794501849','1','1','275d3dc4b58f','0','0','0','0','0',NULL,0,'0','1',NULL,NULL,'fa',0),('6310843907',0,0,'P0uya_07','0','0','0','0','home',NULL,'none',0,'Active',1,'5','1795348831','f','1','0','none','101','1795347620','1','1','3fd9a215fa10','0','0','0','0','0',NULL,0,'0','1',NULL,NULL,'fa',NULL),('632751460',0,0,'mhyd13','','','','','home',NULL,'none',0,'Active',1,'3','1794398953','f','0','0','none','101','1794398953','1','1','69d73510fb37','0','0','0','0','0',NULL,0,'0','1',NULL,NULL,'fa',0),('6337963660',1,0,'NOT_USERNAME','','','','','none',NULL,'none',0,'Active',1,'1','1795458789','f','0','0','none','100','1795094908','1','1','896069cd6a6e','0','0','0','0','0',NULL,0,'0','1',NULL,NULL,'fa',0),('6343620816',1,0,'ChromeHeartBoy','','','','','home',NULL,'none',20000,'Active',1,'4','1793928953','f','0','6195761783','none','100','1793928874','1','1','9dd7f38cc484','0','0','0','0','0',NULL,0,'0','1',NULL,NULL,'fa',0),('6362110902',0,0,'Wnwbsnkddkfn','{\"name_panel\":\"\\u062a\\u0627\\u0646\\u0644 \\/ Multi Location \\ud83c\\udde9\\ud83c\\uddea\\ud83c\\uddfa\\ud83c\\uddf8\\ud83c\\uddf9\\ud83c\\uddf7\\ud83c\\uddf3\\ud83c\\uddf1\\ud83c\\udde6\\ud83c\\uddea\"}','','','','home',NULL,'none',0,'Active',1,'5','1795116840','f','0','0','none','101','1795116840','1','1','cbd752221ebb','0','0','0','0','0',NULL,0,'0','1',NULL,NULL,'fa',0),('6371792441',0,0,'Speed13129','0','0','0','0','home',NULL,'none',0,'Active',1,'2','1794242981','f','0','0','none','101','1794242981','1','1','2da7634132cc','0','0','0','0','0',NULL,0,'0','1',NULL,NULL,'fa',0),('6375628544',0,0,'Samap08','','','','','home',NULL,'none',0,'Active',1,'3','1794516539','f','0','0','none','101','1794516539','1','1','e1e864b37759','0','0','0','0','0',NULL,0,'0','1',NULL,NULL,'fa',0),('64003076',0,0,'NOT_USERNAME','8359569_unknown_101','0','0','تانل / Multi Location 🇩🇪🇺🇸🇹🇷🇳🇱🇦🇪','home',NULL,'none',0,'Active',1,'3','1795255408','f','0','0','none','102','1795081781','1','1','639ec0e06e70','0','0','0','0','0',NULL,0,'0','1',NULL,NULL,'fa',0),('6460179230',1,0,'ali_ul4','{\"name_panel\":\"\\u062a\\u0627\\u0646\\u0644 \\/ Multi Location \\ud83c\\udde9\\ud83c\\uddea\\ud83c\\uddfa\\ud83c\\uddf8\\ud83c\\uddf9\\ud83c\\uddf7\\ud83c\\uddf3\\ud83c\\uddf1\\ud83c\\udde6\\ud83c\\uddea\"}','1e44','ali_ul4_100','0','payment',NULL,'none',0,'Active',1,'7','1794050750','f','0','0','none','100','1793950822','1','1','004b7f0973c9','0','0','0','0','0',NULL,0,'0','1',NULL,NULL,'fa',0),('6479913363',1,0,'Elmanabed','','','','','none',NULL,'none',0,'Active',1,'5','1794599289','f','0','1107965762','none','100','1794599289','1','1','53890758d746','0','0','0','0','0',NULL,0,'0','1',NULL,NULL,'fa',0),('6514720434',0,0,'missavar1378','0','0','0','0','home',NULL,'none',0,'Active',1,'1','1795014690','f','0','0','none','101','1795010606','1','1','a934c9375b71','0','0','0','0','0',NULL,0,'0','1',NULL,NULL,'fa',0),('6529357237',1,0,'NOT_USERNAME','{\"name_panel\":\"\\u062a\\u0627\\u0646\\u0644 \\/ Multi Location \\ud83c\\udde9\\ud83c\\uddea\\ud83c\\uddfa\\ud83c\\uddf8\\ud83c\\uddf9\\ud83c\\uddf7\\ud83c\\uddf3\\ud83c\\uddf1\\ud83c\\udde6\\ud83c\\uddea\"}','','','','none',NULL,'none',0,'Active',1,'3','1795107616','f','0','0','none','100','1795107616','1','1','8a867f86236e','0','0','0','0','0',NULL,0,'0','1',NULL,NULL,'fa',0),('6573385768',0,0,'Alireza_9696','','','','','home',NULL,'none',0,'Active',1,'3','1794855428','f','0','0','none','101','1794855428','1','1','739d589639ef','0','0','0','0','0',NULL,0,'0','1',NULL,NULL,'fa',0),('6583248745',0,0,'NOT_USERNAME','','','','','home',NULL,'none',0,'Active',1,'1','1795120765','f','0','0','none','101','1795089769','1','1','479c28bf518d','0','0','0','0','0',NULL,0,'0','1',NULL,NULL,'fa',0),('6584715462',0,0,'Samansaliar','{\"name_panel\":\"\\u062a\\u0627\\u0646\\u0644 \\/ Multi Location \\ud83c\\udde9\\ud83c\\uddea\\ud83c\\uddfa\\ud83c\\uddf8\\ud83c\\uddf9\\ud83c\\uddf7\\ud83c\\uddf3\\ud83c\\uddf1\\ud83c\\udde6\\ud83c\\uddea\"}','','','','home',NULL,'none',0,'Active',1,'5','1795466103','f','0','0','none','101','1795466103','1','1','797476a98078','0','0','0','0','0',NULL,0,'0','1',NULL,NULL,'fa',NULL),('6596163039',0,0,'Gooooloi','{\"name_panel\":\"\\u062a\\u0627\\u0646\\u0644 \\/ Multi Location \\ud83c\\udde9\\ud83c\\uddea\\ud83c\\uddfa\\ud83c\\uddf8\\ud83c\\uddf9\\ud83c\\uddf7\\ud83c\\uddf3\\ud83c\\uddf1\\ud83c\\udde6\\ud83c\\uddea\"}','','','','home',NULL,'none',0,'Active',1,'2','1794910304','f','0','0','none','101','1794897406','1','1','014b30a72861','0','0','0','0','0',NULL,0,'0','1',NULL,NULL,'fa',0),('6604650084',0,0,'UsAzadi','','','','','home',NULL,'none',0,'Active',1,'3','1794216110','f','0','0','none','101','1794216110','1','1','4b2938644c4a','0','0','0','0','0',NULL,0,'0','1',NULL,NULL,'fa',0),('6614552827',0,0,'kianaaghy','0','0','0','0','home',NULL,'none',0,'Active',1,'6','1794527160','f','0','0','none','101','1794527160','1','1','99b8b0062273','0','0','0','0','0',NULL,0,'0','1',NULL,NULL,'fa',0),('6630631208',0,0,'som1449j','','','','','home',NULL,'none',0,'Active',1,'3','1794333066','f','0','0','none','101','1794333066','1','1','597ef6dd574b','0','0','0','0','0',NULL,0,'0','1',NULL,NULL,'fa',0),('6637312092',0,0,'MahanGUTS','','','','','home',NULL,'none',0,'Active',1,'3','1795104136','f','0','0','none','101','1795104136','1','1','81c74f8476ee','0','0','0','0','0',NULL,0,'0','1',NULL,NULL,'fa',0),('6655171033',0,0,'NOT_USERNAME','0','0','0','0','home',NULL,'none',0,'Active',1,'2','1794631411','f','0','0','none','101','1794424020','1','1','aaea07436cec','0','0','0','0','0',NULL,0,'0','1',NULL,NULL,'fa',0),('6656058431',0,0,'Sina7784','','','','','home',NULL,'none',0,'Active',1,'3','1794858074','f','0','0','none','101','1794858074','1','1','c399cff5c380','0','0','0','0','0',NULL,0,'0','1',NULL,NULL,'fa',0),('6672213784',1,0,'NOT_USERNAME','0','none','none','none','home',NULL,'none',0,'Active',1,'3','1794932600','f','0','0','none','101','1794932321','1','1','91ef3013aea8','0','0','0','0','0',NULL,0,'0','1',NULL,NULL,'fa',0),('6676626748',0,0,'NOT_USERNAME','','','','','home',NULL,'none',0,'Active',1,'1','1795311997','f','0','0','none','101','1794502322','1','1','6fa2c6d598fa','0','0','0','0','0',NULL,0,'0','1',NULL,NULL,'fa',0),('6687742747',1,0,'Hasanshnv','0','0','0','0','home',NULL,'none',0,'Active',1,'5','1795028590','f','2','0','none','100','1795028287','1','1','117859782fc6','0','0','0','0','0',NULL,0,'0','1',NULL,NULL,'fa',0),('6688555667',1,0,'its_sogandw','','','','','none',NULL,'none',0,'Active',1,'1','1795348552','f','0','0','none','100','1795348552','1','1','3dbefba09014','0','0','0','0','0',NULL,0,'0','1',NULL,NULL,'fa',NULL),('6806290385',1,0,'Porn_XP','','','','','none',NULL,'none',0,'Active',1,'3','1795084263','f','0','9111421002','none','100','1795084263','1','1','3b9326b22ba4','0','0','0','0','0',NULL,0,'0','1',NULL,NULL,'fa',0),('6810117756',0,0,'Kiarash025','','','','','home',NULL,'none',0,'Active',1,'4','1794444425','f','0','0','none','101','1794444425','1','1','d2dab19296b8','0','0','0','0','0',NULL,0,'0','1',NULL,NULL,'fa',0),('6821825477',0,0,'im_021kid','','','','','home',NULL,'none',0,'Active',1,'3','1794059063','f','0','0','none','101','1794059063','1','1','751fc91bb94d','0','0','0','0','0',NULL,0,'0','1',NULL,NULL,'fa',0),('6822941594',0,0,'NOT_USERNAME','','','','','home',NULL,'none',0,'Active',1,'3','1794955354','f','0','0','none','101','1794955354','1','1','bf3d24280d3a','0','0','0','0','0',NULL,0,'0','1',NULL,NULL,'fa',0),('6835550299',1,0,'NOT_USERNAME','','','','','none',NULL,'none',0,'Active',1,'1','1794390379','f','0','0','none','100','1794390378','1','1','ff67e87e2438','0','0','0','0','0',NULL,0,'0','1',NULL,NULL,'fa',0),('6839627993',0,0,'Ygvfvd','120000','f7e0d603','ygvfvd_101','تانل / Multi Location 🇩🇪🇺🇸🇹🇷🇳🇱🇦🇪','home',NULL,'none',0,'Active',1,'10','1794220996','f','3','0','none','101','1794220579','1','1','f5736e399a99','0','0','0','0','0',NULL,0,'0','1',NULL,NULL,'fa',0),('6874513635',1,0,'NOT_USERNAME','','','','','none',NULL,'none',0,'Active',1,'1','1794599327','f','0','1107965762','none','100','1794599327','1','1','39c2b1334042','0','0','0','0','0',NULL,0,'0','1',NULL,NULL,'fa',0),('6910589784',1,0,'shahvar_disel','','','','','none',NULL,'none',0,'Active',1,'1','1794063673','f','0','0','none','100','1794063673','1','1','24401f31a9d4','0','0','0','0','0',NULL,0,'0','1',NULL,NULL,'fa',0),('6933451533',1,0,'VTHREEORG','{\"name_panel\":\"\\u062a\\u0627\\u0646\\u0644 \\/ Multi Location \\ud83c\\udde9\\ud83c\\uddea\\ud83c\\uddfa\\ud83c\\uddf8\\ud83c\\uddf9\\ud83c\\uddf7\\ud83c\\uddf3\\ud83c\\uddf1\\ud83c\\udde6\\ud83c\\uddea\"}','0','0','0','home',NULL,'none',0,'Active',1,'4','1795053851','f','3','0','none','100','1794930058','1','1','6cd39a176969','0','0','0','0','0',NULL,0,'0','1',NULL,NULL,'fa',0),('6940389140',1,0,'Aliparja','','','','','none',NULL,'none',0,'Active',1,'2','1794556388','f','0','0','none','100','1794556388','1','1','ef7957e090b3','0','0','0','0','0',NULL,0,'0','1',NULL,NULL,'fa',0),('6992724578',0,0,'ho3ein206','','','','','home',NULL,'none',0,'Active',1,'5','1795085298','f','0','0','none','101','1795085298','1','1','438d37ed28da','0','0','0','0','0',NULL,0,'0','1',NULL,NULL,'fa',0),('7041726656',1,0,'ALIREZA975a','','','','','none',NULL,'none',0,'Active',1,'5','1795255457','f','0','7359399099','none','100','1795255457','1','1','8bd59d62068d','0','0','0','0','0',NULL,0,'0','1',NULL,NULL,'fa',NULL),('7082580298',0,0,'Amirali064','','','','','home',NULL,'none',0,'Active',1,'4','1794249817','f','0','0','none','101','1794199752','1','1','066630d94dc0','0','0','0','0','0',NULL,0,'0','1',NULL,NULL,'fa',0),('7148309271',1,0,'Xdgfdgg','','','','','none',NULL,'none',0,'Active',1,'1','1795112533','f','0','0','none','100','1795112533','1','1','a9235e0d5cdc','0','0','0','0','0',NULL,0,'0','1',NULL,NULL,'fa',0),('718989369',0,0,'NOT_USERNAME','','','','','home',NULL,'none',0,'Active',1,'3','1794484791','f','0','0','none','101','1794484791','1','1','2c3f3bc59170','0','0','0','0','0',NULL,0,'0','1',NULL,NULL,'fa',0),('7196566152',1,0,'NOT_USERNAME','','','','','none',NULL,'none',0,'Active',1,'2','1795103746','f','0','905418112','none','100','1795103672','1','1','a0feea5e12bd','0','0','0','0','0',NULL,0,'0','1',NULL,NULL,'fa',0),('7211487913',1,0,'G4L0X5','','','','','none',NULL,'none',0,'Active',1,'1','1794930385','f','0','6933451533','none','100','1794930385','1','1','d20fefb41290','0','0','0','0','0',NULL,0,'0','1',NULL,NULL,'fa',0),('7250499876',1,0,'Mn410','0','none','none','none','home',NULL,'none',0,'Active',1,'2','1795023729','f','0','0','none','101','1795023553','1','1','30f0d5dd7c42','0','0','0','0','0',NULL,0,'0','1',NULL,NULL,'fa',0),('7265313556',0,0,'NOT_USERNAME','','','','','home',NULL,'none',0,'Active',1,'3','1795100859','f','0','0','none','101','1795100859','1','1','c2958439d0da','0','0','0','0','0',NULL,0,'0','1',NULL,NULL,'fa',0),('7267614146',0,0,'heliiaaaaam','','','','','home',NULL,'none',0,'Active',1,'1','1795178214','f','0','0','none','101','1795115932','1','1','f81a133d0baa','0','0','0','0','0',NULL,0,'0','1',NULL,NULL,'fa',0),('7314497350',1,0,'Ksojsb','0','0','0','0','home',NULL,'none',0,'Active',1,'4','1794984895','f','0','8530204410','none','100','1794984554','1','1','f34cba5cebe9','0','0','0','0','0',NULL,0,'0','1',NULL,NULL,'fa',0),('7317084330',0,0,'Saeery','','','','','home',NULL,'none',0,'Active',1,'2','1794393431','f','0','0','none','101','1794310949','1','1','06dff587934b','0','0','0','0','0',NULL,0,'0','1',NULL,NULL,'fa',0),('7327953871',0,0,'Hamidab3','0','0','0','0','home',NULL,'none',0,'Active',1,'1','1794577186','f','0','0','none','101','1794576661','1','1','13f9a90463c5','0','0','0','0','0',NULL,0,'0','1',NULL,NULL,'fa',0),('7328560291',0,0,'alireza_hhhhh','','','','','home',NULL,'none',0,'Active',1,'3','1794845295','f','0','0','none','101','1794845295','1','1','3bad07593acf','0','0','0','0','0',NULL,0,'0','1',NULL,NULL,'fa',0),('7359399099',0,0,'NOT_USERNAME','','','','','home',NULL,'none',0,'Active',1,'1','1795255662','f','1','0','none','101','1795254844','1','1','47cc6b36f475','0','0','0','0','0',NULL,0,'0','1',NULL,NULL,'fa',NULL),('7373195056',0,0,'Xebkll','{\"name_panel\":\"\\u062a\\u0627\\u0646\\u0644 \\/ Multi Location \\ud83c\\udde9\\ud83c\\uddea\\ud83c\\uddfa\\ud83c\\uddf8\\ud83c\\uddf9\\ud83c\\uddf7\\ud83c\\uddf3\\ud83c\\uddf1\\ud83c\\udde6\\ud83c\\uddea\"}','','','','home',NULL,'none',0,'Active',1,'1','1795356378','f','0','0','none','101','1795090726','1','1','b98601bbfb39','0','0','0','0','0',NULL,0,'0','1',NULL,NULL,'fa',0),('7408271775',0,0,'soogggi','{\"name_panel\":\"\\u062a\\u0627\\u0646\\u0644 \\/ Multi Location \\ud83c\\udde9\\ud83c\\uddea\\ud83c\\uddfa\\ud83c\\uddf8\\ud83c\\uddf9\\ud83c\\uddf7\\ud83c\\uddf3\\ud83c\\uddf1\\ud83c\\udde6\\ud83c\\uddea\"}','30db','soogggi_101','0','payment',NULL,'none',0,'Active',1,'2','1795382995','f','0','0','none','101','1795382806','1','1','b507fe896c03','0','0','0','0','0',NULL,0,'0','1',NULL,NULL,'fa',NULL),('7420032028',0,0,'ela_emi','120000','b676b8d6','7592249_ela_emi_101','0','home',NULL,'none',0,'Active',1,'6','1794259093','f','0','0','none','101','1794258830','1','1','cbb742c32e82','0','0','0','0','0',NULL,0,'0','1',NULL,NULL,'fa',0),('7430205029',0,0,'ihwna1387','','','','','home',NULL,'none',0,'Active',1,'2','1795474609','f','0','0','none','101','1795474103','1','1','d549d3483c8a','0','0','0','0','0',NULL,0,'0','1',NULL,NULL,'fa',NULL),('7454979493',0,0,'NOT_USERNAME','0','none','none','تانل / Multi Location 🇩🇪🇺🇸🇹🇷🇳🇱🇦🇪','home',NULL,'none',0,'Active',1,'4','1795508012','f','0','0','none','102','1795097243','1','1','c11722ce2f28','0','0','0','0','0',NULL,0,'0','1',NULL,NULL,'fa',0),('7494737463',0,0,'NOT_USERNAME','','','','','home',NULL,'none',0,'Active',1,'6','1794599193','f','0','1107965762','none','101','1794599193','1','1','304a69ce2f71','0','0','0','0','0',NULL,0,'0','1',NULL,NULL,'fa',0),('7529982582',0,0,'mhdniz','{\"name_panel\":\"\\u062a\\u0627\\u0646\\u0644 \\/ Multi Location \\ud83c\\udde9\\ud83c\\uddea\\ud83c\\uddfa\\ud83c\\uddf8\\ud83c\\uddf9\\ud83c\\uddf7\\ud83c\\uddf3\\ud83c\\uddf1\\ud83c\\udde6\\ud83c\\uddea\"}','','','','home',NULL,'none',0,'Active',1,'4','1795207722','f','0','0','none','101','1795207722','1','1','0173e1a5ce96','0','0','0','0','0',NULL,0,'0','1',NULL,NULL,'fa',0),('755899288',1,0,'Ali_soltani_10','{\"name_panel\":\"\\u062a\\u0627\\u0646\\u0644 \\/ Multi Location \\ud83c\\udde9\\ud83c\\uddea\\ud83c\\uddfa\\ud83c\\uddf8\\ud83c\\uddf9\\ud83c\\uddf7\\ud83c\\uddf3\\ud83c\\uddf1\\ud83c\\udde6\\ud83c\\uddea\"}','0','0','0','home',NULL,'none',0,'Active',1,'4','1794518667','f','0','0','none','100','1794518667','1','1','457f06525c48','0','0','0','0','0',NULL,0,'0','1',NULL,NULL,'fa',0),('75617301',1,0,'alikh0078','','','','','none',NULL,'none',0,'Active',1,'1','1795263460','f','0','0','none','100','1795263460','1','1','1f70bf3c994b','0','0','0','0','0',NULL,0,'0','1',NULL,NULL,'fa',NULL),('7683225799',0,0,'NOT_USERNAME','','','','','home',NULL,'none',0,'Active',1,'3','1795120782','f','0','0','none','101','1795120782','1','1','95c71874fd79','0','0','0','0','0',NULL,0,'0','1',NULL,NULL,'fa',0),('7683918604',0,0,'Iliyam_2006','','','','','home',NULL,'none',0,'Active',1,'3','1795514027','f','0','0','none','101','1795514027','1','1','1be672422086','0','0','0','0','0',NULL,0,'0','1',NULL,NULL,'fa',NULL),('7693616714',0,0,'Bshmmt1','','','','','home',NULL,'none',0,'Active',1,'3','1794482690','f','0','0','none','101','1794482690','1','1','3a4de974abd8','0','0','0','0','0',NULL,0,'0','1',NULL,NULL,'fa',0),('7711741313',1,0,'NOT_USERNAME','','','','','none',NULL,'none',0,'Active',1,'5','1795028558','f','0','6687742747','none','100','1795028558','1','1','1bc94ded32f4','0','0','0','0','0',NULL,0,'0','1',NULL,NULL,'fa',0),('7738070921',1,0,'mahdi_engineering','','','','','none',NULL,'none',0,'Active',1,'3','1794556419','f','0','0','none','100','1794556419','1','1','8b411dd72b5d','0','0','0','0','0',NULL,0,'0','1',NULL,NULL,'fa',0),('7739495732',1,0,'massoum_hz','0','0','0','0','home',NULL,'none',0,'Active',1,'2','1794311001','f','0','0','none','100','1794311001','1','1','3e38515bc209','0','0','0','0','0',NULL,0,'0','1',NULL,NULL,'fa',0),('7741658438',1,0,'Sarar1391','','','','','none',NULL,'none',0,'Active',1,'2','1794984653','f','0','8530204410','none','100','1794984653','1','1','704d8e39d5eb','0','0','0','0','0',NULL,0,'0','1',NULL,NULL,'fa',0),('7770217417',0,0,'iitwentyeightii','0','0','0','0','home',NULL,'none',0,'Active',1,'2','1794992986','f','0','0','none','101','1794045970','1','1','60dc357303dc','0','0','0','0','0',NULL,0,'0','1',NULL,NULL,'fa',0),('777466320',0,0,'Still_Morza','{\"name_panel\":\"\\u062a\\u0627\\u0646\\u0644 \\/ Multi Location \\ud83c\\udde9\\ud83c\\uddea\\ud83c\\uddfa\\ud83c\\uddf8\\ud83c\\uddf9\\ud83c\\uddf7\\ud83c\\uddf3\\ud83c\\uddf1\\ud83c\\udde6\\ud83c\\uddea\"}','0','0','0','home',NULL,'none',0,'Active',1,'1','1794486022','f','0','0','none','101','1794313385','1','1','4ebf68f5d1f4','0','0','0','0','0',NULL,0,'0','1',NULL,NULL,'fa',0),('7805323518',1,0,'Elina_hmz','0','none','none','none','home',NULL,'none',0,'Active',1,'2','1795289186','f','0','0','none','101','1794674372','1','1','83079059a424','0','0','0','0','0',NULL,0,'0','1',NULL,NULL,'fa',0),('7816794256',0,0,'artuiyi','0','0','0','0','home',NULL,'none',0,'Active',1,'1','1795460175','f','0','0','none','101','1795457910','1','1','78e6e35592cc','0','0','0','0','0',NULL,0,'0','1',NULL,NULL,'fa',NULL),('78382456',1,0,'MmAaRrAaLl','0','none','none','none','home',NULL,'none',0,'Active',1,'5','1795370052','f','0','0','none','101','1795369776','1','1','d97a3837177a','0','0','0','0','0',NULL,0,'0','1',NULL,NULL,'fa',NULL),('7855051134',1,0,'sadhamed','','','','','none',NULL,'none',0,'Active',1,'2','1795075044','f','0','0','none','100','1795075044','1','1','0a6773aed455','0','0','0','0','0',NULL,0,'0','1',NULL,NULL,'fa',0),('7889982255',0,0,'NOT_USERNAME','0','none','none','none','home',NULL,'none',0,'Active',1,'3','1795163759','f','0','0','none','102','1795158534','1','1','e17042b596bc','0','0','0','0','0',NULL,0,'0','1',NULL,NULL,'fa',0),('7907422124',0,0,'NOT_USERNAME','','','','','home',NULL,'none',0,'Active',1,'7','1794756478','f','0','8248719267','none','101','1794756478','1','1','a8693803c4d6','0','0','0','0','0',NULL,0,'0','1',NULL,NULL,'fa',0),('7961825893',0,0,'Na_k0012','0','0','0','0','home',NULL,'none',0,'Active',1,'3','1794224731','f','0','0','none','101','1794224731','1','1','dedc8a92995c','0','0','0','0','0',NULL,0,'0','1',NULL,NULL,'fa',0),('7991756890',0,0,'Mohamad8_8big','0','0','0','0','home',NULL,'none',0,'Active',1,'1','1795117749','f','0','0','none','101','1795117676','1','1','84d3c4ce5e91','0','0','0','0','0',NULL,0,'0','1',NULL,NULL,'fa',0),('8005131494',0,0,'itsftme_es','','','','','home',NULL,'none',0,'Active',1,'1','1795478663','f','0','0','none','101','1794211845','1','1','c745a602c890','0','0','0','0','0',NULL,0,'0','1',NULL,NULL,'fa',0),('8007211615',0,0,'Malekk_786','','','','','home',NULL,'none',0,'Active',1,'3','1794472386','f','0','0','none','101','1794472386','1','1','afc82f5cc8df','0','0','0','0','0',NULL,0,'0','1',NULL,NULL,'fa',0),('8013728534',0,0,'M8j9_0','120000','5e14b561','m8j9_0_101','0','home',NULL,'none',0,'Active',1,'1','1794417560','f','0','0','none','101','1793964794','1','1','3e3b6fcf9ed0','0','0','0','0','0',NULL,0,'0','1',NULL,NULL,'fa',0),('8025264080',1,0,'admiinrf','0','0','0','0','home',NULL,'none',0,'Active',1,'3','1793981325','f','0','0','none','100','1793981325','1','1','b2a126fc74ba','0','0','0','0','0',NULL,0,'0','1',NULL,NULL,'fa',0),('802628433',1,0,'reza_babaei_192','0','0','0','0','home',NULL,'none',0,'Active',1,'3','1793993225','f','0','0','none','100','1793978977','1','1','3bebc59da866','0','0','0','0','0',NULL,0,'0','1',NULL,NULL,'fa',0),('8033065268',0,0,'NOT_USERNAME','0','0','0','0','home',NULL,'none',0,'Active',1,'1','1795197733','f','0','0','none','101','1795196639','1','1','2a07c11f7687','0','0','0','0','0',NULL,0,'0','1',NULL,NULL,'fa',0),('8040423624',0,0,'Pavel_dourovv','','','','','home',NULL,'none',0,'Active',1,'1','1794454113','f','0','0','none','101','1794453932','1','1','ff2706e1975d','0','0','0','0','0',NULL,0,'0','1',NULL,NULL,'fa',0),('8042139518',0,0,'Supporbrok','0','0','0','0','home',NULL,'none',0,'Active',1,'3','1794338449','f','0','0','none','101','1794338449','1','1','89b11f34f7f6','0','0','0','0','0',NULL,0,'0','1',NULL,NULL,'fa',0),('8103663393',0,0,'NOT_USERNAME','{\"name_panel\":\"\\u062a\\u0627\\u0646\\u0644 \\/ Multi Location \\ud83c\\udde9\\ud83c\\uddea\\ud83c\\uddfa\\ud83c\\uddf8\\ud83c\\uddf9\\ud83c\\uddf7\\ud83c\\uddf3\\ud83c\\uddf1\\ud83c\\udde6\\ud83c\\uddea\"}','4224','unknown_101','0','payment',NULL,'none',0,'Active',1,'1','1794011719','f','0','0','none','101','1794010086','1','1','46dd34adeef7','0','0','0','0','0',NULL,0,'0','1',NULL,NULL,'fa',0),('8110773136',1,0,'blaketheguynn','','','','','none',NULL,'none',0,'Active',1,'1','1795481301','f','0','8804202067','none','100','1795481301','1','1','3edae8dc8c79','0','0','0','0','0',NULL,0,'0','1',NULL,NULL,'fa',NULL),('8115497052',1,0,'NOT_USERNAME','','','','','none',NULL,'none',0,'Active',1,'1','1794890634','f','0','0','none','100','1794890634','1','1','18838e211e66','0','0','0','0','0',NULL,0,'0','1',NULL,NULL,'fa',0),('8142822203',1,0,'fatmehpourmodheji','0','none','none','none','home',NULL,'none',0,'Active',1,'2','1794817332','f','0','0','none','101','1794817240','1','1','e6c2c7798a40','0','0','0','0','0',NULL,0,'0','1',NULL,NULL,'fa',0),('8175982523',0,0,'MAHDI_CR2','','','','','home',NULL,'none',0,'Active',1,'1','1795103954','f','0','9111421002','none','101','1795092983','1','1','d9424dabb813','0','0','0','0','0',NULL,0,'0','1',NULL,NULL,'fa',0),('8187580775',0,0,'M0hamad_kian','{\"name_panel\":\"\\u062a\\u0627\\u0646\\u0644 \\/ Multi Location \\ud83c\\udde9\\ud83c\\uddea\\ud83c\\uddfa\\ud83c\\uddf8\\ud83c\\uddf9\\ud83c\\uddf7\\ud83c\\uddf3\\ud83c\\uddf1\\ud83c\\udde6\\ud83c\\uddea\"}','0','0','0','home',NULL,'none',0,'Active',1,'3','1795458034','f','0','0','none','101','1795458034','1','1','60810724bc9d','0','0','0','0','0',NULL,0,'0','1',NULL,NULL,'fa',NULL),('8202525773',1,0,'Maedee_r86','','','','','none',NULL,'none',0,'Active',1,'1','1794930272','f','0','6933451533','none','100','1794930272','1','1','52067d3157bf','0','0','0','0','0',NULL,0,'0','1',NULL,NULL,'fa',0),('8202934152',0,0,'Asxdccuu','0','0','0','0','getagentrequest',NULL,'none',0,'Active',1,'2','1795001028','f','0','0','none','101','1794316990','1','1','8633fb7194b4','0','0','0','0','0',NULL,0,'0','1',NULL,NULL,'fa',0),('8237757325',1,0,'NOT_USERNAME','','','','','none',NULL,'none',0,'Active',1,'1','1794681239','f','0','0','none','100','1794681239','1','1','b4720565b70d','0','0','0','0','0',NULL,0,'0','1',NULL,NULL,'fa',0),('8248719267',0,0,'NOT_USERNAME','0','none','none','none','home',NULL,'none',0,'Active',1,'1','1794756447','f','1','0','none','102','1794755388','1','1','5c70b95f50fb','0','0','0','0','0',NULL,0,'0','1',NULL,NULL,'fa',0),('8276206177',1,0,'Lordfurio','','','','','none',NULL,'none',0,'Active',1,'1','1795481312','f','0','8804202067','none','100','1795481312','1','1','1690acbcb8ce','0','0','0','0','0',NULL,0,'0','1',NULL,NULL,'fa',NULL),('8281226070',0,0,'Author_ffG','','','','','home',NULL,'none',0,'Active',1,'3','1794082338','f','0','0','none','101','1794082338','1','1','ffc6490604e3','0','0','0','0','0',NULL,0,'0','1',NULL,NULL,'fa',0),('8284583380',1,0,'NOT_USERNAME','','','','','none',NULL,'none',0,'Active',1,'1','1795108635','f','0','0','none','100','1795108635','1','1','20f3f03b04d6','0','0','0','0','0',NULL,0,'0','1',NULL,NULL,'fa',0),('8289398639',0,0,'NOT_USERNAME','0','0','0','0','home',NULL,'none',0,'Active',1,'2','1794392793','f','0','0','none','101','1794392793','1','1','8efbcd008aca','0','0','0','0','0',NULL,0,'0','1',NULL,NULL,'fa',0),('8295126816',1,0,'NOT_USERNAME','{\"name_panel\":\"\\u062a\\u0627\\u0646\\u0644 \\/ Multi Location \\ud83c\\udde9\\ud83c\\uddea\\ud83c\\uddfa\\ud83c\\uddf8\\ud83c\\uddf9\\ud83c\\uddf7\\ud83c\\uddf3\\ud83c\\uddf1\\ud83c\\udde6\\ud83c\\uddea\"}','0','0','0','home',NULL,'none',0,'Active',1,'2','1795244344','f','1','0','none','100','1794960161','1','1','c95194dcae8d','0','0','0','0','0',NULL,0,'0','1',NULL,NULL,'fa',0),('8299666829',0,0,'methewetheyy','{\"name_panel\":\"\\u062a\\u0627\\u0646\\u0644 \\/ Multi Location \\ud83c\\udde9\\ud83c\\uddea\\ud83c\\uddfa\\ud83c\\uddf8\\ud83c\\uddf9\\ud83c\\uddf7\\ud83c\\uddf3\\ud83c\\uddf1\\ud83c\\udde6\\ud83c\\uddea\"}','0','0','0','home',NULL,'none',0,'Active',1,'6','1794570017','f','0','0','none','101','1794569572','1','1','1fff20f60038','0','0','0','0','0',NULL,0,'0','1',NULL,NULL,'fa',0),('832486435',1,0,'mr_heleychi','0','none','none','none','home',NULL,'none',0,'Active',1,'1','1794989065','f','0','0','none','101','1794988748','1','1','b2fc37cc38ca','0','0','0','0','0',NULL,0,'0','1',NULL,NULL,'fa',0),('8333826685',1,0,'NOT_USERNAME','','','','','none',NULL,'none',0,'Active',1,'1','1795090010','f','0','0','none','100','1795090010','1','1','daf5cd1ad193','0','0','0','0','0',NULL,0,'0','1',NULL,NULL,'fa',0),('8334982306',1,0,'Amirjsido','','','','','none',NULL,'none',0,'Active',1,'3','1795084322','f','0','9111421002','none','100','1795084322','1','1','45c1a754562e','0','0','0','0','0',NULL,0,'0','1',NULL,NULL,'fa',0),('8355950040',1,0,'Leantor','','','','','none',NULL,'none',0,'Active',1,'1','1794845561','f','0','0','none','100','1794845561','1','1','9cf87275e909','0','0','0','0','0',NULL,0,'0','1',NULL,NULL,'fa',0),('8363114008',0,0,'NOT_USERNAME','','','','','home',NULL,'none',0,'Active',1,'3','1795381762','f','0','0','none','101','1795381762','1','1','54579cecbe2f','0','0','0','0','0',NULL,0,'0','1',NULL,NULL,'fa',NULL),('8367021409',0,0,'NOT_USERNAME','7584625_unknown_101','none','none','تانل / Multi Location 🇩🇪🇺🇸🇹🇷🇳🇱🇦🇪','home',NULL,'none',0,'Active',1,'4','1795506375','f','0','0','none','102','1795085775','1','1','2065276ba645','0','0','0','0','0',NULL,0,'0','1',NULL,NULL,'fa',0),('8368061789',1,0,'saber752600ssss','','','','','none',NULL,'none',0,'Active',1,'1','1795024726','f','0','0','none','100','1795024726','1','1','829d6085a8f3','0','0','0','0','0',NULL,0,'0','1',NULL,NULL,'fa',0),('8391833244',1,0,'NOT_USERNAME','{\"name_panel\":\"\\u062a\\u0627\\u0646\\u0644 \\/ Multi Location \\ud83c\\udde9\\ud83c\\uddea\\ud83c\\uddfa\\ud83c\\uddf8\\ud83c\\uddf9\\ud83c\\uddf7\\ud83c\\uddf3\\ud83c\\uddf1\\ud83c\\udde6\\ud83c\\uddea\"}','','','','none',NULL,'none',0,'Active',1,'1','1795428341','f','0','0','none','100','1795073120','1','1','7ec10bb8a961','0','0','0','0','0',NULL,0,'0','1',NULL,NULL,'fa',0),('8395572128',1,0,'Amire63','{\"name_panel\":\"\\u062a\\u0627\\u0646\\u0644 \\/ Multi Location \\ud83c\\udde9\\ud83c\\uddea\\ud83c\\uddfa\\ud83c\\uddf8\\ud83c\\uddf9\\ud83c\\uddf7\\ud83c\\uddf3\\ud83c\\uddf1\\ud83c\\udde6\\ud83c\\uddea\"}','','','','none',NULL,'none',0,'Active',1,'3','1794329446','f','0','0','none','100','1794329446','1','1','04f70b2a2221','0','0','0','0','0',NULL,0,'0','1',NULL,NULL,'fa',0),('8397321384',0,0,'NOT_USERNAME','0','none','none','none','home',NULL,'none',0,'Active',1,'2','1794417132','f','0','0','none','102','1794413870','1','1','3a6c2c9c22e7','0','0','0','0','0',NULL,0,'0','1',NULL,NULL,'fa',0),('84009550',0,0,'hendes33','','','','','home',NULL,'none',0,'Active',1,'6','1794527227','f','0','0','none','101','1794527227','1','1','0b192511b276','0','0','0','0','0',NULL,0,'0','1',NULL,NULL,'fa',0),('8403808762',1,0,'motad200','0','0','0','0','home',NULL,'none',0,'Active',1,'4','1794213217','f','0','0','none','100','1794213217','1','1','7eb78582d410','0','0','0','0','0',NULL,0,'0','1',NULL,NULL,'fa',0),('8441106928',0,0,'saghi_mavadd','0','0','0','0','home',NULL,'none',0,'Active',1,'3','1795463175','f','0','0','none','101','1795463107','1','1','f87b15fe6d71','0','0','0','0','0',NULL,0,'0','1',NULL,NULL,'fa',NULL),('8461396914',0,0,'han_iye_h','90000','99d450f0','han_iye_h_101','','home',NULL,'none',0,'Active',1,'1','1795203887','f','1','0','none','101','1795203459','1','1','89fa92637e75','0','0','0','0','0',NULL,0,'0','1',NULL,NULL,'fa',0),('8462999541',1,0,'Aran_area','{\"iddeparteman\":\"1\"}','0','0','تانل / Multi Location 🇩🇪🇺🇸🇹🇷🇳🇱🇦🇪','home',NULL,'none',0,'Active',1,'2','1794846517','f','0','0','none','101','1794845363','1','1','cf96049a22bd','0','0','0','0','0',NULL,0,'0','1',NULL,NULL,'fa',0),('84716240',1,0,'sabaz_5','','','','','none',NULL,'none',0,'Active',1,'1','1794202680','f','0','0','none','100','1794202680','1','1','d14f3df54d8b','0','0','0','0','0',NULL,0,'0','1',NULL,NULL,'fa',0),('8477250286',0,0,'MsAuditore','0','0','0','0','home',NULL,'none',0,'Active',1,'2','1795125175','f','0','0','none','101','1795121232','1','1','4727f8c26445','0','0','0','0','0',NULL,0,'0','1',NULL,NULL,'fa',0),('8493863171',1,0,'mn050225','{\"name_panel\":\"\\u062a\\u0627\\u0646\\u0644 \\/ Multi Location \\ud83c\\udde9\\ud83c\\uddea\\ud83c\\uddfa\\ud83c\\uddf8\\ud83c\\uddf9\\ud83c\\uddf7\\ud83c\\uddf3\\ud83c\\uddf1\\ud83c\\udde6\\ud83c\\uddea\"}','5d16dcf9','mn050225_100','','home',NULL,'none',0,'Active',1,'1','1795207497','f','0','0','none','100','1795197436','1','1','53879313e293','0','0','0','0','0',NULL,0,'0','1',NULL,NULL,'fa',0),('8510891504',1,0,'Diaco_69','','','','','none',NULL,'none',0,'Active',1,'5','1795089730','f','0','2107790022','none','100','1795089730','1','1','e92568ad93be','0','0','0','0','0',NULL,0,'0','1',NULL,NULL,'fa',0),('8530204410',0,0,'ARMIN_NTi','0','none','none','none','home',NULL,'none',0,'Active',1,'2','1794985073','f','2','0','none','102','1794978437','1','1','409d350c1367','0','0','0','0','0',NULL,0,'0','1',NULL,NULL,'fa',0),('8532627809',1,0,'NOT_USERNAME','','','','','none',NULL,'none',0,'Active',1,'1','1795244310','f','0','8295126816','none','100','1795244310','1','1','caa91e95c01c','0','0','0','0','0',NULL,0,'0','1',NULL,NULL,'fa',0),('8533416956',0,0,'amirali3160','','','','','home',NULL,'none',0,'Active',1,'4','1794250024','f','0','0','none','101','1794249922','1','1','d8b8550da8a9','0','0','0','0','0',NULL,0,'0','1',NULL,NULL,'fa',0),('8545815964',1,0,'NOT_USERNAME','','','','','none',NULL,'none',0,'Active',1,'1','1795481322','f','0','8804202067','none','100','1795481322','1','1','6696b4aaa673','0','0','0','0','0',NULL,0,'0','1',NULL,NULL,'fa',NULL),('8566503539',1,0,'NOT_USERNAME','{\"name_panel\":\"\\u062a\\u0627\\u0646\\u0644 \\/ Multi Location \\ud83c\\udde9\\ud83c\\uddea\\ud83c\\uddfa\\ud83c\\uddf8\\ud83c\\uddf9\\ud83c\\uddf7\\ud83c\\uddf3\\ud83c\\uddf1\\ud83c\\udde6\\ud83c\\uddea\"}','1e44','5000878_unknown_100','0','payment',NULL,'none',0,'Active',1,'7','1794161578','f','0','0','none','100','1794161578','1','1','e5d97c9eba7b','0','0','0','0','0',NULL,0,'0','1',NULL,NULL,'fa',0),('857191304',1,0,'undefined_b','{\"name_panel\":\"\\u062a\\u0627\\u0646\\u0644 \\/ Multi Location \\ud83c\\udde9\\ud83c\\uddea\\ud83c\\uddfa\\ud83c\\uddf8\\ud83c\\uddf9\\ud83c\\uddf7\\ud83c\\uddf3\\ud83c\\uddf1\\ud83c\\udde6\\ud83c\\uddea\"}','','','','none',NULL,'none',0,'Active',1,'3','1794390038','f','0','0','none','100','1794390038','1','1','7623ecf4c351','0','0','0','0','0',NULL,0,'0','1',NULL,NULL,'fa',0),('8573260685',0,0,'Useralir','{\"name_panel\":\"\\u062a\\u0627\\u0646\\u0644 \\/ Multi Location \\ud83c\\udde9\\ud83c\\uddea\\ud83c\\uddfa\\ud83c\\uddf8\\ud83c\\uddf9\\ud83c\\uddf7\\ud83c\\uddf3\\ud83c\\uddf1\\ud83c\\udde6\\ud83c\\uddea\"}','30db','useralir_101','','getcodesellDiscount',NULL,'none',0,'Active',1,'3','1794176813','f','0','0','none','101','1794176753','1','1','dcbf83f0d103','0','0','0','0','0',NULL,0,'0','1',NULL,NULL,'fa',0),('8584537101',0,0,'NOT_USERNAME','{\"name_panel\":\"\\u062a\\u0627\\u0646\\u0644 \\/ Multi Location \\ud83c\\udde9\\ud83c\\uddea\\ud83c\\uddfa\\ud83c\\uddf8\\ud83c\\uddf9\\ud83c\\uddf7\\ud83c\\uddf3\\ud83c\\uddf1\\ud83c\\udde6\\ud83c\\uddea\"}','30db','2245353_unknown_101','0','payment',NULL,'none',0,'Active',1,'2','1795006112','f','0','0','none','101','1795000950','1','1','c10dad95b7fd','0','0','0','0','0',NULL,0,'0','1',NULL,NULL,'fa',0),('8623097371',1,0,'NOT_USERNAME','0','0','0','0','home',NULL,'none',0,'Active',1,'1','1794645629','f','0','0','none','100','1794645629','1','1','2e6f49dbed3f','0','0','0','0','0',NULL,0,'0','1',NULL,NULL,'fa',0),('8671232970',0,0,'amirmamad11','','','','','home',NULL,'none',0,'Active',1,'1','1794170083','f','0','0','none','101','1794169897','1','1','73225c955e2f','0','0','0','0','0',NULL,0,'0','1',NULL,NULL,'fa',0),('8677156205',0,0,'I_AM_KAKASANGI111','0','0','0','0','home',NULL,'none',0,'Active',1,'2','1794227388','f','0','0','none','101','1794227388','1','1','07e6f05915c4','0','0','0','0','0',NULL,0,'0','1',NULL,NULL,'fa',0),('8679931309',0,0,'NOT_USERNAME','','','','','home',NULL,'none',0,'Active',1,'6','1795028512','f','0','6687742747','none','101','1795028512','1','1','2e64d38628ae','0','0','0','0','0',NULL,0,'0','1',NULL,NULL,'fa',0),('8717679026',1,0,'NOT_USERNAME','','','','','none',NULL,'none',0,'Active',1,'1','1794992791','f','0','224466143','none','100','1794992729','1','1','92282cb7fa70','0','0','0','0','0',NULL,0,'0','1',NULL,NULL,'fa',0),('8727096383',1,0,'NOT_USERNAME','','','','','none',NULL,'none',0,'Active',1,'1','1794220673','f','0','6839627993','none','100','1794220673','1','1','676b931030c7','0','0','0','0','0',NULL,0,'0','1',NULL,NULL,'fa',0),('8804202067',0,0,'NOT_USERNAME','0','0','0','0','home',NULL,'none',0,'Active',1,'3','1795481471','f','3','0','none','101','1795481062','1','1','a6ee82c9038c','0','0','0','0','0',NULL,0,'0','1',NULL,NULL,'fa',NULL),('8807170377',0,0,'NOT_USERNAME','','','','','home',NULL,'none',0,'Active',1,'3','1794340521','f','0','0','none','101','1794340521','1','1','cecbf5a3c2dd','0','0','0','0','0',NULL,0,'0','1',NULL,NULL,'fa',0),('8812333385',0,0,'SOso7TR','3d7802bde8','abd44e5c','soso7tr_100','','home',NULL,'none',0,'Active',1,'1','1795011281','f','0','0','none','101','1795009584','1','1','3c92eed807fd','0','0','0','0','0',NULL,0,'0','1',NULL,NULL,'fa',0),('8825557285',0,0,'Nominatking','60000','314c7bf7','nominatking_100','تانل / Multi Location 🇩🇪🇺🇸🇹🇷🇳🇱🇦🇪','home',NULL,'none',0,'Active',1,'9','1794313765','f','0','0','none','101','1794313674','1','1','6277babb2ad9','0','0','0','0','0',NULL,0,'0','1',NULL,NULL,'fa',0),('8835332447',0,0,'mam_aza','{\"name_panel\":\"\\u062a\\u0627\\u0646\\u0644 \\/ Multi Location \\ud83c\\udde9\\ud83c\\uddea\\ud83c\\uddfa\\ud83c\\uddf8\\ud83c\\uddf9\\ud83c\\uddf7\\ud83c\\uddf3\\ud83c\\uddf1\\ud83c\\udde6\\ud83c\\uddea\"}','0','0','0','home',NULL,'none',0,'Active',1,'4','1794601043','f','0','0','none','101','1794601043','1','1','c46548c8a313','0','0','0','0','0',NULL,0,'0','1',NULL,NULL,'fa',0),('8841353971',1,0,'Ultraserveradmin','{\"name_panel\":\"\\u062a\\u0627\\u0646\\u0644 \\/ Multi Location \\ud83c\\udde9\\ud83c\\uddea\\ud83c\\uddfa\\ud83c\\uddf8\\ud83c\\uddf9\\ud83c\\uddf7\\ud83c\\uddf3\\ud83c\\uddf1\\ud83c\\udde6\\ud83c\\uddea\"}','0','0','0','home',NULL,'none',0,'Active',1,'5','1794659902','f','0','0','none','100','1794659902','1','1','593a14d66b14','0','0','0','0','0',NULL,0,'0','1',NULL,NULL,'fa',0),('8842886095',0,0,'Ak001AM','{\"name_panel\":\"\\u062a\\u0627\\u0646\\u0644 \\/ Multi Location \\ud83c\\udde9\\ud83c\\uddea\\ud83c\\uddfa\\ud83c\\uddf8\\ud83c\\uddf9\\ud83c\\uddf7\\ud83c\\uddf3\\ud83c\\uddf1\\ud83c\\udde6\\ud83c\\uddea\"}','30db','ak001am_101','','payment',NULL,'none',0,'Active',1,'2','1795265443','f','0','0','none','101','1795112711','1','1','e989c6f325f6','0','0','0','0','0',NULL,0,'0','1',NULL,NULL,'fa',0),('8872730281',1,0,'M0000H9','','','','','none',NULL,'none',0,'Active',1,'1','1794230523','f','0','0','none','100','1794230399','1','1','79a5324e9f66','0','0','0','0','0',NULL,0,'0','1',NULL,NULL,'fa',0),('8885408850',1,0,'NOT_USERNAME','','','','','none',NULL,'none',0,'Active',1,'1','1794310979','f','0','0','none','100','1794310979','1','1','f4ae4435e33d','0','0','0','0','0',NULL,0,'0','1',NULL,NULL,'fa',0),('8928545252',0,0,'autisticwhigga','','','','','home',NULL,'none',0,'Active',1,'1','1794601761','f','0','0','none','101','1794601692','1','1','ae72b5a1e113','0','0','0','0','0',NULL,0,'0','1',NULL,NULL,'fa',0),('8957070707',0,0,'parniaadv','0','0','0','0','home',NULL,'none',0,'Active',1,'2','1794033594','f','0','0','none','101','1794033594','1','1','bc6ec09fc77a','0','0','0','0','0',NULL,0,'0','1',NULL,NULL,'fa',0),('8962702127',0,0,'OldMoneySE','','','','','home',NULL,'none',0,'Active',1,'1','1794935630','f','0','6933451533','none','101','1794930133','1','1','18f689e61d3f','0','0','0','0','0',NULL,0,'0','1',NULL,NULL,'fa',0),('8970752124',0,0,'alirefaii313','12151','0','0','0','getprice',NULL,'none',0,'Active',1,'3','1793932525','f','1','0','none','101','1793932403','1','1','cc11c7100df9','0','0','0','0','0',NULL,0,'0','1',NULL,NULL,'fa',0),('8972342584',1,0,'Pilot_alireza_captain','{\"name_panel\":\"\\u062a\\u0627\\u0646\\u0644 \\/ Multi Location \\ud83c\\udde9\\ud83c\\uddea\\ud83c\\uddfa\\ud83c\\uddf8\\ud83c\\uddf9\\ud83c\\uddf7\\ud83c\\uddf3\\ud83c\\uddf1\\ud83c\\udde6\\ud83c\\uddea\"}','e0f47dcd','pilot_alireza_captain_100','','home',NULL,'none',0,'Active',1,'1','1795115089','f','0','0','none','100','1795114682','1','1','e3abce4beed7','0','0','0','0','0',NULL,0,'0','1',NULL,NULL,'fa',0),('8986652456',0,0,'BeridKenarOomadam','{\"name_panel\":\"\\u062a\\u0627\\u0646\\u0644 \\/ Multi Location \\ud83c\\udde9\\ud83c\\uddea\\ud83c\\uddfa\\ud83c\\uddf8\\ud83c\\uddf9\\ud83c\\uddf7\\ud83c\\uddf3\\ud83c\\uddf1\\ud83c\\udde6\\ud83c\\uddea\"}','','','','home',NULL,'none',0,'Active',1,'1','1795006027','f','0','0','none','101','1794964225','1','1','f0de01f1a017','0','0','0','0','0',NULL,0,'0','1',NULL,NULL,'fa',0),('8990820721',0,0,'Abolfazl1300p','0','0','0','0','home',NULL,'none',0,'Active',1,'3','1795441241','f','0','0','none','101','1794319510','1','1','45e7146e1fcb','0','0','0','0','0',NULL,0,'0','1',NULL,NULL,'fa',0),('8991924572',1,0,'NOT_USERNAME','','','','','none',NULL,'none',0,'Active',1,'1','1794220698','f','0','6839627993','none','100','1794220698','1','1','c55c78aa7c6e','0','0','0','0','0',NULL,0,'0','1',NULL,NULL,'fa',0),('8995941719',0,0,'hast_2010','{\"name_panel\":\"\\u062a\\u0627\\u0646\\u0644 \\/ Multi Location \\ud83c\\udde9\\ud83c\\uddea\\ud83c\\uddfa\\ud83c\\uddf8\\ud83c\\uddf9\\ud83c\\uddf7\\ud83c\\uddf3\\ud83c\\uddf1\\ud83c\\udde6\\ud83c\\uddea\"}','0','0','0','home',NULL,'none',0,'Active',1,'3','1794681448','f','0','0','none','101','1794170872','1','1','1ddd890d7d35','0','0','0','0','0',NULL,0,'0','1',NULL,NULL,'fa',0),('903477747',1,1,'ehsanshams333','{\"iddeparteman\":\"1\"}','30db','ehsanshams333_100','','home',NULL,'none',0,'Active',1,'1','1793957496','f','0','0','none','100','1793956992','1','1','0f8d5e84ddf9','0','0','0','0','0',NULL,0,'0','1',NULL,NULL,'fa',0),('9053592052',1,0,'naziiiiiiop','','','','','none',NULL,'none',0,'Active',1,'1','1793932505','f','0','8970752124','none','100','1793932505','1','1','0fc7ef9bf3c6','0','0','0','0','0',NULL,0,'0','1',NULL,NULL,'fa',0),('905418112',1,0,'yana_asd','{\"name_panel\":\"\\u062a\\u0627\\u0646\\u0644 \\/ Multi Location \\ud83c\\udde9\\ud83c\\uddea\\ud83c\\uddfa\\ud83c\\uddf8\\ud83c\\uddf9\\ud83c\\uddf7\\ud83c\\uddf3\\ud83c\\uddf1\\ud83c\\udde6\\ud83c\\uddea\"}','','','','none',NULL,'none',0,'Active',1,'2','1795103505','f','2','0','none','100','1795103392','1','1','874bb14f41da','0','0','0','0','0',NULL,0,'0','1',NULL,NULL,'fa',0),('9111421002',0,0,'Darking_wait','darking_wait_100','0','0','تانل / Multi Location 🇩🇪🇺🇸🇹🇷🇳🇱🇦🇪','home',NULL,'none',0,'Active',1,'6','1795189141','f','4','0','none','102','1795084208','1','1','403198178486','0','0','0','0','0',NULL,0,'0','1',NULL,NULL,'fa',0),('9202297629',1,0,'NOT_USERNAME','','','','','home',NULL,'none',0,'Active',1,'4','1794163384','f','0','0','none','100','1794163384','1','1','27cd7b2855a2','0','0','0','0','0',NULL,0,'0','1',NULL,NULL,'fa',0),('955620332',1,0,'hosein_e002','0','0','0','0','home',NULL,'none',0,'Active',1,'2','1795116069','f','0','0','none','100','1794239132','1','1','a6ecc40c62dc','0','0','0','0','0',NULL,0,'0','1',NULL,NULL,'fa',0),('957077428',1,0,'NOT_USERNAME','','','','','none',NULL,'none',0,'Active',1,'3','1794219484','f','0','437526084','none','100','1794219484','1','1','009d13a7f34a','0','0','0','0','0',NULL,0,'0','1',NULL,NULL,'fa',0),('95946879',0,0,'rezasafarir','0','none','none','none','home',NULL,'none',0,'Active',1,'3','1795100823','f','0','0','none','102','1795100450','1','1','09b45d3c78c8','0','0','0','0','0',NULL,0,'0','1',NULL,NULL,'fa',0),('98855512',0,0,'Shahriar_rezaeii','','','','','home',NULL,'none',0,'Active',1,'4','1794744169','f','0','0','none','101','1794744169','1','1','ec0ef3b33500','0','0','0','0','0',NULL,0,'0','1',NULL,NULL,'fa',0),('990702109',1,0,'NOT_USERNAME','','','','','none',NULL,'none',0,'Active',1,'1','1794310981','f','0','0','none','100','1794310981','1','1','c10c4577df80','0','0','0','0','0',NULL,0,'0','1',NULL,NULL,'fa',0),('999275273',1,0,'Rebin_y','{\"name_panel\":\"\\u062a\\u0627\\u0646\\u0644 \\/ Multi Location \\ud83c\\udde9\\ud83c\\uddea\\ud83c\\uddfa\\ud83c\\uddf8\\ud83c\\uddf9\\ud83c\\uddf7\\ud83c\\uddf3\\ud83c\\uddf1\\ud83c\\udde6\\ud83c\\uddea\"}','4cdf','rebin_y_100','0','payment',NULL,'none',0,'Active',1,'1','1795257661','f','0','0','none','100','1793996284','1','1','bf83b611580e','0','0','0','0','0',NULL,0,'0','1',NULL,NULL,'fa',0);
/*!40000 ALTER TABLE `user` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `wheel_list`
--

DROP TABLE IF EXISTS `wheel_list`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `wheel_list` (
  `id` int unsigned NOT NULL AUTO_INCREMENT,
  `id_user` varchar(200) COLLATE utf8mb4_unicode_ci NOT NULL,
  `time` varchar(200) COLLATE utf8mb4_unicode_ci NOT NULL,
  `first_name` varchar(200) COLLATE utf8mb4_unicode_ci NOT NULL,
  `wheel_code` varchar(200) COLLATE utf8mb4_unicode_ci NOT NULL,
  `price` varchar(200) COLLATE utf8mb4_unicode_ci NOT NULL,
  PRIMARY KEY (`id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `wheel_list`
--

LOCK TABLES `wheel_list` WRITE;
/*!40000 ALTER TABLE `wheel_list` DISABLE KEYS */;
/*!40000 ALTER TABLE `wheel_list` ENABLE KEYS */;
UNLOCK TABLES;
/*!40103 SET TIME_ZONE=@OLD_TIME_ZONE */;

/*!40101 SET SQL_MODE=@OLD_SQL_MODE */;
/*!40014 SET FOREIGN_KEY_CHECKS=@OLD_FOREIGN_KEY_CHECKS */;
/*!40014 SET UNIQUE_CHECKS=@OLD_UNIQUE_CHECKS */;
/*!40101 SET CHARACTER_SET_CLIENT=@OLD_CHARACTER_SET_CLIENT */;
/*!40101 SET CHARACTER_SET_RESULTS=@OLD_CHARACTER_SET_RESULTS */;
/*!40101 SET COLLATION_CONNECTION=@OLD_COLLATION_CONNECTION */;
/*!40111 SET SQL_NOTES=@OLD_SQL_NOTES */;

-- Dump completed on 2026-11-24 11:30:23
