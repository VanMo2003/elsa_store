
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
DROP TABLE IF EXISTS `addresses`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `addresses` (
  `id` bigint NOT NULL AUTO_INCREMENT,
  `created_at` datetime(6) DEFAULT NULL,
  `updated_at` datetime(6) DEFAULT NULL,
  `detail` varchar(255) DEFAULT NULL,
  `district` varchar(100) DEFAULT NULL,
  `full_name` varchar(100) DEFAULT NULL,
  `is_default` bit(1) DEFAULT NULL,
  `phone` varchar(20) DEFAULT NULL,
  `province` varchar(100) DEFAULT NULL,
  `ward` varchar(100) DEFAULT NULL,
  `customer_id` bigint NOT NULL,
  PRIMARY KEY (`id`),
  KEY `FKhrpf5e8dwasvdc5cticysrt2k` (`customer_id`),
  CONSTRAINT `FKhrpf5e8dwasvdc5cticysrt2k` FOREIGN KEY (`customer_id`) REFERENCES `customers` (`id`)
) ENGINE=InnoDB AUTO_INCREMENT=3 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

LOCK TABLES `addresses` WRITE;
/*!40000 ALTER TABLE `addresses` DISABLE KEYS */;
INSERT INTO `addresses` VALUES (2,'2026-11-15 21:03:19.252660','2026-11-15 21:03:19.252660','Số 1 Nguyễn Huệ','Quận 1','Khách hàng 01',_binary '','0900000001','TP. Hồ Chí Minh','Phường Bến Nghé',2);
/*!40000 ALTER TABLE `addresses` ENABLE KEYS */;
UNLOCK TABLES;
DROP TABLE IF EXISTS `cart_items`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `cart_items` (
  `id` bigint NOT NULL AUTO_INCREMENT,
  `created_at` datetime(6) DEFAULT NULL,
  `updated_at` datetime(6) DEFAULT NULL,
  `line_total` double NOT NULL,
  `quantity` int NOT NULL,
  `unit_price` double NOT NULL,
  `cart_id` bigint NOT NULL,
  `product_variant_id` bigint NOT NULL,
  PRIMARY KEY (`id`),
  UNIQUE KEY `uk_cart_variant` (`cart_id`,`product_variant_id`),
  KEY `FKn1s4l7h0vm4o259wpu7ft0y2y` (`product_variant_id`),
  CONSTRAINT `FKn1s4l7h0vm4o259wpu7ft0y2y` FOREIGN KEY (`product_variant_id`) REFERENCES `product_variants` (`id`),
  CONSTRAINT `FKpcttvuq4mxppo8sxggjtn5i2c` FOREIGN KEY (`cart_id`) REFERENCES `carts` (`id`)
) ENGINE=InnoDB AUTO_INCREMENT=26 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

LOCK TABLES `cart_items` WRITE;
/*!40000 ALTER TABLE `cart_items` DISABLE KEYS */;
/*!40000 ALTER TABLE `cart_items` ENABLE KEYS */;
UNLOCK TABLES;
DROP TABLE IF EXISTS `carts`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `carts` (
  `id` bigint NOT NULL AUTO_INCREMENT,
  `created_at` datetime(6) DEFAULT NULL,
  `updated_at` datetime(6) DEFAULT NULL,
  `total_amount` double DEFAULT NULL,
  `user_id` bigint NOT NULL,
  `reminded_at` datetime(6) DEFAULT NULL,
  PRIMARY KEY (`id`),
  UNIQUE KEY `UK64t7ox312pqal3p7fg9o503c2` (`user_id`),
  CONSTRAINT `FKb5o626f86h46m4s7ms6ginnop` FOREIGN KEY (`user_id`) REFERENCES `users` (`id`)
) ENGINE=InnoDB AUTO_INCREMENT=5 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

LOCK TABLES `carts` WRITE;
/*!40000 ALTER TABLE `carts` DISABLE KEYS */;
INSERT INTO `carts` VALUES (3,'2026-11-09 20:47:35.162517','2026-11-09 20:47:35.162517',0,13,NULL),(4,'2026-11-15 21:02:30.411161','2026-11-15 21:02:30.411161',0,10,NULL);
/*!40000 ALTER TABLE `carts` ENABLE KEYS */;
UNLOCK TABLES;
DROP TABLE IF EXISTS `categories`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `categories` (
  `id` bigint NOT NULL AUTO_INCREMENT,
  `created_at` datetime(6) DEFAULT NULL,
  `updated_at` datetime(6) DEFAULT NULL,
  `name` varchar(100) NOT NULL,
  `parent_id` bigint DEFAULT NULL,
  `store_id` bigint DEFAULT NULL,
  PRIMARY KEY (`id`),
  KEY `FKsaok720gsu4u2wrgbk10b5n8d` (`parent_id`),
  KEY `FKswh8ov7e46aj6bf053xla2c6b` (`store_id`),
  CONSTRAINT `FKsaok720gsu4u2wrgbk10b5n8d` FOREIGN KEY (`parent_id`) REFERENCES `categories` (`id`),
  CONSTRAINT `FKswh8ov7e46aj6bf053xla2c6b` FOREIGN KEY (`store_id`) REFERENCES `stores` (`id`)
) ENGINE=InnoDB AUTO_INCREMENT=13 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

LOCK TABLES `categories` WRITE;
/*!40000 ALTER TABLE `categories` DISABLE KEYS */;
INSERT INTO `categories` VALUES (1,'2025-12-11 23:59:08.975044','2025-12-11 23:59:08.975044','Áo',NULL,NULL),(4,'2025-12-11 23:59:08.975044','2025-12-11 23:59:08.975044','Giày',NULL,NULL),(5,'2025-12-11 23:59:08.975044','2025-12-11 23:59:08.975044','Quần',NULL,NULL),(6,'2026-01-12 02:24:27.577496','2026-01-12 02:24:27.577496','Túi Xách',NULL,NULL),(7,'2026-01-12 02:24:46.874647','2026-01-12 02:24:46.874647','Mũ',NULL,NULL),(8,'2026-03-07 12:20:00.928800','2026-03-07 12:20:00.928800','áo so mi',1,NULL),(9,'2026-12-23 21:09:25.098611','2026-12-23 21:09:25.098611','Áo',NULL,1),(10,'2026-12-23 21:09:25.112343','2026-12-23 21:09:25.112343','Giày',NULL,1),(11,'2026-12-23 21:09:25.119771','2026-12-23 21:09:25.119771','Quần',NULL,1),(12,'2026-12-23 21:09:25.126119','2026-12-23 21:09:25.126119','Túi Xách',NULL,1);
/*!40000 ALTER TABLE `categories` ENABLE KEYS */;
UNLOCK TABLES;
DROP TABLE IF EXISTS `chat_messages`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `chat_messages` (
  `id` bigint NOT NULL AUTO_INCREMENT,
  `created_at` datetime(6) DEFAULT NULL,
  `updated_at` datetime(6) DEFAULT NULL,
  `ai_generated` bit(1) DEFAULT NULL,
  `content` text NOT NULL,
  `image_urls` varchar(1000) DEFAULT NULL,
  `product_ids` varchar(100) DEFAULT NULL,
  `sender_name` varchar(100) DEFAULT NULL,
  `sender_role` enum('ADMIN','STAFF','STORE_MANAGER','STORE_OWNER','USER') DEFAULT NULL,
  `sender_side` enum('CUSTOMER','STORE') NOT NULL,
  `sender_user_id` bigint DEFAULT NULL,
  `conversation_id` bigint NOT NULL,
  PRIMARY KEY (`id`),
  KEY `idx_chat_messages_conversation` (`conversation_id`,`id`),
  CONSTRAINT `FKc8ljv426x8fj9tcywei40stu9` FOREIGN KEY (`conversation_id`) REFERENCES `conversations` (`id`) ON DELETE CASCADE
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

LOCK TABLES `chat_messages` WRITE;
/*!40000 ALTER TABLE `chat_messages` DISABLE KEYS */;
/*!40000 ALTER TABLE `chat_messages` ENABLE KEYS */;
UNLOCK TABLES;
DROP TABLE IF EXISTS `chat_quick_replies`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `chat_quick_replies` (
  `id` bigint NOT NULL AUTO_INCREMENT,
  `created_at` datetime(6) DEFAULT NULL,
  `updated_at` datetime(6) DEFAULT NULL,
  `content` varchar(1000) NOT NULL,
  `title` varchar(60) NOT NULL,
  `store_id` bigint NOT NULL,
  PRIMARY KEY (`id`),
  KEY `idx_quick_reply_store` (`store_id`,`id`),
  CONSTRAINT `FKagmk8rj0qrfjqql41548oeaxm` FOREIGN KEY (`store_id`) REFERENCES `stores` (`id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

LOCK TABLES `chat_quick_replies` WRITE;
/*!40000 ALTER TABLE `chat_quick_replies` DISABLE KEYS */;
/*!40000 ALTER TABLE `chat_quick_replies` ENABLE KEYS */;
UNLOCK TABLES;
DROP TABLE IF EXISTS `coin_transactions`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `coin_transactions` (
  `id` bigint NOT NULL AUTO_INCREMENT,
  `created_at` datetime(6) DEFAULT NULL,
  `updated_at` datetime(6) DEFAULT NULL,
  `amount` int NOT NULL,
  `balance_after` int NOT NULL,
  `note` varchar(255) DEFAULT NULL,
  `type` varchar(20) NOT NULL,
  `order_id` bigint DEFAULT NULL,
  `product_id` bigint DEFAULT NULL,
  `user_id` bigint NOT NULL,
  PRIMARY KEY (`id`),
  KEY `idx_coin_user` (`user_id`,`id`),
  KEY `FKco997eoyp1fek38j96r9hv3da` (`order_id`),
  KEY `FKo8oi1vld0tb220qov6yly4i0b` (`product_id`),
  CONSTRAINT `FK5d89p6hj7c11melqoyyy0kyni` FOREIGN KEY (`user_id`) REFERENCES `users` (`id`),
  CONSTRAINT `FKco997eoyp1fek38j96r9hv3da` FOREIGN KEY (`order_id`) REFERENCES `orders` (`id`),
  CONSTRAINT `FKo8oi1vld0tb220qov6yly4i0b` FOREIGN KEY (`product_id`) REFERENCES `products` (`id`)
) ENGINE=InnoDB AUTO_INCREMENT=2 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

LOCK TABLES `coin_transactions` WRITE;
/*!40000 ALTER TABLE `coin_transactions` DISABLE KEYS */;
INSERT INTO `coin_transactions` VALUES (1,'2026-11-15 21:22:03.819843','2026-11-15 21:22:03.819843',550000,550000,'Nhận xu từ đơn ORD-261115-3GRJAW','EARN',50,NULL,10);
/*!40000 ALTER TABLE `coin_transactions` ENABLE KEYS */;
UNLOCK TABLES;
DROP TABLE IF EXISTS `conversations`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `conversations` (
  `id` bigint NOT NULL AUTO_INCREMENT,
  `created_at` datetime(6) DEFAULT NULL,
  `updated_at` datetime(6) DEFAULT NULL,
  `customer_unread` int NOT NULL,
  `handoff_reason` varchar(255) DEFAULT NULL,
  `last_message` varchar(255) DEFAULT NULL,
  `last_message_at` datetime(6) DEFAULT NULL,
  `last_sender_side` enum('CUSTOMER','STORE') DEFAULT NULL,
  `needs_staff` bit(1) DEFAULT NULL,
  `store_unread` int NOT NULL,
  `customer_id` bigint NOT NULL,
  `store_id` bigint NOT NULL,
  PRIMARY KEY (`id`),
  UNIQUE KEY `UK8awd4sdejccqbyaddug8jjq98` (`customer_id`,`store_id`),
  KEY `FK7tq5o60psr9klmvru5f4l584e` (`store_id`),
  CONSTRAINT `FK7tq5o60psr9klmvru5f4l584e` FOREIGN KEY (`store_id`) REFERENCES `stores` (`id`) ON DELETE CASCADE,
  CONSTRAINT `FKaim02rk3jmh6iu2532wid9ukn` FOREIGN KEY (`customer_id`) REFERENCES `users` (`id`) ON DELETE CASCADE
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

LOCK TABLES `conversations` WRITE;
/*!40000 ALTER TABLE `conversations` DISABLE KEYS */;
/*!40000 ALTER TABLE `conversations` ENABLE KEYS */;
UNLOCK TABLES;
DROP TABLE IF EXISTS `customers`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `customers` (
  `id` bigint NOT NULL AUTO_INCREMENT,
  `created_at` datetime(6) DEFAULT NULL,
  `updated_at` datetime(6) DEFAULT NULL,
  `dob` date DEFAULT NULL,
  `gender` int DEFAULT NULL,
  `user_id` bigint DEFAULT NULL,
  `email` varchar(100) DEFAULT NULL,
  `full_name` varchar(100) DEFAULT NULL,
  `phone` varchar(20) DEFAULT NULL,
  `store_id` bigint DEFAULT NULL,
  PRIMARY KEY (`id`),
  UNIQUE KEY `UKeuat1oase6eqv195jvb71a93s` (`user_id`),
  KEY `FKfo2nbino9sutm98o6hbac74ue` (`store_id`),
  CONSTRAINT `FKfo2nbino9sutm98o6hbac74ue` FOREIGN KEY (`store_id`) REFERENCES `stores` (`id`),
  CONSTRAINT `FKrh1g1a20omjmn6kurd35o3eit` FOREIGN KEY (`user_id`) REFERENCES `users` (`id`)
) ENGINE=InnoDB AUTO_INCREMENT=3 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

LOCK TABLES `customers` WRITE;
/*!40000 ALTER TABLE `customers` DISABLE KEYS */;
INSERT INTO `customers` VALUES (2,'2026-11-15 21:02:29.897961','2026-11-15 21:02:29.897961',NULL,NULL,10,NULL,NULL,NULL,NULL);
/*!40000 ALTER TABLE `customers` ENABLE KEYS */;
UNLOCK TABLES;
DROP TABLE IF EXISTS `daily_check_ins`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `daily_check_ins` (
  `id` bigint NOT NULL AUTO_INCREMENT,
  `created_at` datetime(6) DEFAULT NULL,
  `updated_at` datetime(6) DEFAULT NULL,
  `check_date` date NOT NULL,
  `coins` int NOT NULL,
  `streak_day` int NOT NULL,
  `user_id` bigint NOT NULL,
  PRIMARY KEY (`id`),
  UNIQUE KEY `uk_check_in_user_day` (`user_id`,`check_date`),
  CONSTRAINT `FK65seqqrjj9kqka309dvshyog0` FOREIGN KEY (`user_id`) REFERENCES `users` (`id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

LOCK TABLES `daily_check_ins` WRITE;
/*!40000 ALTER TABLE `daily_check_ins` DISABLE KEYS */;
/*!40000 ALTER TABLE `daily_check_ins` ENABLE KEYS */;
UNLOCK TABLES;
DROP TABLE IF EXISTS `device_tokens`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `device_tokens` (
  `id` bigint NOT NULL AUTO_INCREMENT,
  `created_at` datetime(6) DEFAULT NULL,
  `updated_at` datetime(6) DEFAULT NULL,
  `platform` varchar(20) DEFAULT NULL,
  `token` varchar(512) NOT NULL,
  `user_id` bigint NOT NULL,
  PRIMARY KEY (`id`),
  UNIQUE KEY `UK8se1i37nto56x9252rmrit8ib` (`token`),
  KEY `FKhc7d11bnr8x9gs5biohdhnx1c` (`user_id`),
  CONSTRAINT `FKhc7d11bnr8x9gs5biohdhnx1c` FOREIGN KEY (`user_id`) REFERENCES `users` (`id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

LOCK TABLES `device_tokens` WRITE;
/*!40000 ALTER TABLE `device_tokens` DISABLE KEYS */;
/*!40000 ALTER TABLE `device_tokens` ENABLE KEYS */;
UNLOCK TABLES;
DROP TABLE IF EXISTS `home_banners`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `home_banners` (
  `id` bigint NOT NULL AUTO_INCREMENT,
  `created_at` datetime(6) DEFAULT NULL,
  `updated_at` datetime(6) DEFAULT NULL,
  `active` bit(1) DEFAULT NULL,
  `ends_at` datetime(6) DEFAULT NULL,
  `image_url` varchar(255) DEFAULT NULL,
  `link_type` varchar(20) NOT NULL,
  `link_value` varchar(200) DEFAULT NULL,
  `sort_order` int DEFAULT NULL,
  `starts_at` datetime(6) DEFAULT NULL,
  `subtitle` varchar(200) DEFAULT NULL,
  `title` varchar(100) NOT NULL,
  PRIMARY KEY (`id`),
  CONSTRAINT `home_banners_chk_1` CHECK ((`link_type` in (_utf8mb4'NONE',_utf8mb4'PRODUCT',_utf8mb4'STORE',_utf8mb4'CATEGORY',_utf8mb4'SEARCH')))
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

LOCK TABLES `home_banners` WRITE;
/*!40000 ALTER TABLE `home_banners` DISABLE KEYS */;
/*!40000 ALTER TABLE `home_banners` ENABLE KEYS */;
UNLOCK TABLES;
DROP TABLE IF EXISTS `invalidated_tokens`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `invalidated_tokens` (
  `id` varchar(255) NOT NULL,
  `expiry_time` datetime(6) NOT NULL,
  PRIMARY KEY (`id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

LOCK TABLES `invalidated_tokens` WRITE;
/*!40000 ALTER TABLE `invalidated_tokens` DISABLE KEYS */;
/*!40000 ALTER TABLE `invalidated_tokens` ENABLE KEYS */;
UNLOCK TABLES;
DROP TABLE IF EXISTS `inventories`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `inventories` (
  `id` bigint NOT NULL AUTO_INCREMENT,
  `created_at` datetime(6) DEFAULT NULL,
  `updated_at` datetime(6) DEFAULT NULL,
  `min_quantity` int DEFAULT NULL,
  `quantity` int DEFAULT NULL,
  `product_variant_id` bigint NOT NULL,
  PRIMARY KEY (`id`),
  UNIQUE KEY `UKl2xo3egs66iah5fnl4iuvd7wy` (`product_variant_id`),
  KEY `idx_inventory_variant` (`product_variant_id`),
  CONSTRAINT `FKk9fehcjyy8n1vxpalf5c3wo72` FOREIGN KEY (`product_variant_id`) REFERENCES `product_variants` (`id`)
) ENGINE=InnoDB AUTO_INCREMENT=5 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

LOCK TABLES `inventories` WRITE;
/*!40000 ALTER TABLE `inventories` DISABLE KEYS */;
INSERT INTO `inventories` VALUES (1,'2026-11-09 22:22:16.728691','2026-11-09 22:22:16.728691',10,94,29),(2,'2026-11-09 22:22:42.004062','2026-11-09 22:22:42.004062',12,324,30),(3,'2026-11-09 22:24:16.753151','2026-11-09 22:24:16.753151',0,132,20),(4,'2026-11-09 22:24:16.765179','2026-11-09 22:24:16.765179',0,132,23);
/*!40000 ALTER TABLE `inventories` ENABLE KEYS */;
UNLOCK TABLES;
DROP TABLE IF EXISTS `notifications`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `notifications` (
  `id` bigint NOT NULL AUTO_INCREMENT,
  `created_at` datetime(6) DEFAULT NULL,
  `updated_at` datetime(6) DEFAULT NULL,
  `body` varchar(2000) DEFAULT NULL,
  `link` varchar(255) DEFAULT NULL,
  `is_read` bit(1) DEFAULT NULL,
  `reference_id` bigint DEFAULT NULL,
  `title` varchar(255) NOT NULL,
  `type` varchar(40) NOT NULL,
  `user_id` bigint NOT NULL,
  PRIMARY KEY (`id`),
  KEY `FK9y21adhxn0ayjhfocscqox7bh` (`user_id`),
  CONSTRAINT `FK9y21adhxn0ayjhfocscqox7bh` FOREIGN KEY (`user_id`) REFERENCES `users` (`id`)
) ENGINE=InnoDB AUTO_INCREMENT=40 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

LOCK TABLES `notifications` WRITE;
/*!40000 ALTER TABLE `notifications` DISABLE KEYS */;
INSERT INTO `notifications` VALUES (1,'2026-11-12 21:47:05.361264','2026-11-12 21:47:05.361264','Đơn ORD-261112-KPTQ78 của khách hàng (39.300.000đ) đang chờ xác nhận.','elsastore://orders',_binary '',49,'Có đơn hàng mới','NEW_ORDER',13),(2,'2026-11-15 21:03:47.911432','2026-11-15 21:03:47.911432','Đơn ORD-261115-3GRJAW trị giá 55.000.000đ đã được ghi nhận và đang chờ xác nhận.','elsastore://orders',_binary '\0',50,'Đặt hàng thành công','ORDER_PLACED',10),(3,'2026-11-15 21:03:47.925541','2026-11-15 21:04:18.836052','Đơn ORD-261115-3GRJAW của Khách hàng 01 (55.000.000đ) đang chờ xác nhận.','elsastore://orders',_binary '',50,'Có đơn hàng mới','NEW_ORDER',13),(4,'2026-11-15 21:08:11.100917','2026-11-15 21:08:11.100917','Đơn ORD-261115-3GRJAW đã được xác nhận và đang được chuẩn bị.','elsastore://orders',_binary '\0',50,'Đơn hàng đã được xác nhận','ORDER_CONFIRMED',10),(5,'2026-11-15 21:21:46.036593','2026-11-15 21:21:46.036593','Đơn ORD-261115-3GRJAW đã được giao cho Giao Hàng Nhanh. Bạn chú ý điện thoại để nhận hàng nhé.','elsastore://orders',_binary '\0',50,'Đơn hàng đang được giao','ORDER_SHIPPING',10),(6,'2026-11-15 21:22:03.605859','2026-11-15 21:22:03.605859','Từ đơn tiếp theo bạn nhận xu x3 so với thường. Mua sắm tiếp để giữ hạng nhé.','elsastore://coins',_binary '\0',50,'Chúc mừng bạn lên hạng Kim cương!','TIER_UP',10),(7,'2026-11-15 21:22:03.849424','2026-11-15 21:22:03.849424','Khách hàng 01 đã xác nhận nhận được đơn ORD-261115-3GRJAW (55.000.000đ).','elsastore://orders',_binary '\0',50,'Khách đã nhận hàng','ORDER_COMPLETED',13),(8,'2026-12-23 21:10:52.032929','2026-12-23 21:10:52.032929','Đơn ORD-261223-XBFKG8 trị giá 4.400.000đ đã được ghi nhận và đang chờ xác nhận.','elsastore://orders',_binary '\0',51,'Đặt hàng thành công','ORDER_PLACED',10),(9,'2026-12-23 21:10:52.051192','2026-12-23 21:10:52.051192','Đơn ORD-261223-XBFKG8 của Khách hàng 01 (4.400.000đ) đang chờ xác nhận.','elsastore://orders',_binary '\0',51,'Có đơn hàng mới','NEW_ORDER',13),(10,'2026-12-23 21:10:52.053923','2026-12-23 21:10:52.054443','Đơn ORD-261223-XBFKG8 của Khách hàng 01 (4.400.000đ) đang chờ xác nhận.','elsastore://orders',_binary '\0',51,'Có đơn hàng mới','NEW_ORDER',14),(11,'2026-12-23 21:10:52.975469','2026-12-23 21:10:52.975469','Đơn ORD-261223-XBFKG8 đã được thanh toán 4.400.000đ.','elsastore://orders',_binary '\0',51,'Thanh toán thành công','PAYMENT_SUCCESS',10),(12,'2026-12-23 21:10:53.290365','2026-12-23 21:10:53.290365','Đơn ORD-261223-UG7RDL trị giá 4.400.000đ đã được ghi nhận và đang chờ xác nhận.','elsastore://orders',_binary '\0',52,'Đặt hàng thành công','ORDER_PLACED',10),(13,'2026-12-23 21:10:53.296358','2026-12-23 21:10:53.296358','Đơn ORD-261223-UG7RDL của Khách hàng 01 (4.400.000đ) đang chờ xác nhận.','elsastore://orders',_binary '\0',52,'Có đơn hàng mới','NEW_ORDER',13),(14,'2026-12-23 21:10:53.298452','2026-12-23 21:10:53.298452','Đơn ORD-261223-UG7RDL của Khách hàng 01 (4.400.000đ) đang chờ xác nhận.','elsastore://orders',_binary '\0',52,'Có đơn hàng mới','NEW_ORDER',14),(15,'2026-12-23 21:10:53.354624','2026-12-23 21:10:53.354624','Thanh toán cho đơn ORD-261223-UG7RDL chưa thành công. Bạn có thể thử thanh toán lại.','elsastore://orders',_binary '\0',52,'Thanh toán thất bại','PAYMENT_FAILED',10),(16,'2026-12-23 21:10:53.387629','2026-12-23 21:10:53.387629','Đơn ORD-261223-UG7RDL đã bị huỷ. Lý do: Thanh toán thẻ không thành công: Tài khoản không đủ số dư','elsastore://orders',_binary '\0',52,'Đơn hàng đã bị huỷ','ORDER_CANCELLED',10),(17,'2026-12-23 21:10:53.692198','2026-12-23 21:10:53.692198','Đơn ORD-261223-GVGF5E trị giá 4.400.000đ đã được ghi nhận và đang chờ xác nhận.','elsastore://orders',_binary '\0',53,'Đặt hàng thành công','ORDER_PLACED',10),(18,'2026-12-23 21:10:53.699957','2026-12-23 21:10:53.700489','Đơn ORD-261223-GVGF5E của Khách hàng 01 (4.400.000đ) đang chờ xác nhận.','elsastore://orders',_binary '\0',53,'Có đơn hàng mới','NEW_ORDER',13),(19,'2026-12-23 21:10:53.702929','2026-12-23 21:10:53.702929','Đơn ORD-261223-GVGF5E của Khách hàng 01 (4.400.000đ) đang chờ xác nhận.','elsastore://orders',_binary '\0',53,'Có đơn hàng mới','NEW_ORDER',14),(20,'2026-12-23 21:11:10.193710','2026-12-23 21:11:10.193710','Đơn ORD-261223-GVGF5E đã được thanh toán 4.400.000đ.','elsastore://orders',_binary '\0',53,'Thanh toán thành công','PAYMENT_SUCCESS',10),(21,'2026-12-23 21:14:18.515491','2026-12-23 21:14:18.515491','Đơn ORD-261223-9FNWZV trị giá 4.400.000đ đã được ghi nhận và đang chờ xác nhận.','elsastore://orders',_binary '\0',54,'Đặt hàng thành công','ORDER_PLACED',10),(22,'2026-12-23 21:14:18.521575','2026-12-23 21:14:18.521575','Đơn ORD-261223-9FNWZV của Khách hàng 01 (4.400.000đ) đang chờ xác nhận.','elsastore://orders',_binary '\0',54,'Có đơn hàng mới','NEW_ORDER',13),(23,'2026-12-23 21:14:18.527590','2026-12-23 21:14:18.527590','Đơn ORD-261223-9FNWZV của Khách hàng 01 (4.400.000đ) đang chờ xác nhận.','elsastore://orders',_binary '\0',54,'Có đơn hàng mới','NEW_ORDER',14),(24,'2026-12-23 21:14:18.652963','2026-12-23 21:14:18.652963','Thanh toán cho đơn ORD-261223-9FNWZV chưa thành công. Bạn có thể thử thanh toán lại.','elsastore://orders',_binary '\0',54,'Thanh toán thất bại','PAYMENT_FAILED',10),(25,'2026-12-23 21:14:18.699365','2026-12-23 21:14:18.699365','Đơn ORD-261223-9FNWZV đã bị huỷ. Lý do: Thanh toán thẻ không thành công: Tài khoản không đủ số dư','elsastore://orders',_binary '\0',54,'Đơn hàng đã bị huỷ','ORDER_CANCELLED',10),(26,'2026-12-23 21:14:19.037210','2026-12-23 21:14:19.037210','Đơn ORD-261223-5W28KJ trị giá 4.400.000đ đã được ghi nhận và đang chờ xác nhận.','elsastore://orders',_binary '\0',55,'Đặt hàng thành công','ORDER_PLACED',10),(27,'2026-12-23 21:14:19.042778','2026-12-23 21:14:19.042778','Đơn ORD-261223-5W28KJ của Khách hàng 01 (4.400.000đ) đang chờ xác nhận.','elsastore://orders',_binary '\0',55,'Có đơn hàng mới','NEW_ORDER',13),(28,'2026-12-23 21:14:19.048975','2026-12-23 21:14:19.048975','Đơn ORD-261223-5W28KJ của Khách hàng 01 (4.400.000đ) đang chờ xác nhận.','elsastore://orders',_binary '\0',55,'Có đơn hàng mới','NEW_ORDER',14),(29,'2026-12-23 21:14:22.465894','2026-12-23 21:14:22.465894','Đơn ORD-261223-B9P485 trị giá 4.400.000đ đã được ghi nhận và đang chờ xác nhận.','elsastore://orders',_binary '\0',56,'Đặt hàng thành công','ORDER_PLACED',10),(30,'2026-12-23 21:14:22.471045','2026-12-23 21:14:22.471045','Đơn ORD-261223-B9P485 của Khách hàng 01 (4.400.000đ) đang chờ xác nhận.','elsastore://orders',_binary '\0',56,'Có đơn hàng mới','NEW_ORDER',13),(31,'2026-12-23 21:14:22.471045','2026-12-23 21:14:22.471045','Đơn ORD-261223-B9P485 của Khách hàng 01 (4.400.000đ) đang chờ xác nhận.','elsastore://orders',_binary '\0',56,'Có đơn hàng mới','NEW_ORDER',14),(32,'2026-12-23 21:14:25.891866','2026-12-23 21:14:25.891866','Đơn ORD-261223-SQKJV8 trị giá 4.400.000đ đã được ghi nhận và đang chờ xác nhận.','elsastore://orders',_binary '\0',57,'Đặt hàng thành công','ORDER_PLACED',10),(33,'2026-12-23 21:14:25.896391','2026-12-23 21:14:25.896391','Đơn ORD-261223-SQKJV8 của Khách hàng 01 (4.400.000đ) đang chờ xác nhận.','elsastore://orders',_binary '\0',57,'Có đơn hàng mới','NEW_ORDER',13),(34,'2026-12-23 21:14:25.899518','2026-12-23 21:14:25.899518','Đơn ORD-261223-SQKJV8 của Khách hàng 01 (4.400.000đ) đang chờ xác nhận.','elsastore://orders',_binary '\0',57,'Có đơn hàng mới','NEW_ORDER',14),(35,'2026-12-23 21:14:30.151201','2026-12-23 21:14:30.151201','Đơn ORD-261223-5W28KJ đã được thanh toán 4.400.000đ.','elsastore://orders',_binary '\0',55,'Thanh toán thành công','PAYMENT_SUCCESS',10),(36,'2026-12-23 21:14:45.192935','2026-12-23 21:14:45.192935','Thanh toán cho đơn ORD-261223-B9P485 chưa thành công. Bạn có thể thử thanh toán lại.','elsastore://orders',_binary '\0',56,'Thanh toán thất bại','PAYMENT_FAILED',10),(37,'2026-12-23 21:14:45.213478','2026-12-23 21:14:45.213478','Đơn ORD-261223-B9P485 đã bị huỷ. Lý do: Thanh toán thẻ không thành công: Tài khoản không đủ số dư','elsastore://orders',_binary '\0',56,'Đơn hàng đã bị huỷ','ORDER_CANCELLED',10),(38,'2026-12-23 21:14:45.243117','2026-12-23 21:14:45.243117','Thanh toán cho đơn ORD-261223-SQKJV8 chưa thành công. Bạn có thể thử thanh toán lại.','elsastore://orders',_binary '\0',57,'Thanh toán thất bại','PAYMENT_FAILED',10),(39,'2026-12-23 21:14:45.262756','2026-12-23 21:14:45.262756','Đơn ORD-261223-SQKJV8 đã bị huỷ. Lý do: Thanh toán thẻ không thành công: Ngân hàng không ghi nhận giao dịch','elsastore://orders',_binary '\0',57,'Đơn hàng đã bị huỷ','ORDER_CANCELLED',10);
/*!40000 ALTER TABLE `notifications` ENABLE KEYS */;
UNLOCK TABLES;
DROP TABLE IF EXISTS `order_items`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `order_items` (
  `id` bigint NOT NULL AUTO_INCREMENT,
  `created_at` datetime(6) DEFAULT NULL,
  `updated_at` datetime(6) DEFAULT NULL,
  `discount` double DEFAULT NULL,
  `line_total` double DEFAULT NULL,
  `quantity` int DEFAULT NULL,
  `unit_price` double DEFAULT NULL,
  `order_id` bigint NOT NULL,
  `product_variant_id` bigint NOT NULL,
  `cost_price` double DEFAULT NULL,
  `original_unit_price` double DEFAULT NULL,
  `stock_reserved` bit(1) DEFAULT NULL,
  PRIMARY KEY (`id`),
  KEY `FKbioxgbv59vetrxe0ejfubep1w` (`order_id`),
  KEY `FKltmtlue0wixrg1cf0xo7x0l4d` (`product_variant_id`),
  KEY `idx_order_item_updated` (`updated_at`,`id`),
  CONSTRAINT `FKbioxgbv59vetrxe0ejfubep1w` FOREIGN KEY (`order_id`) REFERENCES `orders` (`id`),
  CONSTRAINT `FKltmtlue0wixrg1cf0xo7x0l4d` FOREIGN KEY (`product_variant_id`) REFERENCES `product_variants` (`id`)
) ENGINE=InnoDB AUTO_INCREMENT=64 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

LOCK TABLES `order_items` WRITE;
/*!40000 ALTER TABLE `order_items` DISABLE KEYS */;
INSERT INTO `order_items` VALUES (54,'2026-11-12 21:47:05.316161','2026-11-12 21:47:05.316161',0,25800000,2,12900000,49,3,NULL,12900000,_binary '\0'),(55,'2026-11-12 21:47:05.321152','2026-11-12 21:47:05.321152',0,13500000,3,4500000,49,8,NULL,4500000,_binary '\0'),(56,'2026-11-15 21:03:47.886390','2026-11-15 21:03:47.886390',0,55000000,1,55000000,50,58,NULL,55000000,_binary '\0'),(57,'2026-12-23 21:10:51.965191','2026-12-23 21:10:51.965191',0,4400000,2,2200000,51,29,65000,2200000,_binary ''),(58,'2026-12-23 21:10:53.277851','2026-12-23 21:10:53.389752',0,4400000,2,2200000,52,29,65000,2200000,_binary '\0'),(59,'2026-12-23 21:10:53.678713','2026-12-23 21:10:53.678713',0,4400000,2,2200000,53,29,65000,2200000,_binary ''),(60,'2026-12-23 21:14:18.487335','2026-12-23 21:14:18.703400',0,4400000,2,2200000,54,29,65000,2200000,_binary '\0'),(61,'2026-12-23 21:14:19.025527','2026-12-23 21:14:19.025527',0,4400000,2,2200000,55,29,65000,2200000,_binary ''),(62,'2026-12-23 21:14:22.454098','2026-12-23 21:14:45.215466',0,4400000,2,2200000,56,29,65000,2200000,_binary '\0'),(63,'2026-12-23 21:14:25.876260','2026-12-23 21:14:45.263755',0,4400000,2,2200000,57,29,65000,2200000,_binary '\0');
/*!40000 ALTER TABLE `order_items` ENABLE KEYS */;
UNLOCK TABLES;
DROP TABLE IF EXISTS `order_status_history`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `order_status_history` (
  `id` bigint NOT NULL AUTO_INCREMENT,
  `created_at` datetime(6) DEFAULT NULL,
  `updated_at` datetime(6) DEFAULT NULL,
  `note` varchar(255) DEFAULT NULL,
  `status` varchar(30) NOT NULL,
  `changed_by` bigint DEFAULT NULL,
  `order_id` bigint NOT NULL,
  PRIMARY KEY (`id`),
  KEY `idx_order_history_order` (`order_id`,`id`),
  KEY `FKj7bba43h8j0n4evd2wvudvpjc` (`changed_by`),
  CONSTRAINT `FKj7bba43h8j0n4evd2wvudvpjc` FOREIGN KEY (`changed_by`) REFERENCES `users` (`id`),
  CONSTRAINT `FKnmcbg3mmbt8wfva97ra40nmp3` FOREIGN KEY (`order_id`) REFERENCES `orders` (`id`)
) ENGINE=InnoDB AUTO_INCREMENT=22 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

LOCK TABLES `order_status_history` WRITE;
/*!40000 ALTER TABLE `order_status_history` DISABLE KEYS */;
INSERT INTO `order_status_history` VALUES (1,'2026-11-12 21:47:05.325175','2026-11-12 21:47:05.325175',NULL,'CHUA_XAC_NHAN',13,49),(2,'2026-11-12 21:47:16.337650','2026-11-12 21:47:16.337650',NULL,'DA_XAC_NHAN',13,49),(3,'2026-11-15 21:03:47.891902','2026-11-15 21:03:47.891902',NULL,'CHUA_XAC_NHAN',10,50),(4,'2026-11-15 21:08:11.094772','2026-11-15 21:08:11.094772',NULL,'DA_XAC_NHAN',13,50),(5,'2026-11-15 21:21:45.992711','2026-11-15 21:21:45.992711','Giao Hàng Nhanh','DANG_GIAO',13,50),(6,'2026-11-15 21:22:03.841902','2026-11-15 21:22:03.841902',NULL,'HOAN_THANH',10,50),(7,'2026-11-15 21:22:48.245398','2026-11-15 21:22:48.245398',NULL,'HOAN_THANH',13,49),(8,'2026-12-23 21:10:51.970131','2026-12-23 21:10:51.970131',NULL,'CHUA_XAC_NHAN',10,51),(9,'2026-12-23 21:10:52.972467','2026-12-23 21:10:52.972467','Đã thanh toán bằng thẻ (mã CARD-51-1)','DA_XAC_NHAN',NULL,51),(10,'2026-12-23 21:10:53.279841','2026-12-23 21:10:53.279841',NULL,'CHUA_XAC_NHAN',10,52),(11,'2026-12-23 21:10:53.384090','2026-12-23 21:10:53.384090','Thanh toán thẻ không thành công: Tài khoản không đủ số dư','DA_HUY',NULL,52),(12,'2026-12-23 21:10:53.680726','2026-12-23 21:10:53.680726',NULL,'CHUA_XAC_NHAN',10,53),(13,'2026-12-23 21:11:10.193710','2026-12-23 21:11:10.193710','Đã thanh toán bằng thẻ (mã CARD-53-3)','DA_XAC_NHAN',NULL,53),(14,'2026-12-23 21:14:18.491165','2026-12-23 21:14:18.491165',NULL,'CHUA_XAC_NHAN',10,54),(15,'2026-12-23 21:14:18.699365','2026-12-23 21:14:18.699365','Thanh toán thẻ không thành công: Tài khoản không đủ số dư','DA_HUY',NULL,54),(16,'2026-12-23 21:14:19.028699','2026-12-23 21:14:19.028699',NULL,'CHUA_XAC_NHAN',10,55),(17,'2026-12-23 21:14:22.457441','2026-12-23 21:14:22.457441',NULL,'CHUA_XAC_NHAN',10,56),(18,'2026-12-23 21:14:25.883874','2026-12-23 21:14:25.883874',NULL,'CHUA_XAC_NHAN',10,57),(19,'2026-12-23 21:14:30.148772','2026-12-23 21:14:30.148772','Đã thanh toán bằng thẻ (mã CARD-55-5)','DA_XAC_NHAN',NULL,55),(20,'2026-12-23 21:14:45.212472','2026-12-23 21:14:45.212472','Thanh toán thẻ không thành công: Tài khoản không đủ số dư','DA_HUY',NULL,56),(21,'2026-12-23 21:14:45.261758','2026-12-23 21:14:45.261758','Thanh toán thẻ không thành công: Ngân hàng không ghi nhận giao dịch','DA_HUY',NULL,57);
/*!40000 ALTER TABLE `order_status_history` ENABLE KEYS */;
UNLOCK TABLES;
DROP TABLE IF EXISTS `orders`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `orders` (
  `id` bigint NOT NULL AUTO_INCREMENT,
  `created_at` datetime(6) DEFAULT NULL,
  `updated_at` datetime(6) DEFAULT NULL,
  `code` varchar(50) DEFAULT NULL,
  `discount_amount` double DEFAULT NULL,
  `final_amount` double DEFAULT NULL,
  `note` varchar(255) DEFAULT NULL,
  `order_date` datetime(6) DEFAULT NULL,
  `status` varchar(30) DEFAULT NULL,
  `total_amount` double DEFAULT NULL,
  `address_id` bigint DEFAULT NULL,
  `created_by` bigint DEFAULT NULL,
  `customer_id` bigint DEFAULT NULL,
  `payment_status` enum('CHO_THANH_TOAN','CHUA_THANH_TOAN','DA_THANH_TOAN','THAT_BAI') DEFAULT NULL,
  `handled_by` bigint DEFAULT NULL,
  `store_id` bigint DEFAULT NULL,
  `cancel_reason` varchar(255) DEFAULT NULL,
  `coins_earned` int DEFAULT NULL,
  `coins_used` int DEFAULT NULL,
  `completed_at` datetime(6) DEFAULT NULL,
  `coupon_code` varchar(50) DEFAULT NULL,
  `delivery_reminded_at` datetime(6) DEFAULT NULL,
  `discount_note` varchar(255) DEFAULT NULL,
  `payment_method` varchar(20) DEFAULT NULL,
  `receiver_name` varchar(100) DEFAULT NULL,
  `receiver_phone` varchar(20) DEFAULT NULL,
  `shipping_address` varchar(500) DEFAULT NULL,
  `shipping_fee` double DEFAULT NULL,
  `shipping_carrier` varchar(50) DEFAULT NULL,
  `tracking_code` varchar(50) DEFAULT NULL,
  `internal_note` text,
  `internal_note_at` datetime(6) DEFAULT NULL,
  `store_reminded_at` datetime(6) DEFAULT NULL,
  `internal_note_by` bigint DEFAULT NULL,
  PRIMARY KEY (`id`),
  UNIQUE KEY `UKgt3o4a5bqj59e9y6wakgk926t` (`code`),
  KEY `FKhlglkvf5i60dv6dn397ethgpt` (`address_id`),
  KEY `FKtjwuphstqm46uffgc7l1r27a9` (`created_by`),
  KEY `FKpxtb8awmi0dk6smoh2vp1litg` (`customer_id`),
  KEY `FK8lxf8qon3y0m0sqoicda38r2k` (`handled_by`),
  KEY `FKnqkwhwveegs6ne9ra90y1gq0e` (`store_id`),
  KEY `FKnk26r2u0obvxheg41yf5vxai0` (`internal_note_by`),
  KEY `idx_order_store_status` (`store_id`,`status`,`id`),
  KEY `idx_order_updated` (`updated_at`,`id`),
  KEY `idx_order_payment_pending` (`payment_method`,`payment_status`,`order_date`),
  CONSTRAINT `FK8lxf8qon3y0m0sqoicda38r2k` FOREIGN KEY (`handled_by`) REFERENCES `users` (`id`),
  CONSTRAINT `FKhlglkvf5i60dv6dn397ethgpt` FOREIGN KEY (`address_id`) REFERENCES `addresses` (`id`),
  CONSTRAINT `FKnk26r2u0obvxheg41yf5vxai0` FOREIGN KEY (`internal_note_by`) REFERENCES `users` (`id`),
  CONSTRAINT `FKnqkwhwveegs6ne9ra90y1gq0e` FOREIGN KEY (`store_id`) REFERENCES `stores` (`id`),
  CONSTRAINT `FKpxtb8awmi0dk6smoh2vp1litg` FOREIGN KEY (`customer_id`) REFERENCES `customers` (`id`),
  CONSTRAINT `FKtjwuphstqm46uffgc7l1r27a9` FOREIGN KEY (`created_by`) REFERENCES `users` (`id`)
) ENGINE=InnoDB AUTO_INCREMENT=58 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

LOCK TABLES `orders` WRITE;
/*!40000 ALTER TABLE `orders` DISABLE KEYS */;
INSERT INTO `orders` VALUES (49,'2026-11-12 21:47:05.263702','2026-11-15 21:22:48.259607','ORD-261112-KPTQ78',0,39300000,NULL,'2026-11-12 21:47:05.260193','HOAN_THANH',39300000,NULL,NULL,NULL,'DA_THANH_TOAN',13,1,NULL,NULL,NULL,'2026-11-15 21:22:48.244400',NULL,NULL,NULL,'COD',NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL),(50,'2026-11-15 21:03:47.878918','2026-11-15 21:22:03.856879','ORD-261115-3GRJAW',0,55000000,NULL,'2026-11-15 21:03:47.878918','HOAN_THANH',55000000,2,10,2,'DA_THANH_TOAN',NULL,1,NULL,550000,NULL,'2026-11-15 21:22:03.585694',NULL,NULL,NULL,'COD','Khách hàng 01','0900000001','Số 1 Nguyễn Huệ, Phường Bến Nghé, Quận 1, TP. Hồ Chí Minh',0,'Giao Hàng Nhanh',NULL,NULL,NULL,NULL,NULL),(51,'2026-12-23 21:10:51.960596','2026-12-23 21:10:52.979481','ORD-261223-XBFKG8',0,4400000,NULL,'2026-12-23 21:10:51.959689','DA_XAC_NHAN',4400000,NULL,10,2,'DA_THANH_TOAN',NULL,1,NULL,NULL,NULL,NULL,NULL,NULL,NULL,'MOCK','Khách hàng 01','0900000001','Số 1 Nguyễn Huệ, Phường Bến Nghé, Quận 1, TP. Hồ Chí Minh',0,NULL,NULL,NULL,NULL,NULL,NULL),(52,'2026-12-23 21:10:53.274841','2026-12-23 21:10:53.375581','ORD-261223-UG7RDL',0,4400000,NULL,'2026-12-23 21:10:53.274841','DA_HUY',4400000,NULL,10,2,'THAT_BAI',NULL,1,'Thanh toán thẻ không thành công: Tài khoản không đủ số dư',NULL,NULL,NULL,NULL,NULL,NULL,'MOCK','Khách hàng 01','0900000001','Số 1 Nguyễn Huệ, Phường Bến Nghé, Quận 1, TP. Hồ Chí Minh',0,NULL,NULL,NULL,NULL,NULL,NULL),(53,'2026-12-23 21:10:53.675296','2026-12-23 21:11:10.203114','ORD-261223-GVGF5E',0,4400000,NULL,'2026-12-23 21:10:53.675296','DA_XAC_NHAN',4400000,NULL,10,2,'DA_THANH_TOAN',NULL,1,NULL,NULL,NULL,NULL,NULL,NULL,NULL,'MOCK','Khách hàng 01','0900000001','Số 1 Nguyễn Huệ, Phường Bến Nghé, Quận 1, TP. Hồ Chí Minh',0,NULL,NULL,NULL,NULL,NULL,NULL),(54,'2026-12-23 21:14:18.460912','2026-12-23 21:14:18.688589','ORD-261223-9FNWZV',0,4400000,NULL,'2026-12-23 21:14:18.460912','DA_HUY',4400000,NULL,10,2,'THAT_BAI',NULL,1,'Thanh toán thẻ không thành công: Tài khoản không đủ số dư',NULL,NULL,NULL,NULL,NULL,NULL,'MOCK','Khách hàng 01','0900000001','Số 1 Nguyễn Huệ, Phường Bến Nghé, Quận 1, TP. Hồ Chí Minh',0,NULL,NULL,NULL,NULL,NULL,NULL),(55,'2026-12-23 21:14:19.021688','2026-12-23 21:14:30.157299','ORD-261223-5W28KJ',0,4400000,NULL,'2026-12-23 21:14:19.021140','DA_XAC_NHAN',4400000,NULL,10,2,'DA_THANH_TOAN',NULL,1,NULL,NULL,NULL,NULL,NULL,NULL,NULL,'MOCK','Khách hàng 01','0900000001','Số 1 Nguyễn Huệ, Phường Bến Nghé, Quận 1, TP. Hồ Chí Minh',0,NULL,NULL,NULL,NULL,NULL,NULL),(56,'2026-12-23 21:14:22.449516','2026-12-23 21:14:45.204951','ORD-261223-B9P485',0,4400000,NULL,'2026-12-23 21:14:22.449516','DA_HUY',4400000,NULL,10,2,'THAT_BAI',NULL,1,'Thanh toán thẻ không thành công: Tài khoản không đủ số dư',NULL,NULL,NULL,NULL,NULL,NULL,'MOCK','Khách hàng 01','0900000001','Số 1 Nguyễn Huệ, Phường Bến Nghé, Quận 1, TP. Hồ Chí Minh',0,NULL,NULL,NULL,NULL,NULL,NULL),(57,'2026-12-23 21:14:25.876260','2026-12-23 21:14:45.255755','ORD-261223-SQKJV8',0,4400000,NULL,'2026-12-23 21:14:25.876260','DA_HUY',4400000,NULL,10,2,'THAT_BAI',NULL,1,'Thanh toán thẻ không thành công: Ngân hàng không ghi nhận giao dịch',NULL,NULL,NULL,NULL,NULL,NULL,'MOCK','Khách hàng 01','0900000001','Số 1 Nguyễn Huệ, Phường Bến Nghé, Quận 1, TP. Hồ Chí Minh',0,NULL,NULL,NULL,NULL,NULL,NULL);
/*!40000 ALTER TABLE `orders` ENABLE KEYS */;
UNLOCK TABLES;
DROP TABLE IF EXISTS `password_reset_codes`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `password_reset_codes` (
  `id` bigint NOT NULL AUTO_INCREMENT,
  `created_at` datetime(6) DEFAULT NULL,
  `updated_at` datetime(6) DEFAULT NULL,
  `attempts` int NOT NULL,
  `code_hash` varchar(100) NOT NULL,
  `expires_at` datetime(6) NOT NULL,
  `used_at` datetime(6) DEFAULT NULL,
  `user_id` bigint NOT NULL,
  PRIMARY KEY (`id`),
  KEY `idx_reset_code_user` (`user_id`,`id`),
  CONSTRAINT `FKke97isexxbl8lf7yibo6q02ir` FOREIGN KEY (`user_id`) REFERENCES `users` (`id`)
) ENGINE=InnoDB AUTO_INCREMENT=3 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

LOCK TABLES `password_reset_codes` WRITE;
/*!40000 ALTER TABLE `password_reset_codes` DISABLE KEYS */;
/*!40000 ALTER TABLE `password_reset_codes` ENABLE KEYS */;
UNLOCK TABLES;
DROP TABLE IF EXISTS `payments`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `payments` (
  `id` bigint NOT NULL AUTO_INCREMENT,
  `created_at` datetime(6) DEFAULT NULL,
  `updated_at` datetime(6) DEFAULT NULL,
  `amount` double DEFAULT NULL,
  `paid_at` datetime(6) DEFAULT NULL,
  `payment_method` varchar(50) DEFAULT NULL,
  `status` int DEFAULT NULL,
  `transaction_code` varchar(100) DEFAULT NULL,
  `order_id` bigint NOT NULL,
  `bank_code` varchar(30) DEFAULT NULL,
  `gateway_transaction_no` varchar(50) DEFAULT NULL,
  `response_code` varchar(10) DEFAULT NULL,
  `message` varchar(255) DEFAULT NULL,
  `scenario` varchar(20) DEFAULT NULL,
  PRIMARY KEY (`id`),
  KEY `FK81gagumt0r8y3rmudcgpbk42l` (`order_id`),
  CONSTRAINT `FK81gagumt0r8y3rmudcgpbk42l` FOREIGN KEY (`order_id`) REFERENCES `orders` (`id`)
) ENGINE=InnoDB AUTO_INCREMENT=8 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

LOCK TABLES `payments` WRITE;
/*!40000 ALTER TABLE `payments` DISABLE KEYS */;
INSERT INTO `payments` VALUES (1,'2026-12-23 21:10:52.278549','2026-12-23 21:10:52.980467',4400000,'2026-12-23 21:10:52.967426','MOCK',2,'CARD-51-1',51,NULL,'BNKB93D15AC','00','Giao dịch thành công','SUCCESS'),(2,'2026-12-23 21:10:53.324412','2026-12-23 21:10:53.359985',4400000,NULL,'MOCK',3,'CARD-52-2',52,NULL,NULL,'51','Tài khoản không đủ số dư','FAIL'),(3,'2026-12-23 21:10:53.724161','2026-12-23 21:11:10.203114',4400000,'2026-12-23 21:11:10.189513','MOCK',2,'CARD-53-3',53,NULL,'BNK5F5551F9','00','Giao dịch thành công','SLOW'),(4,'2026-12-23 21:14:18.564589','2026-12-23 21:14:18.659514',4400000,NULL,'MOCK',3,'CARD-54-4',54,NULL,NULL,'51','Tài khoản không đủ số dư','FAIL'),(5,'2026-12-23 21:14:19.079803','2026-12-23 21:14:30.157299',4400000,'2026-12-23 21:14:30.145770','MOCK',2,'CARD-55-5',55,NULL,'BNK68A194B2','00','Giao dịch thành công','SLOW'),(6,'2026-12-23 21:14:22.491995','2026-12-23 21:14:45.196933',4400000,NULL,'MOCK',3,'CARD-56-6',56,NULL,NULL,'51','Tài khoản không đủ số dư','SLOW_FAIL'),(7,'2026-12-23 21:14:25.916166','2026-12-23 21:14:45.247118',4400000,NULL,'MOCK',3,'CARD-57-7',57,NULL,NULL,NULL,'Ngân hàng không ghi nhận giao dịch','ERROR');
/*!40000 ALTER TABLE `payments` ENABLE KEYS */;
UNLOCK TABLES;
DROP TABLE IF EXISTS `product_images`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `product_images` (
  `id` bigint NOT NULL AUTO_INCREMENT,
  `created_at` datetime(6) DEFAULT NULL,
  `updated_at` datetime(6) DEFAULT NULL,
  `image_url` varchar(255) NOT NULL,
  `is_main` bit(1) DEFAULT NULL,
  `sort_order` int DEFAULT NULL,
  `product_id` bigint NOT NULL,
  PRIMARY KEY (`id`),
  KEY `FKqnq71xsohugpqwf3c9gxmsuy` (`product_id`),
  CONSTRAINT `FKqnq71xsohugpqwf3c9gxmsuy` FOREIGN KEY (`product_id`) REFERENCES `products` (`id`)
) ENGINE=InnoDB AUTO_INCREMENT=103 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

LOCK TABLES `product_images` WRITE;
/*!40000 ALTER TABLE `product_images` DISABLE KEYS */;
INSERT INTO `product_images` VALUES (64,'2026-01-12 00:21:19.564190','2026-01-12 00:21:19.564190','/uploads/products/1768152079549_Giày Nike Kobe 6 Protro ‘Total Orange’ IH1871-800.png',NULL,NULL,4),(65,'2026-01-12 00:21:41.881082','2026-01-12 00:21:41.881082','/uploads/products/1768152101857_Giày Nike Air Jordan 1 Low ‘Red White’ 553558-166.png',NULL,NULL,5),(66,'2026-01-12 00:22:15.807613','2026-01-12 00:22:15.807613','/uploads/products/1768152135787_Giày Wilson Rush Pro 4.5 ‘Red White’ WRS336670U.png',NULL,NULL,6),(67,'2026-01-12 00:22:35.036712','2026-01-12 00:22:35.036712','/uploads/products/1768152155020_Giày Asics Gel-Resolution X Night Energy ‘Black Prism Blue’ 1041A526-960.png',NULL,NULL,7),(68,'2026-01-12 00:22:53.808716','2026-01-12 00:22:53.808716','/uploads/products/1768152173789_Giày Nike Kobe 9 EM ‘Gym Red’ 652908-606.png',NULL,NULL,8),(69,'2026-01-12 00:24:00.890926','2026-01-12 00:24:00.890926','/uploads/products/1768152240875_Giày Nike Court Air Zoom Vapor 12 HC ‘Pale Ivory Sail’ FV5554-104.png',NULL,NULL,10),(70,'2026-01-12 00:24:17.618465','2026-01-12 00:24:17.618465','/uploads/products/1768152257604_Giày Asics GEL-RESOLUTION X WIDE ‘White’ 1042A278-102.png',NULL,NULL,11),(72,'2026-01-12 00:25:06.358665','2026-01-12 00:25:06.358665','/uploads/products/1768152306342_Giày Adidas Climamog ‘Off White’ JQ8739.png',NULL,NULL,13),(73,'2026-01-12 00:25:23.471019','2026-01-12 00:25:23.471019','/uploads/products/1768152323460_Giày Nike Air Jordan 4 RM ‘Light Brown’ FQ7940-200.png',NULL,NULL,14),(74,'2026-01-12 00:25:56.940745','2026-01-12 00:25:56.940745','/uploads/products/1768152356928_Giày Asics Gel-Resolution X Night Energy ‘Black Prism Blue’ 1041A526-960.png',NULL,NULL,15),(75,'2026-01-12 00:26:12.480085','2026-01-12 00:26:12.480085','/uploads/products/1768152372464_Giày Nike Air Jordan 4 ‘Black Cat’ FV5029-010.png',NULL,NULL,16),(76,'2026-01-12 00:26:24.152678','2026-01-12 00:26:24.152678','/uploads/products/1768152384138_Giày Onitsuka Tiger Mexico 66 Silver White THL7C2-9399.png',NULL,NULL,17),(77,'2026-01-12 00:26:39.559950','2026-01-12 00:26:39.559950','/uploads/products/1768152399547_Giày Nike Air Jordan 1 Low ‘Shattered Backboard’ 553558-081.png',NULL,NULL,18),(78,'2026-01-12 00:29:26.534971','2026-01-12 00:29:26.534971','/uploads/products/1768152566520_Giày Nike Air Jordan 1 Low SE ‘Flight Club’ DX4334-008.png',NULL,NULL,19),(79,'2026-01-12 00:29:40.631016','2026-01-12 00:29:40.631016','/uploads/products/1768152580617_Giày Converse Chuck 70 Hi De Luxe Pointed ‘Black White’ A13016C.png',NULL,NULL,20),(81,'2026-01-12 02:09:10.900875','2026-01-12 02:09:10.900875','/uploads/products/1768158550881_Áo Nike Sportswear Tech Fleece Zip Hoodie \'Sesame\' DM6475-072.png',NULL,NULL,64),(82,'2026-01-12 02:09:30.783414','2026-01-12 02:09:30.783414','/uploads/products/1768158570764_Áo Nike Sportswear Swoosh Polo Knit \'Black White\' CJ4909-011.png',NULL,NULL,65),(83,'2026-01-12 02:09:52.245959','2026-01-12 02:09:52.245959','/uploads/products/1768158592231_Áo Nike Sportswear Club PrimaLoft \'Black\' FB7374-010.png',NULL,NULL,66),(84,'2026-01-12 02:10:18.542522','2026-01-12 02:10:18.542522','/uploads/products/1768158618525_Áo Nike Club Futura \'Black\' FZ0657-010.png',NULL,NULL,67),(85,'2026-01-12 02:10:35.552024','2026-01-12 02:10:35.552024','/uploads/products/1768158635537_Áo Nike x Off-White MC T-Shirt \'Kelly Green\' DV4454-389.png',NULL,NULL,68),(86,'2026-01-12 02:11:24.321406','2026-01-12 02:11:24.321406','/uploads/products/1768158684308_Áo Adidas Jersey T-Shirt \'Black\' IW3635.png',NULL,NULL,69),(87,'2026-01-12 02:11:39.013969','2026-01-12 02:11:39.013969','/uploads/products/1768158698997_Áo Adidas Big Trefoil Track Jacket \'Black\' FM9892.png',NULL,NULL,70),(88,'2026-01-12 02:11:48.419140','2026-01-12 02:11:48.419140','/uploads/products/1768158708396_Áo Adidas Manchester United 2425 Home Jersey \'Red\' IU1397.png',NULL,NULL,71),(89,'2026-01-12 02:12:00.150281','2026-01-12 02:12:00.150281','/uploads/products/1768158720136_Áo Adidas Real Madrid 1920 Third Jersey \'Green\' EH5128.png',NULL,NULL,72),(90,'2026-01-12 02:12:21.216196','2026-01-12 02:12:21.216196','/uploads/products/1768158741191_Áo The North Face Simple Dome T-Shirt \'Blue\' NF0A882Y-RI3.png',NULL,NULL,73),(91,'2026-01-12 02:13:17.526231','2026-01-12 02:13:17.526231','/uploads/products/1768158797511_Quần Nike Sportswear Club Fleece Pants \'Black\' BV2671-010.png',NULL,NULL,74),(92,'2026-01-12 02:13:54.707163','2026-01-12 02:13:54.707163','/uploads/products/1768158834694_Quần Nike Sportswear Tech Fleece Jogger \'Grey\' CU4495-063.png',NULL,NULL,75),(93,'2026-01-12 02:14:20.703685','2026-01-12 02:14:20.703685','/uploads/products/1768158860683_Quần Nike Dri-FIT Standard Issue Basketball Pants \'Black\' CK6360-010.png',NULL,NULL,76),(94,'2026-01-12 02:14:41.267029','2026-01-12 02:14:41.267029','/uploads/products/1768158881253_Quần Nike ACG Smith Summit Cargo Pants \'Olive\' DC9073-222.png',NULL,NULL,77),(95,'2026-01-12 02:15:02.149494','2026-01-12 02:15:02.149494','/uploads/products/1768158902129_Quần Adidas Essentials Fleece Pants \'Black\' GK9654.png',NULL,NULL,78),(96,'2026-01-12 02:15:20.542595','2026-01-12 02:15:20.542595','/uploads/products/1768158920529_Quần Adidas Originals Adicolor Classics SST Track Pants \'Black\' GF0210.png',NULL,NULL,79),(97,'2026-01-12 02:15:34.110939','2026-01-12 02:15:34.110939','/uploads/products/1768158934098_Quần Adidas Tiro 23 Training Pants \'Black\' HS7232.png',NULL,NULL,80),(100,'2026-01-12 02:16:29.900069','2026-01-12 02:16:29.900069','/uploads/products/1768158989887_Quần The North Face Exploration Convertible Pants \'Black\' NF0A5IG0-KX7.png',NULL,NULL,82),(101,'2026-01-12 02:16:44.004479','2026-01-12 02:16:44.004479','/uploads/products/1768159003989_Quần The North Face Never Stop Wearing Jogger \'Grey\' NF0A7UJP-DYY.png',NULL,NULL,83),(102,'2026-01-12 02:21:19.893452','2026-01-12 02:21:19.893452','/uploads/products/1768159279880_Quần Adidas Z.N.E Premium Pants \'Grey\' IN5129.png',NULL,NULL,81);
/*!40000 ALTER TABLE `product_images` ENABLE KEYS */;
UNLOCK TABLES;
DROP TABLE IF EXISTS `product_questions`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `product_questions` (
  `id` bigint NOT NULL AUTO_INCREMENT,
  `created_at` datetime(6) DEFAULT NULL,
  `updated_at` datetime(6) DEFAULT NULL,
  `answer` varchar(1000) DEFAULT NULL,
  `answered_at` datetime(6) DEFAULT NULL,
  `question` varchar(500) NOT NULL,
  `answered_by` bigint DEFAULT NULL,
  `product_id` bigint NOT NULL,
  `user_id` bigint NOT NULL,
  PRIMARY KEY (`id`),
  KEY `idx_question_product` (`product_id`,`id`),
  KEY `idx_question_user_product` (`user_id`,`product_id`),
  KEY `FKeag6tsht2vncj5b16a7q5eq1d` (`answered_by`),
  CONSTRAINT `FK2316nred1rnt8ho92toi8cr43` FOREIGN KEY (`user_id`) REFERENCES `users` (`id`),
  CONSTRAINT `FKeag6tsht2vncj5b16a7q5eq1d` FOREIGN KEY (`answered_by`) REFERENCES `users` (`id`),
  CONSTRAINT `FKmb74hgsft9ibnqeb5kqile518` FOREIGN KEY (`product_id`) REFERENCES `products` (`id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

LOCK TABLES `product_questions` WRITE;
/*!40000 ALTER TABLE `product_questions` DISABLE KEYS */;
/*!40000 ALTER TABLE `product_questions` ENABLE KEYS */;
UNLOCK TABLES;
DROP TABLE IF EXISTS `product_review_images`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `product_review_images` (
  `review_id` bigint NOT NULL,
  `image_url` varchar(255) NOT NULL,
  `sort_order` int NOT NULL,
  PRIMARY KEY (`review_id`,`sort_order`),
  CONSTRAINT `FKbevcwpq3yknf6q1e0xfg36g89` FOREIGN KEY (`review_id`) REFERENCES `product_reviews` (`id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

LOCK TABLES `product_review_images` WRITE;
/*!40000 ALTER TABLE `product_review_images` DISABLE KEYS */;
/*!40000 ALTER TABLE `product_review_images` ENABLE KEYS */;
UNLOCK TABLES;
DROP TABLE IF EXISTS `product_reviews`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `product_reviews` (
  `id` bigint NOT NULL AUTO_INCREMENT,
  `created_at` datetime(6) DEFAULT NULL,
  `updated_at` datetime(6) DEFAULT NULL,
  `comment` varchar(1000) DEFAULT NULL,
  `edited_at` datetime(6) DEFAULT NULL,
  `helpful_count` int DEFAULT NULL,
  `order_code` varchar(50) DEFAULT NULL,
  `rating` int NOT NULL,
  `replied_at` datetime(6) DEFAULT NULL,
  `store_reply` varchar(1000) DEFAULT NULL,
  `variant_label` varchar(100) DEFAULT NULL,
  `product_id` bigint NOT NULL,
  `replied_by` bigint DEFAULT NULL,
  `user_id` bigint NOT NULL,
  PRIMARY KEY (`id`),
  UNIQUE KEY `uk_review_user_product` (`user_id`,`product_id`),
  KEY `idx_review_product` (`product_id`,`id`),
  KEY `FKq70dpdcn0sijdsnll13rbqesu` (`replied_by`),
  CONSTRAINT `FK35kxxqe2g9r4mww80w9e3tnw9` FOREIGN KEY (`product_id`) REFERENCES `products` (`id`),
  CONSTRAINT `FK58i39bhws2hss3tbcvdmrm60f` FOREIGN KEY (`user_id`) REFERENCES `users` (`id`),
  CONSTRAINT `FKq70dpdcn0sijdsnll13rbqesu` FOREIGN KEY (`replied_by`) REFERENCES `users` (`id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

LOCK TABLES `product_reviews` WRITE;
/*!40000 ALTER TABLE `product_reviews` DISABLE KEYS */;
/*!40000 ALTER TABLE `product_reviews` ENABLE KEYS */;
UNLOCK TABLES;
DROP TABLE IF EXISTS `product_variant_images`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `product_variant_images` (
  `id` bigint NOT NULL AUTO_INCREMENT,
  `created_at` datetime(6) DEFAULT NULL,
  `updated_at` datetime(6) DEFAULT NULL,
  `image_url` varchar(255) NOT NULL,
  `is_main` bit(1) DEFAULT NULL,
  `sort_order` int DEFAULT NULL,
  `product_variant_id` bigint NOT NULL,
  PRIMARY KEY (`id`),
  KEY `FKk3x4ac0ubp5qcjicfm4nm35sy` (`product_variant_id`),
  CONSTRAINT `FKk3x4ac0ubp5qcjicfm4nm35sy` FOREIGN KEY (`product_variant_id`) REFERENCES `product_variants` (`id`)
) ENGINE=InnoDB AUTO_INCREMENT=20 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

LOCK TABLES `product_variant_images` WRITE;
/*!40000 ALTER TABLE `product_variant_images` DISABLE KEYS */;
INSERT INTO `product_variant_images` VALUES (1,'2026-01-11 22:35:02.444846','2026-01-11 22:35:02.444846','/uploads/products/1768145702423_Giày Adidas Samba Classic ‘White’.png',NULL,NULL,2),(2,'2026-01-12 00:09:48.705497','2026-01-12 00:09:48.706494','/uploads/products/1768151388663_Giày Adidas Samba Classic ‘White’.png',NULL,NULL,2),(3,'2026-01-12 00:42:24.286068','2026-01-12 00:42:24.286068','/uploads/products/1768153344274_Giày Nike Kobe 6 Protro ‘Total Orange’ IH1871-800.png',NULL,NULL,2),(4,'2026-01-12 03:30:01.633129','2026-01-12 03:30:01.633129','/uploads/products/1768163401582_Túi Gucci GG Embossed Tote Bag \'Black\' 625774-1W3AN-1000.png',NULL,NULL,41),(5,'2026-01-12 03:41:13.205953','2026-01-12 03:41:13.205953','/uploads/products/1768164073189_Túi Gucci Medium Top Handle With Bamboo \'Black\' Leather 672206-10ODP-1060.png',NULL,NULL,42),(6,'2026-01-12 03:42:07.158392','2026-01-12 03:42:07.158392','/uploads/products/1768164127143_Túi Gucci Bamboo Diva Small Handle Bag \'Black\' 827750-AAEVT-1000.png',NULL,NULL,45),(7,'2026-01-12 03:42:30.628858','2026-01-12 03:42:30.628858','/uploads/products/1768164150612_Túi Gucci GG Marmont Matelassé Mini Bag \'Red\' 448065-DTD1T-6433.png',NULL,NULL,46),(8,'2026-01-12 03:42:53.388622','2026-01-12 03:42:53.388622','/uploads/products/1768164173372_Túi Gucci Arli Shoulder Bag \'Red\' 550126-0V1IG-6663.png',NULL,NULL,50),(9,'2026-01-12 03:43:27.999177','2026-01-12 03:43:27.999177','/uploads/products/1768164207975_Túi Gucci Bamboo 1947 Small Top Handle Bag \'Ivory Canvas\' 675797-U1WBT-9286.png',NULL,NULL,51),(10,'2026-01-12 03:43:59.148729','2026-01-12 03:43:59.148729','/uploads/products/1768164239130_Túi Gucci Go Small Shoulder Bag \'Black\' 826761-FAEKK-1000.png',NULL,NULL,52),(11,'2026-01-12 03:45:46.474714','2026-01-12 03:45:46.474714','/uploads/products/1768164346458_Túi Prada Logo \'Black\' 1BB081-2FLC-F0002.png',NULL,NULL,53),(12,'2026-01-12 03:46:18.310783','2026-01-12 03:46:18.310783','/uploads/products/1768164378291_Túi Bally Clutch 26 \'Dark Brown\' 6235420.png',NULL,NULL,54),(13,'2026-01-12 03:47:03.914748','2026-01-12 03:47:03.914748','/uploads/products/1768164423901_Túi Bally Crystalia Shoulder Bag \'Beige\' CRYSTALIA-XS-ST-135O.png',NULL,NULL,55),(14,'2026-01-12 03:47:24.051659','2026-01-12 03:47:24.052575','/uploads/products/1768164444037_Túi Louis Vuitton Clutch \'Monogram\' M46544.png',NULL,NULL,56),(15,'2026-01-12 03:47:40.873457','2026-01-12 03:47:40.873457','/uploads/products/1768164460855_Túi Louis Vuitton CarryAll PM Bag \'Brown\' M46203.png',NULL,NULL,57),(16,'2026-01-12 03:48:01.528177','2026-01-12 03:48:01.528177','/uploads/products/1768164481510_Túi Louis Vuitton District Messenger \'Brown\' M45272.png',NULL,NULL,58),(17,'2026-01-12 03:48:21.069336','2026-01-12 03:48:21.069336','/uploads/products/1768164501056_Túi Louis Vuitton Multi Pochette Accessoires Bag \'Cream\' M45983.png',NULL,NULL,59),(18,'2026-01-12 03:48:50.612128','2026-01-12 03:48:50.612128','/uploads/products/1768164530598_Túi Adidas Waist Bag \'Black\' ED6876.png',NULL,NULL,60),(19,'2026-01-12 10:29:32.381980','2026-01-12 10:29:32.381980','/uploads/products/1768188571731_Giày Nike Kobe 6 Protro ‘Total Orange’ IH1871-800.png',NULL,NULL,3);
/*!40000 ALTER TABLE `product_variant_images` ENABLE KEYS */;
UNLOCK TABLES;
DROP TABLE IF EXISTS `product_variants`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `product_variants` (
  `id` bigint NOT NULL AUTO_INCREMENT,
  `created_at` datetime(6) DEFAULT NULL,
  `updated_at` datetime(6) DEFAULT NULL,
  `color` varchar(50) DEFAULT NULL,
  `price` double DEFAULT NULL,
  `size` varchar(20) DEFAULT NULL,
  `sku` varchar(50) DEFAULT NULL,
  `status` int DEFAULT NULL,
  `product_id` bigint NOT NULL,
  `image_url` varchar(255) DEFAULT NULL,
  `cost_price` double DEFAULT NULL,
  PRIMARY KEY (`id`),
  UNIQUE KEY `UKq935p2d1pbjm39n0063ghnfgn` (`sku`),
  KEY `FKosqitn4s405cynmhb87lkvuau` (`product_id`),
  CONSTRAINT `FKosqitn4s405cynmhb87lkvuau` FOREIGN KEY (`product_id`) REFERENCES `products` (`id`)
) ENGINE=InnoDB AUTO_INCREMENT=61 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

LOCK TABLES `product_variants` WRITE;
/*!40000 ALTER TABLE `product_variants` DISABLE KEYS */;
INSERT INTO `product_variants` VALUES (2,'2026-01-11 22:30:31.181144','2026-01-11 22:30:31.181652','Black White',2000000,'40','JQ8739',1,13,NULL,NULL),(3,'2026-01-12 00:43:45.526408','2026-01-12 00:43:45.526408','Total Orange',12900000,'42','IH1871-800',1,4,'/uploads/products/1768188571731_Giày Nike Kobe 6 Protro ‘Total Orange’ IH1871-800.png',NULL),(5,'2026-01-12 00:53:19.101504','2026-01-12 00:53:19.101504','‘Red White',3350000,'40','553558-166',1,5,NULL,NULL),(6,'2026-01-12 00:54:08.111530','2026-01-12 00:54:08.111530','‘Red White',4750000,'40','‘WRS336670U',1,6,NULL,NULL),(8,'2026-01-12 00:57:53.235653','2026-01-12 00:57:53.235653','‘Black Prism Blue',4500000,'41','1041A526-960',1,7,NULL,NULL),(9,'2026-01-12 00:58:47.194534','2026-01-12 00:58:47.194534','‘Gym Red',9000000,'42','652908-606',1,8,NULL,NULL),(10,'2026-01-12 01:00:46.007649','2026-01-28 20:19:56.517336','‘Pale Ivory Sail\'',4500000,'42','FV5554-104',1,10,NULL,NULL),(11,'2026-01-12 01:09:54.294489','2026-01-12 01:09:54.294489','White',4350000,'42','1042A278-102',1,11,NULL,NULL),(13,'2026-01-12 01:10:55.092377','2026-01-12 01:10:55.092377','‘Light Brown',3500000,'42','FQ7940-200',1,14,NULL,NULL),(15,'2026-01-12 01:13:28.711149','2026-01-12 01:13:28.711149','‘Black Cat',6750000,'43','FV5029-010',1,16,NULL,NULL),(16,'2026-01-12 01:14:01.284973','2026-01-12 01:14:01.284973','Silver White',3900000,'43','THL7C2-9399',1,17,NULL,NULL),(17,'2026-01-12 01:14:36.740493','2026-01-12 01:14:36.740493','‘Shattered Backboard',2900000,'43','553558-081',1,18,NULL,NULL),(18,'2026-01-12 01:15:03.880599','2026-01-12 01:15:03.880599','‘Flight Club',3900000,'43','DX4334-008',1,19,NULL,NULL),(19,'2026-01-12 01:15:38.950645','2026-01-12 01:15:38.950645','‘Black White',3900000,'41','A13016C',1,20,NULL,NULL),(20,'2026-01-12 01:55:28.177982','2026-11-09 22:24:16.759147','Sesame',3500000,'M','DM6475-072 ',1,64,NULL,87000),(21,'2026-01-12 01:56:28.791344','2026-01-12 01:56:28.791344','Black White',2600000,'XL','CJ4909-011',1,65,NULL,NULL),(22,'2026-01-12 01:56:54.268737','2026-01-12 01:56:54.268737','Black',3500000,'XL','FB7374-010',1,66,NULL,NULL),(23,'2026-01-12 01:57:11.128061','2026-11-09 22:24:16.776688','Black',3500000,'L','FZ0657-010',1,67,NULL,54000),(24,'2026-01-12 01:57:38.058376','2026-01-12 01:57:38.058376','Kelly Green',3100000,'L','DV4454-389',1,68,NULL,NULL),(25,'2026-01-12 01:57:53.443532','2026-01-12 01:57:53.443532','Black',3500000,'M','IW3635',1,68,NULL,NULL),(26,'2026-01-12 01:58:07.407146','2026-01-12 01:58:07.407146','Black',3500000,'XL','FM9892',1,69,NULL,NULL),(29,'2026-01-12 02:00:23.321025','2026-11-09 22:22:16.676582','Red',2200000,'L','IU1397',1,71,NULL,65000),(30,'2026-01-12 02:00:51.676272','2026-11-09 22:22:41.995234','Green',2500000,'L','EH5128',1,72,NULL,78000),(31,'2026-01-12 02:01:10.529907','2026-01-12 02:01:10.529907','Blue',4900000,'XL','NF0A882Y-RI3',1,73,NULL,NULL),(32,'2026-01-12 02:01:31.384718','2026-01-12 02:01:31.384718','Black',1850000,'XL','BV2671-010',1,74,NULL,NULL),(33,'2026-01-12 02:02:30.184636','2026-01-12 02:02:30.184636','Grey',3200000,'L','CU4495-063',1,75,NULL,NULL),(34,'2026-01-12 02:02:46.593384','2026-01-12 02:02:46.593384','Black',2500000,'L','CK6360-010',1,76,NULL,NULL),(35,'2026-01-12 02:03:02.303686','2026-01-12 02:03:02.303686','Olive',4200000,'L','DC9073-222',1,77,NULL,NULL),(36,'2026-01-12 02:03:16.743258','2026-01-12 02:03:16.743258','Black',1650000,'L','GK9654',1,78,NULL,NULL),(37,'2026-01-12 02:03:27.872622','2026-01-12 02:03:27.872622','Black',2200000,'L','GF0210',1,79,NULL,NULL),(38,'2026-01-12 02:03:57.715925','2026-01-12 02:03:57.715925','Grey',2800000,'XL','IN5129',1,81,NULL,NULL),(39,'2026-01-12 02:04:13.640596','2026-01-12 02:04:13.640596','Black',3500000,'XL','NF0A5IG0-KX7',1,82,NULL,NULL),(40,'2026-01-12 02:04:31.713550','2026-01-12 02:04:31.713550','Grey',2900000,'XL','NF0A7UJP-DYY',1,83,NULL,NULL),(41,'2026-01-12 02:54:58.541345','2026-01-12 02:54:58.541345','Black',100500000,'One Size','625774-1W3AN-1000 ',1,84,'/uploads/products/1768163401582_Túi Gucci GG Embossed Tote Bag \'Black\' 625774-1W3AN-1000.png',NULL),(42,'2026-01-12 02:55:12.632803','2026-01-12 02:55:12.632803','Black',133900000,'One Size','672206-10ODP-1060  ',1,85,'/uploads/products/1768164073189_Túi Gucci Medium Top Handle With Bamboo \'Black\' Leather 672206-10ODP-1060.png',NULL),(45,'2026-01-12 02:56:02.160752','2026-01-12 02:56:02.160752','Black',169000000,'One Size','827750-AAEVT-1000',1,86,NULL,NULL),(46,'2026-01-12 02:56:22.036347','2026-01-12 02:56:22.036347','Red',31900000,'One Size','448065-DTD1T-6433 ',1,87,'/uploads/products/1768164150612_Túi Gucci GG Marmont Matelassé Mini Bag \'Red\' 448065-DTD1T-6433.png',NULL),(50,'2026-01-12 02:59:37.500479','2026-01-12 02:59:37.500479','Red',59000000,'One Size','550126-0V1IG-6663',1,88,'/uploads/products/1768164173372_Túi Gucci Arli Shoulder Bag \'Red\' 550126-0V1IG-6663.png',NULL),(51,'2026-01-12 02:59:54.143241','2026-01-12 02:59:54.143241','Ivory Canvas',103900000,'One Size','675797-U1WBT-9286',1,89,'/uploads/products/1768164207975_Túi Gucci Bamboo 1947 Small Top Handle Bag \'Ivory Canvas\' 675797-U1WBT-9286.png',NULL),(52,'2026-01-12 03:00:12.014192','2026-01-12 03:00:12.014192','Black',115000000,'One Size','826761-FAEKK-1000',1,90,NULL,NULL),(53,'2026-01-12 03:02:15.586115','2026-01-12 03:02:15.586115','Black',73500000,'One Size','1BB081-2FLC-F0002',1,91,NULL,NULL),(54,'2026-01-12 03:02:33.664986','2026-01-12 03:02:33.664986','Dark Brown',12900000,'One Size','6235420',1,92,NULL,NULL),(55,'2026-01-12 03:02:52.049988','2026-01-12 03:02:52.049988','Beige',10000000,'One Size','CRYSTALIA-XS-ST-135O',1,93,NULL,NULL),(56,'2026-01-12 03:03:06.600701','2026-01-12 03:03:06.600701','Monogram',119000000,'One Size','M46544',1,94,NULL,NULL),(57,'2026-01-12 03:03:18.438080','2026-01-12 03:03:18.438080','Brown',85000000,'One Size','M46203',1,95,NULL,NULL),(58,'2026-01-12 03:03:32.679592','2026-01-12 03:03:32.679592','Brown',55000000,'One Size','M45272',1,96,NULL,NULL),(59,'2026-01-12 03:03:45.664594','2026-01-12 03:03:45.664594','Cream',79900000,'One Size','M45983',1,97,NULL,NULL),(60,'2026-01-12 03:03:58.608364','2026-01-12 03:03:58.608364','Black',1300000,'One Size','ED6876',1,98,NULL,NULL);
/*!40000 ALTER TABLE `product_variants` ENABLE KEYS */;
UNLOCK TABLES;
DROP TABLE IF EXISTS `product_view_days`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `product_view_days` (
  `id` bigint NOT NULL AUTO_INCREMENT,
  `created_at` datetime(6) DEFAULT NULL,
  `updated_at` datetime(6) DEFAULT NULL,
  `product_id` bigint NOT NULL,
  `store_id` bigint DEFAULT NULL,
  `view_date` date NOT NULL,
  `views` bigint NOT NULL,
  PRIMARY KEY (`id`),
  UNIQUE KEY `uk_view_product_day` (`product_id`,`view_date`),
  KEY `idx_view_store_day` (`store_id`,`view_date`)
) ENGINE=InnoDB AUTO_INCREMENT=32 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

LOCK TABLES `product_view_days` WRITE;
/*!40000 ALTER TABLE `product_view_days` DISABLE KEYS */;
INSERT INTO `product_view_days` VALUES (1,'2026-10-17 14:31:29.000000','2026-10-17 14:31:29.000000',82,1,'2026-10-17',1),(2,'2026-10-17 15:07:11.000000','2026-10-17 15:07:11.000000',18,1,'2026-10-17',1),(3,'2026-10-17 15:07:38.000000','2026-10-17 15:07:38.000000',76,1,'2026-10-17',1),(4,'2026-10-17 15:07:53.000000','2026-10-17 15:07:53.000000',77,1,'2026-10-17',1),(5,'2026-10-17 15:08:01.000000','2026-10-17 15:08:01.000000',16,1,'2026-10-17',1),(6,'2026-11-12 21:37:40.000000','2026-11-12 21:37:40.000000',91,1,'2026-11-12',1),(7,'2026-11-12 21:38:01.000000','2026-11-12 21:38:01.000000',88,1,'2026-11-12',1),(8,'2026-11-15 21:00:06.000000','2026-11-15 21:00:06.000000',93,1,'2026-11-15',1),(9,'2026-11-15 21:01:18.000000','2026-11-15 21:10:46.000000',96,1,'2026-11-15',3),(11,'2026-11-15 21:10:42.000000','2026-11-15 21:10:42.000000',90,1,'2026-11-15',1),(13,'2026-11-15 21:10:49.000000','2026-11-15 21:11:41.000000',94,1,'2026-11-15',3),(14,'2026-11-15 21:11:15.000000','2026-11-15 21:11:41.000000',92,1,'2026-11-15',3),(15,'2026-11-15 21:11:23.000000','2026-11-15 21:11:41.000000',91,1,'2026-11-15',3),(22,'2026-11-15 21:11:53.000000','2026-11-15 21:12:10.000000',83,1,'2026-11-15',3),(23,'2026-11-15 21:11:56.000000','2026-11-15 21:12:10.000000',82,1,'2026-11-15',3),(26,'2026-11-15 21:12:09.000000','2026-11-15 21:12:10.000000',77,1,'2026-11-15',2),(30,'2026-11-15 21:23:36.000000','2026-11-15 21:23:36.000000',4,1,'2026-11-15',1),(31,'2026-12-23 21:10:33.000000','2026-12-23 21:10:33.000000',98,1,'2026-12-23',1);
/*!40000 ALTER TABLE `product_view_days` ENABLE KEYS */;
UNLOCK TABLES;
DROP TABLE IF EXISTS `products`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `products` (
  `id` bigint NOT NULL AUTO_INCREMENT,
  `created_at` datetime(6) DEFAULT NULL,
  `updated_at` datetime(6) DEFAULT NULL,
  `base_price` double DEFAULT NULL,
  `description` text,
  `name` varchar(200) NOT NULL,
  `status` int DEFAULT NULL,
  `category_id` bigint DEFAULT NULL,
  `image_url` varchar(255) DEFAULT NULL,
  `store_id` bigint DEFAULT NULL,
  PRIMARY KEY (`id`),
  KEY `FKog2rp4qthbtt2lfyhfo32lsw9` (`category_id`),
  KEY `FKgcyffheofvmy2x5l78xam63mc` (`store_id`),
  CONSTRAINT `FKgcyffheofvmy2x5l78xam63mc` FOREIGN KEY (`store_id`) REFERENCES `stores` (`id`),
  CONSTRAINT `FKog2rp4qthbtt2lfyhfo32lsw9` FOREIGN KEY (`category_id`) REFERENCES `categories` (`id`)
) ENGINE=InnoDB AUTO_INCREMENT=99 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

LOCK TABLES `products` WRITE;
/*!40000 ALTER TABLE `products` DISABLE KEYS */;
INSERT INTO `products` VALUES (4,NULL,NULL,12900000,'Sở hữu ngay siêu phẩm chính hãng tại Fashion Store. Uy tín, tận tâm và luôn đảm bảo 100% chính hãng. Fashion Store cam kết phát hiện fake đền x2, hỗ trợ đổi trả, bảo hành sản phẩm và vệ sinh tại cửa hàng.','Giày Nike Kobe 6 Protro ‘Dodgers’ CW2190-400',1,10,'/uploads/products/1768152079549_Giày Nike Kobe 6 Protro ‘Total Orange’ IH1871-800.png',1),(5,NULL,NULL,3350000,'Sở hữu ngay siêu phẩm chính hãng tại Fashion Store. Uy tín, tận tâm và luôn đảm bảo 100% chính hãng. Fashion Store cam kết phát hiện fake đền x2, hỗ trợ đổi trả, bảo hành sản phẩm và vệ sinh tại cửa hàng.','Giày Nike Air Jordan 1 Low ‘Red White’ 553558-166',1,10,'/uploads/products/1768152101857_Giày Nike Air Jordan 1 Low ‘Red White’ 553558-166.png',1),(6,NULL,NULL,4750000,'Sở hữu ngay siêu phẩm chính hãng tại Fashion Store. Uy tín, tận tâm và luôn đảm bảo 100% chính hãng. Fashion Store cam kết phát hiện fake đền x2, hỗ trợ đổi trả, bảo hành sản phẩm và vệ sinh tại cửa hàng.','Giày Wilson Rush Pro 4.5 ‘Red White’ WRS336670U',1,10,'/uploads/products/1768152135787_Giày Wilson Rush Pro 4.5 ‘Red White’ WRS336670U.png',1),(7,NULL,NULL,3900000,'Sở hữu ngay siêu phẩm chính hãng tại Fashion Store. Uy tín, tận tâm và luôn đảm bảo 100% chính hãng. Fashion Store cam kết phát hiện fake đền x2, hỗ trợ đổi trả, bảo hành sản phẩm và vệ sinh tại cửa hàng.','Giày Asics Gel-Resolution X Wide ‘Midnight & Cream’ 1041A487-400',1,10,'/uploads/products/1768152155020_Giày Asics Gel-Resolution X Night Energy ‘Black Prism Blue’ 1041A526-960.png',1),(8,NULL,NULL,9000000,'Sở hữu ngay siêu phẩm chính hãng tại Fashion Store. Uy tín, tận tâm và luôn đảm bảo 100% chính hãng. Fashion Store cam kết phát hiện fake đền x2, hỗ trợ đổi trả, bảo hành sản phẩm và vệ sinh tại cửa hàng.','Giày Nike Kobe 9 EM ‘Gym Red’ 652908-606',1,10,'/uploads/products/1768152173789_Giày Nike Kobe 9 EM ‘Gym Red’ 652908-606.png',1),(10,NULL,NULL,4500000,'Sở hữu ngay siêu phẩm chính hãng tại Fashion Store. Uy tín, tận tâm và luôn đảm bảo 100% chính hãng. Fashion Store cam kết phát hiện fake đền x2, hỗ trợ đổi trả, bảo hành sản phẩm và vệ sinh tại cửa hàng.','Giày Nike Court Air Zoom Vapor 12 HC ‘Pale Ivory Sail’ FV5554-104',1,10,'/uploads/products/1768152240875_Giày Nike Court Air Zoom Vapor 12 HC ‘Pale Ivory Sail’ FV5554-104.png',1),(11,NULL,NULL,4350000,'Sở hữu ngay siêu phẩm chính hãng tại Fashion Store. Uy tín, tận tâm và luôn đảm bảo 100% chính hãng. Fashion Store cam kết phát hiện fake đền x2, hỗ trợ đổi trả, bảo hành sản phẩm và vệ sinh tại cửa hàng.','Giày Asics GEL-RESOLUTION X WIDE ‘White’ 1042A278-102',1,10,'/uploads/products/1768152257604_Giày Asics GEL-RESOLUTION X WIDE ‘White’ 1042A278-102.png',1),(13,NULL,NULL,4500000,'Sở hữu ngay siêu phẩm chính hãng tại Fashion Store. Uy tín, tận tâm và luôn đảm bảo 100% chính hãng. Fashion Store cam kết phát hiện fake đền x2, hỗ trợ đổi trả, bảo hành sản phẩm và vệ sinh tại cửa hàng.','Giày Adidas Climamog ‘Off White’ JQ8739',1,10,'/uploads/products/1768152306342_Giày Adidas Climamog ‘Off White’ JQ8739.png',1),(14,NULL,NULL,3500000,'Sở hữu ngay siêu phẩm chính hãng tại Fashion Store. Uy tín, tận tâm và luôn đảm bảo 100% chính hãng. Fashion Store cam kết phát hiện fake đền x2, hỗ trợ đổi trả, bảo hành sản phẩm và vệ sinh tại cửa hàng.','Giày Nike Air Jordan 4 RM ‘Light Brown’ FQ7940-200',1,10,'/uploads/products/1768152323460_Giày Nike Air Jordan 4 RM ‘Light Brown’ FQ7940-200.png',1),(15,NULL,NULL,4500000,'Sở hữu ngay siêu phẩm chính hãng tại Fashion Store. Uy tín, tận tâm và luôn đảm bảo 100% chính hãng. Fashion Store cam kết phát hiện fake đền x2, hỗ trợ đổi trả, bảo hành sản phẩm và vệ sinh tại cửa hàng.','Giày Asics Gel-Resolution X Night Energy ‘Black Prism Blue’ 1041A526-960',1,10,'/uploads/products/1768152356928_Giày Asics Gel-Resolution X Night Energy ‘Black Prism Blue’ 1041A526-960.png',1),(16,NULL,NULL,6750000,'Sở hữu ngay siêu phẩm chính hãng tại Fashion Store. Uy tín, tận tâm và luôn đảm bảo 100% chính hãng. Fashion Store cam kết phát hiện fake đền x2, hỗ trợ đổi trả, bảo hành sản phẩm và vệ sinh tại cửa hàng.','Giày Nike Air Jordan 4 ‘Black Cat’ FV5029-010',1,10,'/uploads/products/1768152372464_Giày Nike Air Jordan 4 ‘Black Cat’ FV5029-010.png',1),(17,NULL,NULL,3900000,'Sở hữu ngay siêu phẩm chính hãng tại Fashion Store. Uy tín, tận tâm và luôn đảm bảo 100% chính hãng. Fashion Store cam kết phát hiện fake đền x2, hỗ trợ đổi trả, bảo hành sản phẩm và vệ sinh tại cửa hàng.','Giày Onitsuka Tiger Mexico 66 Silver White THL7C2-9399',1,10,'/uploads/products/1768152384138_Giày Onitsuka Tiger Mexico 66 Silver White THL7C2-9399.png',1),(18,NULL,NULL,2900000,'Sở hữu ngay siêu phẩm chính hãng tại Fashion Store. Uy tín, tận tâm và luôn đảm bảo 100% chính hãng. Fashion Store cam kết phát hiện fake đền x2, hỗ trợ đổi trả, bảo hành sản phẩm và vệ sinh tại cửa hàng.','Giày Nike Air Jordan 1 Low ‘Shattered Backboard’ 553558-081',1,10,'/uploads/products/1768152399547_Giày Nike Air Jordan 1 Low ‘Shattered Backboard’ 553558-081.png',1),(19,NULL,NULL,3900000,'Sở hữu ngay siêu phẩm chính hãng tại Fashion Store. Uy tín, tận tâm và luôn đảm bảo 100% chính hãng. Fashion Store cam kết phát hiện fake đền x2, hỗ trợ đổi trả, bảo hành sản phẩm và vệ sinh tại cửa hàng.','Giày Nike Air Jordan 1 Low SE ‘Flight Club’ DX4334-008',1,10,'/uploads/products/1768152566520_Giày Nike Air Jordan 1 Low SE ‘Flight Club’ DX4334-008.png',1),(20,NULL,NULL,3900000,'Sở hữu ngay siêu phẩm chính hãng tại Fashion Store. Uy tín, tận tâm và luôn đảm bảo 100% chính hãng. Fashion Store cam kết phát hiện fake đền x2, hỗ trợ đổi trả, bảo hành sản phẩm và vệ sinh tại cửa hàng.','Giày Converse Chuck 70 Hi De Luxe Pointed ‘Black White’ A13016C',1,10,'/uploads/products/1768152580617_Giày Converse Chuck 70 Hi De Luxe Pointed ‘Black White’ A13016C.png',1),(64,NULL,NULL,3500000,'Sở hữu ngay siêu phẩm chính hãng tại Fashion Store. Uy tín, tận tâm và luôn đảm bảo 100% chính hãng. Fashion Store cam kết phát hiện fake đền x2, hỗ trợ đổi trả, bảo hành sản phẩm và vệ sinh tại cửa hàng.','Áo Nike Sportswear Tech Fleece Zip Hoodie \'Sesame\' DM6475-072 ',1,9,'/uploads/products/1768158550881_Áo Nike Sportswear Tech Fleece Zip Hoodie \'Sesame\' DM6475-072.png',1),(65,NULL,NULL,2600000,'Sở hữu ngay siêu phẩm chính hãng tại Fashion Store. Uy tín, tận tâm và luôn đảm bảo 100% chính hãng. Fashion Store cam kết phát hiện fake đền x2, hỗ trợ đổi trả, bảo hành sản phẩm và vệ sinh tại cửa hàng.','Áo Nike Sportswear Swoosh Polo Knit \'Black White\' CJ4909-011 ',1,9,'/uploads/products/1768158570764_Áo Nike Sportswear Swoosh Polo Knit \'Black White\' CJ4909-011.png',1),(66,NULL,NULL,3500000,'Sở hữu ngay siêu phẩm chính hãng tại Fashion Store. Uy tín, tận tâm và luôn đảm bảo 100% chính hãng. Fashion Store cam kết phát hiện fake đền x2, hỗ trợ đổi trả, bảo hành sản phẩm và vệ sinh tại cửa hàng.','Áo Nike Sportswear Club PrimaLoft \'Black\' FB7374-010 ',1,9,'/uploads/products/1768158592231_Áo Nike Sportswear Club PrimaLoft \'Black\' FB7374-010.png',1),(67,NULL,NULL,3500000,'Sở hữu ngay siêu phẩm chính hãng tại Fashion Store. Uy tín, tận tâm và luôn đảm bảo 100% chính hãng. Fashion Store cam kết phát hiện fake đền x2, hỗ trợ đổi trả, bảo hành sản phẩm và vệ sinh tại cửa hàng.','Áo Nike Club Futura \'Black\' FZ0657-010 ',1,9,'/uploads/products/1768158618525_Áo Nike Club Futura \'Black\' FZ0657-010.png',1),(68,NULL,NULL,3100000,'Sở hữu ngay siêu phẩm chính hãng tại Fashion Store. Uy tín, tận tâm và luôn đảm bảo 100% chính hãng. Fashion Store cam kết phát hiện fake đền x2, hỗ trợ đổi trả, bảo hành sản phẩm và vệ sinh tại cửa hàng.','Áo Nike x Off-White MC T-Shirt \'Kelly Green\' DV4454-389',1,9,'/uploads/products/1768158635537_Áo Nike x Off-White MC T-Shirt \'Kelly Green\' DV4454-389.png',1),(69,NULL,NULL,3500000,'Sở hữu ngay siêu phẩm chính hãng tại Fashion Store. Uy tín, tận tâm và luôn đảm bảo 100% chính hãng. Fashion Store cam kết phát hiện fake đền x2, hỗ trợ đổi trả, bảo hành sản phẩm và vệ sinh tại cửa hàng.','Áo Adidas Jersey T-Shirt \'Black\' IW3635 ',1,9,'/uploads/products/1768158684308_Áo Adidas Jersey T-Shirt \'Black\' IW3635.png',1),(70,NULL,NULL,3500000,'Sở hữu ngay siêu phẩm chính hãng tại Fashion Store. Uy tín, tận tâm và luôn đảm bảo 100% chính hãng. Fashion Store cam kết phát hiện fake đền x2, hỗ trợ đổi trả, bảo hành sản phẩm và vệ sinh tại cửa hàng.','Áo Adidas Big Trefoil Track Jacket \'Black\' FM9892 ',1,9,'/uploads/products/1768158698997_Áo Adidas Big Trefoil Track Jacket \'Black\' FM9892.png',1),(71,NULL,NULL,2200000,'Sở hữu ngay siêu phẩm chính hãng tại Fashion Store. Uy tín, tận tâm và luôn đảm bảo 100% chính hãng. Fashion Store cam kết phát hiện fake đền x2, hỗ trợ đổi trả, bảo hành sản phẩm và vệ sinh tại cửa hàng.','Áo Adidas Manchester United 24/25 Home Jersey \'Red\' IU1397 ',1,9,'/uploads/products/1768158708396_Áo Adidas Manchester United 2425 Home Jersey \'Red\' IU1397.png',1),(72,NULL,NULL,2500000,'Sở hữu ngay siêu phẩm chính hãng tại Fashion Store. Uy tín, tận tâm và luôn đảm bảo 100% chính hãng. Fashion Store cam kết phát hiện fake đền x2, hỗ trợ đổi trả, bảo hành sản phẩm và vệ sinh tại cửa hàng.','Áo Adidas Real Madrid 19/20 Third Jersey \'Green\' EH5128',1,9,'/uploads/products/1768158720136_Áo Adidas Real Madrid 1920 Third Jersey \'Green\' EH5128.png',1),(73,NULL,NULL,4900000,'Sở hữu ngay siêu phẩm chính hãng tại Fashion Store. Uy tín, tận tâm và luôn đảm bảo 100% chính hãng. Fashion Store cam kết phát hiện fake đền x2, hỗ trợ đổi trả, bảo hành sản phẩm và vệ sinh tại cửa hàng.','Áo The North Face Simple Dome T-Shirt \'Blue\' NF0A882Y-RI3 ',1,9,'/uploads/products/1768158741191_Áo The North Face Simple Dome T-Shirt \'Blue\' NF0A882Y-RI3.png',1),(74,NULL,NULL,1850000,'Sở hữu ngay siêu phẩm chính hãng tại Fashion Store. Uy tín, tận tâm và luôn đảm bảo 100% chính hãng. Fashion Store cam kết phát hiện fake đền x2, hỗ trợ đổi trả, bảo hành sản phẩm và vệ sinh tại cửa hàng.','Quần Nike Sportswear Club Fleece Pants \'Black\' BV2671-010 ',1,11,'/uploads/products/1768158797511_Quần Nike Sportswear Club Fleece Pants \'Black\' BV2671-010.png',1),(75,NULL,NULL,3200000,'Sở hữu ngay siêu phẩm chính hãng tại Fashion Store. Uy tín, tận tâm và luôn đảm bảo 100% chính hãng. Fashion Store cam kết phát hiện fake đền x2, hỗ trợ đổi trả, bảo hành sản phẩm và vệ sinh tại cửa hàng.','Quần Nike Sportswear Tech Fleece Jogger \'Grey\' CU4495-063 ',1,11,'/uploads/products/1768158834694_Quần Nike Sportswear Tech Fleece Jogger \'Grey\' CU4495-063.png',1),(76,NULL,NULL,2500000,'Sở hữu ngay siêu phẩm chính hãng tại Fashion Store. Uy tín, tận tâm và luôn đảm bảo 100% chính hãng. Fashion Store cam kết phát hiện fake đền x2, hỗ trợ đổi trả, bảo hành sản phẩm và vệ sinh tại cửa hàng.','Quần Nike Dri-FIT Standard Issue Basketball Pants \'Black\' CK6360-010 ',1,11,'/uploads/products/1768158860683_Quần Nike Dri-FIT Standard Issue Basketball Pants \'Black\' CK6360-010.png',1),(77,NULL,NULL,4200000,'Sở hữu ngay siêu phẩm chính hãng tại Fashion Store. Uy tín, tận tâm và luôn đảm bảo 100% chính hãng. Fashion Store cam kết phát hiện fake đền x2, hỗ trợ đổi trả, bảo hành sản phẩm và vệ sinh tại cửa hàng.','Quần Nike ACG Smith Summit Cargo Pants \'Olive\' DC9073-222 ',1,11,'/uploads/products/1768158881253_Quần Nike ACG Smith Summit Cargo Pants \'Olive\' DC9073-222.png',1),(78,NULL,NULL,1650000,'Sở hữu ngay siêu phẩm chính hãng tại Fashion Store. Uy tín, tận tâm và luôn đảm bảo 100% chính hãng. Fashion Store cam kết phát hiện fake đền x2, hỗ trợ đổi trả, bảo hành sản phẩm và vệ sinh tại cửa hàng.','Quần Adidas Essentials Fleece Pants \'Black\' GK9654 ',1,11,'/uploads/products/1768158902129_Quần Adidas Essentials Fleece Pants \'Black\' GK9654.png',1),(79,NULL,NULL,2200000,'Sở hữu ngay siêu phẩm chính hãng tại Fashion Store. Uy tín, tận tâm và luôn đảm bảo 100% chính hãng. Fashion Store cam kết phát hiện fake đền x2, hỗ trợ đổi trả, bảo hành sản phẩm và vệ sinh tại cửa hàng.','Quần Adidas Originals Adicolor Classics SST Track Pants \'Black\' GF0210 ',1,11,'/uploads/products/1768158920529_Quần Adidas Originals Adicolor Classics SST Track Pants \'Black\' GF0210.png',1),(80,NULL,NULL,1900000,'Sở hữu ngay siêu phẩm chính hãng tại Fashion Store. Uy tín, tận tâm và luôn đảm bảo 100% chính hãng. Fashion Store cam kết phát hiện fake đền x2, hỗ trợ đổi trả, bảo hành sản phẩm và vệ sinh tại cửa hàng.','Quần Adidas Tiro 23 Training Pants \'Black\' HS7232 ',1,11,'/uploads/products/1768158934098_Quần Adidas Tiro 23 Training Pants \'Black\' HS7232.png',1),(81,NULL,NULL,2800000,'Sở hữu ngay siêu phẩm chính hãng tại Fashion Store. Uy tín, tận tâm và luôn đảm bảo 100% chính hãng. Fashion Store cam kết phát hiện fake đền x2, hỗ trợ đổi trả, bảo hành sản phẩm và vệ sinh tại cửa hàng.','Quần Adidas Z.N.E Premium Pants \'Grey\' IN5129 ',1,11,'/uploads/products/1768158956307_Quần Adidas Z.N.E Premium Pants \'Grey\' IN5129.png',1),(82,NULL,NULL,3500000,'Sở hữu ngay siêu phẩm chính hãng tại Fashion Store. Uy tín, tận tâm và luôn đảm bảo 100% chính hãng. Fashion Store cam kết phát hiện fake đền x2, hỗ trợ đổi trả, bảo hành sản phẩm và vệ sinh tại cửa hàng.','Quần The North Face Exploration Convertible Pants \'Black\' NF0A5IG0-KX7 ',1,11,'/uploads/products/1768158989887_Quần The North Face Exploration Convertible Pants \'Black\' NF0A5IG0-KX7.png',1),(83,NULL,NULL,2900000,'Sở hữu ngay siêu phẩm chính hãng tại Fashion Store. Uy tín, tận tâm và luôn đảm bảo 100% chính hãng. Fashion Store cam kết phát hiện fake đền x2, hỗ trợ đổi trả, bảo hành sản phẩm và vệ sinh tại cửa hàng.','Quần The North Face Never Stop Wearing Jogger \'Grey\' NF0A7UJP-DYY ',1,11,'/uploads/products/1768159003989_Quần The North Face Never Stop Wearing Jogger \'Grey\' NF0A7UJP-DYY.png',1),(84,NULL,NULL,100500000,'Sở hữu ngay siêu phẩm chính hãng tại Fashion Store. Uy tín, tận tâm và luôn đảm bảo 100% chính hãng. Fashion Store cam kết phát hiện fake đền x2, hỗ trợ đổi trả, bảo hành sản phẩm và vệ sinh tại cửa hàng.','Túi Gucci GG Embossed Tote Bag \'Black\' 625774-1W3AN-1000 ',1,12,'/uploads/products/1768163401582_Túi Gucci GG Embossed Tote Bag \'Black\' 625774-1W3AN-1000.png',1),(85,NULL,NULL,133900000,'Sở hữu ngay siêu phẩm chính hãng tại Fashion Store. Uy tín, tận tâm và luôn đảm bảo 100% chính hãng. Fashion Store cam kết phát hiện fake đền x2, hỗ trợ đổi trả, bảo hành sản phẩm và vệ sinh tại cửa hàng.','Túi Gucci Medium Top Handle With Bamboo \'Black\' Leather 672206-10ODP-1060 ',1,12,'/uploads/products/1768164073189_Túi Gucci Medium Top Handle With Bamboo \'Black\' Leather 672206-10ODP-1060.png',1),(86,NULL,NULL,169000000,'Sở hữu ngay siêu phẩm chính hãng tại Fashion Store. Uy tín, tận tâm và luôn đảm bảo 100% chính hãng. Fashion Store cam kết phát hiện fake đền x2, hỗ trợ đổi trả, bảo hành sản phẩm và vệ sinh tại cửa hàng.','Túi Gucci Bamboo Diva Small Handle Bag \'Black\' 827750-AAEVT-1000 ',1,12,'/uploads/products/1768164127143_Túi Gucci Bamboo Diva Small Handle Bag \'Black\' 827750-AAEVT-1000.png',1),(87,NULL,NULL,31900000,'Sở hữu ngay siêu phẩm chính hãng tại Fashion Store. Uy tín, tận tâm và luôn đảm bảo 100% chính hãng. Fashion Store cam kết phát hiện fake đền x2, hỗ trợ đổi trả, bảo hành sản phẩm và vệ sinh tại cửa hàng.','Túi Gucci GG Marmont Matelassé Mini Bag \'Red\' 448065-DTD1T-6433 ',1,12,'/uploads/products/1768164150612_Túi Gucci GG Marmont Matelassé Mini Bag \'Red\' 448065-DTD1T-6433.png',1),(88,NULL,NULL,59000000,'Sở hữu ngay siêu phẩm chính hãng tại Fashion Store. Uy tín, tận tâm và luôn đảm bảo 100% chính hãng. Fashion Store cam kết phát hiện fake đền x2, hỗ trợ đổi trả, bảo hành sản phẩm và vệ sinh tại cửa hàng.','Túi Gucci Arli Shoulder Bag \'Red\' 550126-0V1IG-6663 ',1,12,'/uploads/products/1768164173372_Túi Gucci Arli Shoulder Bag \'Red\' 550126-0V1IG-6663.png',1),(89,NULL,NULL,103900000,'Sở hữu ngay siêu phẩm chính hãng tại Fashion Store. Uy tín, tận tâm và luôn đảm bảo 100% chính hãng. Fashion Store cam kết phát hiện fake đền x2, hỗ trợ đổi trả, bảo hành sản phẩm và vệ sinh tại cửa hàng.','Túi Gucci Bamboo 1947 Small Top Handle Bag \'Ivory Canvas\' 675797-U1WBT-9286 ',1,12,'/uploads/products/1768164207975_Túi Gucci Bamboo 1947 Small Top Handle Bag \'Ivory Canvas\' 675797-U1WBT-9286.png',1),(90,NULL,NULL,115000000,'Sở hữu ngay siêu phẩm chính hãng tại Fashion Store. Uy tín, tận tâm và luôn đảm bảo 100% chính hãng. Fashion Store cam kết phát hiện fake đền x2, hỗ trợ đổi trả, bảo hành sản phẩm và vệ sinh tại cửa hàng.','Túi Gucci Go Small Shoulder Bag \'Black\' 826761-FAEKK-1000 ',1,12,'/uploads/products/1768164239130_Túi Gucci Go Small Shoulder Bag \'Black\' 826761-FAEKK-1000.png',1),(91,NULL,NULL,73500000,'Sở hữu ngay siêu phẩm chính hãng tại Fashion Store. Uy tín, tận tâm và luôn đảm bảo 100% chính hãng. Fashion Store cam kết phát hiện fake đền x2, hỗ trợ đổi trả, bảo hành sản phẩm và vệ sinh tại cửa hàng.','Túi Prada Logo \'Black\' 1BB081-2FLC-F0002 ',1,12,'/uploads/products/1768164346458_Túi Prada Logo \'Black\' 1BB081-2FLC-F0002.png',1),(92,NULL,NULL,12900000,'Sở hữu ngay siêu phẩm chính hãng tại Fashion Store. Uy tín, tận tâm và luôn đảm bảo 100% chính hãng. Fashion Store cam kết phát hiện fake đền x2, hỗ trợ đổi trả, bảo hành sản phẩm và vệ sinh tại cửa hàng.','Túi Bally Clutch 26 \'Dark Brown\' 6235420 ',1,12,'/uploads/products/1768164378291_Túi Bally Clutch 26 \'Dark Brown\' 6235420.png',1),(93,NULL,NULL,10000000,'Sở hữu ngay siêu phẩm chính hãng tại Fashion Store. Uy tín, tận tâm và luôn đảm bảo 100% chính hãng. Fashion Store cam kết phát hiện fake đền x2, hỗ trợ đổi trả, bảo hành sản phẩm và vệ sinh tại cửa hàng.','Túi Bally Crystalia Shoulder Bag \'Beige\' CRYSTALIA-XS-ST-135O ',1,12,'/uploads/products/1768164423901_Túi Bally Crystalia Shoulder Bag \'Beige\' CRYSTALIA-XS-ST-135O.png',1),(94,NULL,NULL,119000000,'Sở hữu ngay siêu phẩm chính hãng tại Fashion Store. Uy tín, tận tâm và luôn đảm bảo 100% chính hãng. Fashion Store cam kết phát hiện fake đền x2, hỗ trợ đổi trả, bảo hành sản phẩm và vệ sinh tại cửa hàng.','Túi Louis Vuitton Clutch \'Monogram\' M46544 ',1,12,'/uploads/products/1768164444037_Túi Louis Vuitton Clutch \'Monogram\' M46544.png',1),(95,NULL,NULL,85000000,'Sở hữu ngay siêu phẩm chính hãng tại Fashion Store. Uy tín, tận tâm và luôn đảm bảo 100% chính hãng. Fashion Store cam kết phát hiện fake đền x2, hỗ trợ đổi trả, bảo hành sản phẩm và vệ sinh tại cửa hàng.','Túi Louis Vuitton CarryAll PM Bag \'Brown\' M46203 ',1,12,'/uploads/products/1768164460855_Túi Louis Vuitton CarryAll PM Bag \'Brown\' M46203.png',1),(96,NULL,NULL,55000000,'Sở hữu ngay siêu phẩm chính hãng tại Fashion Store. Uy tín, tận tâm và luôn đảm bảo 100% chính hãng. Fashion Store cam kết phát hiện fake đền x2, hỗ trợ đổi trả, bảo hành sản phẩm và vệ sinh tại cửa hàng.','Túi Louis Vuitton District Messenger \'Brown\' M45272 ',1,12,'/uploads/products/1768164481510_Túi Louis Vuitton District Messenger \'Brown\' M45272.png',1),(97,NULL,NULL,79900000,'Sở hữu ngay siêu phẩm chính hãng tại Fashion Store. Uy tín, tận tâm và luôn đảm bảo 100% chính hãng. Fashion Store cam kết phát hiện fake đền x2, hỗ trợ đổi trả, bảo hành sản phẩm và vệ sinh tại cửa hàng.','Túi Louis Vuitton Multi Pochette Accessoires Bag \'Cream\' M45983 ',1,12,'/uploads/products/1768164501056_Túi Louis Vuitton Multi Pochette Accessoires Bag \'Cream\' M45983.png',1),(98,NULL,NULL,1300000,'Sở hữu ngay siêu phẩm chính hãng tại Fashion Store. Uy tín, tận tâm và luôn đảm bảo 100% chính hãng. Fashion Store cam kết phát hiện fake đền x2, hỗ trợ đổi trả, bảo hành sản phẩm và vệ sinh tại cửa hàng.','Túi Adidas Waist Bag \'Black\' ED6876 ',1,12,'/uploads/products/1768164530598_Túi Adidas Waist Bag \'Black\' ED6876.png',1);
/*!40000 ALTER TABLE `products` ENABLE KEYS */;
UNLOCK TABLES;
DROP TABLE IF EXISTS `promotion_products`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `promotion_products` (
  `id` bigint NOT NULL AUTO_INCREMENT,
  `created_at` datetime(6) DEFAULT NULL,
  `updated_at` datetime(6) DEFAULT NULL,
  `product_id` bigint NOT NULL,
  `promotion_id` bigint NOT NULL,
  PRIMARY KEY (`id`),
  KEY `FK9rm5m4rnoamh56kxetmoe1kk9` (`product_id`),
  KEY `FKkn7hllhf1o8jjrolro4rqmxt7` (`promotion_id`),
  CONSTRAINT `FK9rm5m4rnoamh56kxetmoe1kk9` FOREIGN KEY (`product_id`) REFERENCES `products` (`id`),
  CONSTRAINT `FKkn7hllhf1o8jjrolro4rqmxt7` FOREIGN KEY (`promotion_id`) REFERENCES `promotions` (`id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

LOCK TABLES `promotion_products` WRITE;
/*!40000 ALTER TABLE `promotion_products` DISABLE KEYS */;
/*!40000 ALTER TABLE `promotion_products` ENABLE KEYS */;
UNLOCK TABLES;
DROP TABLE IF EXISTS `promotions`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `promotions` (
  `id` bigint NOT NULL AUTO_INCREMENT,
  `created_at` datetime(6) DEFAULT NULL,
  `updated_at` datetime(6) DEFAULT NULL,
  `coupon_code` varchar(50) DEFAULT NULL,
  `description` text,
  `end_date` date DEFAULT NULL,
  `min_order_value` double DEFAULT NULL,
  `name` varchar(200) NOT NULL,
  `start_date` date DEFAULT NULL,
  `status` int DEFAULT NULL,
  `type` int DEFAULT NULL,
  `value` double DEFAULT NULL,
  `store_id` bigint DEFAULT NULL,
  PRIMARY KEY (`id`),
  KEY `FKom2fn577fpuiddjbssbq16wyu` (`store_id`),
  CONSTRAINT `FKom2fn577fpuiddjbssbq16wyu` FOREIGN KEY (`store_id`) REFERENCES `stores` (`id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

LOCK TABLES `promotions` WRITE;
/*!40000 ALTER TABLE `promotions` DISABLE KEYS */;
/*!40000 ALTER TABLE `promotions` ENABLE KEYS */;
UNLOCK TABLES;
DROP TABLE IF EXISTS `purchase_order_items`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `purchase_order_items` (
  `id` bigint NOT NULL AUTO_INCREMENT,
  `created_at` datetime(6) DEFAULT NULL,
  `updated_at` datetime(6) DEFAULT NULL,
  `quantity` int DEFAULT NULL,
  `unit_price` double DEFAULT NULL,
  `product_variant_id` bigint NOT NULL,
  `purchase_order_id` bigint NOT NULL,
  PRIMARY KEY (`id`),
  KEY `FKpv8lwyeahhx6u568gy3qlpfro` (`product_variant_id`),
  KEY `FKo3yj8ocbw2kav38548t22hgh8` (`purchase_order_id`),
  CONSTRAINT `FKo3yj8ocbw2kav38548t22hgh8` FOREIGN KEY (`purchase_order_id`) REFERENCES `purchase_orders` (`id`),
  CONSTRAINT `FKpv8lwyeahhx6u568gy3qlpfro` FOREIGN KEY (`product_variant_id`) REFERENCES `product_variants` (`id`)
) ENGINE=InnoDB AUTO_INCREMENT=3 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

LOCK TABLES `purchase_order_items` WRITE;
/*!40000 ALTER TABLE `purchase_order_items` DISABLE KEYS */;
INSERT INTO `purchase_order_items` VALUES (1,'2026-11-09 22:23:58.572344','2026-11-09 22:23:58.573350',132,54000,23,1),(2,'2026-11-09 22:23:58.592773','2026-11-09 22:23:58.592773',132,87000,20,1);
/*!40000 ALTER TABLE `purchase_order_items` ENABLE KEYS */;
UNLOCK TABLES;
DROP TABLE IF EXISTS `purchase_orders`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `purchase_orders` (
  `id` bigint NOT NULL AUTO_INCREMENT,
  `created_at` datetime(6) DEFAULT NULL,
  `updated_at` datetime(6) DEFAULT NULL,
  `status` int DEFAULT NULL,
  `total_amount` double DEFAULT NULL,
  `created_by` bigint DEFAULT NULL,
  `supplier_id` bigint DEFAULT NULL,
  `store_id` bigint DEFAULT NULL,
  `code` varchar(30) DEFAULT NULL,
  `note` varchar(500) DEFAULT NULL,
  `received_at` datetime(6) DEFAULT NULL,
  PRIMARY KEY (`id`),
  UNIQUE KEY `UK3d8hk9ugqwxqofma6vfn1n62x` (`code`),
  KEY `FKcgqvocxciov7fq8tev9p50e5d` (`created_by`),
  KEY `FKrpdasmb8y8xs5tiy4369xpinq` (`supplier_id`),
  KEY `FKrkk3qf9gckmx5w6pwm1mmdefp` (`store_id`),
  CONSTRAINT `FKcgqvocxciov7fq8tev9p50e5d` FOREIGN KEY (`created_by`) REFERENCES `users` (`id`),
  CONSTRAINT `FKrkk3qf9gckmx5w6pwm1mmdefp` FOREIGN KEY (`store_id`) REFERENCES `stores` (`id`),
  CONSTRAINT `FKrpdasmb8y8xs5tiy4369xpinq` FOREIGN KEY (`supplier_id`) REFERENCES `suppliers` (`id`)
) ENGINE=InnoDB AUTO_INCREMENT=2 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

LOCK TABLES `purchase_orders` WRITE;
/*!40000 ALTER TABLE `purchase_orders` DISABLE KEYS */;
INSERT INTO `purchase_orders` VALUES (1,'2026-11-09 22:23:58.564808','2026-11-09 22:24:16.776688',1,18612000,13,NULL,1,'PN-261109-P7QS',NULL,'2026-11-09 22:24:16.770175');
/*!40000 ALTER TABLE `purchase_orders` ENABLE KEYS */;
UNLOCK TABLES;
DROP TABLE IF EXISTS `return_items`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `return_items` (
  `id` bigint NOT NULL AUTO_INCREMENT,
  `created_at` datetime(6) DEFAULT NULL,
  `updated_at` datetime(6) DEFAULT NULL,
  `quantity` int NOT NULL,
  `unit_refund` double DEFAULT NULL,
  `order_item_id` bigint NOT NULL,
  `request_id` bigint NOT NULL,
  PRIMARY KEY (`id`),
  KEY `FK2nfjf1atvp0qkpjvd517m6cq7` (`order_item_id`),
  KEY `FKibmwog07iflxn5p633cujqgqd` (`request_id`),
  CONSTRAINT `FK2nfjf1atvp0qkpjvd517m6cq7` FOREIGN KEY (`order_item_id`) REFERENCES `order_items` (`id`),
  CONSTRAINT `FKibmwog07iflxn5p633cujqgqd` FOREIGN KEY (`request_id`) REFERENCES `return_requests` (`id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

LOCK TABLES `return_items` WRITE;
/*!40000 ALTER TABLE `return_items` DISABLE KEYS */;
/*!40000 ALTER TABLE `return_items` ENABLE KEYS */;
UNLOCK TABLES;
DROP TABLE IF EXISTS `return_requests`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `return_requests` (
  `id` bigint NOT NULL AUTO_INCREMENT,
  `created_at` datetime(6) DEFAULT NULL,
  `updated_at` datetime(6) DEFAULT NULL,
  `code` varchar(30) DEFAULT NULL,
  `decided_at` datetime(6) DEFAULT NULL,
  `note` varchar(1000) DEFAULT NULL,
  `reason` varchar(255) NOT NULL,
  `refund_amount` double DEFAULT NULL,
  `refunded_at` datetime(6) DEFAULT NULL,
  `status` varchar(20) NOT NULL,
  `store_note` varchar(500) DEFAULT NULL,
  `suggested_refund` double DEFAULT NULL,
  `decided_by` bigint DEFAULT NULL,
  `order_id` bigint NOT NULL,
  `store_id` bigint DEFAULT NULL,
  `user_id` bigint NOT NULL,
  PRIMARY KEY (`id`),
  UNIQUE KEY `UK2bkmdtgq1vioet0rvocs5tfse` (`code`),
  KEY `idx_return_store` (`store_id`,`id`),
  KEY `idx_return_order` (`order_id`),
  KEY `idx_return_user` (`user_id`,`id`),
  KEY `FKobdfpbacwqkh0yfhi8nplp205` (`decided_by`),
  CONSTRAINT `FK40m90odsqhykmmh0v3i1xk8v0` FOREIGN KEY (`store_id`) REFERENCES `stores` (`id`),
  CONSTRAINT `FK6pd9hi2rbbct43io2pgcma1sh` FOREIGN KEY (`user_id`) REFERENCES `users` (`id`),
  CONSTRAINT `FKbski88d6kewx0cbj5pk7nes01` FOREIGN KEY (`order_id`) REFERENCES `orders` (`id`),
  CONSTRAINT `FKobdfpbacwqkh0yfhi8nplp205` FOREIGN KEY (`decided_by`) REFERENCES `users` (`id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

LOCK TABLES `return_requests` WRITE;
/*!40000 ALTER TABLE `return_requests` DISABLE KEYS */;
/*!40000 ALTER TABLE `return_requests` ENABLE KEYS */;
UNLOCK TABLES;
DROP TABLE IF EXISTS `review_digests`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `review_digests` (
  `id` bigint NOT NULL AUTO_INCREMENT,
  `created_at` datetime(6) DEFAULT NULL,
  `updated_at` datetime(6) DEFAULT NULL,
  `based_on` int DEFAULT NULL,
  `cons` text,
  `generated_at` datetime(6) DEFAULT NULL,
  `pros` text,
  `signature` varchar(100) DEFAULT NULL,
  `summary` text,
  `product_id` bigint NOT NULL,
  PRIMARY KEY (`id`),
  UNIQUE KEY `uk_review_digest_product` (`product_id`),
  CONSTRAINT `FKdpmotomqia9982e13xoo6wric` FOREIGN KEY (`product_id`) REFERENCES `products` (`id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

LOCK TABLES `review_digests` WRITE;
/*!40000 ALTER TABLE `review_digests` DISABLE KEYS */;
/*!40000 ALTER TABLE `review_digests` ENABLE KEYS */;
UNLOCK TABLES;
DROP TABLE IF EXISTS `review_helpful_votes`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `review_helpful_votes` (
  `id` bigint NOT NULL AUTO_INCREMENT,
  `created_at` datetime(6) DEFAULT NULL,
  `updated_at` datetime(6) DEFAULT NULL,
  `review_id` bigint NOT NULL,
  `user_id` bigint NOT NULL,
  PRIMARY KEY (`id`),
  UNIQUE KEY `uk_vote_review_user` (`review_id`,`user_id`),
  KEY `FKjfav1re52dbap61hf2c0ne81r` (`user_id`),
  CONSTRAINT `FKgx6qwn5ifdyoofofjhe19q29b` FOREIGN KEY (`review_id`) REFERENCES `product_reviews` (`id`),
  CONSTRAINT `FKjfav1re52dbap61hf2c0ne81r` FOREIGN KEY (`user_id`) REFERENCES `users` (`id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

LOCK TABLES `review_helpful_votes` WRITE;
/*!40000 ALTER TABLE `review_helpful_votes` DISABLE KEYS */;
/*!40000 ALTER TABLE `review_helpful_votes` ENABLE KEYS */;
UNLOCK TABLES;
DROP TABLE IF EXISTS `roles`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `roles` (
  `id` bigint NOT NULL AUTO_INCREMENT,
  `created_at` datetime(6) DEFAULT NULL,
  `updated_at` datetime(6) DEFAULT NULL,
  `description` varchar(255) DEFAULT NULL,
  `name` varchar(50) NOT NULL,
  PRIMARY KEY (`id`),
  UNIQUE KEY `UKofx66keruapi6vyqpv6f2or37` (`name`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

LOCK TABLES `roles` WRITE;
/*!40000 ALTER TABLE `roles` DISABLE KEYS */;
/*!40000 ALTER TABLE `roles` ENABLE KEYS */;
UNLOCK TABLES;
DROP TABLE IF EXISTS `segment_campaigns`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `segment_campaigns` (
  `id` bigint NOT NULL AUTO_INCREMENT,
  `created_at` datetime(6) DEFAULT NULL,
  `updated_at` datetime(6) DEFAULT NULL,
  `coupon_code` varchar(50) DEFAULT NULL,
  `message` varchar(300) DEFAULT NULL,
  `recipients` int DEFAULT NULL,
  `segment` varchar(20) DEFAULT NULL,
  `sent_by` bigint DEFAULT NULL,
  `store_id` bigint NOT NULL,
  PRIMARY KEY (`id`),
  KEY `idx_segment_campaign_store` (`store_id`,`created_at`),
  KEY `FKq3l637tj6ehjmj3suyy2qjmiw` (`sent_by`),
  CONSTRAINT `FK8gt5m0ran1atqexk1dkj7ubhg` FOREIGN KEY (`store_id`) REFERENCES `stores` (`id`),
  CONSTRAINT `FKq3l637tj6ehjmj3suyy2qjmiw` FOREIGN KEY (`sent_by`) REFERENCES `users` (`id`),
  CONSTRAINT `segment_campaigns_chk_1` CHECK ((`segment` in (_utf8mb4'VIP',_utf8mb4'LOYAL',_utf8mb4'NEW',_utf8mb4'AT_RISK',_utf8mb4'LOST')))
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

LOCK TABLES `segment_campaigns` WRITE;
/*!40000 ALTER TABLE `segment_campaigns` DISABLE KEYS */;
/*!40000 ALTER TABLE `segment_campaigns` ENABLE KEYS */;
UNLOCK TABLES;
DROP TABLE IF EXISTS `stock_movements`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `stock_movements` (
  `id` bigint NOT NULL AUTO_INCREMENT,
  `created_at` datetime(6) DEFAULT NULL,
  `updated_at` datetime(6) DEFAULT NULL,
  `balance_after` int DEFAULT NULL,
  `note` varchar(255) DEFAULT NULL,
  `quantity_change` int NOT NULL,
  `ref_code` varchar(50) DEFAULT NULL,
  `ref_id` bigint DEFAULT NULL,
  `ref_type` varchar(20) DEFAULT NULL,
  `type` enum('ADJUST','IMPORT','RETURN','SALE') NOT NULL,
  `unit_cost` double DEFAULT NULL,
  `created_by` bigint DEFAULT NULL,
  `product_variant_id` bigint NOT NULL,
  `store_id` bigint DEFAULT NULL,
  PRIMARY KEY (`id`),
  KEY `idx_stock_movement_variant` (`product_variant_id`,`created_at`),
  KEY `idx_stock_movement_store` (`store_id`,`created_at`),
  KEY `FKtarfmf9jkv9ovq74yswik0gsl` (`created_by`),
  CONSTRAINT `FK5nvt0t52amobvesm3m55np6cy` FOREIGN KEY (`store_id`) REFERENCES `stores` (`id`),
  CONSTRAINT `FKslm21mwjrpglhq55l1pxin2f7` FOREIGN KEY (`product_variant_id`) REFERENCES `product_variants` (`id`),
  CONSTRAINT `FKtarfmf9jkv9ovq74yswik0gsl` FOREIGN KEY (`created_by`) REFERENCES `users` (`id`)
) ENGINE=InnoDB AUTO_INCREMENT=16 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

LOCK TABLES `stock_movements` WRITE;
/*!40000 ALTER TABLE `stock_movements` DISABLE KEYS */;
INSERT INTO `stock_movements` VALUES (1,'2026-11-09 22:22:16.747724','2026-11-09 22:22:16.747724',100,'Bắt đầu theo dõi kho',100,NULL,NULL,NULL,'ADJUST',65000,13,29,1),(2,'2026-11-09 22:22:42.007458','2026-11-09 22:22:42.007458',324,'Bắt đầu theo dõi kho',324,NULL,NULL,NULL,'ADJUST',78000,13,30,1),(3,'2026-11-09 22:24:16.755147','2026-11-09 22:24:16.755147',132,NULL,132,'PN-261109-P7QS',1,'PURCHASE_ORDER','IMPORT',87000,13,20,1),(4,'2026-11-09 22:24:16.767180','2026-11-09 22:24:16.767180',132,NULL,132,'PN-261109-P7QS',1,'PURCHASE_ORDER','IMPORT',54000,13,23,1),(5,'2026-12-23 21:10:51.982803','2026-12-23 21:10:51.982803',98,NULL,-2,'ORD-261223-XBFKG8',51,'ORDER','SALE',65000,10,29,1),(6,'2026-12-23 21:10:53.285363','2026-12-23 21:10:53.285363',96,NULL,-2,'ORD-261223-UG7RDL',52,'ORDER','SALE',65000,10,29,1),(7,'2026-12-23 21:10:53.383102','2026-12-23 21:10:53.383102',98,'Huỷ đơn',2,'ORD-261223-UG7RDL',52,'ORDER','RETURN',65000,NULL,29,1),(8,'2026-12-23 21:10:53.686268','2026-12-23 21:10:53.686268',96,NULL,-2,'ORD-261223-GVGF5E',53,'ORDER','SALE',65000,10,29,1),(9,'2026-12-23 21:14:18.496944','2026-12-23 21:14:18.496944',94,NULL,-2,'ORD-261223-9FNWZV',54,'ORDER','SALE',65000,10,29,1),(10,'2026-12-23 21:14:18.697289','2026-12-23 21:14:18.697289',96,'Huỷ đơn',2,'ORD-261223-9FNWZV',54,'ORDER','RETURN',65000,NULL,29,1),(11,'2026-12-23 21:14:19.031169','2026-12-23 21:14:19.031169',94,NULL,-2,'ORD-261223-5W28KJ',55,'ORDER','SALE',65000,10,29,1),(12,'2026-12-23 21:14:22.463235','2026-12-23 21:14:22.463235',92,NULL,-2,'ORD-261223-B9P485',56,'ORDER','SALE',65000,10,29,1),(13,'2026-12-23 21:14:25.885883','2026-12-23 21:14:25.885883',90,NULL,-2,'ORD-261223-SQKJV8',57,'ORDER','SALE',65000,10,29,1),(14,'2026-12-23 21:14:45.210460','2026-12-23 21:14:45.210460',92,'Huỷ đơn',2,'ORD-261223-B9P485',56,'ORDER','RETURN',65000,NULL,29,1),(15,'2026-12-23 21:14:45.260758','2026-12-23 21:14:45.260758',94,'Huỷ đơn',2,'ORD-261223-SQKJV8',57,'ORDER','RETURN',65000,NULL,29,1);
/*!40000 ALTER TABLE `stock_movements` ENABLE KEYS */;
UNLOCK TABLES;
DROP TABLE IF EXISTS `store_follows`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `store_follows` (
  `id` bigint NOT NULL AUTO_INCREMENT,
  `created_at` datetime(6) DEFAULT NULL,
  `updated_at` datetime(6) DEFAULT NULL,
  `store_id` bigint NOT NULL,
  `user_id` bigint NOT NULL,
  PRIMARY KEY (`id`),
  UNIQUE KEY `uk_follow_user_store` (`user_id`,`store_id`),
  KEY `idx_follow_store` (`store_id`),
  CONSTRAINT `FK6sl8peh4et2ht3vhm72rvnrq2` FOREIGN KEY (`store_id`) REFERENCES `stores` (`id`),
  CONSTRAINT `FKxosovajxmtt51ts2tdjsk4gn` FOREIGN KEY (`user_id`) REFERENCES `users` (`id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

LOCK TABLES `store_follows` WRITE;
/*!40000 ALTER TABLE `store_follows` DISABLE KEYS */;
/*!40000 ALTER TABLE `store_follows` ENABLE KEYS */;
UNLOCK TABLES;
DROP TABLE IF EXISTS `stores`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `stores` (
  `id` bigint NOT NULL AUTO_INCREMENT,
  `created_at` datetime(6) DEFAULT NULL,
  `updated_at` datetime(6) DEFAULT NULL,
  `address` varchar(255) DEFAULT NULL,
  `approval_status` enum('APPROVED','PENDING','REJECTED') DEFAULT NULL,
  `description` text,
  `email` varchar(100) DEFAULT NULL,
  `image_url` varchar(255) DEFAULT NULL,
  `name` varchar(200) NOT NULL,
  `owner_name` varchar(100) DEFAULT NULL,
  `phone` varchar(20) DEFAULT NULL,
  `rejection_reason` varchar(1000) DEFAULT NULL,
  `reviewed_at` datetime(6) DEFAULT NULL,
  `submitted_at` datetime(6) DEFAULT NULL,
  `owner_id` bigint NOT NULL,
  `ai_auto_reply` bit(1) DEFAULT NULL,
  `free_shipping_threshold` double DEFAULT NULL,
  `pause_note` varchar(255) DEFAULT NULL,
  `paused` bit(1) DEFAULT NULL,
  `shipping_fee` double DEFAULT NULL,
  `suspend_reason` varchar(1000) DEFAULT NULL,
  `suspended` bit(1) DEFAULT NULL,
  `suspended_at` datetime(6) DEFAULT NULL,
  `monthly_revenue_target` double DEFAULT NULL,
  PRIMARY KEY (`id`),
  UNIQUE KEY `UK3b3qltt2d7yih517kdf4hxf2g` (`owner_id`),
  CONSTRAINT `FK62smc31fbgclsu56aa4y2hrxg` FOREIGN KEY (`owner_id`) REFERENCES `users` (`id`)
) ENGINE=InnoDB AUTO_INCREMENT=2 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

LOCK TABLES `stores` WRITE;
/*!40000 ALTER TABLE `stores` DISABLE KEYS */;
INSERT INTO `stores` VALUES (1,'2026-09-19 21:21:47.871947','2026-09-19 21:21:47.871947',NULL,'APPROVED',NULL,NULL,NULL,'Fashion Store','Chủ cửa hàng Fashion Store',NULL,NULL,'2026-09-19 21:21:47.870949','2026-09-19 21:21:47.870949',13,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL);
/*!40000 ALTER TABLE `stores` ENABLE KEYS */;
UNLOCK TABLES;
DROP TABLE IF EXISTS `suppliers`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `suppliers` (
  `id` bigint NOT NULL AUTO_INCREMENT,
  `created_at` datetime(6) DEFAULT NULL,
  `updated_at` datetime(6) DEFAULT NULL,
  `address` varchar(255) DEFAULT NULL,
  `email` varchar(100) DEFAULT NULL,
  `name` varchar(200) NOT NULL,
  `phone` varchar(20) DEFAULT NULL,
  `store_id` bigint DEFAULT NULL,
  PRIMARY KEY (`id`),
  KEY `FK31osod3me2lknglh15pxr5ilb` (`store_id`),
  CONSTRAINT `FK31osod3me2lknglh15pxr5ilb` FOREIGN KEY (`store_id`) REFERENCES `stores` (`id`)
) ENGINE=InnoDB AUTO_INCREMENT=2 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

LOCK TABLES `suppliers` WRITE;
/*!40000 ALTER TABLE `suppliers` DISABLE KEYS */;
INSERT INTO `suppliers` VALUES (1,'2026-03-07 14:30:45.187842','2026-03-07 14:30:45.187842','Hà Nội','nhacungcap@example.com','AC corp','0900000009',1);
/*!40000 ALTER TABLE `suppliers` ENABLE KEYS */;
UNLOCK TABLES;
DROP TABLE IF EXISTS `user_roles`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `user_roles` (
  `user_id` bigint NOT NULL,
  `role_id` bigint NOT NULL,
  PRIMARY KEY (`user_id`,`role_id`),
  KEY `FKh8ciramu9cc9q3qcqiv4ue8a6` (`role_id`),
  CONSTRAINT `FKh8ciramu9cc9q3qcqiv4ue8a6` FOREIGN KEY (`role_id`) REFERENCES `roles` (`id`),
  CONSTRAINT `FKhfh9dx7w3ubf1co1vdev94g3f` FOREIGN KEY (`user_id`) REFERENCES `users` (`id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

LOCK TABLES `user_roles` WRITE;
/*!40000 ALTER TABLE `user_roles` DISABLE KEYS */;
/*!40000 ALTER TABLE `user_roles` ENABLE KEYS */;
UNLOCK TABLES;
DROP TABLE IF EXISTS `users`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `users` (
  `id` bigint NOT NULL AUTO_INCREMENT,
  `created_at` datetime(6) DEFAULT NULL,
  `updated_at` datetime(6) DEFAULT NULL,
  `email` varchar(100) DEFAULT NULL,
  `enabled` bit(1) NOT NULL,
  `full_name` varchar(100) DEFAULT NULL,
  `password` varchar(255) NOT NULL,
  `phone` varchar(20) DEFAULT NULL,
  `username` varchar(50) NOT NULL,
  `role` varchar(30) DEFAULT NULL,
  `store_id` bigint DEFAULT NULL,
  `avatar_url` varchar(255) DEFAULT NULL,
  `muted_notifications` varchar(200) DEFAULT NULL,
  `token_version` int DEFAULT NULL,
  `referral_code` varchar(12) DEFAULT NULL,
  `referral_rewarded_at` datetime(6) DEFAULT NULL,
  `referred_by_id` bigint DEFAULT NULL,
  PRIMARY KEY (`id`),
  UNIQUE KEY `UKr43af9ap4edm43mmtq01oddj6` (`username`),
  UNIQUE KEY `UK6dotkott2kjsp8vw4d0m25fb7` (`email`),
  UNIQUE KEY `UKdb3w2sgtsy1kf0qitc77h0bpa` (`referral_code`),
  KEY `FK7wra86jadsraitoewujbjj1pd` (`store_id`),
  KEY `FKeim7ep3vib0k5h3pi8qrkmmg` (`referred_by_id`),
  CONSTRAINT `FK7wra86jadsraitoewujbjj1pd` FOREIGN KEY (`store_id`) REFERENCES `stores` (`id`),
  CONSTRAINT `FKeim7ep3vib0k5h3pi8qrkmmg` FOREIGN KEY (`referred_by_id`) REFERENCES `users` (`id`)
) ENGINE=InnoDB AUTO_INCREMENT=15 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

LOCK TABLES `users` WRITE;
/*!40000 ALTER TABLE `users` DISABLE KEYS */;
INSERT INTO `users` VALUES (9,'2026-09-06 19:15:32.500132','2026-09-19 21:21:47.904544',NULL,_binary '',NULL,'$2a$10$2q85uDWfb7hlNEgHUXhbwe/NkQLdrZFlkMuYzZ2jt.0Ze.s7pCLxu',NULL,'admin123','ADMIN',NULL,NULL,NULL,NULL,NULL,NULL,NULL),(10,'2026-09-06 19:19:50.441734','2026-09-06 19:19:50.441734','user01@example.com',_binary '','Khách hàng 01','$2a$10$4S1495b5ImuQ7MTtAdRZqOfQuo3TxW6BUsDy40mFg3pgfxVyRhy2i','0900000001','user01','USER',NULL,NULL,NULL,NULL,NULL,NULL,NULL),(11,'2026-09-06 19:20:00.243536','2026-09-06 19:20:00.243536','user02@example.com',_binary '','Khách hàng 02','$2a$10$M5U8Ce9zMXpCXqLbsxRmVODRAvHLfPBv4X4KESdYepBT22ACaLyvC','0900000002','user02','USER',NULL,NULL,NULL,NULL,NULL,NULL,NULL),(12,'2026-09-06 19:20:19.935023','2026-09-06 19:20:19.935023','user03@example.com',_binary '','Khách hàng 03','$2a$10$PAZIx4pcxlciCLGSsoF.NuTgPYJXz3U21MjiHvrnOgmtrwVMqSFMa','0900000003','user03','USER',NULL,NULL,NULL,NULL,NULL,NULL,NULL),(13,'2026-09-19 21:21:47.826690','2026-11-09 20:47:27.483741','owner123@example.com',_binary '','Chủ cửa hàng Fashion Store','$2a$10$4S1495b5ImuQ7MTtAdRZqOfQuo3TxW6BUsDy40mFg3pgfxVyRhy2i',NULL,'owner123','STORE_OWNER',NULL,NULL,NULL,1,NULL,NULL,NULL),(14,'2026-12-23 21:10:50.352509','2026-12-24 22:12:20.182276',NULL,_binary '','NV 4500','$2a$10$4S1495b5ImuQ7MTtAdRZqOfQuo3TxW6BUsDy40mFg3pgfxVyRhy2i',NULL,'nv4500','STAFF',1,NULL,NULL,2,NULL,NULL,NULL);
/*!40000 ALTER TABLE `users` ENABLE KEYS */;
UNLOCK TABLES;
DROP TABLE IF EXISTS `violation_reports`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `violation_reports` (
  `id` bigint NOT NULL AUTO_INCREMENT,
  `created_at` datetime(6) DEFAULT NULL,
  `updated_at` datetime(6) DEFAULT NULL,
  `admin_note` varchar(500) DEFAULT NULL,
  `handled_at` datetime(6) DEFAULT NULL,
  `note` varchar(500) DEFAULT NULL,
  `reason` varchar(30) NOT NULL,
  `status` varchar(20) NOT NULL,
  `handled_by` bigint DEFAULT NULL,
  `product_id` bigint NOT NULL,
  `store_id` bigint DEFAULT NULL,
  `user_id` bigint NOT NULL,
  PRIMARY KEY (`id`),
  KEY `idx_violation_status` (`status`,`id`),
  KEY `idx_violation_product_user` (`product_id`,`user_id`),
  KEY `FKqd4ugkfrwfyf66uh0ojfkj8ya` (`handled_by`),
  KEY `FKsrf1qjot33hyblmibcm22x71b` (`store_id`),
  KEY `FK5yf31bekp010kbp9s8dh9uq4r` (`user_id`),
  CONSTRAINT `FK5yf31bekp010kbp9s8dh9uq4r` FOREIGN KEY (`user_id`) REFERENCES `users` (`id`),
  CONSTRAINT `FKiq395m2dijdpqy3qce2ily04f` FOREIGN KEY (`product_id`) REFERENCES `products` (`id`),
  CONSTRAINT `FKqd4ugkfrwfyf66uh0ojfkj8ya` FOREIGN KEY (`handled_by`) REFERENCES `users` (`id`),
  CONSTRAINT `FKsrf1qjot33hyblmibcm22x71b` FOREIGN KEY (`store_id`) REFERENCES `stores` (`id`),
  CONSTRAINT `violation_reports_chk_1` CHECK ((`reason` in (_utf8mb4'FAKE',_utf8mb4'WRONG_DESCRIPTION',_utf8mb4'SCAM',_utf8mb4'PROHIBITED',_utf8mb4'OTHER'))),
  CONSTRAINT `violation_reports_chk_2` CHECK ((`status` in (_utf8mb4'PENDING',_utf8mb4'RESOLVED',_utf8mb4'DISMISSED')))
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

LOCK TABLES `violation_reports` WRITE;
/*!40000 ALTER TABLE `violation_reports` DISABLE KEYS */;
/*!40000 ALTER TABLE `violation_reports` ENABLE KEYS */;
UNLOCK TABLES;
DROP TABLE IF EXISTS `wishlist_items`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `wishlist_items` (
  `id` bigint NOT NULL AUTO_INCREMENT,
  `created_at` datetime(6) DEFAULT NULL,
  `updated_at` datetime(6) DEFAULT NULL,
  `product_id` bigint NOT NULL,
  `user_id` bigint NOT NULL,
  PRIMARY KEY (`id`),
  UNIQUE KEY `uk_wishlist_user_product` (`user_id`,`product_id`),
  KEY `FKqxj7lncd242b59fb78rqegyxj` (`product_id`),
  CONSTRAINT `FKmmj2k1i459yu449k3h1vx5abp` FOREIGN KEY (`user_id`) REFERENCES `users` (`id`),
  CONSTRAINT `FKqxj7lncd242b59fb78rqegyxj` FOREIGN KEY (`product_id`) REFERENCES `products` (`id`)
) ENGINE=InnoDB AUTO_INCREMENT=3 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

LOCK TABLES `wishlist_items` WRITE;
/*!40000 ALTER TABLE `wishlist_items` DISABLE KEYS */;
/*!40000 ALTER TABLE `wishlist_items` ENABLE KEYS */;
UNLOCK TABLES;
/*!40103 SET TIME_ZONE=@OLD_TIME_ZONE */;

/*!40101 SET SQL_MODE=@OLD_SQL_MODE */;
/*!40014 SET FOREIGN_KEY_CHECKS=@OLD_FOREIGN_KEY_CHECKS */;
/*!40014 SET UNIQUE_CHECKS=@OLD_UNIQUE_CHECKS */;
/*!40101 SET CHARACTER_SET_CLIENT=@OLD_CHARACTER_SET_CLIENT */;
/*!40101 SET CHARACTER_SET_RESULTS=@OLD_CHARACTER_SET_RESULTS */;
/*!40101 SET COLLATION_CONNECTION=@OLD_COLLATION_CONNECTION */;
/*!40111 SET SQL_NOTES=@OLD_SQL_NOTES */;

