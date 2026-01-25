-- MySQL dump 10.13  Distrib 8.0.42, for Win64 (x86_64)
--
-- Host: localhost    Database: library2
-- ------------------------------------------------------
-- Server version	8.0.42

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
  `USER_ID` varchar(50) DEFAULT NULL,
  `NAME` varchar(100) DEFAULT NULL,
  `PASSWORD` varchar(50) DEFAULT NULL,
  `CONTACT` varchar(50) DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `admin`
--

LOCK TABLES `admin` WRITE;
/*!40000 ALTER TABLE `admin` DISABLE KEYS */;
INSERT INTO `admin` VALUES ('jonny@123','JONNY ROY','#123$','9988776655');
/*!40000 ALTER TABLE `admin` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Temporary view structure for view `available_books_view`
--

DROP TABLE IF EXISTS `available_books_view`;
/*!50001 DROP VIEW IF EXISTS `available_books_view`*/;
SET @saved_cs_client     = @@character_set_client;
/*!50503 SET character_set_client = utf8mb4 */;
/*!50001 CREATE VIEW `available_books_view` AS SELECT 
 1 AS `BOOK_ID`,
 1 AS `NAME`,
 1 AS `AUTHOR`,
 1 AS `CATEGORY`,
 1 AS `TOTAL_COPIES`,
 1 AS `Issued_Copies`,
 1 AS `Available_Copies`*/;
SET character_set_client = @saved_cs_client;

--
-- Table structure for table `book`
--

DROP TABLE IF EXISTS `book`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `book` (
  `BOOK_ID` varchar(50) NOT NULL,
  `CATEGORY` varchar(50) DEFAULT NULL,
  `NAME` varchar(100) DEFAULT NULL,
  `AUTHOR` varchar(100) DEFAULT NULL,
  `COPIES` smallint unsigned NOT NULL,
  `TOTAL_COPIES` smallint unsigned NOT NULL DEFAULT '0',
  `STATUS` varchar(50) DEFAULT 'Available',
  PRIMARY KEY (`BOOK_ID`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `book`
--

LOCK TABLES `book` WRITE;
/*!40000 ALTER TABLE `book` DISABLE KEYS */;
INSERT INTO `book` VALUES ('B001','Fiction','The Alchemist','Paulo Coelho',40,40,'Available'),('B002','Science','A Brief History of Time','Stephen Hawking',30,30,'Available'),('B003','Technology','Clean Code','Robert C. Martin',80,80,'Available'),('B004','Biography','The Diary of a Young Girl','Anne Frank',20,20,'Available'),('B005','Fantasy','Harry Potter','J.K. Rowling',100,100,'Available'),('B006','Romance','Pride and Prejudice','Jane Austen',55,55,'Available'),('B007','Mystery','Gone Girl','Gillian Flynn',35,35,'Available'),('B008','Education','Introduction to Algorithms','Thomas H. Cormen',89,90,'Available'),('B009','Fiction','The Wooden Sword','Ann Redisch Stampler',45,45,'Available'),('B010','Novel','The Great Gatsby','F. Scott Fitzgerald',40,40,'Available'),('B011','Fiction','Snow White','Brothers Grimm',55,55,'Available'),('B012','Fiction','The Kite Runner','Khaled Hosseini',30,30,'Available'),('B013','Romance','Red, White & Royal Blue','St Martin\'s Griffin',75,75,'Available'),('B014','Fiction','The Time Machine','H G Wells',30,30,'Available'),('B015','Romance','Happy Place','Emily Henry',40,40,'Available'),('B016','Novel','Hunting Adeline','H D Carlton',35,35,'Available'),('B017','Romance','The Love Hypothesis','Ali Hazelwood',60,60,'Available'),('B018','Horrible','Jasleen','Mr Singh',9,10,'Available');
/*!40000 ALTER TABLE `book` ENABLE KEYS */;
UNLOCK TABLES;
/*!50003 SET @saved_cs_client      = @@character_set_client */ ;
/*!50003 SET @saved_cs_results     = @@character_set_results */ ;
/*!50003 SET @saved_col_connection = @@collation_connection */ ;
/*!50003 SET character_set_client  = utf8mb4 */ ;
/*!50003 SET character_set_results = utf8mb4 */ ;
/*!50003 SET collation_connection  = utf8mb4_0900_ai_ci */ ;
/*!50003 SET @saved_sql_mode       = @@sql_mode */ ;
/*!50003 SET sql_mode              = 'ONLY_FULL_GROUP_BY,STRICT_TRANS_TABLES,NO_ZERO_IN_DATE,NO_ZERO_DATE,ERROR_FOR_DIVISION_BY_ZERO,NO_ENGINE_SUBSTITUTION' */ ;
DELIMITER ;;
/*!50003 CREATE*/ /*!50017 DEFINER=`root`@`localhost`*/ /*!50003 TRIGGER `set_total_copies_before_insert` BEFORE INSERT ON `book` FOR EACH ROW BEGIN
    SET NEW.TOTAL_COPIES = NEW.COPIES;
END */;;
DELIMITER ;
/*!50003 SET sql_mode              = @saved_sql_mode */ ;
/*!50003 SET character_set_client  = @saved_cs_client */ ;
/*!50003 SET character_set_results = @saved_cs_results */ ;
/*!50003 SET collation_connection  = @saved_col_connection */ ;

--
-- Table structure for table `issue`
--

DROP TABLE IF EXISTS `issue`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `issue` (
  `ISSUE_ID` int NOT NULL AUTO_INCREMENT,
  `Stu_ID` varchar(50) DEFAULT NULL,
  `BOOK_ID` varchar(50) DEFAULT NULL,
  `ISSUE_DATE` date DEFAULT NULL,
  `RETURN_DATE` date DEFAULT NULL,
  PRIMARY KEY (`ISSUE_ID`),
  KEY `Stu_ID` (`Stu_ID`),
  KEY `BOOK_ID` (`BOOK_ID`),
  CONSTRAINT `issue_ibfk_1` FOREIGN KEY (`Stu_ID`) REFERENCES `student` (`Stu_ID`),
  CONSTRAINT `issue_ibfk_2` FOREIGN KEY (`BOOK_ID`) REFERENCES `book` (`BOOK_ID`)
) ENGINE=InnoDB AUTO_INCREMENT=11 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `issue`
--

LOCK TABLES `issue` WRITE;
/*!40000 ALTER TABLE `issue` DISABLE KEYS */;
INSERT INTO `issue` VALUES (1,'S001','B001','2025-08-03','2025-08-06'),(2,'S001','B001','2025-08-03','2025-08-13'),(3,'S001','B008','2025-08-03',NULL),(4,'S005','B012','2025-08-03','2025-08-07'),(5,'S009','B011','2025-08-03','2025-08-02'),(6,'S013','B009','2025-08-03','2025-08-02'),(7,'S007','B008','2025-08-03','2025-08-04'),(8,'S014','B011','2025-08-03','2025-08-04'),(9,'S016','B001','2025-11-29','2025-11-30'),(10,'S016','B018','2025-11-30',NULL);
/*!40000 ALTER TABLE `issue` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `student`
--

DROP TABLE IF EXISTS `student`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `student` (
  `Stu_ID` varchar(50) NOT NULL,
  `NAME` varchar(100) DEFAULT NULL,
  `CONTACT` varchar(50) DEFAULT NULL,
  PRIMARY KEY (`Stu_ID`),
  UNIQUE KEY `Stu_ID` (`Stu_ID`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `student`
--

LOCK TABLES `student` WRITE;
/*!40000 ALTER TABLE `student` DISABLE KEYS */;
INSERT INTO `student` VALUES ('S001','Aarav Sharma','9876543210'),('S002','Isha Verma','9123456780'),('S003','Karan Mehta','9988776655'),('S004','Sneha Joshi','9871234560'),('S005','Rohit Singh','9012345678'),('S006','Shyam Baranwal','7009811512'),('S007','Purvi Pagal','9988776655'),('S008','Anshul Singh','1122334455'),('S009','Rainy Singh','4567890123'),('S010','Nishant Singh','2345678901'),('S011','Prishu Baranwal','6388855411'),('S012','Sushant Sodi','8899008833'),('S013','Rohan Roy','8877665544'),('S014','Suhani Roy','1231231234'),('S015','Himanshu Arora','1234567890'),('S016','Kshitij Tamsoy','9801994294');
/*!40000 ALTER TABLE `student` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Temporary view structure for view `student_details_view`
--

DROP TABLE IF EXISTS `student_details_view`;
/*!50001 DROP VIEW IF EXISTS `student_details_view`*/;
SET @saved_cs_client     = @@character_set_client;
/*!50503 SET character_set_client = utf8mb4 */;
/*!50001 CREATE VIEW `student_details_view` AS SELECT 
 1 AS `Stu_ID`,
 1 AS `NAME`,
 1 AS `CONTACT`,
 1 AS `Total_Issued`,
 1 AS `Returned_Books`,
 1 AS `Currently_Issued`*/;
SET character_set_client = @saved_cs_client;

--
-- Final view structure for view `available_books_view`
--

/*!50001 DROP VIEW IF EXISTS `available_books_view`*/;
/*!50001 SET @saved_cs_client          = @@character_set_client */;
/*!50001 SET @saved_cs_results         = @@character_set_results */;
/*!50001 SET @saved_col_connection     = @@collation_connection */;
/*!50001 SET character_set_client      = utf8mb4 */;
/*!50001 SET character_set_results     = utf8mb4 */;
/*!50001 SET collation_connection      = utf8mb4_0900_ai_ci */;
/*!50001 CREATE ALGORITHM=UNDEFINED */
/*!50013 DEFINER=`root`@`localhost` SQL SECURITY DEFINER */
/*!50001 VIEW `available_books_view` AS select `b`.`BOOK_ID` AS `BOOK_ID`,`b`.`NAME` AS `NAME`,`b`.`AUTHOR` AS `AUTHOR`,`b`.`CATEGORY` AS `CATEGORY`,`b`.`TOTAL_COPIES` AS `TOTAL_COPIES`,count(`i`.`BOOK_ID`) AS `Issued_Copies`,greatest((`b`.`TOTAL_COPIES` - count(`i`.`BOOK_ID`)),0) AS `Available_Copies` from (`book` `b` left join `issue` `i` on(((`b`.`BOOK_ID` = `i`.`BOOK_ID`) and (`i`.`RETURN_DATE` is null)))) group by `b`.`BOOK_ID`,`b`.`NAME`,`b`.`AUTHOR`,`b`.`CATEGORY`,`b`.`TOTAL_COPIES` */;
/*!50001 SET character_set_client      = @saved_cs_client */;
/*!50001 SET character_set_results     = @saved_cs_results */;
/*!50001 SET collation_connection      = @saved_col_connection */;

--
-- Final view structure for view `student_details_view`
--

/*!50001 DROP VIEW IF EXISTS `student_details_view`*/;
/*!50001 SET @saved_cs_client          = @@character_set_client */;
/*!50001 SET @saved_cs_results         = @@character_set_results */;
/*!50001 SET @saved_col_connection     = @@collation_connection */;
/*!50001 SET character_set_client      = utf8mb4 */;
/*!50001 SET character_set_results     = utf8mb4 */;
/*!50001 SET collation_connection      = utf8mb4_0900_ai_ci */;
/*!50001 CREATE ALGORITHM=UNDEFINED */
/*!50013 DEFINER=`root`@`localhost` SQL SECURITY DEFINER */
/*!50001 VIEW `student_details_view` AS select `s`.`Stu_ID` AS `Stu_ID`,`s`.`NAME` AS `NAME`,`s`.`CONTACT` AS `CONTACT`,coalesce(`total_issued`.`Total_Issued`,0) AS `Total_Issued`,coalesce(`returned_books`.`Returned_Books`,0) AS `Returned_Books`,coalesce(`currently_issued`.`Currently_Issued`,0) AS `Currently_Issued` from (((`student` `s` left join (select `issue`.`Stu_ID` AS `Stu_ID`,count(0) AS `Total_Issued` from `issue` group by `issue`.`Stu_ID`) `total_issued` on((`s`.`Stu_ID` = `total_issued`.`Stu_ID`))) left join (select `issue`.`Stu_ID` AS `Stu_ID`,count(0) AS `Returned_Books` from `issue` where (`issue`.`RETURN_DATE` is not null) group by `issue`.`Stu_ID`) `returned_books` on((`s`.`Stu_ID` = `returned_books`.`Stu_ID`))) left join (select `issue`.`Stu_ID` AS `Stu_ID`,count(0) AS `Currently_Issued` from `issue` where (`issue`.`RETURN_DATE` is null) group by `issue`.`Stu_ID`) `currently_issued` on((`s`.`Stu_ID` = `currently_issued`.`Stu_ID`))) */;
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

-- Dump completed on 2026-01-25 15:00:27
