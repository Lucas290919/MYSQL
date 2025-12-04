-- MySQL dump 10.13  Distrib 8.0.41, for Win64 (x86_64)
--
-- Host: localhost    Database: biblioteca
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
-- Table structure for table `filial`
--

DROP TABLE IF EXISTS `filial`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `filial` (
  `código` int(10) NOT NULL COMMENT 'código da filial',
  `nome` varchar(30) DEFAULT NULL COMMENT 'nome da filial',
  `endereço_logra` varchar(40) DEFAULT NULL COMMENT 'Nome da rua',
  `endereço_bai` varchar(40) DEFAULT NULL COMMENT 'Nome do bairro',
  `endereço_cid` varchar(40) DEFAULT NULL COMMENT 'Nome da cidade',
  `endereço_cep` int(8) DEFAULT NULL COMMENT 'Numero do cep',
  `endereço_num` int(4) DEFAULT NULL COMMENT 'Numero da casa/apartamento',
  `endereço_uf` varchar(2) DEFAULT NULL COMMENT 'Sigla do estado',
  `telefone` int(9) DEFAULT NULL COMMENT 'número de telefone',
  PRIMARY KEY (`código`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `filial`
--

LOCK TABLES `filial` WRITE;
/*!40000 ALTER TABLE `filial` DISABLE KEYS */;
/*!40000 ALTER TABLE `filial` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `livro`
--

DROP TABLE IF EXISTS `livro`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `livro` (
  `ISBN` int(13) unsigned NOT NULL COMMENT 'código do livro',
  `título` varchar(30) NOT NULL COMMENT 'nome da livro',
  `autor` varchar(30) NOT NULL COMMENT 'Nome do autor',
  `editora` varchar(20) NOT NULL COMMENT 'Nome da editora',
  `ano` int(4) NOT NULL COMMENT 'ano de publicação',
  `num_livros` int(5) DEFAULT 0,
  `gênero` varchar(30) NOT NULL COMMENT 'Gênero do livro',
  `código` int(10) DEFAULT NULL,
  PRIMARY KEY (`ISBN`),
  KEY `fk_Filial_codigo` (`código`),
  CONSTRAINT `fk_Filial_codigo` FOREIGN KEY (`código`) REFERENCES `filial` (`código`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `livro`
--

LOCK TABLES `livro` WRITE;
/*!40000 ALTER TABLE `livro` DISABLE KEYS */;
/*!40000 ALTER TABLE `livro` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Dumping events for database 'biblioteca'
--

--
-- Dumping routines for database 'biblioteca'
--
/*!40103 SET TIME_ZONE=@OLD_TIME_ZONE */;

/*!40101 SET SQL_MODE=@OLD_SQL_MODE */;
/*!40014 SET FOREIGN_KEY_CHECKS=@OLD_FOREIGN_KEY_CHECKS */;
/*!40014 SET UNIQUE_CHECKS=@OLD_UNIQUE_CHECKS */;
/*!40101 SET CHARACTER_SET_CLIENT=@OLD_CHARACTER_SET_CLIENT */;
/*!40101 SET CHARACTER_SET_RESULTS=@OLD_CHARACTER_SET_RESULTS */;
/*!40101 SET COLLATION_CONNECTION=@OLD_COLLATION_CONNECTION */;
/*!40111 SET SQL_NOTES=@OLD_SQL_NOTES */;

-- Dump completed on 2025-12-04 20:35:40
