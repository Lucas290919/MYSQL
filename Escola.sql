-- MySQL dump 10.13  Distrib 8.0.41, for Win64 (x86_64)
--
-- Host: localhost    Database: escola
-- ------------------------------------------------------
-- Server version	5.5.5-10.4.32-MariaDB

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
-- Table structure for table `deapartamento`
--

DROP TABLE IF EXISTS `deapartamento`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `deapartamento` (
  `dnumero` int(5) NOT NULL AUTO_INCREMENT COMMENT 'identificador de departamento',
  `dnome` varchar(50) NOT NULL COMMENT 'nome do departamento',
  `fnumero` int(10) unsigned DEFAULT NULL COMMENT 'identificador de funcionário',
  `dataine` date DEFAULT NULL COMMENT 'data do inicio do gerenciamento ',
  PRIMARY KEY (`dnumero`),
  UNIQUE KEY `uk_dnome_depto` (`dnome`),
  KEY `fk_depto_fnumero` (`fnumero`),
  CONSTRAINT `fk_depto_fnumero` FOREIGN KEY (`fnumero`) REFERENCES `funcionario` (`fnumero`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `deapartamento`
--

LOCK TABLES `deapartamento` WRITE;
/*!40000 ALTER TABLE `deapartamento` DISABLE KEYS */;
/*!40000 ALTER TABLE `deapartamento` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `funcionario`
--

DROP TABLE IF EXISTS `funcionario`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `funcionario` (
  `fnumero` int(10) unsigned NOT NULL AUTO_INCREMENT COMMENT 'identificador do funcionario',
  `fnome` varchar(80) NOT NULL COMMENT 'nome do funcionário',
  `endereco` varchar(80) NOT NULL COMMENT 'endereço do funcionário',
  `salario` double(10,2) DEFAULT 0.00 COMMENT 'quantidade do produto em estoque',
  `supernumero` int(10) DEFAULT NULL COMMENT 'identificador do funcionário supervisor',
  `dnumero` int(5) NOT NULL COMMENT 'identificador do departamento',
  PRIMARY KEY (`fnumero`),
  KEY `fk_func_dnumero` (`dnumero`),
  CONSTRAINT `fk_func_dnumero` FOREIGN KEY (`dnumero`) REFERENCES `deapartamento` (`dnumero`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `funcionario`
--

LOCK TABLES `funcionario` WRITE;
/*!40000 ALTER TABLE `funcionario` DISABLE KEYS */;
/*!40000 ALTER TABLE `funcionario` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `produto`
--

DROP TABLE IF EXISTS `produto`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `produto` (
  `prod_id` int(8) NOT NULL COMMENT 'identificador do código do produto',
  `prod_descr` varchar(50) DEFAULT NULL COMMENT 'nome do produto',
  `prod_sigla` varchar(20) NOT NULL COMMENT 'identificação abreviada do conteúdo',
  `prod_preço` double(17,2) DEFAULT 0.00 COMMENT 'preço do produto',
  PRIMARY KEY (`prod_id`),
  UNIQUE KEY `uk_produto_prod_descr` (`prod_descr`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `produto`
--

LOCK TABLES `produto` WRITE;
/*!40000 ALTER TABLE `produto` DISABLE KEYS */;
/*!40000 ALTER TABLE `produto` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Dumping events for database 'escola'
--

--
-- Dumping routines for database 'escola'
--
/*!40103 SET TIME_ZONE=@OLD_TIME_ZONE */;

/*!40101 SET SQL_MODE=@OLD_SQL_MODE */;
/*!40014 SET FOREIGN_KEY_CHECKS=@OLD_FOREIGN_KEY_CHECKS */;
/*!40014 SET UNIQUE_CHECKS=@OLD_UNIQUE_CHECKS */;
/*!40101 SET CHARACTER_SET_CLIENT=@OLD_CHARACTER_SET_CLIENT */;
/*!40101 SET CHARACTER_SET_RESULTS=@OLD_CHARACTER_SET_RESULTS */;
/*!40101 SET COLLATION_CONNECTION=@OLD_COLLATION_CONNECTION */;
/*!40111 SET SQL_NOTES=@OLD_SQL_NOTES */;

-- Dump completed on 2025-12-04 20:36:49
