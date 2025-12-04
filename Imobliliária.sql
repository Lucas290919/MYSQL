-- MySQL dump 10.13  Distrib 8.0.41, for Win64 (x86_64)
--
-- Host: localhost    Database: imobiliaria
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
-- Table structure for table `apartamento`
--

DROP TABLE IF EXISTS `apartamento`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `apartamento` (
  `numero` varchar(5) NOT NULL,
  `tipo` varchar(20) DEFAULT NULL,
  `codigo_cond` int(5) DEFAULT NULL,
  `valor` double(10,2) DEFAULT 0.00,
  PRIMARY KEY (`numero`),
  KEY `fk_ap_cond` (`codigo_cond`),
  CONSTRAINT `fk_ap_cond` FOREIGN KEY (`codigo_cond`) REFERENCES `condominio` (`codigo`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `apartamento`
--

LOCK TABLES `apartamento` WRITE;
/*!40000 ALTER TABLE `apartamento` DISABLE KEYS */;
INSERT INTO `apartamento` VALUES ('a101','padrÃ£o',1,70000.00),('a201','padrÃ£o',1,115000.00),('a301','padrÃ£o',1,125000.00),('a401','padrÃ£o',1,135000.00),('a501','cobertura',1,150000.00),('b101','padrÃ£o',2,200000.00),('b201','padrÃ£o',2,215000.00),('b301','padrÃ£o',2,225000.00),('b401','padrÃ£o',2,235000.00),('b501','cobertura',2,250000.00);
/*!40000 ALTER TABLE `apartamento` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `condominio`
--

DROP TABLE IF EXISTS `condominio`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `condominio` (
  `codigo` int(5) NOT NULL AUTO_INCREMENT,
  `nome` varchar(50) DEFAULT NULL,
  `endereco` varchar(80) DEFAULT NULL,
  `matricula_sind` int(3) DEFAULT NULL,
  PRIMARY KEY (`codigo`),
  KEY `fx_cond_sindico` (`matricula_sind`),
  CONSTRAINT `fx_cond_sindico` FOREIGN KEY (`matricula_sind`) REFERENCES `sindico` (`matricula`)
) ENGINE=InnoDB AUTO_INCREMENT=3 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `condominio`
--

LOCK TABLES `condominio` WRITE;
/*!40000 ALTER TABLE `condominio` DISABLE KEYS */;
INSERT INTO `condominio` VALUES (1,'condomÃ­nio sÃ£o paulo','alameda getulio vargas, nÃºmero 897, centro, sÃ£o paulo',1),(2,'condomÃ­nio brasil','avenida general gusmÃ£o, nÃºmero 453, penha, sÃ£o paulo',2);
/*!40000 ALTER TABLE `condominio` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `garagem`
--

DROP TABLE IF EXISTS `garagem`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `garagem` (
  `numero` int(3) NOT NULL AUTO_INCREMENT,
  `tipo` varchar(20) DEFAULT NULL,
  `numero_ap` varchar(5) DEFAULT NULL,
  PRIMARY KEY (`numero`),
  KEY `fk_gar_apartamento` (`numero_ap`),
  CONSTRAINT `fk_gar_apartamento` FOREIGN KEY (`numero_ap`) REFERENCES `apartamento` (`numero`)
) ENGINE=InnoDB AUTO_INCREMENT=16 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `garagem`
--

LOCK TABLES `garagem` WRITE;
/*!40000 ALTER TABLE `garagem` DISABLE KEYS */;
INSERT INTO `garagem` VALUES (2,'padrÃ£o','a201'),(3,'padrÃ£o','a301'),(4,'padrÃ£o','a401'),(5,'coberta','a501'),(6,'padrÃ£o','b101'),(7,'padrÃ£o','b101'),(8,'padrÃ£o','b201'),(9,'padrÃ£o','b201'),(10,'padrÃ£o','b301'),(11,'padrÃ£o','b301'),(12,'padrÃ£o','b401'),(13,'padrÃ£o','b401'),(14,'coberta','b501'),(15,'coberta','b501');
/*!40000 ALTER TABLE `garagem` ENABLE KEYS */;
UNLOCK TABLES;
/*!50003 SET @saved_cs_client      = @@character_set_client */ ;
/*!50003 SET @saved_cs_results     = @@character_set_results */ ;
/*!50003 SET @saved_col_connection = @@collation_connection */ ;
/*!50003 SET character_set_client  = utf8mb4 */ ;
/*!50003 SET character_set_results = utf8mb4 */ ;
/*!50003 SET collation_connection  = utf8mb4_general_ci */ ;
/*!50003 SET @saved_sql_mode       = @@sql_mode */ ;
/*!50003 SET sql_mode              = 'NO_ZERO_IN_DATE,NO_ZERO_DATE,NO_ENGINE_SUBSTITUTION' */ ;
DELIMITER ;;
/*!50003 CREATE*/ /*!50017 DEFINER=`root`@`localhost`*/ /*!50003 TRIGGER `imobiliaria`.`garagem_AFTER_DELETE` AFTER DELETE ON `garagem` FOR EACH ROW
BEGIN
	 UPDATE apartamento
    SET valor = valor * 0.7
    WHERE numero = OLD.numero_ap;
END */;;
DELIMITER ;
/*!50003 SET sql_mode              = @saved_sql_mode */ ;
/*!50003 SET character_set_client  = @saved_cs_client */ ;
/*!50003 SET character_set_results = @saved_cs_results */ ;
/*!50003 SET collation_connection  = @saved_col_connection */ ;

--
-- Temporary view structure for view `moradaor_ap_vw`
--

DROP TABLE IF EXISTS `moradaor_ap_vw`;
/*!50001 DROP VIEW IF EXISTS `moradaor_ap_vw`*/;
SET @saved_cs_client     = @@character_set_client;
/*!50503 SET character_set_client = utf8mb4 */;
/*!50001 CREATE VIEW `moradaor_ap_vw` AS SELECT 
 1 AS `Num_apartamento`,
 1 AS `nome_cond`,
 1 AS `num_mor`*/;
SET character_set_client = @saved_cs_client;

--
-- Table structure for table `morador`
--

DROP TABLE IF EXISTS `morador`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `morador` (
  `id` int(11) NOT NULL AUTO_INCREMENT,
  `nome` varchar(80) NOT NULL,
  `numero_ap` varchar(5) NOT NULL,
  PRIMARY KEY (`id`),
  KEY `fk_morador_ap` (`numero_ap`),
  CONSTRAINT `fk_morador_ap` FOREIGN KEY (`numero_ap`) REFERENCES `apartamento` (`numero`)
) ENGINE=InnoDB AUTO_INCREMENT=16 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `morador`
--

LOCK TABLES `morador` WRITE;
/*!40000 ALTER TABLE `morador` DISABLE KEYS */;
INSERT INTO `morador` VALUES (13,'José da Silva','a101'),(14,'Ana Souza','a101'),(15,'Luiz Santos','b201');
/*!40000 ALTER TABLE `morador` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Temporary view structure for view `num_apartamentos_vw`
--

DROP TABLE IF EXISTS `num_apartamentos_vw`;
/*!50001 DROP VIEW IF EXISTS `num_apartamentos_vw`*/;
SET @saved_cs_client     = @@character_set_client;
/*!50503 SET character_set_client = utf8mb4 */;
/*!50001 CREATE VIEW `num_apartamentos_vw` AS SELECT 
 1 AS `numero_apartamento`,
 1 AS `nome`,
 1 AS `COUNT(m.id)`*/;
SET character_set_client = @saved_cs_client;

--
-- Table structure for table `proprietario`
--

DROP TABLE IF EXISTS `proprietario`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `proprietario` (
  `rg` varchar(15) NOT NULL,
  `nome` varchar(80) DEFAULT NULL,
  `telefone` varchar(15) DEFAULT NULL,
  `email` varchar(50) DEFAULT NULL,
  PRIMARY KEY (`rg`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `proprietario`
--

LOCK TABLES `proprietario` WRITE;
/*!40000 ALTER TABLE `proprietario` DISABLE KEYS */;
INSERT INTO `proprietario` VALUES ('12345678-0','carlos eduardo','(11) 3256-7890','carloseduardoead@email.com.br'),('32145678-4','oswaldo lima','(11) 2314-9876','oswaldolimaead@email.com.br'),('32156788-0','pedro castro','(11) 3452-8743','pedroead@email.com.br'),('46536267-3','maria luiza','(11) 2345-1627','marialuizaead@email.com.br'),('54367281-2','joana darc','(11) 4563-2315','joanadarcead@email.com.br'),('74853928-2','benedito goes','(11) 3427-4132','beneditogoesead@email.com.br'),('76534126-4','matheus henrique','(11) 2234-1123','matheushenriqueead@email.com.br'),('98635314-5','augusto silva','(11) 4122-2134','augustosilvaead@email.com.br'),('99987271-1','marcos vinicius','(11) 2124-2427','marcosviniciusead@email.com.br');
/*!40000 ALTER TABLE `proprietario` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `proprietario_apartamento`
--

DROP TABLE IF EXISTS `proprietario_apartamento`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `proprietario_apartamento` (
  `prop_ap_id` int(3) NOT NULL AUTO_INCREMENT,
  `numero_ap` varchar(5) DEFAULT NULL,
  `rg_prop` varchar(15) DEFAULT NULL,
  PRIMARY KEY (`prop_ap_id`),
  KEY `fk_pa_apartamento` (`numero_ap`),
  KEY `fk_pa_proprietario` (`rg_prop`),
  CONSTRAINT `fk_pa_apartamento` FOREIGN KEY (`numero_ap`) REFERENCES `apartamento` (`numero`),
  CONSTRAINT `fk_pa_proprietario` FOREIGN KEY (`rg_prop`) REFERENCES `proprietario` (`rg`)
) ENGINE=InnoDB AUTO_INCREMENT=11 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `proprietario_apartamento`
--

LOCK TABLES `proprietario_apartamento` WRITE;
/*!40000 ALTER TABLE `proprietario_apartamento` DISABLE KEYS */;
INSERT INTO `proprietario_apartamento` VALUES (1,'a101','12345678-0'),(2,'a201','32145678-4'),(3,'a301','32156788-0'),(4,'a401','46536267-3'),(5,'a501','54367281-2'),(6,'b101','74853928-2'),(7,'b201','76534126-4'),(8,'b301','98635314-5'),(9,'b401','99987271-1'),(10,'b501','99987271-1');
/*!40000 ALTER TABLE `proprietario_apartamento` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `sindico`
--

DROP TABLE IF EXISTS `sindico`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `sindico` (
  `matricula` int(3) NOT NULL AUTO_INCREMENT,
  `nome` varchar(80) DEFAULT NULL,
  `endereco` varchar(80) DEFAULT NULL,
  `telefone` varchar(15) DEFAULT NULL,
  PRIMARY KEY (`matricula`)
) ENGINE=InnoDB AUTO_INCREMENT=3 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `sindico`
--

LOCK TABLES `sindico` WRITE;
/*!40000 ALTER TABLE `sindico` DISABLE KEYS */;
INSERT INTO `sindico` VALUES (1,'antonio carlos','avenida santos dummont, nÃºmero 789, califÃ³rnia, sÃ£o paulo','(11) 3456-6787'),(2,'sidnei delgado','alameda xv de novembro, nÃºmero 123, jockey club, sÃ£o paulo','(11) 3452-4562');
/*!40000 ALTER TABLE `sindico` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Temporary view structure for view `sindico_vw`
--

DROP TABLE IF EXISTS `sindico_vw`;
/*!50001 DROP VIEW IF EXISTS `sindico_vw`*/;
SET @saved_cs_client     = @@character_set_client;
/*!50503 SET character_set_client = utf8mb4 */;
/*!50001 CREATE VIEW `sindico_vw` AS SELECT 
 1 AS `nome`,
 1 AS `telefone`*/;
SET character_set_client = @saved_cs_client;

--
-- Temporary view structure for view `vw_total_apartamentos_por_condominio`
--

DROP TABLE IF EXISTS `vw_total_apartamentos_por_condominio`;
/*!50001 DROP VIEW IF EXISTS `vw_total_apartamentos_por_condominio`*/;
SET @saved_cs_client     = @@character_set_client;
/*!50503 SET character_set_client = utf8mb4 */;
/*!50001 CREATE VIEW `vw_total_apartamentos_por_condominio` AS SELECT 
 1 AS `id_condominio`,
 1 AS `nome_condominio`,
 1 AS `total_apartamentos`*/;
SET character_set_client = @saved_cs_client;

--
-- Dumping events for database 'imobiliaria'
--

--
-- Dumping routines for database 'imobiliaria'
--

--
-- Final view structure for view `moradaor_ap_vw`
--

/*!50001 DROP VIEW IF EXISTS `moradaor_ap_vw`*/;
/*!50001 SET @saved_cs_client          = @@character_set_client */;
/*!50001 SET @saved_cs_results         = @@character_set_results */;
/*!50001 SET @saved_col_connection     = @@collation_connection */;
/*!50001 SET character_set_client      = utf8mb4 */;
/*!50001 SET character_set_results     = utf8mb4 */;
/*!50001 SET collation_connection      = utf8mb4_general_ci */;
/*!50001 CREATE ALGORITHM=UNDEFINED */
/*!50013 DEFINER=`root`@`localhost` SQL SECURITY DEFINER */
/*!50001 VIEW `moradaor_ap_vw` AS select `a`.`numero` AS `Num_apartamento`,`c`.`nome` AS `nome_cond`,count(`m`.`id`) AS `num_mor` from ((`apartamento` `a` join `condominio` `c` on(`a`.`codigo_cond` = `c`.`codigo`)) left join `morador` `m` on(`a`.`numero` = `m`.`numero_ap`)) group by `a`.`numero`,`c`.`nome` */;
/*!50001 SET character_set_client      = @saved_cs_client */;
/*!50001 SET character_set_results     = @saved_cs_results */;
/*!50001 SET collation_connection      = @saved_col_connection */;

--
-- Final view structure for view `num_apartamentos_vw`
--

/*!50001 DROP VIEW IF EXISTS `num_apartamentos_vw`*/;
/*!50001 SET @saved_cs_client          = @@character_set_client */;
/*!50001 SET @saved_cs_results         = @@character_set_results */;
/*!50001 SET @saved_col_connection     = @@collation_connection */;
/*!50001 SET character_set_client      = utf8mb4 */;
/*!50001 SET character_set_results     = utf8mb4 */;
/*!50001 SET collation_connection      = utf8mb4_general_ci */;
/*!50001 CREATE ALGORITHM=UNDEFINED */
/*!50013 DEFINER=`root`@`localhost` SQL SECURITY DEFINER */
/*!50001 VIEW `num_apartamentos_vw` AS select `a`.`numero` AS `numero_apartamento`,`c`.`nome` AS `nome`,count(`m`.`id`) AS `COUNT(m.id)` from ((`apartamento` `a` join `condominio` `c` on(`c`.`codigo` = `a`.`codigo_cond`)) left join `morador` `m` on(`m`.`numero_ap` = `a`.`numero`)) group by `a`.`numero`,`c`.`nome` */;
/*!50001 SET character_set_client      = @saved_cs_client */;
/*!50001 SET character_set_results     = @saved_cs_results */;
/*!50001 SET collation_connection      = @saved_col_connection */;

--
-- Final view structure for view `sindico_vw`
--

/*!50001 DROP VIEW IF EXISTS `sindico_vw`*/;
/*!50001 SET @saved_cs_client          = @@character_set_client */;
/*!50001 SET @saved_cs_results         = @@character_set_results */;
/*!50001 SET @saved_col_connection     = @@collation_connection */;
/*!50001 SET character_set_client      = utf8mb4 */;
/*!50001 SET character_set_results     = utf8mb4 */;
/*!50001 SET collation_connection      = utf8mb4_general_ci */;
/*!50001 CREATE ALGORITHM=UNDEFINED */
/*!50013 DEFINER=`root`@`localhost` SQL SECURITY DEFINER */
/*!50001 VIEW `sindico_vw` AS select `sindico`.`nome` AS `nome`,`sindico`.`telefone` AS `telefone` from `sindico` */;
/*!50001 SET character_set_client      = @saved_cs_client */;
/*!50001 SET character_set_results     = @saved_cs_results */;
/*!50001 SET collation_connection      = @saved_col_connection */;

--
-- Final view structure for view `vw_total_apartamentos_por_condominio`
--

/*!50001 DROP VIEW IF EXISTS `vw_total_apartamentos_por_condominio`*/;
/*!50001 SET @saved_cs_client          = @@character_set_client */;
/*!50001 SET @saved_cs_results         = @@character_set_results */;
/*!50001 SET @saved_col_connection     = @@collation_connection */;
/*!50001 SET character_set_client      = utf8mb4 */;
/*!50001 SET character_set_results     = utf8mb4 */;
/*!50001 SET collation_connection      = utf8mb4_general_ci */;
/*!50001 CREATE ALGORITHM=UNDEFINED */
/*!50013 DEFINER=`root`@`localhost` SQL SECURITY DEFINER */
/*!50001 VIEW `vw_total_apartamentos_por_condominio` AS select `c`.`codigo` AS `id_condominio`,`c`.`nome` AS `nome_condominio`,count(`a`.`numero`) AS `total_apartamentos` from (`condominio` `c` left join `apartamento` `a` on(`a`.`codigo_cond` = `c`.`codigo`)) group by `c`.`codigo`,`c`.`nome` */;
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

-- Dump completed on 2025-12-04 20:37:12
