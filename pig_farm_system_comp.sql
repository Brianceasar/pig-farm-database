-- MySQL dump 10.13  Distrib 8.0.44, for Linux (x86_64)
--
-- Host: localhost    Database: pig_farm_system
-- ------------------------------------------------------
-- Server version	8.0.44-0ubuntu0.24.04.2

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
-- Table structure for table `Breed`
--

DROP TABLE IF EXISTS `Breed`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `Breed` (
  `breed_id` int NOT NULL AUTO_INCREMENT,
  `breed_name` varchar(50) NOT NULL,
  `price_range` varchar(20) DEFAULT NULL,
  PRIMARY KEY (`breed_id`),
  UNIQUE KEY `breed_name` (`breed_name`)
) ENGINE=InnoDB AUTO_INCREMENT=5 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `Breed`
--

LOCK TABLES `Breed` WRITE;
/*!40000 ALTER TABLE `Breed` DISABLE KEYS */;
INSERT INTO `Breed` VALUES (1,'Pietren','High'),(2,'Large White','Medium'),(3,'Duroc','High'),(4,'Landrace','Medium');
/*!40000 ALTER TABLE `Breed` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `FeedSchedule`
--

DROP TABLE IF EXISTS `FeedSchedule`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `FeedSchedule` (
  `feed_id` int NOT NULL AUTO_INCREMENT,
  `pig_id` int DEFAULT NULL,
  `feed_date` date NOT NULL,
  `feed_type` varchar(50) DEFAULT NULL,
  `quantity_kg` decimal(5,2) DEFAULT NULL,
  PRIMARY KEY (`feed_id`),
  KEY `pig_id` (`pig_id`),
  CONSTRAINT `FeedSchedule_ibfk_1` FOREIGN KEY (`pig_id`) REFERENCES `Pig` (`pig_id`) ON DELETE CASCADE
) ENGINE=InnoDB AUTO_INCREMENT=4 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `FeedSchedule`
--

LOCK TABLES `FeedSchedule` WRITE;
/*!40000 ALTER TABLE `FeedSchedule` DISABLE KEYS */;
INSERT INTO `FeedSchedule` VALUES (1,1,'2025-11-28','Grower Feed',2.50),(2,2,'2025-11-28','Breeder Feed',3.00);
/*!40000 ALTER TABLE `FeedSchedule` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `HealthRecord`
--

DROP TABLE IF EXISTS `HealthRecord`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `HealthRecord` (
  `health_id` int NOT NULL AUTO_INCREMENT,
  `check_date` date NOT NULL,
  `pig_id` int DEFAULT NULL,
  `treatment` text,
  `average_weight` decimal(5,2) DEFAULT NULL,
  PRIMARY KEY (`health_id`),
  KEY `pig_id` (`pig_id`),
  CONSTRAINT `HealthRecord_ibfk_1` FOREIGN KEY (`pig_id`) REFERENCES `Pig` (`pig_id`) ON DELETE CASCADE
) ENGINE=InnoDB AUTO_INCREMENT=4 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `HealthRecord`
--

LOCK TABLES `HealthRecord` WRITE;
/*!40000 ALTER TABLE `HealthRecord` DISABLE KEYS */;
INSERT INTO `HealthRecord` VALUES (1,'2025-12-16',1,'Vitamin and Iron supplement. Castration, tail docking',2.00),(2,'2025-05-16',4,'Antibiotics for cough',27.00);
/*!40000 ALTER TABLE `HealthRecord` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `Pig`
--

DROP TABLE IF EXISTS `Pig`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `Pig` (
  `pig_id` int NOT NULL AUTO_INCREMENT,
  `pig_name` varchar(50) NOT NULL,
  `birth_date` date NOT NULL,
  `death_date` date DEFAULT NULL,
  `gender` enum('male','female') NOT NULL,
  `breed_id` int DEFAULT NULL,
  PRIMARY KEY (`pig_id`),
  KEY `breed_id` (`breed_id`),
  CONSTRAINT `Pig_ibfk_1` FOREIGN KEY (`breed_id`) REFERENCES `Breed` (`breed_id`) ON DELETE SET NULL
) ENGINE=InnoDB AUTO_INCREMENT=5 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `Pig`
--

LOCK TABLES `Pig` WRITE;
/*!40000 ALTER TABLE `Pig` DISABLE KEYS */;
INSERT INTO `Pig` VALUES (1,'Oink','2025-11-30',NULL,'male',1),(2,'Porky','2025-03-15',NULL,'male',1),(4,'Wil','2025-01-10',NULL,'male',3);
/*!40000 ALTER TABLE `Pig` ENABLE KEYS */;
UNLOCK TABLES;
/*!40103 SET TIME_ZONE=@OLD_TIME_ZONE */;

/*!40101 SET SQL_MODE=@OLD_SQL_MODE */;
/*!40014 SET FOREIGN_KEY_CHECKS=@OLD_FOREIGN_KEY_CHECKS */;
/*!40014 SET UNIQUE_CHECKS=@OLD_UNIQUE_CHECKS */;
/*!40101 SET CHARACTER_SET_CLIENT=@OLD_CHARACTER_SET_CLIENT */;
/*!40101 SET CHARACTER_SET_RESULTS=@OLD_CHARACTER_SET_RESULTS */;
/*!40101 SET COLLATION_CONNECTION=@OLD_COLLATION_CONNECTION */;
/*!40111 SET SQL_NOTES=@OLD_SQL_NOTES */;

-- Dump completed on 2025-12-11 20:16:47
