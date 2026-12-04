-- MySQL dump 10.13  Distrib 8.0.46, for Linux (x86_64)
--
-- Host: localhost    Database: college_internship_tracker
-- ------------------------------------------------------
-- Server version	8.0.46-0ubuntu0.24.04.4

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
-- Current Database: `college_internship_tracker`
--

CREATE DATABASE /*!32312 IF NOT EXISTS*/ `college_internship_tracker` /*!40100 DEFAULT CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci */ /*!80016 DEFAULT ENCRYPTION='N' */;

USE `college_internship_tracker`;

--
-- Table structure for table `APPLICATIONS`
--

DROP TABLE IF EXISTS `APPLICATIONS`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `APPLICATIONS` (
  `application_id` int NOT NULL AUTO_INCREMENT,
  `student_id` int NOT NULL,
  `position_id` int NOT NULL,
  `status_id` int NOT NULL,
  `application_date` date NOT NULL,
  `notes` text,
  PRIMARY KEY (`application_id`),
  KEY `fk_applications_student` (`student_id`),
  KEY `fk_applications_position` (`position_id`),
  KEY `idx_applications_status_date` (`status_id`,`application_date`),
  CONSTRAINT `fk_applications_position` FOREIGN KEY (`position_id`) REFERENCES `POSITIONS` (`position_id`) ON DELETE RESTRICT ON UPDATE CASCADE,
  CONSTRAINT `fk_applications_status` FOREIGN KEY (`status_id`) REFERENCES `APPLICATION_STATUS` (`status_id`) ON DELETE RESTRICT ON UPDATE CASCADE,
  CONSTRAINT `fk_applications_student` FOREIGN KEY (`student_id`) REFERENCES `STUDENTS` (`student_id`) ON DELETE RESTRICT ON UPDATE CASCADE
) ENGINE=InnoDB AUTO_INCREMENT=19 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Table structure for table `APPLICATION_STATUS`
--

DROP TABLE IF EXISTS `APPLICATION_STATUS`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `APPLICATION_STATUS` (
  `status_id` int NOT NULL AUTO_INCREMENT,
  `status_name` varchar(50) NOT NULL,
  `status_description` varchar(255) DEFAULT NULL,
  PRIMARY KEY (`status_id`)
) ENGINE=InnoDB AUTO_INCREMENT=6 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Table structure for table `COMPANIES`
--

DROP TABLE IF EXISTS `COMPANIES`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `COMPANIES` (
  `company_id` int NOT NULL AUTO_INCREMENT,
  `company_name` varchar(150) NOT NULL,
  `industry` varchar(100) NOT NULL,
  `location` varchar(150) NOT NULL,
  `company_website` varchar(255) DEFAULT NULL,
  PRIMARY KEY (`company_id`)
) ENGINE=InnoDB AUTO_INCREMENT=7 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Table structure for table `INTERNSHIP_TYPE`
--

DROP TABLE IF EXISTS `INTERNSHIP_TYPE`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `INTERNSHIP_TYPE` (
  `type_id` int NOT NULL AUTO_INCREMENT,
  `type_name` varchar(50) NOT NULL,
  `type_description` varchar(255) DEFAULT NULL,
  PRIMARY KEY (`type_id`)
) ENGINE=InnoDB AUTO_INCREMENT=5 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Table structure for table `INTERVIEWS`
--

DROP TABLE IF EXISTS `INTERVIEWS`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `INTERVIEWS` (
  `interview_id` int NOT NULL AUTO_INCREMENT,
  `application_id` int NOT NULL,
  `interview_date` datetime NOT NULL,
  `interview_type` varchar(50) NOT NULL,
  `interview_location` varchar(150) DEFAULT NULL,
  `interview_status` varchar(50) NOT NULL,
  `notes` text,
  PRIMARY KEY (`interview_id`),
  KEY `fk_interviews_application` (`application_id`),
  KEY `idx_interviews_date_status` (`interview_date`,`interview_status`),
  CONSTRAINT `fk_interviews_application` FOREIGN KEY (`application_id`) REFERENCES `APPLICATIONS` (`application_id`) ON DELETE CASCADE ON UPDATE CASCADE
) ENGINE=InnoDB AUTO_INCREMENT=10 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Table structure for table `POSITIONS`
--

DROP TABLE IF EXISTS `POSITIONS`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `POSITIONS` (
  `position_id` int NOT NULL AUTO_INCREMENT,
  `company_id` int NOT NULL,
  `type_id` int NOT NULL,
  `position_title` varchar(150) NOT NULL,
  `description` text,
  `location` varchar(150) NOT NULL,
  `application_deadline` date NOT NULL,
  PRIMARY KEY (`position_id`),
  KEY `fk_positions_company` (`company_id`),
  KEY `fk_positions_type` (`type_id`),
  KEY `idx_positions_deadline` (`application_deadline`),
  CONSTRAINT `fk_positions_company` FOREIGN KEY (`company_id`) REFERENCES `COMPANIES` (`company_id`) ON DELETE RESTRICT ON UPDATE CASCADE,
  CONSTRAINT `fk_positions_type` FOREIGN KEY (`type_id`) REFERENCES `INTERNSHIP_TYPE` (`type_id`) ON DELETE RESTRICT ON UPDATE CASCADE
) ENGINE=InnoDB AUTO_INCREMENT=11 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Table structure for table `STUDENTS`
--

DROP TABLE IF EXISTS `STUDENTS`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `STUDENTS` (
  `student_id` int NOT NULL AUTO_INCREMENT,
  `student_name` varchar(100) NOT NULL,
  `email` varchar(255) NOT NULL,
  `major` varchar(100) NOT NULL,
  `graduation_year` year NOT NULL,
  PRIMARY KEY (`student_id`),
  UNIQUE KEY `uq_students_email` (`email`)
) ENGINE=InnoDB AUTO_INCREMENT=9 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Temporary view structure for view `application_overview`
--

DROP TABLE IF EXISTS `application_overview`;
/*!50001 DROP VIEW IF EXISTS `application_overview`*/;
SET @saved_cs_client     = @@character_set_client;
/*!50503 SET character_set_client = utf8mb4 */;
/*!50001 CREATE VIEW `application_overview` AS SELECT 
 1 AS `student_id`,
 1 AS `student_name`,
 1 AS `email`,
 1 AS `company_name`,
 1 AS `position_title`,
 1 AS `application_date`,
 1 AS `status_name`*/;
SET character_set_client = @saved_cs_client;

--
-- Temporary view structure for view `interview_schedule`
--

DROP TABLE IF EXISTS `interview_schedule`;
/*!50001 DROP VIEW IF EXISTS `interview_schedule`*/;
SET @saved_cs_client     = @@character_set_client;
/*!50503 SET character_set_client = utf8mb4 */;
/*!50001 CREATE VIEW `interview_schedule` AS SELECT 
 1 AS `interview_id`,
 1 AS `student_name`,
 1 AS `company_name`,
 1 AS `position_title`,
 1 AS `interview_date`,
 1 AS `interview_type`,
 1 AS `interview_status`,
 1 AS `interview_location`*/;
SET character_set_client = @saved_cs_client;

--
-- Current Database: `college_internship_tracker`
--

USE `college_internship_tracker`;

--
-- Final view structure for view `application_overview`
--

/*!50001 DROP VIEW IF EXISTS `application_overview`*/;
/*!50001 SET @saved_cs_client          = @@character_set_client */;
/*!50001 SET @saved_cs_results         = @@character_set_results */;
/*!50001 SET @saved_col_connection     = @@collation_connection */;
/*!50001 SET character_set_client      = utf8mb4 */;
/*!50001 SET character_set_results     = utf8mb4 */;
/*!50001 SET collation_connection      = utf8mb4_0900_ai_ci */;
/*!50001 CREATE ALGORITHM=UNDEFINED */
/*!50013 DEFINER=`root`@`localhost` SQL SECURITY DEFINER */
/*!50001 VIEW `application_overview` AS select `s`.`student_id` AS `student_id`,`s`.`student_name` AS `student_name`,`s`.`email` AS `email`,`c`.`company_name` AS `company_name`,`p`.`position_title` AS `position_title`,`a`.`application_date` AS `application_date`,`ast`.`status_name` AS `status_name` from ((((`APPLICATIONS` `a` join `STUDENTS` `s` on((`a`.`student_id` = `s`.`student_id`))) join `POSITIONS` `p` on((`a`.`position_id` = `p`.`position_id`))) join `COMPANIES` `c` on((`p`.`company_id` = `c`.`company_id`))) join `APPLICATION_STATUS` `ast` on((`a`.`status_id` = `ast`.`status_id`))) */;
/*!50001 SET character_set_client      = @saved_cs_client */;
/*!50001 SET character_set_results     = @saved_cs_results */;
/*!50001 SET collation_connection      = @saved_col_connection */;

--
-- Final view structure for view `interview_schedule`
--

/*!50001 DROP VIEW IF EXISTS `interview_schedule`*/;
/*!50001 SET @saved_cs_client          = @@character_set_client */;
/*!50001 SET @saved_cs_results         = @@character_set_results */;
/*!50001 SET @saved_col_connection     = @@collation_connection */;
/*!50001 SET character_set_client      = utf8mb4 */;
/*!50001 SET character_set_results     = utf8mb4 */;
/*!50001 SET collation_connection      = utf8mb4_0900_ai_ci */;
/*!50001 CREATE ALGORITHM=UNDEFINED */
/*!50013 DEFINER=`root`@`localhost` SQL SECURITY DEFINER */
/*!50001 VIEW `interview_schedule` AS select `i`.`interview_id` AS `interview_id`,`s`.`student_name` AS `student_name`,`c`.`company_name` AS `company_name`,`p`.`position_title` AS `position_title`,`i`.`interview_date` AS `interview_date`,`i`.`interview_type` AS `interview_type`,`i`.`interview_status` AS `interview_status`,`i`.`interview_location` AS `interview_location` from ((((`INTERVIEWS` `i` join `APPLICATIONS` `a` on((`i`.`application_id` = `a`.`application_id`))) join `STUDENTS` `s` on((`a`.`student_id` = `s`.`student_id`))) join `POSITIONS` `p` on((`a`.`position_id` = `p`.`position_id`))) join `COMPANIES` `c` on((`p`.`company_id` = `c`.`company_id`))) */;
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

-- Dump completed on 2026-12-03 22:21:36
