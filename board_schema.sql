-- MySQL dump 10.13  Distrib 8.0.46, for Win64 (x86_64)
--
-- Host: localhost    Database: board
-- ------------------------------------------------------
-- Server version	8.0.46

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
-- Table structure for table `auth`
--

DROP TABLE IF EXISTS `auth`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `auth` (
  `id` bigint NOT NULL AUTO_INCREMENT,
  `create_at` datetime(6) DEFAULT NULL,
  `email` varchar(255) NOT NULL,
  `nick` varchar(255) NOT NULL,
  `pw` varchar(255) NOT NULL,
  `role` enum('ADMIN','GUEST','USER') DEFAULT NULL,
  `updated_at` datetime(6) DEFAULT NULL,
  PRIMARY KEY (`id`),
  UNIQUE KEY `UKfrir1w2v8n1df8jgri5mox179` (`email`)
) ENGINE=InnoDB AUTO_INCREMENT=3 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `auth`
--

LOCK TABLES `auth` WRITE;
/*!40000 ALTER TABLE `auth` DISABLE KEYS */;
INSERT INTO `auth` VALUES (1,'2026-06-20 10:51:21.276087','asd@asd.asd1','asd1','$2a$10$gGdPQkrTq8vmIkQ9OhXVx.cEejvvm0Ls6fVByGg9yIQPG5..u6u0i','USER','2026-06-20 10:51:21.276087'),(2,'2026-06-20 10:51:33.255818','asd@asd.asd2','asd2','$2a$10$TiPTdyMk5GhNWhZ/bqVbs.CMIKHWi8alMYD9DiyksvVqvWQ3L76lK','ADMIN','2026-06-20 10:51:33.255818');
/*!40000 ALTER TABLE `auth` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `board`
--

DROP TABLE IF EXISTS `board`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `board` (
  `id` bigint NOT NULL AUTO_INCREMENT,
  `create_at` datetime(6) DEFAULT NULL,
  `description` text,
  `name` varchar(255) NOT NULL,
  `updated_at` datetime(6) DEFAULT NULL,
  PRIMARY KEY (`id`)
) ENGINE=InnoDB AUTO_INCREMENT=7 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `board`
--

LOCK TABLES `board` WRITE;
/*!40000 ALTER TABLE `board` DISABLE KEYS */;
INSERT INTO `board` VALUES (1,'2026-06-20 10:58:52.230172','게시판11','게시판11','2026-06-27 12:26:03.819705'),(2,'2026-06-20 10:59:00.273156','게시판2','게시판2','2026-06-20 10:59:00.273161'),(3,'2026-06-21 12:07:20.721067','게시판3','게시판3','2026-06-21 12:07:20.721654'),(4,'2026-06-27 10:57:29.861575','게시판4','게시판4','2026-06-27 10:57:29.874594'),(5,'2026-06-27 10:58:18.767141','게시판5','게시판5','2026-06-27 10:58:18.767701'),(6,'2026-06-28 11:37:39.944789','게시판0','게시판0','2026-06-28 11:37:39.950230');
/*!40000 ALTER TABLE `board` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `post`
--

DROP TABLE IF EXISTS `post`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `post` (
  `id` bigint NOT NULL AUTO_INCREMENT,
  `body` text,
  `create_at` datetime(6) DEFAULT NULL,
  `title` varchar(255) NOT NULL,
  `updated_at` datetime(6) DEFAULT NULL,
  `board_id` bigint NOT NULL,
  `user_id` bigint NOT NULL,
  PRIMARY KEY (`id`),
  KEY `FK2t7katxxymxif93a9osshl0ns` (`board_id`),
  KEY `FKbivvmddtxprp18fpu7evdn284` (`user_id`),
  CONSTRAINT `FK2t7katxxymxif93a9osshl0ns` FOREIGN KEY (`board_id`) REFERENCES `board` (`id`),
  CONSTRAINT `FKbivvmddtxprp18fpu7evdn284` FOREIGN KEY (`user_id`) REFERENCES `auth` (`id`)
) ENGINE=InnoDB AUTO_INCREMENT=10 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `post`
--

LOCK TABLES `post` WRITE;
/*!40000 ALTER TABLE `post` DISABLE KEYS */;
INSERT INTO `post` VALUES (1,'바디바디1','2026-06-20 11:04:05.187365','타이틀1','2026-06-20 12:36:10.283614',2,2),(3,'바디바디1','2026-06-21 11:53:07.971770','타이틀1','2026-06-21 11:53:07.981138',1,2),(4,'바디바디1','2026-06-21 12:01:00.077517','타이틀1','2026-06-21 12:01:00.085609',1,2),(5,'바디바디1','2026-06-21 12:06:24.964202','타이틀1','2026-06-21 12:06:24.974352',1,2),(6,'바디바디1','2026-06-21 12:10:30.337863','타이틀1','2026-06-21 12:10:30.345889',1,2),(7,'바디바디1','2026-06-21 12:11:12.750770','타이틀1','2026-06-21 12:11:12.750770',1,2),(8,'테스트','2026-06-27 11:36:52.387185','테스트','2026-06-28 12:14:27.332433',1,1),(9,'바디바디3','2026-06-27 11:36:58.706876','타이틀3','2026-06-27 11:36:58.707439',2,1);
/*!40000 ALTER TABLE `post` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `refresh_token`
--

DROP TABLE IF EXISTS `refresh_token`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `refresh_token` (
  `id` bigint NOT NULL AUTO_INCREMENT,
  `created_at` datetime(6) NOT NULL,
  `expires_at` datetime(6) NOT NULL,
  `token` varchar(255) NOT NULL,
  `updated_at` datetime(6) NOT NULL,
  `user_id` bigint NOT NULL,
  PRIMARY KEY (`id`),
  UNIQUE KEY `UKr4k4edos30bx9neoq81mdvwph` (`token`),
  UNIQUE KEY `UKf95ixxe7pa48ryn1awmh2evt7` (`user_id`)
) ENGINE=InnoDB AUTO_INCREMENT=5 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `refresh_token`
--

LOCK TABLES `refresh_token` WRITE;
/*!40000 ALTER TABLE `refresh_token` DISABLE KEYS */;
INSERT INTO `refresh_token` VALUES (3,'2026-06-28 11:24:09.458338','2026-06-28 21:37:27.575328','e36801a4-c039-433e-9ec3-f8c7d6d89979','2026-06-28 11:37:27.579003',2),(4,'2026-06-28 11:24:23.493387','2026-06-28 22:10:29.098545','236a83e4-e912-4597-ae52-047e36119d36','2026-06-28 12:10:29.100829',1);
/*!40000 ALTER TABLE `refresh_token` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `user`
--

DROP TABLE IF EXISTS `user`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `user` (
  `id` bigint NOT NULL AUTO_INCREMENT,
  `address` varchar(255) DEFAULT NULL,
  `birth` varchar(255) DEFAULT NULL,
  `create_at` datetime(6) DEFAULT NULL,
  `name` varchar(255) DEFAULT NULL,
  `number` varchar(255) DEFAULT NULL,
  `sex` int DEFAULT NULL,
  `updated_at` datetime(6) DEFAULT NULL,
  `user_id` bigint NOT NULL,
  PRIMARY KEY (`id`),
  UNIQUE KEY `UKa3imlf41l37utmxiquukk8ajc` (`user_id`),
  CONSTRAINT `FKgne7som56yl2049olub2j75f` FOREIGN KEY (`user_id`) REFERENCES `auth` (`id`)
) ENGINE=InnoDB AUTO_INCREMENT=3 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `user`
--

LOCK TABLES `user` WRITE;
/*!40000 ALTER TABLE `user` DISABLE KEYS */;
INSERT INTO `user` VALUES (1,NULL,NULL,'2026-06-20 10:51:21.311511',NULL,NULL,NULL,'2026-06-20 10:51:21.311511',1),(2,NULL,NULL,'2026-06-20 10:51:33.260358',NULL,NULL,NULL,'2026-06-20 10:51:33.260358',2);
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

-- Dump completed on 2026-06-28 12:37:25
