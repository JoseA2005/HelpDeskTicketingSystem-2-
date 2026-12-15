-- MySQL dump 10.13  Distrib 8.0.46, for Win64 (x86_64)
--
-- Host: 127.0.0.1    Database: helpdeskticketing_db
-- ------------------------------------------------------
-- Server version	8.0.45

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
-- Table structure for table `administrators`
--

DROP TABLE IF EXISTS `administrators`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `administrators` (
  `admin_id` int NOT NULL AUTO_INCREMENT,
  `user_id` int NOT NULL,
  `admin_name` varchar(120) DEFAULT NULL,
  `email` varchar(150) DEFAULT NULL,
  `department` varchar(100) DEFAULT NULL,
  PRIMARY KEY (`admin_id`),
  UNIQUE KEY `user_id` (`user_id`),
  CONSTRAINT `fk_admin_user` FOREIGN KEY (`user_id`) REFERENCES `users` (`user_id`) ON DELETE CASCADE ON UPDATE CASCADE
) ENGINE=InnoDB AUTO_INCREMENT=18 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `administrators`
--

LOCK TABLES `administrators` WRITE;
/*!40000 ALTER TABLE `administrators` DISABLE KEYS */;
INSERT INTO `administrators` VALUES (1,12,'Jeni Rosello','jeni@gmail.com','Finance'),(2,3,'Danica Dioquino','danica@gmail.com','Finance'),(3,5,'irene','irene@gmail.com','Finance'),(5,18,'James','james@gmail.com','Finance'),(6,21,'Andy','andy@gmail.com','Sales'),(7,25,'shajane','jane@gmail.com','marketing'),(8,60,'Dana Admin','it.administrator.ee792ca5807b4e60a6c36c58ed10c6da@test.local','IT'),(9,65,'Sonia Ajax','it.administrator.4767d8193e5740fc869a02c194c1d6e0@test.local','IT'),(10,68,'Dana Admin','it.administrator.8110ddc14c2d4b58a8dad1ace74b788c@test.local','IT'),(11,73,'Sonia Ajax','it.administrator.2aac30abf91f494f94d36b0b094441f6@test.local','IT'),(12,76,'Dana Admin','it.administrator.aa101ebc2e254fa18072d6070bff969a@test.local','IT'),(13,81,'Sonia Ajax','it.administrator.7fae933eefde4b2483daa05db97def55@test.local','IT'),(14,84,'Dana Admin','it.administrator.b64b6f50353c4c9b90aefc30edb77c08@test.local','IT'),(15,89,'Sonia Ajax','it.administrator.2c92e074e4f94fcc95136c4327d113ce@test.local','IT'),(16,92,'Dana Admin','it.administrator.1e7d86733e0345ce80eec4b36787ebb2@test.local','IT'),(17,97,'Sonia Ajax','it.administrator.77875d0f6649411ea10534190bf76370@test.local','IT');
/*!40000 ALTER TABLE `administrators` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Temporary view structure for view `employee_details`
--

DROP TABLE IF EXISTS `employee_details`;
/*!50001 DROP VIEW IF EXISTS `employee_details`*/;
SET @saved_cs_client     = @@character_set_client;
/*!50503 SET character_set_client = utf8mb4 */;
/*!50001 CREATE VIEW `employee_details` AS SELECT 
 1 AS `employee_id`,
 1 AS `employee_name`,
 1 AS `email`,
 1 AS `department`*/;
SET character_set_client = @saved_cs_client;

--
-- Table structure for table `employees`
--

DROP TABLE IF EXISTS `employees`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `employees` (
  `employee_id` int NOT NULL AUTO_INCREMENT,
  `user_id` int NOT NULL,
  `employee_name` varchar(120) DEFAULT NULL,
  `email` varchar(150) DEFAULT NULL,
  `department` varchar(100) DEFAULT NULL,
  PRIMARY KEY (`employee_id`),
  UNIQUE KEY `user_id` (`user_id`),
  CONSTRAINT `fk_employee_user` FOREIGN KEY (`user_id`) REFERENCES `users` (`user_id`) ON DELETE CASCADE ON UPDATE CASCADE
) ENGINE=InnoDB AUTO_INCREMENT=67 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `employees`
--

LOCK TABLES `employees` WRITE;
/*!40000 ALTER TABLE `employees` DISABLE KEYS */;
INSERT INTO `employees` VALUES (1,16,'Xander','xander@gmail.com','Finance'),(2,17,'martha','martha@gmail.com','Finance'),(3,1,'Lyca Reyes','lyca@gmail.com','Finance'),(4,7,'Leo Employee','employee.9c2b6fae57004f4b881e8c701d36d5de@test.local','IT'),(5,8,'Nora Employee','employee.94d41dc6ce4a4619bb3cada6b1a6066a@test.local','IT'),(6,9,'Paolo Filter','employee.0b593e22ec0d42c1af1dcaef3f6a2937@test.local','IT'),(7,10,'Rhea Status','employee.a4108c8904774a0e8b680f6010320cf4@test.local','IT'),(8,11,'Toby Style','employee.f440c04747264234b84f7e6c22a1900f@test.local','IT'),(10,19,NULL,NULL,NULL),(11,20,'Arielle','arielle@gmail.com','Accounting'),(12,26,'Leo Employee','employee.9d969b3e00a84a1ebb5606e09d6c02d0@test.local','IT'),(13,27,'Nora Employee','employee.2f0c0fd63dd248aba7814dc6158124da@test.local','IT'),(14,28,'Paolo Filter','employee.55b609b66d7b4ba8b6268188b1a787ac@test.local','IT'),(15,29,'Rhea Status','employee.71165f1ff9bf4723b06324453c0d624f@test.local','IT'),(16,30,'Toby Style','employee.cebcf197eafb4ae38dae0a7f55eb4181@test.local','IT'),(17,31,'Leo Employee','employee.60fcfdb35f0148fcb0327719da50c00f@test.local','IT'),(18,32,'Nora Employee','employee.8d32c588033947c7b7f57c2c345fef8a@test.local','IT'),(19,33,'Paolo Filter','employee.16362973dc29452f82d0ff40fb7a0c39@test.local','IT'),(20,34,'Rhea Status','employee.415e4a462c354ae08d0436b76eb0e784@test.local','IT'),(21,35,'Toby Style','employee.bee5a3896b1b430897d1b3700823d251@test.local','IT'),(22,36,'Leo Employee','employee.494c11df9662402194d0b4bd39cd2108@test.local','IT'),(23,37,'Nora Employee','employee.33787fcd65d042b4a28cd8a1fec8791c@test.local','IT'),(24,38,'Paolo Filter','employee.e06c7d5acf884f7a9179d86555f1f43e@test.local','IT'),(25,39,'Rhea Status','employee.9c5e9c6ffb8146769057651ff2c0adfc@test.local','IT'),(26,40,'Toby Style','employee.a0e8d7e1acf949b5a3aabb9d2400f89c@test.local','IT'),(27,42,'Leo Employee','employee.278ba656cc2d437e935256437cffb106@test.local','IT'),(28,43,'Nora Employee','employee.62038b6d60db4d0ebce68bf272cb490a@test.local','IT'),(29,44,'Paolo Filter','employee.94fb13107f0547028daf419582d779b4@test.local','IT'),(30,45,'Rhea Status','employee.627766f7fabf4310a01dfcc6eda9b79e@test.local','IT'),(31,46,'Toby Style','employee.1d2ebdec692a40d88c826067a3ad80a5@test.local','IT'),(32,48,'Leo Employee','employee.52640b4ccf7d4c68a526ad82f43e4aac@test.local','IT'),(33,49,'Nora Employee','employee.dfdcbf437d664b988a9691492524fd5b@test.local','IT'),(34,50,'Paolo Filter','employee.f8f8926f77b2404e92a674d23942606d@test.local','IT'),(35,51,'Rhea Status','employee.6635cae031844903b155c6e5ce96b7b4@test.local','IT'),(36,52,'Toby Style','employee.703d37068569408ead53d810d24bab73@test.local','IT'),(37,54,'Leo Employee','employee.1d7d87a60ba84cfa8b139c904cc86088@test.local','IT'),(38,55,'Nora Employee','employee.2b0683c550d24e4f8abbef5a8221ddd7@test.local','IT'),(39,56,'Paolo Filter','employee.611327a7c0d545e5aba9c7594aaa4fff@test.local','IT'),(40,57,'Rhea Status','employee.01322c81739a428e8f6e015085225b6f@test.local','IT'),(41,58,'Toby Style','employee.e04da78527634e9fade33d89cb5291b0@test.local','IT'),(42,61,'Leo Employee','employee.c80751a5afb343d7b9e80c84db7a9090@test.local','IT'),(43,62,'Nora Employee','employee.1e690383257744208e0d31a3784817a4@test.local','IT'),(44,63,'Paolo Filter','employee.bde73e95e0b24603a2da5aec2f493daa@test.local','IT'),(45,64,'Rhea Status','employee.52d9fbf36b7046fcbf7ae3b5af09741e@test.local','IT'),(46,66,'Toby Style','employee.997fd11663d841d1b12c670dd0a7a95d@test.local','IT'),(47,69,'Leo Employee','employee.c92360074c464e22a5a1a3e3e5deb6b9@test.local','IT'),(48,70,'Nora Employee','employee.d4a6872040994fab90ade46ba63def59@test.local','IT'),(49,71,'Paolo Filter','employee.7e263daee13244ee9e9c83536dff440e@test.local','IT'),(50,72,'Rhea Status','employee.c5272b7ef9f94294af4891a78227e808@test.local','IT'),(51,74,'Toby Style','employee.2da6d14dd936464bba7bda84e724e16f@test.local','IT'),(52,77,'Leo Employee','employee.96f091364fe845d0b449dac6898ad319@test.local','IT'),(53,78,'Nora Employee','employee.5a755a700b0545a49807056992cd9ae0@test.local','IT'),(54,79,'Paolo Filter','employee.166fba33675d4c6590c03f63544bc47a@test.local','IT'),(55,80,'Rhea Status','employee.59ea81d6589844b7a0d7f39b4651ca50@test.local','IT'),(56,82,'Toby Style','employee.31736ae7d14640a880a4af3d26c964ce@test.local','IT'),(57,85,'Leo Employee','employee.87124b15bc214c9999051ce94e66982c@test.local','IT'),(58,86,'Nora Employee','employee.e4767662fb4e4401988da0fc78fa8e14@test.local','IT'),(59,87,'Paolo Filter','employee.c28f504297634915b42adf14126d53d8@test.local','IT'),(60,88,'Rhea Status','employee.9fa3e4220952461ea6162a7963222ec8@test.local','IT'),(61,90,'Toby Style','employee.efce4bcc20e64574b3cea6bbd217acd0@test.local','IT'),(62,93,'Leo Employee','employee.095528f66c684066b18095f7df1aa5d9@test.local','IT'),(63,94,'Nora Employee','employee.442ce198139c4fa2b652a357c1ae723e@test.local','IT'),(64,95,'Paolo Filter','employee.47960f0fc23b464a9720ce5865912fd3@test.local','IT'),(65,96,'Rhea Status','employee.84c37f3d8eb843c49521b2ebccd972a0@test.local','IT'),(66,98,'Toby Style','employee.4e8acc51d5cf40d895cd0b03c25424e0@test.local','IT');
/*!40000 ALTER TABLE `employees` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `it_personnel`
--

DROP TABLE IF EXISTS `it_personnel`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `it_personnel` (
  `personnel_id` int NOT NULL AUTO_INCREMENT,
  `user_id` int NOT NULL,
  `specialization` varchar(100) DEFAULT NULL,
  `availability` enum('Available','Busy','Unavailable') NOT NULL DEFAULT 'Available',
  `technician_name` varchar(120) DEFAULT NULL,
  `email` varchar(150) DEFAULT NULL,
  `department` varchar(100) DEFAULT NULL,
  PRIMARY KEY (`personnel_id`),
  UNIQUE KEY `user_id` (`user_id`),
  CONSTRAINT `fk_personnel_user` FOREIGN KEY (`user_id`) REFERENCES `users` (`user_id`) ON DELETE CASCADE ON UPDATE CASCADE
) ENGINE=InnoDB AUTO_INCREMENT=15 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `it_personnel`
--

LOCK TABLES `it_personnel` WRITE;
/*!40000 ALTER TABLE `it_personnel` DISABLE KEYS */;
INSERT INTO `it_personnel` VALUES (1,2,'Hardware','Available','Jose Carlita','jose@gmail.com','Finance'),(2,4,'Software','Available','Arianna','yana@gmail.com','Finance'),(3,6,'Network','Available','Marco Tech','it.technician.00918b6a5725428aab36bd03162cadcf@test.local','IT'),(4,22,'Software','Available','JunJun','jun@gmail.com','Accounting'),(5,23,'Database','Available','Alot','lotskie@gmail.com','Sales'),(6,24,'Software','Available','Florence','flo@gmail.com','Accounting'),(7,41,'Hardware','Available','Marco Tech','it.technician.dd219fe2860947d39cc4760d96f00eba@test.local','IT'),(8,47,'Hardware','Available','Marco Tech','it.technician.36177dd5c4fd42789ecc01685164a9d8@test.local','IT'),(9,53,'Hardware','Available','Marco Tech','it.technician.c8d0fb6b184c4cf8a81b6f3636e31479@test.local','IT'),(10,59,'Hardware','Available','Marco Tech','it.technician.6feb0ed92d0c4213b2c48c2e367ce274@test.local','IT'),(11,67,'Hardware','Available','Marco Tech','it.technician.9a6eb36e644b4409b36a6f54a48e3023@test.local','IT'),(12,75,'Hardware','Available','Marco Tech','it.technician.d6fda30b4d02455595c3daddbfbdbcc1@test.local','IT'),(13,83,'Hardware','Available','Marco Tech','it.technician.5c6f97a1760e4aaf86adfdbf3284988e@test.local','IT'),(14,91,'Hardware','Available','Marco Tech','it.technician.cd345b425b7c4aaf9730fec0b7cb9af7@test.local','IT');
/*!40000 ALTER TABLE `it_personnel` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `support_tickets`
--

DROP TABLE IF EXISTS `support_tickets`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `support_tickets` (
  `ticket_id` int NOT NULL AUTO_INCREMENT,
  `user_id` int NOT NULL,
  `category_id` int NOT NULL,
  `technician_id` int DEFAULT NULL,
  `subject` varchar(150) NOT NULL,
  `description` text NOT NULL,
  `priority` enum('Low','Medium','High','Urgent') NOT NULL DEFAULT 'Medium',
  `status` enum('Open','In Progress','On Hold','Resolved','Closed') NOT NULL DEFAULT 'Open',
  `created_at` timestamp NULL DEFAULT CURRENT_TIMESTAMP,
  `updated_at` timestamp NULL DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP,
  `ticket_code` varchar(30) DEFAULT NULL,
  PRIMARY KEY (`ticket_id`),
  KEY `fk_ticket_user` (`user_id`),
  KEY `fk_ticket_category` (`category_id`),
  KEY `fk_ticket_technician` (`technician_id`),
  CONSTRAINT `fk_ticket_category` FOREIGN KEY (`category_id`) REFERENCES `ticket_categories` (`category_id`) ON DELETE RESTRICT ON UPDATE CASCADE,
  CONSTRAINT `fk_ticket_technician` FOREIGN KEY (`technician_id`) REFERENCES `it_personnel` (`personnel_id`) ON DELETE SET NULL ON UPDATE CASCADE,
  CONSTRAINT `fk_ticket_user` FOREIGN KEY (`user_id`) REFERENCES `users` (`user_id`) ON DELETE RESTRICT ON UPDATE CASCADE
) ENGINE=InnoDB AUTO_INCREMENT=9 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `support_tickets`
--

LOCK TABLES `support_tickets` WRITE;
/*!40000 ALTER TABLE `support_tickets` DISABLE KEYS */;
INSERT INTO `support_tickets` VALUES (2,1,4,1,'Can\'t access to my account','Blah blah blah','Medium','Resolved','2026-12-02 14:49:34','2026-12-03 05:59:39','TKT-000002'),(4,65,4,NULL,'Printer Jam 768938','Floor 2 printer paper jam.','Medium','In Progress','2026-12-03 05:50:37','2026-12-03 05:59:39','TKT-000004'),(5,85,4,NULL,'VPN Timeout 6b7a97','Cannot stay connected to company VPN.','High','Open','2026-12-03 06:06:09','2026-12-03 06:06:09','TKT-000005'),(6,89,4,NULL,'Printer Jam 8b7ea1','Floor 2 printer paper jam.','Medium','In Progress','2026-12-03 06:06:16','2026-12-03 06:06:16','TKT-000006'),(7,93,4,NULL,'VPN Timeout ca1697','Cannot stay connected to company VPN.','High','Open','2026-12-03 06:08:54','2026-12-03 06:08:54','TKT-000007'),(8,97,4,NULL,'Printer Jam f9c071','Floor 2 printer paper jam.','Medium','In Progress','2026-12-03 06:09:01','2026-12-03 06:09:01','TKT-000008');
/*!40000 ALTER TABLE `support_tickets` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `ticket_categories`
--

DROP TABLE IF EXISTS `ticket_categories`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `ticket_categories` (
  `category_id` int NOT NULL AUTO_INCREMENT,
  `category_name` varchar(100) NOT NULL,
  `description` text,
  PRIMARY KEY (`category_id`),
  UNIQUE KEY `category_name` (`category_name`)
) ENGINE=InnoDB AUTO_INCREMENT=5 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `ticket_categories`
--

LOCK TABLES `ticket_categories` WRITE;
/*!40000 ALTER TABLE `ticket_categories` DISABLE KEYS */;
INSERT INTO `ticket_categories` VALUES (1,'Network','Internet and network connection issues'),(2,'Hardware','Computer and equipment problems'),(3,'Software','Application and software issues'),(4,'Access & Accounts','Login and account access problems');
/*!40000 ALTER TABLE `ticket_categories` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `ticket_updates`
--

DROP TABLE IF EXISTS `ticket_updates`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `ticket_updates` (
  `update_id` int NOT NULL AUTO_INCREMENT,
  `ticket_id` int NOT NULL,
  `user_id` int NOT NULL,
  `comment` text,
  `status` enum('Open','In Progress','On Hold','Resolved','Closed') DEFAULT NULL,
  `created_at` timestamp NULL DEFAULT CURRENT_TIMESTAMP,
  PRIMARY KEY (`update_id`),
  KEY `fk_update_ticket` (`ticket_id`),
  KEY `fk_update_user` (`user_id`),
  CONSTRAINT `fk_update_ticket` FOREIGN KEY (`ticket_id`) REFERENCES `support_tickets` (`ticket_id`) ON DELETE CASCADE ON UPDATE CASCADE,
  CONSTRAINT `fk_update_user` FOREIGN KEY (`user_id`) REFERENCES `users` (`user_id`) ON DELETE RESTRICT ON UPDATE CASCADE
) ENGINE=InnoDB AUTO_INCREMENT=13 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `ticket_updates`
--

LOCK TABLES `ticket_updates` WRITE;
/*!40000 ALTER TABLE `ticket_updates` DISABLE KEYS */;
INSERT INTO `ticket_updates` VALUES (2,2,1,'Ticket created (Medium priority).','Open','2026-12-02 14:49:34'),(5,4,65,'Ticket created (Medium priority).','Open','2026-12-03 05:50:37'),(6,4,65,'Cleared paper tray via AJAX.','In Progress','2026-12-03 05:50:38'),(7,5,85,'Ticket created (High priority).','Open','2026-12-03 06:06:09'),(8,6,89,'Ticket created (Medium priority).','Open','2026-12-03 06:06:16'),(9,6,89,'Cleared paper tray via AJAX.','In Progress','2026-12-03 06:06:16'),(10,7,93,'Ticket created (High priority).','Open','2026-12-03 06:08:54'),(11,8,97,'Ticket created (Medium priority).','Open','2026-12-03 06:09:01'),(12,8,97,'Cleared paper tray via AJAX.','In Progress','2026-12-03 06:09:01');
/*!40000 ALTER TABLE `ticket_updates` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `users`
--

DROP TABLE IF EXISTS `users`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `users` (
  `user_id` int NOT NULL AUTO_INCREMENT,
  `full_name` varchar(100) NOT NULL,
  `email` varchar(100) NOT NULL,
  `password_hash` varchar(255) NOT NULL,
  `department` varchar(100) DEFAULT NULL,
  `role` enum('Employee','IT Technician','IT Administrator') NOT NULL DEFAULT 'Employee',
  `is_active` tinyint(1) NOT NULL DEFAULT '1',
  `created_at` timestamp NULL DEFAULT CURRENT_TIMESTAMP,
  PRIMARY KEY (`user_id`),
  UNIQUE KEY `email` (`email`)
) ENGINE=InnoDB AUTO_INCREMENT=99 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `users`
--

LOCK TABLES `users` WRITE;
/*!40000 ALTER TABLE `users` DISABLE KEYS */;
INSERT INTO `users` VALUES (1,'Lyca Reyes','lyca@gmail.com','AQAAAAIAAYagAAAAEN6QqrMYdMOE3PCI0P8ypHNQm05PmcXEytS0R0/Uy7CwoyUp8InSEEflU5gN3vKKmA==','Finance','Employee',1,'2026-12-02 12:57:47'),(2,'Jose Carlita','jose@gmail.com','AQAAAAIAAYagAAAAEPUzmHCb5meoDDIWmvpnctLtEhx8YaCviP7sXlPBX0xA2BG7zcxKPvUemQCZ/67IdQ==','Finance','IT Technician',1,'2026-12-02 13:05:10'),(3,'Danica Dioquino','danica@gmail.com','AQAAAAIAAYagAAAAEF0HddcaI+KcZwDP6CAoP6QvGTKYCqDchaqPmBpQWCvSqn0i+xMnweWR5UITblbQ3g==','Finance','IT Administrator',1,'2026-12-02 13:21:31'),(4,'Arianna','yana@gmail.com','AQAAAAIAAYagAAAAEJXnI8aBFtQG8yILiAoTc8bY+xjuavaRwEpIN6nVh73fd7+APsm8K84NLimfmdHm5w==','Finance','IT Technician',1,'2026-12-02 13:27:37'),(5,'irene','irene@gmail.com','AQAAAAIAAYagAAAAEEeQLUIzh0phTuBi8nJXwWNHA2jPBSMZuGTPhbrNObIbu4FN4cg1HbXBD08zjUVy5A==','Finance','IT Administrator',1,'2026-12-02 13:29:55'),(6,'Marco Tech','it.technician.00918b6a5725428aab36bd03162cadcf@test.local','AQAAAAIAAYagAAAAEKQpjxmjce0rSvb67B2Vv0sOCeo47DUiNcwO4/5dVbY3YEJbg117FyCx8iIlh4UtHQ==','IT','IT Technician',1,'2026-12-02 13:36:17'),(7,'Leo Employee','employee.9c2b6fae57004f4b881e8c701d36d5de@test.local','AQAAAAIAAYagAAAAEKQ2IWuyJjkRXEQirQmiUQI4pdf0b5cXC/foPx5sQHwssCWdFuVyLmt6LsBFhTZI6g==','IT','Employee',1,'2026-12-02 13:36:29'),(8,'Nora Employee','employee.94d41dc6ce4a4619bb3cada6b1a6066a@test.local','AQAAAAIAAYagAAAAEIQzyfqf5ZSe6F/4b+94RLgIAp3wauaTo/ENNPNzaycH79rKaqxFpRsIm8V6avE7pg==','IT','Employee',1,'2026-12-02 13:36:38'),(9,'Paolo Filter','employee.0b593e22ec0d42c1af1dcaef3f6a2937@test.local','AQAAAAIAAYagAAAAEN21stb+AKT9hUgE+y3FOFafxqGokze8ztzcUbu1mXP5XG00Hi4Ro1BRMwjF3Z6XoQ==','IT','Employee',1,'2026-12-02 13:36:39'),(10,'Rhea Status','employee.a4108c8904774a0e8b680f6010320cf4@test.local','AQAAAAIAAYagAAAAEN3O9tcFU9uU7PW6i7f2E7MTxMHcMvzji4ql2ZcEfk+AdN1F1gn1v2WC9XD+NHZESw==','IT','Employee',1,'2026-12-02 13:36:41'),(11,'Toby Style','employee.f440c04747264234b84f7e6c22a1900f@test.local','AQAAAAIAAYagAAAAEG/MUVlyZv78ZvFKbxBuOoLVjIFf7/AocihODPcZ3+1Ii5BMygLpHg3MZP3bPEU28Q==','IT','Employee',1,'2026-12-02 13:36:49'),(12,'Jeni Rosello','jeni@gmail.com','AQAAAAIAAYagAAAAEL87CrKKEu9wZQhZ2H1ZNonGF/TCyFBSxHD3PDjCaTp1ZoOssayjAbdC2tk+E6REpA==','Finance','IT Administrator',1,'2026-12-02 13:51:25'),(16,'Xander','xander@gmail.com','AQAAAAIAAYagAAAAEK2F8OeWL5SWgi1rj94Nmz0GhhU3kk/I9fwUhAc5mmhc0FFANgLpOf1L4Zbb1LfEGQ==','Finance','Employee',1,'2026-12-02 14:37:39'),(17,'martha','martha@gmail.com','AQAAAAIAAYagAAAAEP9Yj4aZ5bEj5WdNVfa2bDs8HATRC8fDzyMg+1H0QqOB75KP4u26r4d4K8GwRZkr2g==','Finance','Employee',1,'2026-12-02 15:13:01'),(18,'James','james@gmail.com','AQAAAAIAAYagAAAAEP8gRHrMqCEgtLEW41KPtwAlatP9MX92FQDEAUrI5I/j/KLHuWzi/Tqj2/Cd13hDmg==','Finance','IT Administrator',1,'2026-12-02 15:28:24'),(19,'Dianne','dianne@gmail.com','AQAAAAIAAYagAAAAEFDw5jPCcYsFrGI2uhn4/+N5UIOu0/cW7Op1g/Bol0JXo2tdibAan+2VvkTPlgy2RQ==','Marketing','Employee',1,'2026-12-02 15:30:09'),(20,'Arielle','arielle@gmail.com','AQAAAAIAAYagAAAAEDIbZjXCd4/Yt5zLoW/fGmQbBLDVhAbqu9s6t8EACv9KvfVJRC8UtidMkR+qkbUctg==','Accounting','Employee',1,'2026-12-02 15:37:12'),(21,'Andy','andy@gmail.com','AQAAAAIAAYagAAAAEPTEqKUzxzw5AqpKeihxIF8c0lpbrX3Fs6onnycTroLF/HYbdnyJwa2wiZOZ7ngxGA==','Sales','IT Administrator',1,'2026-12-02 15:40:03'),(22,'JunJun','jun@gmail.com','AQAAAAIAAYagAAAAEIBeQtzsupYMxJTIPgFNb58XSyZRlzRCUbqNrIBftZ6CXQdpVWuFvLtTZ+KRHDMbvw==','Accounting','IT Technician',1,'2026-12-02 15:47:48'),(23,'Alot','lotskie@gmail.com','AQAAAAIAAYagAAAAEC9w5/EGXKP7AcYQBTYOG8VUiKYyRmLnGSwfV1GHl6wKZq6/AtDlqfTFlnPOnzVlSg==','Sales','IT Technician',1,'2026-12-02 15:51:16'),(24,'Florence','flo@gmail.com','AQAAAAIAAYagAAAAEIdAapfusrcdzAl1DPHbCMJ81Ws0Ld6NR/7gLvpBFXLdRGSn44X0xkJ08Jm1BVSXmQ==','Accounting','IT Technician',1,'2026-12-02 16:00:22'),(25,'shajane','jane@gmail.com','AQAAAAIAAYagAAAAEFCaBWRvjhFKszBNKnGJrT61DhJ1lK/zBHuk5/QUY3yJplR6QQ87Em16Kve/ZTcwdA==','marketing','IT Administrator',1,'2026-12-02 16:02:21'),(26,'Leo Employee','employee.9d969b3e00a84a1ebb5606e09d6c02d0@test.local','AQAAAAIAAYagAAAAEOUFfHUJVbe/IA/wQkdjAc95ciN9RH5sKWn41R0YtRUQ6bxGEZpf/Z8j7vGBN1MG9A==','IT','Employee',1,'2026-12-02 16:13:31'),(27,'Nora Employee','employee.2f0c0fd63dd248aba7814dc6158124da@test.local','AQAAAAIAAYagAAAAEHuB4oEa7B6KcveEL25/5dMmHCFWKtb+Dh4s0zA/9uekaMRHCqJ1b08PYulh2BbSJA==','IT','Employee',1,'2026-12-02 16:13:43'),(28,'Paolo Filter','employee.55b609b66d7b4ba8b6268188b1a787ac@test.local','AQAAAAIAAYagAAAAEKYcNwVzOMvYBbp2uYl1RMJYeroLM5h0Dscyyxfy5iRIne9gfAKtrq94BcP32tlZpg==','IT','Employee',1,'2026-12-02 16:13:45'),(29,'Rhea Status','employee.71165f1ff9bf4723b06324453c0d624f@test.local','AQAAAAIAAYagAAAAEGdKW/MREO4PGWXn0UF0Rye73S0ET6SgpdOzcuTbcT2X735hUEeyYRonUX01zUCsLg==','IT','Employee',1,'2026-12-02 16:13:46'),(30,'Toby Style','employee.cebcf197eafb4ae38dae0a7f55eb4181@test.local','AQAAAAIAAYagAAAAEI/kBiyyMovvNTIgzWKW9qIZfoFBNqdB2XRoqLECuricm3lUgamh4kXpqi+GwzkJPg==','IT','Employee',1,'2026-12-02 16:13:55'),(31,'Leo Employee','employee.60fcfdb35f0148fcb0327719da50c00f@test.local','AQAAAAIAAYagAAAAEIyTPei6NuzpXQPk2NASJiJxWGO57puvJzKRMMys4DhKoiLRe752k/DQjRGeQyupUw==','IT','Employee',1,'2026-12-02 16:18:57'),(32,'Nora Employee','employee.8d32c588033947c7b7f57c2c345fef8a@test.local','AQAAAAIAAYagAAAAEMuSLVVbP4OB9aUi7arQINfqR+JPzFNCL3MxMhS7Z/+q5IDXp+pBorNeCAV0mdKfDQ==','IT','Employee',1,'2026-12-02 16:19:06'),(33,'Paolo Filter','employee.16362973dc29452f82d0ff40fb7a0c39@test.local','AQAAAAIAAYagAAAAEAOnYewjsdwreWyu184cYcHzPuF8Baww/Pu/OnB/ftwvfrkbvkZNU8eU2NjDPXr++A==','IT','Employee',1,'2026-12-02 16:19:07'),(34,'Rhea Status','employee.415e4a462c354ae08d0436b76eb0e784@test.local','AQAAAAIAAYagAAAAEN+d8aTteIv9QGT069wXx3onRp0n4CmQTVuN1GlxzupAnZzmfgwZTEBkkkySceWqVg==','IT','Employee',1,'2026-12-02 16:19:09'),(35,'Toby Style','employee.bee5a3896b1b430897d1b3700823d251@test.local','AQAAAAIAAYagAAAAENUwGuIaPYIqtwQUjqyndAmotd9xJBlHdvCrIlRwVJiPicLr3o3HfXRGvAGv+jwH8g==','IT','Employee',1,'2026-12-02 16:19:17'),(36,'Leo Employee','employee.494c11df9662402194d0b4bd39cd2108@test.local','AQAAAAIAAYagAAAAEFArNicD1ATTUMIq12E7AJU941MHf1E8j/8vWkN/09Cx50DJEdvA205EpY+8bc7ZNg==','IT','Employee',1,'2026-12-03 05:04:13'),(37,'Nora Employee','employee.33787fcd65d042b4a28cd8a1fec8791c@test.local','AQAAAAIAAYagAAAAEAbcdhqrSom0tqEjipquzLfj2h2u0ikQB5/Uv0WPQjVHVzABV1wP3ULavfUKpenDVg==','IT','Employee',1,'2026-12-03 05:04:20'),(38,'Paolo Filter','employee.e06c7d5acf884f7a9179d86555f1f43e@test.local','AQAAAAIAAYagAAAAEBMAqi4mSiFdECqkSRrOPUmo6JYa2oI8zpQp1dcCnlCcCT60V5JciNnptrlYNHGT0A==','IT','Employee',1,'2026-12-03 05:04:21'),(39,'Rhea Status','employee.9c5e9c6ffb8146769057651ff2c0adfc@test.local','AQAAAAIAAYagAAAAEKgGxH5NDX7+tr2Ov7zKUB4OyBTq/eyVDcmyZX99LRxffw47WC2D1hte20NjwJOaBA==','IT','Employee',1,'2026-12-03 05:04:22'),(40,'Toby Style','employee.a0e8d7e1acf949b5a3aabb9d2400f89c@test.local','AQAAAAIAAYagAAAAEKEO3qpna2Gu/M1qd8+lYAoBTTzumEY6u5r6r+BZxdQSaemqOFyINo/KBaVHL8qJdA==','IT','Employee',1,'2026-12-03 05:04:28'),(41,'Marco Tech','it.technician.dd219fe2860947d39cc4760d96f00eba@test.local','AQAAAAIAAYagAAAAEO85Ai5V07fPlRNlfK2a3614TtN/yXYElrWoN1yy9eiV4+z1r2mJoENjV33p5dYHFw==','IT','IT Technician',1,'2026-12-03 05:12:49'),(42,'Leo Employee','employee.278ba656cc2d437e935256437cffb106@test.local','AQAAAAIAAYagAAAAEBwgsBkQUff3JvHhwd6gZJwEk0bIchCQP21FGrQcQdCdhPJo2SU7vVzYNpnKXibdJA==','IT','Employee',1,'2026-12-03 05:12:59'),(43,'Nora Employee','employee.62038b6d60db4d0ebce68bf272cb490a@test.local','AQAAAAIAAYagAAAAELTMYKYjehSm/8HYLqiZktGCYWAm38vzVWk8rvH7m2RRPAFNAbPjKJBF7dO7UAtZKQ==','IT','Employee',1,'2026-12-03 05:13:06'),(44,'Paolo Filter','employee.94fb13107f0547028daf419582d779b4@test.local','AQAAAAIAAYagAAAAEEwNAVtAz62EAK0O1Et61VBK2pQ95GWcoCC0ISn4dgfD7M6/3UGitwvoAjhq3SKbZQ==','IT','Employee',1,'2026-12-03 05:13:07'),(45,'Rhea Status','employee.627766f7fabf4310a01dfcc6eda9b79e@test.local','AQAAAAIAAYagAAAAEDEHeN7Xbs3HEsvdTw+tHleiCbACTQziRDNCbYknOs7KWCOf5MbEWgW0+Sd37pPkVQ==','IT','Employee',1,'2026-12-03 05:13:09'),(46,'Toby Style','employee.1d2ebdec692a40d88c826067a3ad80a5@test.local','AQAAAAIAAYagAAAAEG+JCZDSPS81PnByhrUTZwERL815E4jyRms4Mkp7f5+TP2ffarVo9kKKyMclzv1pzQ==','IT','Employee',1,'2026-12-03 05:13:16'),(47,'Marco Tech','it.technician.36177dd5c4fd42789ecc01685164a9d8@test.local','AQAAAAIAAYagAAAAEMghOa/DdtX3+hodY+zTKm6xA26lqR/3xfL43kIsf96FxK4r+3LqM8JoqiUn0YEQFg==','IT','IT Technician',1,'2026-12-03 05:29:22'),(48,'Leo Employee','employee.52640b4ccf7d4c68a526ad82f43e4aac@test.local','AQAAAAIAAYagAAAAELS2SYETVLICdprem16KehrdwVKt21p7onTIzQnfDoTs+9oP3khi9OtHIYF87hq3mg==','IT','Employee',1,'2026-12-03 05:29:31'),(49,'Nora Employee','employee.dfdcbf437d664b988a9691492524fd5b@test.local','AQAAAAIAAYagAAAAEOF/P3Iqc34TVn7ItUNlhZwVAWt/E1BNYO/CPs4ZelNgUldyVj21cAWDrQbH94K2Ww==','IT','Employee',1,'2026-12-03 05:29:38'),(50,'Paolo Filter','employee.f8f8926f77b2404e92a674d23942606d@test.local','AQAAAAIAAYagAAAAEJ0SCIxydf8O0EKcz9I4hhVJdh1OF9hbKVjCc4EEsXgK8oEu1UBkb/Y8NfgYRuHmQA==','IT','Employee',1,'2026-12-03 05:29:39'),(51,'Rhea Status','employee.6635cae031844903b155c6e5ce96b7b4@test.local','AQAAAAIAAYagAAAAEDlaEdf77NopDkE+Iu6DqWfeseuc/eG0+Z6KqEVYNgIiaoqssLbtCogeQoZJnsyUlA==','IT','Employee',1,'2026-12-03 05:29:41'),(52,'Toby Style','employee.703d37068569408ead53d810d24bab73@test.local','AQAAAAIAAYagAAAAECm/QOq0ECsZDz6JDR60zOvB/Hf+jRJSwnxFfesVPGH23TvRhkWCNoZeA3kvt16f8w==','IT','Employee',1,'2026-12-03 05:29:48'),(53,'Marco Tech','it.technician.c8d0fb6b184c4cf8a81b6f3636e31479@test.local','AQAAAAIAAYagAAAAEKPN2ubeEYARUbZ6MHnJ/R1NarCkCdY6gmBLT+gxJYbaHipiPysxo8IAmQhF4GelFw==','IT','IT Technician',1,'2026-12-03 05:45:37'),(54,'Leo Employee','employee.1d7d87a60ba84cfa8b139c904cc86088@test.local','AQAAAAIAAYagAAAAEJN6FCuJmg+g210Etb5wkXu/0d1OCCdntkOBPvOmqITwRjPKg5AZiZhBq8hfDICf3A==','IT','Employee',1,'2026-12-03 05:45:50'),(55,'Nora Employee','employee.2b0683c550d24e4f8abbef5a8221ddd7@test.local','AQAAAAIAAYagAAAAECB2TgLF3Un0lT/WsK1WEVBV4j4szRaWZNPgEdc9vNzVdfV05/l1fgjCCiPjfkiqHg==','IT','Employee',1,'2026-12-03 05:45:57'),(56,'Paolo Filter','employee.611327a7c0d545e5aba9c7594aaa4fff@test.local','AQAAAAIAAYagAAAAEIaHYud4FiEaBBTS2NGJ5vVPaLKtubtzUOcTHh6GBGVL1/ipv1kV8jgsvAth2HL9/Q==','IT','Employee',1,'2026-12-03 05:45:58'),(57,'Rhea Status','employee.01322c81739a428e8f6e015085225b6f@test.local','AQAAAAIAAYagAAAAEAo10NYanNlTGcloRK8RVIeDopUm4a6cwxkw04+0Rpq7Cy3M192jsPX/7kdYagIKkw==','IT','Employee',1,'2026-12-03 05:46:00'),(58,'Toby Style','employee.e04da78527634e9fade33d89cb5291b0@test.local','AQAAAAIAAYagAAAAEDXW8TgsUHrx0q1puo/yrOM75zXM++2ceCYChNLKdbtq9zxnztFtO4JVjmr4dRFt9w==','IT','Employee',1,'2026-12-03 05:46:07'),(59,'Marco Tech','it.technician.6feb0ed92d0c4213b2c48c2e367ce274@test.local','AQAAAAIAAYagAAAAEPcul18+CCt0wYgRJ5d+nJykhZD9TnThTVR/iiYjuW9SYI7duZZRnzZhsY6CaSOzIQ==','IT','IT Technician',1,'2026-12-03 05:50:17'),(60,'Dana Admin','it.administrator.ee792ca5807b4e60a6c36c58ed10c6da@test.local','AQAAAAIAAYagAAAAEHx3YAM+RBtFI+VdYwwXJsugiTZgBqLxz+zQ6EjEOShwlcTGU7r+IBktKuSwQv1dng==','IT','IT Administrator',1,'2026-12-03 05:50:20'),(61,'Leo Employee','employee.c80751a5afb343d7b9e80c84db7a9090@test.local','AQAAAAIAAYagAAAAENc+36nVbjCiDe47fKIUfmNfF90fW9xODexSlsanRYZBIU0oLi3T0qLNjIijV3VTjw==','IT','Employee',1,'2026-12-03 05:50:22'),(62,'Nora Employee','employee.1e690383257744208e0d31a3784817a4@test.local','AQAAAAIAAYagAAAAEPNHGjt8iA2M13oF3R3C7NDaU3X5HxatkXG6D4ENqLmbWOacNhK8fUiWPOnGwnawgQ==','IT','Employee',1,'2026-12-03 05:50:32'),(63,'Paolo Filter','employee.bde73e95e0b24603a2da5aec2f493daa@test.local','AQAAAAIAAYagAAAAEI/9u/nJhJBy4utQ/4+OiKxfSgahLlSWG7x6vqRNB34igIyVZ+fPTQJh2NBd1EwsuQ==','IT','Employee',1,'2026-12-03 05:50:33'),(64,'Rhea Status','employee.52d9fbf36b7046fcbf7ae3b5af09741e@test.local','AQAAAAIAAYagAAAAEDQDrFNLxiFX5Gq8w6lx/H2TqHq0mAoAJ8cBw6jd05BArk0tib3hh60f53dFKSxT1A==','IT','Employee',1,'2026-12-03 05:50:35'),(65,'Sonia Ajax','it.administrator.4767d8193e5740fc869a02c194c1d6e0@test.local','AQAAAAIAAYagAAAAEKH1CDsGWCqpGqL9hlH9yXSRFEkxlI27ctEV6ovF5y3G3H8woAU8KWlToMFUPMbx9Q==','IT','IT Administrator',1,'2026-12-03 05:50:36'),(66,'Toby Style','employee.997fd11663d841d1b12c670dd0a7a95d@test.local','AQAAAAIAAYagAAAAEGGhUVTCVNDQussrvqfyty9PfvEjfx1g6uLCa9yEsk452nllDB9oS9QG1P3RFKSy0g==','IT','Employee',1,'2026-12-03 05:50:39'),(67,'Marco Tech','it.technician.9a6eb36e644b4409b36a6f54a48e3023@test.local','AQAAAAIAAYagAAAAEImhzkE0AdE8NoZT4t0aYFC3RcmXGeUszDrOmylIb42DvKX2B1l9Fu02mMUbfas+hw==','IT','IT Technician',1,'2026-12-03 05:57:04'),(68,'Dana Admin','it.administrator.8110ddc14c2d4b58a8dad1ace74b788c@test.local','AQAAAAIAAYagAAAAEOe92BArKXcvWpVaROfR7IRCFC11pgrMv1AdelKiIjZNikhvmg8oifrDSC+GMtFqEQ==','IT','IT Administrator',1,'2026-12-03 05:57:06'),(69,'Leo Employee','employee.c92360074c464e22a5a1a3e3e5deb6b9@test.local','AQAAAAIAAYagAAAAEKU3uhMaGI1HWymZAcy/Rk4LV0LX8Qa49uAHg4+hLKLhp9iP0WF1/M+mQBrXwgNfPA==','IT','Employee',1,'2026-12-03 05:57:14'),(70,'Nora Employee','employee.d4a6872040994fab90ade46ba63def59@test.local','AQAAAAIAAYagAAAAEDuJEICoj8rbt3N3aql+NoMvBNASHBBXMUZBuLk1eRJCh1HAp3ye3l9nr0gWU79xTQ==','IT','Employee',1,'2026-12-03 05:57:32'),(71,'Paolo Filter','employee.7e263daee13244ee9e9c83536dff440e@test.local','AQAAAAIAAYagAAAAEPsuPSEHWmND3HQ6exzwCHlirdJX7HWJ283x3+G4UHCn7fyruRq7aeTJwetbQLdILQ==','IT','Employee',1,'2026-12-03 05:57:33'),(72,'Rhea Status','employee.c5272b7ef9f94294af4891a78227e808@test.local','AQAAAAIAAYagAAAAEFaErv+vEemFdGambC0k0nQ9c5bemmJOO37oUVU8EicihfA5WQf3r8vjFqdEaSvCXg==','IT','Employee',1,'2026-12-03 05:57:35'),(73,'Sonia Ajax','it.administrator.2aac30abf91f494f94d36b0b094441f6@test.local','AQAAAAIAAYagAAAAECeU7Ifoiwgu/c+04HQLZw+tQrxk99ae3+fwAQp51k9ntgITUDonpE2XG24D6CNiqQ==','IT','IT Administrator',1,'2026-12-03 05:57:36'),(74,'Toby Style','employee.2da6d14dd936464bba7bda84e724e16f@test.local','AQAAAAIAAYagAAAAEAHOzrAbBHGO2VrxAG4ZCG8OpVwCpN8UJWm6RN86kGMkNR/QS73tEXAMSWaTY8ZDuA==','IT','Employee',1,'2026-12-03 05:57:44'),(75,'Marco Tech','it.technician.d6fda30b4d02455595c3daddbfbdbcc1@test.local','AQAAAAIAAYagAAAAELcoVVf7OTno9pP02dAiWkJiXmYxWTfNt4i7l5lHJ+ygovGkaBDCVW2x5CZiasFdHg==','IT','IT Technician',1,'2026-12-03 06:00:48'),(76,'Dana Admin','it.administrator.aa101ebc2e254fa18072d6070bff969a@test.local','AQAAAAIAAYagAAAAEDqlTYPGOngqyt/SnEPzVRcVjpcyXYN7CbZVXnGccnIgjaBXISYlhfW2G+MkhZEE3A==','IT','IT Administrator',1,'2026-12-03 06:00:51'),(77,'Leo Employee','employee.96f091364fe845d0b449dac6898ad319@test.local','AQAAAAIAAYagAAAAEEqXwJhS5nKecjyF12Ie7+DHTtkJCkxcPlNFBLaS/o3yRgMhEsP9o+je7l0hA7m07A==','IT','Employee',1,'2026-12-03 06:00:53'),(78,'Nora Employee','employee.5a755a700b0545a49807056992cd9ae0@test.local','AQAAAAIAAYagAAAAEIjKB9/eH1EHpvpjAgzmg/2kPbA1XODzHOIW/aNBIDWeboDemuKf6DERLm9aX7K8oA==','IT','Employee',1,'2026-12-03 06:01:01'),(79,'Paolo Filter','employee.166fba33675d4c6590c03f63544bc47a@test.local','AQAAAAIAAYagAAAAEGq4/2thBbzDt8QpJHnPiBCCD8wloZqZ3TxC084+bt1cxYiGSR7ajiVP0IcesTLKzA==','IT','Employee',1,'2026-12-03 06:01:03'),(80,'Rhea Status','employee.59ea81d6589844b7a0d7f39b4651ca50@test.local','AQAAAAIAAYagAAAAEERd1TIISft0z9F/TkBqs6hGDSX8dNjVjrF4GAX28HAMg9o1TNdbIzvEpktRcKMPPQ==','IT','Employee',1,'2026-12-03 06:01:05'),(81,'Sonia Ajax','it.administrator.7fae933eefde4b2483daa05db97def55@test.local','AQAAAAIAAYagAAAAEHDG+VhsM6ITqd5WY5qbKBcsyG3ZtH7zG5+lxRK3TL7AvaUo5+0IDMm2DpWb8CpkMQ==','IT','IT Administrator',1,'2026-12-03 06:01:06'),(82,'Toby Style','employee.31736ae7d14640a880a4af3d26c964ce@test.local','AQAAAAIAAYagAAAAELPSzmpmCeMCS4V+QMJcVNVWcwKgntu8Sv+/gGyGWzCPhK4NfNUx9aQzpK+PTFsSvw==','IT','Employee',1,'2026-12-03 06:01:38'),(83,'Marco Tech','it.technician.5c6f97a1760e4aaf86adfdbf3284988e@test.local','AQAAAAIAAYagAAAAEL2onkJDg8ZxPdsBh743d+xqm4PBPTuxUJsySitiU33Wi0zB/wqt09sXMFHfgmbWbw==','IT','IT Technician',1,'2026-12-03 06:06:03'),(84,'Dana Admin','it.administrator.b64b6f50353c4c9b90aefc30edb77c08@test.local','AQAAAAIAAYagAAAAEDjd4DSIQdOIkmrzsLiVg2wZqlLw5rkIIe7POVmPYaf5VLiphMkaeUzUv6jTlcxckA==','IT','IT Administrator',1,'2026-12-03 06:06:06'),(85,'Leo Employee','employee.87124b15bc214c9999051ce94e66982c@test.local','AQAAAAIAAYagAAAAEGGKKQqaF8a/frGY/37qJPWDvYwu4+nKYxcIS81YEsdehzMEf9eTtq1cayxbR2h0ag==','IT','Employee',1,'2026-12-03 06:06:08'),(86,'Nora Employee','employee.e4767662fb4e4401988da0fc78fa8e14@test.local','AQAAAAIAAYagAAAAEKnJPtWpgbz0H4jhlKzhRZHHDYd25ATOxtrnFggH93t3VauyIyPiZvNPCpl7WY5kig==','IT','Employee',1,'2026-12-03 06:06:10'),(87,'Paolo Filter','employee.c28f504297634915b42adf14126d53d8@test.local','AQAAAAIAAYagAAAAEIuW3DBgu1MDYNuzh5YdbM4QFcbkbWlxkVWWQeAOw4vfxRVjWJtdU9nH8kGSiFb5jg==','IT','Employee',1,'2026-12-03 06:06:12'),(88,'Rhea Status','employee.9fa3e4220952461ea6162a7963222ec8@test.local','AQAAAAIAAYagAAAAEA7GWMAt/kMCefIh0s7QI8Jb9kMmAEuIcxjS+qFRtk+IogliRgCiS6dO2Y9BnoZt8w==','IT','Employee',1,'2026-12-03 06:06:14'),(89,'Sonia Ajax','it.administrator.2c92e074e4f94fcc95136c4327d113ce@test.local','AQAAAAIAAYagAAAAEObiegIXXUecyYNJdwzUwIwOE/LwIR5H6kF3orZA99JY2Lrl5zM8n15xfuH+nI2UBQ==','IT','IT Administrator',1,'2026-12-03 06:06:15'),(90,'Toby Style','employee.efce4bcc20e64574b3cea6bbd217acd0@test.local','AQAAAAIAAYagAAAAEHgSJUynQarGJ6Mv4kaImJF9vBBFK7dwanTFWFs+KNwBmMusjOaYfeFAfE/K6zTp1g==','IT','Employee',1,'2026-12-03 06:06:19'),(91,'Marco Tech','it.technician.cd345b425b7c4aaf9730fec0b7cb9af7@test.local','AQAAAAIAAYagAAAAEEfTyv2oiHzbTe6NFr2eK3Pzsku94sYAIQo/NhDQ2uX+VWrafysKREjfASNBuHtMXA==','IT','IT Technician',1,'2026-12-03 06:08:48'),(92,'Dana Admin','it.administrator.1e7d86733e0345ce80eec4b36787ebb2@test.local','AQAAAAIAAYagAAAAECGGnzS2BzbWXjyaHMJDXZkBUe6CZ0HYBLWrYJlNHwIH0dP1NJA3YhiZH11AcBzSeg==','IT','IT Administrator',1,'2026-12-03 06:08:51'),(93,'Leo Employee','employee.095528f66c684066b18095f7df1aa5d9@test.local','AQAAAAIAAYagAAAAEP9xRYMehIW7UO/ReIyfrtm5CWMWxP3q2yEK704CQomu2IKPMqY6ej5kE3HPVUqmkw==','IT','Employee',1,'2026-12-03 06:08:53'),(94,'Nora Employee','employee.442ce198139c4fa2b652a357c1ae723e@test.local','AQAAAAIAAYagAAAAEJekThpymfh15Mwj3DF6pi+pa/+FxQ6DJNgok+Jrs0ywL8EEAl9wlDrBilLy1cJu2Q==','IT','Employee',1,'2026-12-03 06:08:55'),(95,'Paolo Filter','employee.47960f0fc23b464a9720ce5865912fd3@test.local','AQAAAAIAAYagAAAAEOTteA9FyVRCtfqRLfFOtfseah7Iigq6nK4W9z26NwJmUX4Ywifib/0xSMFiZtZvrg==','IT','Employee',1,'2026-12-03 06:08:57'),(96,'Rhea Status','employee.84c37f3d8eb843c49521b2ebccd972a0@test.local','AQAAAAIAAYagAAAAEMWBDJDpcVd1n8Cizjq1bv77N6COj2ffWw3c0DL5pYLvhTdYaSnl79np3SJ0mj3GIw==','IT','Employee',1,'2026-12-03 06:08:58'),(97,'Sonia Ajax','it.administrator.77875d0f6649411ea10534190bf76370@test.local','AQAAAAIAAYagAAAAEE2JL5vadGkgEC39RY+8LVgLkQsMHlQW39skK/6VD3fDWD8EThSqFD56YQIK6HeScg==','IT','IT Administrator',1,'2026-12-03 06:09:00'),(98,'Toby Style','employee.4e8acc51d5cf40d895cd0b03c25424e0@test.local','AQAAAAIAAYagAAAAEKus83t+wODHUBg8KtXBR9ccqVtqWqj80d1RqswNCn3F5WAi0YHg6i5PSMdUMCBp2w==','IT','Employee',1,'2026-12-03 06:09:03');
/*!40000 ALTER TABLE `users` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Final view structure for view `employee_details`
--

/*!50001 DROP VIEW IF EXISTS `employee_details`*/;
/*!50001 SET @saved_cs_client          = @@character_set_client */;
/*!50001 SET @saved_cs_results         = @@character_set_results */;
/*!50001 SET @saved_col_connection     = @@collation_connection */;
/*!50001 SET character_set_client      = utf8mb4 */;
/*!50001 SET character_set_results     = utf8mb4 */;
/*!50001 SET collation_connection      = utf8mb4_0900_ai_ci */;
/*!50001 CREATE ALGORITHM=UNDEFINED */
/*!50013 DEFINER=`root`@`localhost` SQL SECURITY DEFINER */
/*!50001 VIEW `employee_details` AS select `e`.`employee_id` AS `employee_id`,`u`.`full_name` AS `employee_name`,`u`.`email` AS `email`,`u`.`department` AS `department` from (`employees` `e` join `users` `u` on((`e`.`user_id` = `u`.`user_id`))) */;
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

-- Dump completed on 2026-12-03 14:19:13
