-- MySQL dump 10.13  Distrib 8.0.46, for Win64 (x86_64)
--
-- Host: localhost    Database: library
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
-- Table structure for table `author`
--

DROP TABLE IF EXISTS `author`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `author` (
  `Author_ID` int NOT NULL,
  `First_Name` varchar(50) NOT NULL,
  `Last_Name` varchar(50) NOT NULL,
  `Nationality` varchar(50) NOT NULL,
  `Email` varchar(255) NOT NULL,
  `Phone_Number` varchar(20) DEFAULT NULL,
  PRIMARY KEY (`Author_ID`),
  UNIQUE KEY `Email` (`Email`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `author`
--

LOCK TABLES `author` WRITE;
/*!40000 ALTER TABLE `author` DISABLE KEYS */;
INSERT INTO `author` VALUES (201,'Abraham','Silberschatz','American','asilberschatz@author.com','70111111'),(207,'Thomas','Cormen','American','tcormen@author.com','70222222'),(214,'Kenneth','Rosen','Canadian','krosen@author.com','70333333'),(223,'William','Stallings','American','wstallings@author.com','70444444'),(231,'Lisa','Urry','British','lurry@author.com','70555555'),(245,'Nadine','Khoury','Lebanese','nkhoury@author.com','70666666'),(258,'Gregory','Mankiw','Greek','gmankiw@author.com','70777777'),(266,'Rami','Haddad','Lebanese','rhaddad@author.com','70888888'),(279,'Sophie','Dubois','French','sdubois@author.com','70999999');
/*!40000 ALTER TABLE `author` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `book`
--

DROP TABLE IF EXISTS `book`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `book` (
  `Book_ID` int NOT NULL AUTO_INCREMENT,
  `Title` varchar(200) NOT NULL,
  `Genre` varchar(100) NOT NULL,
  `Publisher_Name` varchar(100) NOT NULL,
  `Total_Number_of_Copies` int NOT NULL,
  `ISBN` varchar(50) NOT NULL,
  `Year_Published` int NOT NULL,
  `Book_Price` decimal(10,2) NOT NULL,
  PRIMARY KEY (`Book_ID`),
  UNIQUE KEY `ISBN` (`ISBN`),
  CONSTRAINT `book_chk_1` CHECK ((`Total_Number_of_Copies` >= 1)),
  CONSTRAINT `book_chk_2` CHECK ((`Book_Price` > 0))
) ENGINE=InnoDB AUTO_INCREMENT=168 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `book`
--

LOCK TABLES `book` WRITE;
/*!40000 ALTER TABLE `book` DISABLE KEYS */;
INSERT INTO `book` VALUES (101,'Database Systems Concepts','Computer Science','McGraw Hill',5,'9780073523323',2019,15.00),(105,'Introduction to Algorithms','Computer Science','MIT Press',4,'9780262033848',2022,20.75),(112,'Operating System Concepts','Computer Science','Wiley',3,'9781119456339',2020,23.50),(118,'Discrete Mathematics and Its Applications','Mathematics','McGraw Hill',6,'9781259676512',2018,45.00),(124,'Computer Architecture','Engineering','Pearson',4,'9780134092669',2021,37.00),(131,'Campbell Biology','Biology','Pearson',5,'9780134093413',2021,13.00),(139,'Molecular Biology of the Cell','Biology','Garland Science',3,'9780815344322',2022,52.00),(145,'Principles of Microeconomics','Business','Cengage',6,'9780357133484',2020,9.50),(152,'Marketing Management','Business','Pearson',4,'9780133856460',2019,27.00),(167,'Financial Accounting','Business','McGraw Hill',5,'9781260247985',2021,76.50);
/*!40000 ALTER TABLE `book` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `fines`
--

DROP TABLE IF EXISTS `fines`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `fines` (
  `Borrow_ID` int NOT NULL,
  `Fine_ID` int NOT NULL,
  `Payment_Status` enum('Paid','Unpaid') NOT NULL DEFAULT 'Unpaid',
  `Fine_Rate` decimal(5,2) NOT NULL,
  `Amount_Due` decimal(10,2) NOT NULL,
  `Payment_Date` date DEFAULT NULL,
  PRIMARY KEY (`Borrow_ID`,`Fine_ID`),
  CONSTRAINT `fines_ibfk_1` FOREIGN KEY (`Borrow_ID`) REFERENCES `transactions` (`Borrow_ID`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `fines`
--

LOCK TABLES `fines` WRITE;
/*!40000 ALTER TABLE `fines` DISABLE KEYS */;
INSERT INTO `fines` VALUES (2,1,'Unpaid',0.50,1.50,NULL),(4,1,'Unpaid',0.00,37.00,NULL),(777,1,'Unpaid',0.50,3.00,NULL),(999,1,'Unpaid',0.50,3.00,NULL);
/*!40000 ALTER TABLE `fines` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `is_involved_in`
--

DROP TABLE IF EXISTS `is_involved_in`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `is_involved_in` (
  `Borrow_ID` int NOT NULL,
  `Book_ID` int NOT NULL,
  PRIMARY KEY (`Borrow_ID`,`Book_ID`),
  KEY `Book_ID` (`Book_ID`),
  CONSTRAINT `is_involved_in_ibfk_1` FOREIGN KEY (`Borrow_ID`) REFERENCES `transactions` (`Borrow_ID`),
  CONSTRAINT `is_involved_in_ibfk_2` FOREIGN KEY (`Book_ID`) REFERENCES `book` (`Book_ID`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `is_involved_in`
--

LOCK TABLES `is_involved_in` WRITE;
/*!40000 ALTER TABLE `is_involved_in` DISABLE KEYS */;
INSERT INTO `is_involved_in` VALUES (1,101),(777,101),(999,101),(2,105),(3,112),(1,118),(4,124),(5,131),(2,145),(4,152),(5,167);
/*!40000 ALTER TABLE `is_involved_in` ENABLE KEYS */;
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
/*!50003 CREATE*/ /*!50017 DEFINER=`root`@`localhost`*/ /*!50003 TRIGGER `check_unpaid_fines` BEFORE INSERT ON `is_involved_in` FOR EACH ROW BEGIN
    DECLARE student_fines DECIMAL(10,2);
    DECLARE sid VARCHAR(20);

    SELECT Student_ID INTO sid FROM TRANSACTIONS WHERE Borrow_ID = NEW.Borrow_ID;

    SELECT IFNULL(SUM(Amount_Due), 0)
    INTO student_fines
    FROM FINES F
    JOIN TRANSACTIONS T ON F.Borrow_ID = T.Borrow_ID
    WHERE T.Student_ID = sid
    AND F.Payment_Status = 'Unpaid';

    IF student_fines > 10 THEN
        SIGNAL SQLSTATE '45000'
        SET MESSAGE_TEXT = 'Borrowing denied: unpaid fines exceed $10';
    END IF;
END */;;
DELIMITER ;
/*!50003 SET sql_mode              = @saved_sql_mode */ ;
/*!50003 SET character_set_client  = @saved_cs_client */ ;
/*!50003 SET character_set_results = @saved_cs_results */ ;
/*!50003 SET collation_connection  = @saved_col_connection */ ;
/*!50003 SET @saved_cs_client      = @@character_set_client */ ;
/*!50003 SET @saved_cs_results     = @@character_set_results */ ;
/*!50003 SET @saved_col_connection = @@collation_connection */ ;
/*!50003 SET character_set_client  = utf8mb4 */ ;
/*!50003 SET character_set_results = utf8mb4 */ ;
/*!50003 SET collation_connection  = utf8mb4_0900_ai_ci */ ;
/*!50003 SET @saved_sql_mode       = @@sql_mode */ ;
/*!50003 SET sql_mode              = 'ONLY_FULL_GROUP_BY,STRICT_TRANS_TABLES,NO_ZERO_IN_DATE,NO_ZERO_DATE,ERROR_FOR_DIVISION_BY_ZERO,NO_ENGINE_SUBSTITUTION' */ ;
DELIMITER ;;
/*!50003 CREATE*/ /*!50017 DEFINER=`root`@`localhost`*/ /*!50003 TRIGGER `check_borrow_limit` BEFORE INSERT ON `is_involved_in` FOR EACH ROW BEGIN
    DECLARE s_status VARCHAR(20);
    DECLARE active_books INT;
    DECLARE sid VARCHAR(20);

    SELECT Student_ID
    INTO sid
    FROM TRANSACTIONS
    WHERE Borrow_ID = NEW.Borrow_ID;

    SELECT Student_Status
    INTO s_status
    FROM STUDENT
    WHERE Student_ID = sid;

    SELECT COUNT(*)
	INTO active_books
	FROM IS_INVOLVED_IN I
	JOIN TRANSACTIONS T ON I.Borrow_ID = T.Borrow_ID
	WHERE T.Student_ID = sid
	AND T.Return_Date IS NULL;

    IF (
        (s_status IN ('Freshman','Sophomore','Junior') AND active_books >= 3)
        OR
        (s_status = 'Senior' AND active_books >= 5)
        OR
        (s_status IN ('Graduate','Postgraduate') AND active_books >= 7)
    ) THEN
        SIGNAL SQLSTATE '45000'
        SET MESSAGE_TEXT = 'Borrowing limit exceeded';
    END IF;
END */;;
DELIMITER ;
/*!50003 SET sql_mode              = @saved_sql_mode */ ;
/*!50003 SET character_set_client  = @saved_cs_client */ ;
/*!50003 SET character_set_results = @saved_cs_results */ ;
/*!50003 SET collation_connection  = @saved_col_connection */ ;

--
-- Table structure for table `is_written_by`
--

DROP TABLE IF EXISTS `is_written_by`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `is_written_by` (
  `Book_ID` int NOT NULL,
  `Author_ID` int NOT NULL,
  PRIMARY KEY (`Book_ID`,`Author_ID`),
  KEY `Author_ID` (`Author_ID`),
  CONSTRAINT `is_written_by_ibfk_1` FOREIGN KEY (`Book_ID`) REFERENCES `book` (`Book_ID`),
  CONSTRAINT `is_written_by_ibfk_2` FOREIGN KEY (`Author_ID`) REFERENCES `author` (`Author_ID`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `is_written_by`
--

LOCK TABLES `is_written_by` WRITE;
/*!40000 ALTER TABLE `is_written_by` DISABLE KEYS */;
INSERT INTO `is_written_by` VALUES (101,201),(112,201),(105,207),(118,214),(124,223),(131,231),(139,245),(145,258),(152,266),(167,279);
/*!40000 ALTER TABLE `is_written_by` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `librarian`
--

DROP TABLE IF EXISTS `librarian`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `librarian` (
  `Librarian_ID` int NOT NULL AUTO_INCREMENT,
  `First_Name` varchar(50) NOT NULL,
  `Last_Name` varchar(50) NOT NULL,
  `Email` varchar(100) NOT NULL,
  `Phone` varchar(20) DEFAULT NULL,
  `Username` varchar(20) NOT NULL,
  PRIMARY KEY (`Librarian_ID`),
  UNIQUE KEY `Email` (`Email`),
  UNIQUE KEY `Username` (`Username`)
) ENGINE=InnoDB AUTO_INCREMENT=3090 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `librarian`
--

LOCK TABLES `librarian` WRITE;
/*!40000 ALTER TABLE `librarian` DISABLE KEYS */;
INSERT INTO `librarian` VALUES (1586,'Maya','Haddad','maya.haddad@ulms.edu','70123456','mhaddad'),(2845,'Karim','Nassar','karim.nassar@ulms.edu','71111222','knassar'),(3089,'Rana','Khoury','rana.khoury@ulms.edu','76333444','rkhoury');
/*!40000 ALTER TABLE `librarian` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `student`
--

DROP TABLE IF EXISTS `student`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `student` (
  `Student_ID` varchar(20) NOT NULL,
  `First_Name` varchar(50) NOT NULL,
  `Last_Name` varchar(50) NOT NULL,
  `Email` varchar(255) NOT NULL,
  `Major` varchar(50) NOT NULL,
  `Student_Status` enum('Freshman','Sophomore','Junior','Senior','Graduate','Postgraduate') NOT NULL,
  PRIMARY KEY (`Student_ID`),
  UNIQUE KEY `Email` (`Email`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `student`
--

LOCK TABLES `student` WRITE;
/*!40000 ALTER TABLE `student` DISABLE KEYS */;
INSERT INTO `student` VALUES ('2220004','John','Smith','jsmith@students.haigazian.edu.lb','Psychology','Graduate'),('2310239','Jana','Jrab','jaljrab@students.haigazian.edu.lb','Computer Science','Senior'),('2310249','Betty','Gobena','bgobena@students.haigazian.edu.lb','Computer Science','Senior'),('2510052','Zeinab','Alhalabi','zalhalabi@students.haigazian.edu.lb','Computer Science','Junior'),('2510526','Alicia','Zelaya','azelaya@students.haigazian.edu.lb','Biology','Sophomore'),('2610267','Franklin','Wong','fwong@students.haigazian.edu.lb','Business Administration','Freshman');
/*!40000 ALTER TABLE `student` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `transactions`
--

DROP TABLE IF EXISTS `transactions`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `transactions` (
  `Borrow_ID` int NOT NULL AUTO_INCREMENT,
  `Student_ID` varchar(20) NOT NULL,
  `Librarian_ID` int NOT NULL,
  `Borrowing_Date` date NOT NULL,
  `Due_Date` date NOT NULL,
  `Return_Date` date DEFAULT NULL,
  PRIMARY KEY (`Borrow_ID`),
  KEY `Student_ID` (`Student_ID`),
  KEY `Librarian_ID` (`Librarian_ID`),
  CONSTRAINT `transactions_ibfk_1` FOREIGN KEY (`Student_ID`) REFERENCES `student` (`Student_ID`),
  CONSTRAINT `transactions_ibfk_2` FOREIGN KEY (`Librarian_ID`) REFERENCES `librarian` (`Librarian_ID`)
) ENGINE=InnoDB AUTO_INCREMENT=1000 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `transactions`
--

LOCK TABLES `transactions` WRITE;
/*!40000 ALTER TABLE `transactions` DISABLE KEYS */;
INSERT INTO `transactions` VALUES (1,'2510052',1586,'2026-05-01','2026-05-15','2026-05-14'),(2,'2310239',2845,'2026-05-03','2026-05-17','2026-05-20'),(3,'2310249',1586,'2026-05-05','2026-05-19','2026-05-05'),(4,'2220004',3089,'2026-05-07','2026-05-21','2026-06-30'),(5,'2610267',2845,'2026-05-10','2026-05-24','2026-05-05'),(777,'2510052',1586,'2026-04-15','2026-04-29','2026-05-05'),(999,'2510052',1586,'2026-04-15','2026-04-29','2026-05-05');
/*!40000 ALTER TABLE `transactions` ENABLE KEYS */;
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
/*!50003 CREATE*/ /*!50017 DEFINER=`root`@`localhost`*/ /*!50003 TRIGGER `set_due_date` BEFORE INSERT ON `transactions` FOR EACH ROW BEGIN
    SET NEW.Due_Date = DATE_ADD(NEW.Borrowing_Date, INTERVAL 14 DAY);
END */;;
DELIMITER ;
/*!50003 SET sql_mode              = @saved_sql_mode */ ;
/*!50003 SET character_set_client  = @saved_cs_client */ ;
/*!50003 SET character_set_results = @saved_cs_results */ ;
/*!50003 SET collation_connection  = @saved_col_connection */ ;
/*!50003 SET @saved_cs_client      = @@character_set_client */ ;
/*!50003 SET @saved_cs_results     = @@character_set_results */ ;
/*!50003 SET @saved_col_connection = @@collation_connection */ ;
/*!50003 SET character_set_client  = utf8mb4 */ ;
/*!50003 SET character_set_results = utf8mb4 */ ;
/*!50003 SET collation_connection  = utf8mb4_0900_ai_ci */ ;
/*!50003 SET @saved_sql_mode       = @@sql_mode */ ;
/*!50003 SET sql_mode              = 'ONLY_FULL_GROUP_BY,STRICT_TRANS_TABLES,NO_ZERO_IN_DATE,NO_ZERO_DATE,ERROR_FOR_DIVISION_BY_ZERO,NO_ENGINE_SUBSTITUTION' */ ;
DELIMITER ;;
/*!50003 CREATE*/ /*!50017 DEFINER=`root`@`localhost`*/ /*!50003 TRIGGER `generate_fine_on_return` AFTER UPDATE ON `transactions` FOR EACH ROW BEGIN
    DECLARE overdue_days INT;
    DECLARE current_rate DECIMAL(5,2);
    DECLARE final_amount DECIMAL(10,2);
    DECLARE book_price_val DECIMAL(10,2);
    DECLARE next_fine_id INT;
    
    SET current_rate = 0.50;

    IF OLD.Return_Date IS NULL AND NEW.Return_Date IS NOT NULL AND NEW.Return_Date > NEW.Due_Date THEN
        
        SET overdue_days = DATEDIFF(NEW.Return_Date, NEW.Due_Date);

        -- Find the max Fine_ID for this Borrow_ID and add 1 (so it can auto-increment)
        SELECT IFNULL(MAX(Fine_ID), 0) + 1 
        INTO next_fine_id 
        FROM FINES 
        WHERE Borrow_ID = NEW.Borrow_ID;

        IF overdue_days >= 30 THEN
            SELECT B.Book_Price INTO book_price_val
            FROM BOOK B
            JOIN IS_INVOLVED_IN I ON B.Book_ID = I.Book_ID
            WHERE I.Borrow_ID = NEW.Borrow_ID
            LIMIT 1;
            
            SET final_amount = book_price_val;
            SET current_rate = 0.00;
        ELSE
            SET final_amount = overdue_days * current_rate;
        END IF;

        -- Insert using our calculated next_fine_id
        INSERT INTO FINES (Borrow_ID, Fine_ID, Payment_Status, Fine_Rate, Amount_Due)
        VALUES (NEW.Borrow_ID, next_fine_id, 'Unpaid', current_rate, final_amount);
        
    END IF;
END */;;
DELIMITER ;
/*!50003 SET sql_mode              = @saved_sql_mode */ ;
/*!50003 SET character_set_client  = @saved_cs_client */ ;
/*!50003 SET character_set_results = @saved_cs_results */ ;
/*!50003 SET collation_connection  = @saved_col_connection */ ;
/*!40103 SET TIME_ZONE=@OLD_TIME_ZONE */;

/*!40101 SET SQL_MODE=@OLD_SQL_MODE */;
/*!40014 SET FOREIGN_KEY_CHECKS=@OLD_FOREIGN_KEY_CHECKS */;
/*!40014 SET UNIQUE_CHECKS=@OLD_UNIQUE_CHECKS */;
/*!40101 SET CHARACTER_SET_CLIENT=@OLD_CHARACTER_SET_CLIENT */;
/*!40101 SET CHARACTER_SET_RESULTS=@OLD_CHARACTER_SET_RESULTS */;
/*!40101 SET COLLATION_CONNECTION=@OLD_COLLATION_CONNECTION */;
/*!40111 SET SQL_NOTES=@OLD_SQL_NOTES */;

-- Dump completed on 2026-05-05  1:55:08
