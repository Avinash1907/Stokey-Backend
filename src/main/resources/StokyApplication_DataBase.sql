-- MySQL dump 10.13  Distrib 8.0.31, for Win64 (x86_64)
--
-- Host: localhost    Database: stockyapplication
-- ------------------------------------------------------
-- Server version	8.0.31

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
-- Table structure for table `ledger`
--

DROP TABLE IF EXISTS `ledger`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `ledger` (
  `id` binary(16) NOT NULL,
  `accountType` varchar(255) DEFAULT NULL,
  `createdAt` datetime(6) DEFAULT NULL,
  `inrAmount` decimal(18,4) DEFAULT NULL,
  `quantity` decimal(18,6) DEFAULT NULL,
  `stockSymbol` varchar(255) DEFAULT NULL,
  `reward_id` binary(16) DEFAULT NULL,
  `reward_userId` binary(16) DEFAULT NULL,
  PRIMARY KEY (`id`),
  KEY `FKrw663tyccbf2chjp159712tab` (`reward_id`),
  CONSTRAINT `FKrw663tyccbf2chjp159712tab` FOREIGN KEY (`reward_id`) REFERENCES `rewards` (`id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `ledger`
--

LOCK TABLES `ledger` WRITE;
/*!40000 ALTER TABLE `ledger` DISABLE KEYS */;
INSERT INTO `ledger` VALUES (_binary '\Zì\ÿ\ˆ\n\‡JUãìbg\÷_ñ','STOCK_UNITS','2025-09-18 09:49:43.722296',NULL,100.000000,'Infosys',_binary '\¬˚T\ÓYAúö9†gØN]',NULL),(_binary 'æK\0\róFhîµR.\√Z','STOCK_UNITS','2025-09-18 09:10:49.317798',NULL,10.000000,'TCS',_binary 'ÇÖñ+B§®v#-€ßJ',NULL),(_binary '\ \Ã\÷\Î≠t@©r\‡ñ>òH≠','STOCK_UNITS','2025-09-18 08:55:04.368403',NULL,5.250000,'RELIANCE',_binary 'Bv)‹≤˙Jƒ®\Z˛FxÅö¯',NULL);
/*!40000 ALTER TABLE `ledger` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `rewards`
--

DROP TABLE IF EXISTS `rewards`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `rewards` (
  `id` binary(16) NOT NULL,
  `quantity` decimal(18,6) DEFAULT NULL,
  `stockSymbol` varchar(255) DEFAULT NULL,
  `timestamp` datetime(6) DEFAULT NULL,
  `userId` binary(16) NOT NULL,
  `user_id` binary(16) DEFAULT NULL,
  PRIMARY KEY (`id`),
  KEY `FK5ko6wh7m9q06ew6o1tq90j0ym` (`user_id`),
  CONSTRAINT `FK5ko6wh7m9q06ew6o1tq90j0ym` FOREIGN KEY (`user_id`) REFERENCES `users` (`id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `rewards`
--

LOCK TABLES `rewards` WRITE;
/*!40000 ALTER TABLE `rewards` DISABLE KEYS */;
INSERT INTO `rewards` VALUES (_binary 'Bv)‹≤˙Jƒ®\Z˛FxÅö¯',5.250000,'RELIANCE','2025-09-17 15:45:00.000000',_binary '\0\0\0\0\0\0\0\0\0\0\0\0\0\0\0\0',NULL),(_binary 'ÇÖñ+B§®v#-€ßJ',10.000000,'TCS','2025-09-18 14:40:00.000000',_binary '\0\0\0\0\0\0\0\0\0\0\0\0\0\0\0\0',NULL),(_binary '\¬˚T\ÓYAúö9†gØN]',100.000000,'Infosys','2025-09-18 15:19:00.000000',_binary '\0\0\0\0\0\0\0\0\0\0\0\0\0\0\0\0',NULL);
/*!40000 ALTER TABLE `rewards` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `stock_prices`
--

DROP TABLE IF EXISTS `stock_prices`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `stock_prices` (
  `stockSymbol` varchar(255) NOT NULL,
  `priceInr` decimal(18,4) DEFAULT NULL,
  `updatedAt` datetime(6) DEFAULT NULL,
  PRIMARY KEY (`stockSymbol`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `stock_prices`
--

LOCK TABLES `stock_prices` WRITE;
/*!40000 ALTER TABLE `stock_prices` DISABLE KEYS */;
/*!40000 ALTER TABLE `stock_prices` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `users`
--

DROP TABLE IF EXISTS `users`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `users` (
  `id` binary(16) NOT NULL,
  `name` varchar(255) DEFAULT NULL,
  PRIMARY KEY (`id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `users`
--

LOCK TABLES `users` WRITE;
/*!40000 ALTER TABLE `users` DISABLE KEYS */;
INSERT INTO `users` VALUES (_binary 'É\⁄VõI£ô\'\Ï\”\Ò\Áé','Komal '),(_binary '\˜∏F¯@É¥\À)\—:¬§≥','Avinash Jadhav');
/*!40000 ALTER TABLE `users` ENABLE KEYS */;
UNLOCK TABLES;
/*!40103 SET TIME_ZONE=@OLD_TIME_ZONE */;

/*!40101 SET SQL_MODE=@OLD_SQL_MODE */;
/*!40014 SET FOREIGN_KEY_CHECKS=@OLD_FOREIGN_KEY_CHECKS */;
/*!40014 SET UNIQUE_CHECKS=@OLD_UNIQUE_CHECKS */;
/*!40101 SET CHARACTER_SET_CLIENT=@OLD_CHARACTER_SET_CLIENT */;
/*!40101 SET CHARACTER_SET_RESULTS=@OLD_CHARACTER_SET_RESULTS */;
/*!40101 SET COLLATION_CONNECTION=@OLD_COLLATION_CONNECTION */;
/*!40111 SET SQL_NOTES=@OLD_SQL_NOTES */;

-- Dump completed on 2025-09-18 17:20:38
