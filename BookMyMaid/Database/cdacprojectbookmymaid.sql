-- MySQL dump 10.13  Distrib 8.0.30, for Win64 (x86_64)
--
-- Host: localhost    Database: cdacprojectbookmymaid
-- ------------------------------------------------------
-- Server version	8.0.30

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
-- Table structure for table `booking_info`
--

DROP TABLE IF EXISTS `booking_info`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `booking_info` (
  `booking_info_id` int NOT NULL AUTO_INCREMENT,
  `end_date` date DEFAULT NULL,
  `maid_booking_date` date DEFAULT NULL,
  `maid_time_slots` varchar(255) DEFAULT NULL,
  `month_charges` int DEFAULT NULL,
  `start_date` date DEFAULT NULL,
  `services_id` int DEFAULT NULL,
  `maid_id` int DEFAULT NULL,
  `user_id` int DEFAULT NULL,
  PRIMARY KEY (`booking_info_id`),
  KEY `FKiadidx6fnhdpi96i5xtraucp6` (`services_id`),
  KEY `FKte4gxinejrmufu3mvssayu18y` (`maid_id`),
  KEY `FKlxf7mokjochrs8eocc6fpu2pi` (`user_id`),
  CONSTRAINT `FKiadidx6fnhdpi96i5xtraucp6` FOREIGN KEY (`services_id`) REFERENCES `services` (`services_id`),
  CONSTRAINT `FKlxf7mokjochrs8eocc6fpu2pi` FOREIGN KEY (`user_id`) REFERENCES `user` (`user_id`),
  CONSTRAINT `FKte4gxinejrmufu3mvssayu18y` FOREIGN KEY (`maid_id`) REFERENCES `maid` (`maid_id`)
) ENGINE=InnoDB AUTO_INCREMENT=17 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `booking_info`
--

LOCK TABLES `booking_info` WRITE;
/*!40000 ALTER TABLE `booking_info` DISABLE KEYS */;
INSERT INTO `booking_info` VALUES (1,'2022-10-16','2022-08-21','10 am to 12 pm',4000,'2022-09-16',1,5,1),(2,'2022-10-26','2022-08-21','12 pm to 2 pm',3500,'2022-09-27',3,4,2),(3,'2022-10-27','2022-08-21','8 am to 10 am',4000,'2022-09-27',1,5,2),(4,'2022-10-27','2022-08-22','12 pm to 2 pm',4000,'2022-09-27',1,5,3),(5,'2022-10-29','2022-08-22','10 am to 12 pm',3500,'2022-09-29',3,3,3),(6,'2022-10-31','2022-08-22','12 pm to 2 pm',4000,'2022-09-30',2,1,1),(7,'2022-10-31','2022-08-22','8 am to 10 am',4500,'2022-09-30',3,4,1),(8,'2022-10-19','2022-08-22','10 am to 12 pm',3500,'2022-09-19',3,4,4),(9,'2022-09-28','2022-08-22','10 am to 12 pm',4000,'2022-09-28',2,1,4),(10,'2022-10-25','2022-08-22','2 pm to 4 pm',4000,'2022-09-25',1,6,4),(11,'2022-10-25','2022-08-22','10 am to 12 pm',4000,'2022-09-25',2,1,2),(12,'2022-10-21','2022-08-22','8 am to 10 am',4500,'2022-09-20',2,2,3),(13,'2022-11-02','2022-08-23','10 am to 12 pm',4000,'2022-10-02',1,6,5),(14,'2022-10-31','2022-08-23','10 am to 12 pm',3500,'2022-09-30',3,3,5),(15,'2022-10-31','2022-08-23','8 am to 10 am',4000,'2022-09-30',2,1,5),(16,'2022-10-29','2022-08-23','12 pm to 2 pm',4500,'2022-09-29',1,7,2);
/*!40000 ALTER TABLE `booking_info` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `maid`
--

DROP TABLE IF EXISTS `maid`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `maid` (
  `maid_id` int NOT NULL AUTO_INCREMENT,
  `maid_address` varchar(255) DEFAULT NULL,
  `maid_adhar_card` varchar(255) DEFAULT NULL,
  `maid_age` int DEFAULT NULL,
  `maid_city` varchar(255) DEFAULT NULL,
  `maid_email_id` varchar(255) DEFAULT NULL,
  `maid_experience` int DEFAULT NULL,
  `maid_mobile_no` varchar(255) DEFAULT NULL,
  `maid_name` varchar(255) DEFAULT NULL,
  `maid_password` varchar(255) DEFAULT NULL,
  `maid_pincode` varchar(255) DEFAULT NULL,
  `maid_police_verification_certificate` varchar(255) DEFAULT NULL,
  `maid_username` varchar(255) DEFAULT NULL,
  `month_charges` int DEFAULT NULL,
  `services_id` int DEFAULT NULL,
  PRIMARY KEY (`maid_id`),
  KEY `FKn57k6ur8me7vkdpthyttb0l9` (`services_id`),
  CONSTRAINT `FKn57k6ur8me7vkdpthyttb0l9` FOREIGN KEY (`services_id`) REFERENCES `services` (`services_id`)
) ENGINE=InnoDB AUTO_INCREMENT=8 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `maid`
--

LOCK TABLES `maid` WRITE;
/*!40000 ALTER TABLE `maid` DISABLE KEYS */;
INSERT INTO `maid` VALUES (1,'Street 1','100000000001',25,'Mumbai','maid1@example.com',3,'9000000001','Test Maid 1','Test@123','411001','Yes','maid1',4000,2),(2,'Street 2','100000000002',30,'Nashik','maid2@example.com',4,'9000000002','Test Maid 2','Test@223','411001','Yes','maid2',4500,2),(3,'Street 3','100000000003',27,'Nagpur','maid3@example.com',2,'9000000003','Test Maid 3','Test@323','411001','Yes','maid3',3500,3),(4,'Street 4','100000000004',25,'Thane','maid4@example.com',1,'9000000004','Test Maid 4','Test@423','411001','Yes','maid4',3500,3),(5,'Street 5','100000000005',29,'Pune','maid5@example.com',4,'9000000005','Test Maid 5','Test@523','411001','Yes','maid5',4000,1),(6,'Street 6','100000000006',24,'Mumbai','maid6@example.com',2,'9000000006','Test Maid 6','Test@623','411001','Yes','maid6',4000,1),(7,'Street 7','100000000007',25,'Nashik','maid7@example.com',5,'9000000007','Test Maid 7','Test@723','411001','Yes','maid7',4500,1);
/*!40000 ALTER TABLE `maid` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `maid_review`
--

DROP TABLE IF EXISTS `maid_review`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `maid_review` (
  `maid_review_id` int NOT NULL AUTO_INCREMENT,
  `maid_comments` varchar(255) DEFAULT NULL,
  `maid_rating` varchar(255) DEFAULT NULL,
  `maid_id` int DEFAULT NULL,
  `user_id` int DEFAULT NULL,
  PRIMARY KEY (`maid_review_id`),
  KEY `FKfonlmx2djdov6iha82g9jx6l8` (`maid_id`),
  KEY `FKp1lh2qbpfc8j45xkb1oxoe8ob` (`user_id`),
  CONSTRAINT `FKfonlmx2djdov6iha82g9jx6l8` FOREIGN KEY (`maid_id`) REFERENCES `maid` (`maid_id`),
  CONSTRAINT `FKp1lh2qbpfc8j45xkb1oxoe8ob` FOREIGN KEY (`user_id`) REFERENCES `user` (`user_id`)
) ENGINE=InnoDB AUTO_INCREMENT=7 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `maid_review`
--

LOCK TABLES `maid_review` WRITE;
/*!40000 ALTER TABLE `maid_review` DISABLE KEYS */;
INSERT INTO `maid_review` VALUES (1,'Good Services','3',5,1),(2,'Good','3',3,3),(3,'Good In Service','4',2,3),(4,'Good Service','3',2,4),(5,'Services was Good','5',1,5),(6,'Service Was Good','4',7,2);
/*!40000 ALTER TABLE `maid_review` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `services`
--

DROP TABLE IF EXISTS `services`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `services` (
  `services_id` int NOT NULL AUTO_INCREMENT,
  `base_charges` int DEFAULT NULL,
  `services_name` varchar(255) DEFAULT NULL,
  PRIMARY KEY (`services_id`)
) ENGINE=InnoDB AUTO_INCREMENT=4 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `services`
--

LOCK TABLES `services` WRITE;
/*!40000 ALTER TABLE `services` DISABLE KEYS */;
INSERT INTO `services` VALUES (1,150,'washing'),(2,250,'cooking'),(3,150,'cleaning');
/*!40000 ALTER TABLE `services` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `user`
--

DROP TABLE IF EXISTS `user`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `user` (
  `user_id` int NOT NULL AUTO_INCREMENT,
  `user_address` varchar(255) DEFAULT NULL,
  `user_adhar_card` varchar(255) DEFAULT NULL,
  `user_city` varchar(255) DEFAULT NULL,
  `user_email_id` varchar(255) DEFAULT NULL,
  `user_family_members` int DEFAULT NULL,
  `user_gender` varchar(255) DEFAULT NULL,
  `user_mobile_no` varchar(255) DEFAULT NULL,
  `user_name` varchar(255) DEFAULT NULL,
  `user_password` varchar(255) DEFAULT NULL,
  `user_pincode` varchar(255) DEFAULT NULL,
  `user_rooms` int DEFAULT NULL,
  `user_username` varchar(255) DEFAULT NULL,
  PRIMARY KEY (`user_id`)
) ENGINE=InnoDB AUTO_INCREMENT=6 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `user`
--

LOCK TABLES `user` WRITE;
/*!40000 ALTER TABLE `user` DISABLE KEYS */;
INSERT INTO `user` VALUES (1,'Street 1','100000000001','Mumbai','user1@example.com',4,'Male','9000000001','Test User 1','Test@123','411001',3,'user1'),(2,'Street 2','100000000002','Nashik','user2@example.com',4,'Male','9000000002','Test User 2','Test@223','411001',5,'user2'),(3,'Street 3','100000000003','Nagpur','user3@example.com',4,'Male','9000000003','Test User 3','Test@323','411001',3,'user3'),(4,'Street 4','100000000004','Thane','user4@example.com',5,'Male','9000000004','Test User 4','Test@423','411001',4,'user4'),(5,'Street 5','100000000005','Pune','user5@example.com',3,'Female','9000000005','Test User 5','Test@523','411001',6,'user5');
/*!40000 ALTER TABLE `user` ENABLE KEYS */;
UNLOCK TABLES;
/*!40103 SET TIME_ZONE=@OLD_TIME_ZONE */;

/*!40101 SET SQL_MODE=@OLD_SQL_MODE */;
/*!40014 SET FOREIGN_KEY_CHECKS=@OLD_FOREIGN_KEY_CHECKS */;
/*!40014 SET UNIQUE_CHECKS=@OLD_UNIQUE_CHECKS */;
/*!40101 SET CHARACTER_SET_CLIENT=@OLD_CHARACTER_SET_CLIENT */;
/*!40101 SET CHARACTER_SET_RESULTS=@OLD_CHARACTER_SET_RESULTS */;
/*!40101 SET COLLATION_CONNECTION=@OLD_COLLATION_CONNECTION */;
/*!40111 SET SQL_NOTES=@OLD_SQL_NOTES */;

-- Dump completed on 2022-09-23 17:01:12
