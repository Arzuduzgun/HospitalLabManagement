CREATE DATABASE  IF NOT EXISTS `lab_takip` /*!40100 DEFAULT CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci */ /*!80016 DEFAULT ENCRYPTION='N' */;
USE `lab_takip`;
-- MySQL dump 10.13  Distrib 8.0.36, for Win64 (x86_64)
--
-- Host: localhost    Database: lab_takip
-- ------------------------------------------------------
-- Server version	8.0.37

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
-- Table structure for table `department`
--

DROP TABLE IF EXISTS `department`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `department` (
  `departmentID` bigint NOT NULL,
  `departmentadi` varchar(30) DEFAULT NULL,
  PRIMARY KEY (`departmentID`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `department`
--

LOCK TABLES `department` WRITE;
/*!40000 ALTER TABLE `department` DISABLE KEYS */;
INSERT INTO `department` VALUES (1,'Çocuk Hastalıkları'),(2,'Dahiliye'),(3,'Göğüs Hastalıkları'),(4,'Kadın Hastalıkları ve Doğum'),(5,'Kulak Burun Boğaz');
/*!40000 ALTER TABLE `department` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `doktorlar`
--

DROP TABLE IF EXISTS `doktorlar`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `doktorlar` (
  `doktorID` bigint NOT NULL,
  `dadi` varchar(25) DEFAULT NULL,
  `dsoyadi` varchar(25) DEFAULT NULL,
  `bolum` varchar(25) DEFAULT NULL,
  `telefon` varchar(20) DEFAULT NULL,
  `email` varchar(50) DEFAULT NULL,
  `departmentID` bigint DEFAULT NULL,
  PRIMARY KEY (`doktorID`),
  KEY `departmentID` (`departmentID`),
  CONSTRAINT `doktorlar_ibfk_1` FOREIGN KEY (`departmentID`) REFERENCES `department` (`departmentID`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `doktorlar`
--

LOCK TABLES `doktorlar` WRITE;
/*!40000 ALTER TABLE `doktorlar` DISABLE KEYS */;
INSERT INTO `doktorlar` VALUES (1,'Zeynep','Çelik','Çocuk Hastalıkları','5381373456','zeynepc@mail.com',1),(2,'Ahmet','Çiçek','Dahiliye','5352435896','ahmetc@mail.com',2),(3,'Erdem','Kiraz','Göğüs Hastalıkları','5443527820','erdemk@mail.com',3),(4,'Hilal','Demir','Kadın Hastalıklar Doğum','5374914951','hilald@mail.com',4),(5,'Yusuf','Yıldız','Kulak Burun Boğaz','5325149387','yusufy@mail.com',5);
/*!40000 ALTER TABLE `doktorlar` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `hastalar`
--

DROP TABLE IF EXISTS `hastalar`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `hastalar` (
  `hastaID` bigint NOT NULL,
  `adi` varchar(25) DEFAULT NULL,
  `soyadi` varchar(25) DEFAULT NULL,
  `TCkimlikno` varchar(25) DEFAULT NULL,
  `dogumtarihi` bigint DEFAULT NULL,
  `cinsiyet` varchar(10) DEFAULT NULL,
  `telefon` varchar(20) DEFAULT NULL,
  `email` varchar(50) DEFAULT NULL,
  PRIMARY KEY (`hastaID`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `hastalar`
--

LOCK TABLES `hastalar` WRITE;
/*!40000 ALTER TABLE `hastalar` DISABLE KEYS */;
INSERT INTO `hastalar` VALUES (1,'Ayşe','Yaşar','89562345782',15041965,'K','5325647895','aysey@mail.com'),(2,'Hakan','Yaşar','65487345782',13011960,'E','5324562195','hakany@mail.com'),(3,'Senem','Aydın','12365487258',24071980,'K','5458327895','senema@mail.com'),(4,'Kemal','Dönmez','27439915782',3121985,'E','5325659632','kemald@mail.com'),(5,'Özge','Tunç','87845216394',11062000,'K','5322315695','ozget@mail.com'),(6,'Osman','Eymen','35748956128',30071989,'E','5378547895','osmane@mail.com'),(7,'Sıla','Halit','78965412346',2022001,'K','5378410295','silah@mail.com'),(8,'Mehmet','Sarı','95284175620',26101991,'E','5325512485','mehmets@mail.com'),(9,'Funda','Karaca','20154870376',15041976,'K','5325647895','fundak@mail.com'),(10,'Ramiz','Polat','15647896388',10091967,'E','5323148995','ramizp@mail.com'),(11,'Nuran','Gündüz','25845689116',12031983,'K','5469527895','nurang@mail.com'),(12,'Burhan','Altın','59334785162',28081987,'E','5385412895','burhana@mail.com');
/*!40000 ALTER TABLE `hastalar` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `sonuclar`
--

DROP TABLE IF EXISTS `sonuclar`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `sonuclar` (
  `sonucID` bigint NOT NULL,
  `testID` bigint DEFAULT NULL,
  `hastaID` bigint DEFAULT NULL,
  `doktorID` bigint DEFAULT NULL,
  `sonucdegeri` bigint DEFAULT NULL,
  `referansdegeri` varchar(10) DEFAULT NULL,
  `sonuctarihi` varchar(10) DEFAULT NULL,
  PRIMARY KEY (`sonucID`),
  KEY `testID` (`testID`),
  KEY `hastaID` (`hastaID`),
  KEY `doktorID` (`doktorID`),
  CONSTRAINT `sonuclar_ibfk_1` FOREIGN KEY (`testID`) REFERENCES `testler` (`testID`),
  CONSTRAINT `sonuclar_ibfk_2` FOREIGN KEY (`hastaID`) REFERENCES `hastalar` (`hastaID`),
  CONSTRAINT `sonuclar_ibfk_3` FOREIGN KEY (`doktorID`) REFERENCES `doktorlar` (`doktorID`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `sonuclar`
--

LOCK TABLES `sonuclar` WRITE;
/*!40000 ALTER TABLE `sonuclar` DISABLE KEYS */;
INSERT INTO `sonuclar` VALUES (1,5,1,2,220,'0-200','12032024'),(2,3,2,3,4,'3-5','13052024'),(3,6,3,2,3,'2-5','2052024'),(4,2,4,1,4,'0-5','15052024'),(5,1,5,5,12,'8-10','26052024'),(6,5,6,3,180,'0-200','27052024'),(7,8,3,4,70,'14-95','30052024'),(8,4,7,2,150,'60-180','11052024'),(9,4,8,2,160,'60-180','12052024'),(10,3,9,1,3,'3-5','17052024'),(11,2,10,5,1,'0-5','19052024'),(12,7,5,4,17,'4-21','9052024'),(13,8,9,4,62,'14-95','16052024'),(14,1,12,1,7,'8-10','4052024'),(15,1,11,2,6,'8-10','23052024'),(16,5,7,2,210,'0-200','21052024'),(17,4,6,3,90,'60-120','22052024'),(18,2,2,3,3,'0-5','30052024'),(19,3,12,5,5,'3-5','8052024'),(20,6,10,2,4,'2-5','12052024');
/*!40000 ALTER TABLE `sonuclar` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `testler`
--

DROP TABLE IF EXISTS `testler`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `testler` (
  `testID` bigint NOT NULL,
  `testadi` varchar(30) DEFAULT NULL,
  PRIMARY KEY (`testID`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `testler`
--

LOCK TABLES `testler` WRITE;
/*!40000 ALTER TABLE `testler` DISABLE KEYS */;
INSERT INTO `testler` VALUES (1,'Kalsiyum'),(2,'CRP'),(3,'Potasyum'),(4,'Demir'),(5,'Kolestrol'),(6,'Ürik Asit'),(7,'FSH'),(8,'LH');
/*!40000 ALTER TABLE `testler` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Dumping routines for database 'lab_takip'
--
/*!40103 SET TIME_ZONE=@OLD_TIME_ZONE */;

/*!40101 SET SQL_MODE=@OLD_SQL_MODE */;
/*!40014 SET FOREIGN_KEY_CHECKS=@OLD_FOREIGN_KEY_CHECKS */;
/*!40014 SET UNIQUE_CHECKS=@OLD_UNIQUE_CHECKS */;
/*!40101 SET CHARACTER_SET_CLIENT=@OLD_CHARACTER_SET_CLIENT */;
/*!40101 SET CHARACTER_SET_RESULTS=@OLD_CHARACTER_SET_RESULTS */;
/*!40101 SET COLLATION_CONNECTION=@OLD_COLLATION_CONNECTION */;
/*!40111 SET SQL_NOTES=@OLD_SQL_NOTES */;

-- Dump completed on 2024-06-02 12:57:49
