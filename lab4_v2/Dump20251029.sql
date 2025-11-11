CREATE DATABASE  IF NOT EXISTS `googleplaystoredb` /*!40100 DEFAULT CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci */ /*!80016 DEFAULT ENCRYPTION='N' */;
USE `googleplaystoredb`;
-- MySQL dump 10.13  Distrib 8.0.43, for Win64 (x86_64)
--
-- Host: localhost    Database: googleplaystoredb
-- ------------------------------------------------------
-- Server version	8.0.43

/*!40101 SET @OLD_CHARACTER_SET_CLIENT=@@CHARACTER_SET_CLIENT */;
/*!40101 SET @OLD_CHARACTER_SET_RESULTS=@@CHARACTER_SET_RESULTS */;
/*!40101 SET @OLD_COLLATION_CONNECTION=@@COLLATION_CONNECTION */;
/*!50503 SET NAMES utf8 */;
/*!40103 SET @OLD_TIME_ZONE=@@TIME_ZONE */;
/*!40103 SET TIME_ZONE='+00:00' */;
/*!40014 SET @OLD_UNIQUE_CHECKS=@@UNIQUE_CHECKS, UNIQUE_CHECKS=0 */;
/*!40014 SET @OLD_FOREIGN_KEY_CHECKS=@@FOREIGN_KEY_CHECKS, FOREIGN_KEY_CHECKS=0 */;
/*!40101 SET @OLD_SQL_MODE=@@SQL_MODE, SQL_MODE='NO_AUTO_VALUE_ON_ZERO' */;
/*!40111 SET @OLD_SQL_NOTES=@@SQL_NOTES, SQL_NOTES=0 */;

--
-- Table structure for table `apppermissions`
--

DROP TABLE IF EXISTS `apppermissions`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `apppermissions` (
  `app_permission_id` int NOT NULL AUTO_INCREMENT,
  `version_id` int NOT NULL,
  `permission_id` int NOT NULL,
  PRIMARY KEY (`app_permission_id`),
  UNIQUE KEY `uk_version_permission` (`version_id`,`permission_id`),
  KEY `fk_AppPermissions_AppVersions_idx` (`version_id`),
  KEY `fk_AppPermissions_Permissions_idx` (`permission_id`),
  CONSTRAINT `fk_AppPermissions_AppVersions` FOREIGN KEY (`version_id`) REFERENCES `appversions` (`version_id`) ON DELETE CASCADE ON UPDATE CASCADE,
  CONSTRAINT `fk_AppPermissions_Permissions` FOREIGN KEY (`permission_id`) REFERENCES `permissions` (`permission_id`) ON DELETE CASCADE ON UPDATE CASCADE
) ENGINE=InnoDB AUTO_INCREMENT=12 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `apppermissions`
--

LOCK TABLES `apppermissions` WRITE;
/*!40000 ALTER TABLE `apppermissions` DISABLE KEYS */;
INSERT INTO `apppermissions` VALUES (1,1,1),(2,1,5),(3,2,1),(4,2,5),(6,3,3),(5,3,5),(7,5,2),(8,5,3),(9,5,4),(10,5,5),(11,7,5);
/*!40000 ALTER TABLE `apppermissions` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `apps`
--

DROP TABLE IF EXISTS `apps`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `apps` (
  `app_id` int NOT NULL AUTO_INCREMENT,
  `app_name` varchar(255) NOT NULL,
  `description` text,
  `price` decimal(10,2) NOT NULL DEFAULT '0.00',
  `developer_id` int NOT NULL,
  `category_id` int NOT NULL,
  `release_date` date DEFAULT NULL,
  PRIMARY KEY (`app_id`),
  KEY `fk_Apps_Developers_idx` (`developer_id`),
  KEY `fk_Apps_Categories_idx` (`category_id`),
  KEY `idx_app_name` (`app_name`),
  CONSTRAINT `fk_Apps_Categories` FOREIGN KEY (`category_id`) REFERENCES `categories` (`category_id`) ON DELETE RESTRICT ON UPDATE CASCADE,
  CONSTRAINT `fk_Apps_Developers` FOREIGN KEY (`developer_id`) REFERENCES `developers` (`developer_id`) ON DELETE RESTRICT ON UPDATE CASCADE
) ENGINE=InnoDB AUTO_INCREMENT=7 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `apps`
--

LOCK TABLES `apps` WRITE;
/*!40000 ALTER TABLE `apps` DISABLE KEYS */;
INSERT INTO `apps` VALUES (1,'Glovo: Food Delivery','Order food from nearby restaurants.',0.00,1,1,'2018-05-10'),(2,'Nova Poshta','Track your parcels and manage deliveries.',0.00,2,2,'2015-11-20'),(3,'SocialNet','Connect with friends and family.',0.00,3,3,'2020-01-15'),(4,'MyBank','Manage your finances on the go.',0.00,4,4,'2019-03-01'),(5,'Space Shooter','Classic arcade space shooter.',0.99,5,6,'2021-07-30'),(6,'Todo List','Organize your tasks.',1.99,4,7,'2022-02-10');
/*!40000 ALTER TABLE `apps` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `appversions`
--

DROP TABLE IF EXISTS `appversions`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `appversions` (
  `version_id` int NOT NULL AUTO_INCREMENT,
  `app_id` int NOT NULL,
  `version_name` varchar(50) NOT NULL,
  `release_notes` text,
  `release_date` datetime NOT NULL DEFAULT CURRENT_TIMESTAMP,
  PRIMARY KEY (`version_id`),
  KEY `fk_AppVersions_Apps_idx` (`app_id`),
  KEY `idx_version_app_id` (`app_id`),
  CONSTRAINT `fk_AppVersions_Apps` FOREIGN KEY (`app_id`) REFERENCES `apps` (`app_id`) ON DELETE CASCADE ON UPDATE CASCADE
) ENGINE=InnoDB AUTO_INCREMENT=9 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `appversions`
--

LOCK TABLES `appversions` WRITE;
/*!40000 ALTER TABLE `appversions` DISABLE KEYS */;
INSERT INTO `appversions` VALUES (1,1,'1.0.0','Initial release','2025-10-29 12:36:21'),(2,1,'1.1.0','Bug fixes and performance improvements','2025-10-29 12:36:21'),(3,2,'2.5.0','New tracking features','2025-10-29 12:36:21'),(4,2,'2.5.1','Fixed login issue','2025-10-29 12:36:21'),(5,3,'1.0.0','Initial social network','2025-10-29 12:36:21'),(6,4,'3.0.0','New UI and payment features','2025-10-29 12:36:21'),(7,5,'1.0.0','Game launch','2025-10-29 12:36:21'),(8,6,'1.0.0','Initial release','2025-10-29 12:36:21');
/*!40000 ALTER TABLE `appversions` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `categories`
--

DROP TABLE IF EXISTS `categories`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `categories` (
  `category_id` int NOT NULL AUTO_INCREMENT,
  `category_name` varchar(100) NOT NULL,
  `parent_category_id` int DEFAULT NULL,
  PRIMARY KEY (`category_id`),
  UNIQUE KEY `category_name_UNIQUE` (`category_name`),
  KEY `fk_Categories_Categories` (`parent_category_id`),
  CONSTRAINT `fk_Categories_Categories` FOREIGN KEY (`parent_category_id`) REFERENCES `categories` (`category_id`) ON DELETE SET NULL ON UPDATE CASCADE
) ENGINE=InnoDB AUTO_INCREMENT=8 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `categories`
--

LOCK TABLES `categories` WRITE;
/*!40000 ALTER TABLE `categories` DISABLE KEYS */;
INSERT INTO `categories` VALUES (1,'Food & Drink',NULL),(2,'Business',NULL),(3,'Social',NULL),(4,'Finance',NULL),(5,'Games',NULL),(6,'Action',5),(7,'Productivity',NULL);
/*!40000 ALTER TABLE `categories` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `countries`
--

DROP TABLE IF EXISTS `countries`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `countries` (
  `country_id` int NOT NULL AUTO_INCREMENT,
  `country_name` varchar(100) NOT NULL,
  `country_code` varchar(3) NOT NULL,
  PRIMARY KEY (`country_id`),
  UNIQUE KEY `country_code_UNIQUE` (`country_code`)
) ENGINE=InnoDB AUTO_INCREMENT=8 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `countries`
--

LOCK TABLES `countries` WRITE;
/*!40000 ALTER TABLE `countries` DISABLE KEYS */;
INSERT INTO `countries` VALUES (1,'Ukraine','UA'),(2,'Poland','PL'),(3,'USA','US'),(4,'Germany','DE'),(5,'Czech Republic','CZ'),(7,'France','FR');
/*!40000 ALTER TABLE `countries` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `developers`
--

DROP TABLE IF EXISTS `developers`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `developers` (
  `developer_id` int NOT NULL AUTO_INCREMENT,
  `developer_name` varchar(255) NOT NULL,
  `website` varchar(255) DEFAULT NULL,
  `contact_email` varchar(255) NOT NULL,
  PRIMARY KEY (`developer_id`),
  UNIQUE KEY `contact_email_UNIQUE` (`contact_email`)
) ENGINE=InnoDB AUTO_INCREMENT=6 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `developers`
--

LOCK TABLES `developers` WRITE;
/*!40000 ALTER TABLE `developers` DISABLE KEYS */;
INSERT INTO `developers` VALUES (1,'Glovo Inc.','https://glovo.com','contact@glovo.com'),(2,'Nova Poshta','https://novaposhta.ua','support@novaposhta.ua'),(3,'Social Networks LLC','https://social.com','admin@social.com'),(4,'Finance Solutions','https://finsol.com','info@finsol.com'),(5,'GameDev Studio','https://gamedev.com','ceo@gamedev.com');
/*!40000 ALTER TABLE `developers` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `installations`
--

DROP TABLE IF EXISTS `installations`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `installations` (
  `installation_id` int NOT NULL AUTO_INCREMENT,
  `user_id` int NOT NULL,
  `app_id` int NOT NULL,
  `installed_version_id` int DEFAULT NULL,
  `install_date` datetime NOT NULL DEFAULT CURRENT_TIMESTAMP,
  PRIMARY KEY (`installation_id`),
  UNIQUE KEY `uk_user_app_install` (`user_id`,`app_id`),
  KEY `fk_Installations_Users_idx` (`user_id`),
  KEY `fk_Installations_Apps_idx` (`app_id`),
  KEY `fk_Installations_AppVersions_idx` (`installed_version_id`),
  CONSTRAINT `fk_Installations_Apps` FOREIGN KEY (`app_id`) REFERENCES `apps` (`app_id`) ON DELETE CASCADE ON UPDATE CASCADE,
  CONSTRAINT `fk_Installations_AppVersions` FOREIGN KEY (`installed_version_id`) REFERENCES `appversions` (`version_id`) ON DELETE SET NULL ON UPDATE CASCADE,
  CONSTRAINT `fk_Installations_Users` FOREIGN KEY (`user_id`) REFERENCES `users` (`user_id`) ON DELETE CASCADE ON UPDATE CASCADE
) ENGINE=InnoDB AUTO_INCREMENT=9 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `installations`
--

LOCK TABLES `installations` WRITE;
/*!40000 ALTER TABLE `installations` DISABLE KEYS */;
INSERT INTO `installations` VALUES (3,2,1,2,'2025-10-29 12:36:21'),(4,2,3,5,'2025-10-29 12:36:21'),(5,3,2,4,'2025-10-29 12:36:21'),(6,4,3,5,'2025-10-29 12:36:21'),(7,5,4,6,'2025-10-29 12:36:21'),(8,6,5,7,'2025-10-29 12:36:21');
/*!40000 ALTER TABLE `installations` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `permissions`
--

DROP TABLE IF EXISTS `permissions`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `permissions` (
  `permission_id` int NOT NULL AUTO_INCREMENT,
  `permission_name` varchar(100) NOT NULL,
  `description` text,
  PRIMARY KEY (`permission_id`),
  UNIQUE KEY `permission_name_UNIQUE` (`permission_name`)
) ENGINE=InnoDB AUTO_INCREMENT=6 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `permissions`
--

LOCK TABLES `permissions` WRITE;
/*!40000 ALTER TABLE `permissions` DISABLE KEYS */;
INSERT INTO `permissions` VALUES (1,'Location','Access to device location for delivery tracking.'),(2,'Contacts','Access contacts to find friends.'),(3,'Storage','Access to storage to save photos and files.'),(4,'Camera','Access to camera for profile pictures.'),(5,'Network','Full internet access.');
/*!40000 ALTER TABLE `permissions` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `reviews`
--

DROP TABLE IF EXISTS `reviews`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `reviews` (
  `review_id` int NOT NULL AUTO_INCREMENT,
  `app_id` int NOT NULL,
  `user_id` int NOT NULL,
  `rating` tinyint NOT NULL COMMENT 'Оцінка від 1 до 5',
  `review_text` text,
  `review_date` datetime NOT NULL DEFAULT CURRENT_TIMESTAMP,
  PRIMARY KEY (`review_id`),
  UNIQUE KEY `uk_user_app_review` (`user_id`,`app_id`),
  KEY `fk_Reviews_Apps_idx` (`app_id`),
  KEY `fk_Reviews_Users_idx` (`user_id`),
  KEY `idx_review_app_id` (`app_id`),
  CONSTRAINT `fk_Reviews_Apps` FOREIGN KEY (`app_id`) REFERENCES `apps` (`app_id`) ON DELETE CASCADE ON UPDATE CASCADE,
  CONSTRAINT `fk_Reviews_Users` FOREIGN KEY (`user_id`) REFERENCES `users` (`user_id`) ON DELETE CASCADE ON UPDATE CASCADE,
  CONSTRAINT `chk_rating` CHECK (((`rating` >= 1) and (`rating` <= 5)))
) ENGINE=InnoDB AUTO_INCREMENT=10 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `reviews`
--

LOCK TABLES `reviews` WRITE;
/*!40000 ALTER TABLE `reviews` DISABLE KEYS */;
INSERT INTO `reviews` VALUES (2,1,2,4,'Good app, but sometimes slow.','2025-10-29 12:36:21'),(4,2,3,4,'Works well.','2025-10-29 12:36:21'),(5,3,2,3,'Too many ads...','2025-10-29 12:36:21'),(6,3,4,5,'Love it! Connecting with my family.','2025-10-29 12:36:21'),(7,4,5,4,'Secure and fast banking app.','2025-10-29 12:36:21'),(8,5,6,5,'Addictive game!','2025-10-29 12:36:21'),(9,1,3,5,'Super!','2025-10-29 12:36:21');
/*!40000 ALTER TABLE `reviews` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `screenshots`
--

DROP TABLE IF EXISTS `screenshots`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `screenshots` (
  `screenshot_id` int NOT NULL AUTO_INCREMENT,
  `app_id` int NOT NULL,
  `image_url` varchar(1024) NOT NULL,
  `display_order` tinyint DEFAULT NULL,
  PRIMARY KEY (`screenshot_id`),
  KEY `fk_Screenshots_Apps_idx` (`app_id`),
  CONSTRAINT `fk_Screenshots_Apps` FOREIGN KEY (`app_id`) REFERENCES `apps` (`app_id`) ON DELETE CASCADE ON UPDATE CASCADE
) ENGINE=InnoDB AUTO_INCREMENT=8 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `screenshots`
--

LOCK TABLES `screenshots` WRITE;
/*!40000 ALTER TABLE `screenshots` DISABLE KEYS */;
INSERT INTO `screenshots` VALUES (1,1,'https://example.com/glovo_ss1.jpg',1),(2,1,'https://example.com/glovo_ss2.jpg',2),(3,2,'https://example.com/np_ss1.jpg',1),(4,3,'https://example.com/social_ss1.jpg',1),(5,3,'https://example.com/social_ss2.jpg',2),(6,3,'https://example.com/social_ss3.jpg',3),(7,5,'https://example.com/game_ss1.jpg',1);
/*!40000 ALTER TABLE `screenshots` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `users`
--

DROP TABLE IF EXISTS `users`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `users` (
  `user_id` int NOT NULL AUTO_INCREMENT,
  `email` varchar(255) NOT NULL,
  `username` varchar(100) NOT NULL,
  `password_hash` varchar(255) NOT NULL,
  `date_joined` datetime NOT NULL DEFAULT CURRENT_TIMESTAMP,
  `country_id` int DEFAULT NULL,
  PRIMARY KEY (`user_id`),
  UNIQUE KEY `email_UNIQUE` (`email`),
  UNIQUE KEY `username_UNIQUE` (`username`),
  KEY `fk_Users_Countries` (`country_id`),
  CONSTRAINT `fk_Users_Countries` FOREIGN KEY (`country_id`) REFERENCES `countries` (`country_id`) ON DELETE SET NULL ON UPDATE CASCADE
) ENGINE=InnoDB AUTO_INCREMENT=8 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `users`
--

LOCK TABLES `users` WRITE;
/*!40000 ALTER TABLE `users` DISABLE KEYS */;
INSERT INTO `users` VALUES (2,'maria@gmail.com','MariaUA','hash2','2025-10-29 12:36:21',1),(3,'adam@wp.pl','AdamPL','hash3','2025-10-29 12:36:21',2),(4,'john.doe@gmail.com','JohnDoe','hash4','2025-10-29 12:36:21',3),(5,'max@web.de','MaxMustermann','hash5','2025-10-29 12:36:21',4),(6,'petr@seznam.cz','PetrNovak','hash6','2025-10-29 12:36:21',5),(7,'new.user@example.com','NewUser','hash','2025-10-29 18:07:16',1);
/*!40000 ALTER TABLE `users` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Dumping events for database 'googleplaystoredb'
--

--
-- Dumping routines for database 'googleplaystoredb'
--
/*!40103 SET TIME_ZONE=@OLD_TIME_ZONE */;

/*!40101 SET SQL_MODE=@OLD_SQL_MODE */;
/*!40014 SET FOREIGN_KEY_CHECKS=@OLD_FOREIGN_KEY_CHECKS */;
/*!40014 SET UNIQUE_CHECKS=@OLD_UNIQUE_CHECKS */;
/*!40101 SET CHARACTER_SET_CLIENT=@OLD_CHARACTER_SET_CLIENT */;
/*!40101 SET CHARACTER_SET_RESULTS=@OLD_CHARACTER_SET_RESULTS */;
/*!40101 SET COLLATION_CONNECTION=@OLD_COLLATION_CONNECTION */;
/*!40111 SET SQL_NOTES=@OLD_SQL_NOTES */;

-- Dump completed on 2025-10-29 18:44:06
