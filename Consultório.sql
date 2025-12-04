-- MySQL dump 10.13  Distrib 8.0.41, for Win64 (x86_64)
--
-- Host: localhost    Database: consultorio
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
-- Table structure for table `agendamento`
--

DROP TABLE IF EXISTS `agendamento`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `agendamento` (
  `agendamento_id` int(6) NOT NULL AUTO_INCREMENT,
  `dt_agenda` date NOT NULL,
  `horario` varchar(5) NOT NULL,
  `pessoa_id` int(5) NOT NULL,
  `convenio_id` int(3) NOT NULL,
  `med_pessoa_id` int(5) NOT NULL,
  `pro_id` int(5) NOT NULL,
  `valor` double(10,2) DEFAULT 0.00,
  `chegou` varchar(1) DEFAULT 'N',
  `realizado` varchar(1) DEFAULT 'N',
  `faturado` varchar(1) DEFAULT 'N',
  PRIMARY KEY (`agendamento_id`),
  UNIQUE KEY `uk_ag_dta_hor` (`dt_agenda`,`horario`),
  KEY `fk_ag_pes_id` (`pessoa_id`),
  KEY `fk_ag_conv_id` (`convenio_id`),
  KEY `fk_ag_medpes_id` (`med_pessoa_id`),
  KEY `fk_ag_pro_id` (`pro_id`),
  CONSTRAINT `fk_ag_conv_id` FOREIGN KEY (`convenio_id`) REFERENCES `convenio` (`convenio_id`),
  CONSTRAINT `fk_ag_medpes_id` FOREIGN KEY (`med_pessoa_id`) REFERENCES `pessoa` (`pessoa_id`),
  CONSTRAINT `fk_ag_pes_id` FOREIGN KEY (`pessoa_id`) REFERENCES `pessoa` (`pessoa_id`),
  CONSTRAINT `fk_ag_pro_id` FOREIGN KEY (`pro_id`) REFERENCES `procedimento` (`pro_id`)
) ENGINE=InnoDB AUTO_INCREMENT=5 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `agendamento`
--

LOCK TABLES `agendamento` WRITE;
/*!40000 ALTER TABLE `agendamento` DISABLE KEYS */;
INSERT INTO `agendamento` VALUES (1,'2019-01-15','08:00',4,1,1,3,0.00,'N','N','N'),(2,'2019-01-15','08:30',5,2,1,3,0.00,'N','N','N'),(3,'2019-01-15','09:00',4,1,3,1,50.00,'N','S','N'),(4,'2019-01-15','09:30',5,2,3,2,0.00,'N','N','N');
/*!40000 ALTER TABLE `agendamento` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `convenio`
--

DROP TABLE IF EXISTS `convenio`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `convenio` (
  `convenio_id` int(3) NOT NULL AUTO_INCREMENT,
  `razao_social` varchar(80) NOT NULL,
  `cnpj` varchar(14) NOT NULL,
  PRIMARY KEY (`convenio_id`)
) ENGINE=InnoDB AUTO_INCREMENT=4 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `convenio`
--

LOCK TABLES `convenio` WRITE;
/*!40000 ALTER TABLE `convenio` DISABLE KEYS */;
INSERT INTO `convenio` VALUES (1,'UNIMED','88638266000105'),(2,'AMIL','33202172000105'),(3,'SULAMERICA','87015579000144');
/*!40000 ALTER TABLE `convenio` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `convenio_procedimento_valor`
--

DROP TABLE IF EXISTS `convenio_procedimento_valor`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `convenio_procedimento_valor` (
  `conv_proc_val_id` int(5) NOT NULL AUTO_INCREMENT,
  `convenio_id` int(3) NOT NULL,
  `pro_id` int(5) NOT NULL,
  `valor` double(10,2) DEFAULT 0.00,
  PRIMARY KEY (`conv_proc_val_id`),
  UNIQUE KEY `uk_cpv_convid_proid` (`convenio_id`,`pro_id`),
  KEY `fk_cpv_pro_id` (`pro_id`),
  CONSTRAINT `fk_cpv_conv_id` FOREIGN KEY (`convenio_id`) REFERENCES `convenio` (`convenio_id`),
  CONSTRAINT `fk_cpv_pro_id` FOREIGN KEY (`pro_id`) REFERENCES `procedimento` (`pro_id`)
) ENGINE=InnoDB AUTO_INCREMENT=10 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `convenio_procedimento_valor`
--

LOCK TABLES `convenio_procedimento_valor` WRITE;
/*!40000 ALTER TABLE `convenio_procedimento_valor` DISABLE KEYS */;
INSERT INTO `convenio_procedimento_valor` VALUES (1,1,1,50.00),(2,2,1,52.50),(3,3,1,51.45),(4,1,2,65.00),(5,2,2,62.60),(6,3,2,61.30),(7,1,3,90.00),(8,2,3,91.20),(9,3,3,90.25);
/*!40000 ALTER TABLE `convenio_procedimento_valor` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `integracao_aparelhos`
--

DROP TABLE IF EXISTS `integracao_aparelhos`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `integracao_aparelhos` (
  `integracao_id` int(6) NOT NULL AUTO_INCREMENT,
  `worklist_id` int(6) NOT NULL,
  `dt_realizacao` date DEFAULT NULL,
  PRIMARY KEY (`integracao_id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `integracao_aparelhos`
--

LOCK TABLES `integracao_aparelhos` WRITE;
/*!40000 ALTER TABLE `integracao_aparelhos` DISABLE KEYS */;
/*!40000 ALTER TABLE `integracao_aparelhos` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `pessoa`
--

DROP TABLE IF EXISTS `pessoa`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `pessoa` (
  `pessoa_id` int(5) NOT NULL AUTO_INCREMENT,
  `nome` varchar(80) NOT NULL,
  `dt_nascimento` date NOT NULL,
  `logradouro` varchar(50) NOT NULL,
  `numero` varchar(10) DEFAULT NULL,
  `bairro` varchar(30) NOT NULL,
  `cidade` varchar(40) NOT NULL,
  `uf` varchar(2) NOT NULL,
  `cep` varchar(9) NOT NULL,
  `cns` varchar(20) NOT NULL,
  `cpf` varchar(11) DEFAULT NULL,
  PRIMARY KEY (`pessoa_id`)
) ENGINE=InnoDB AUTO_INCREMENT=6 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `pessoa`
--

LOCK TABLES `pessoa` WRITE;
/*!40000 ALTER TABLE `pessoa` DISABLE KEYS */;
INSERT INTO `pessoa` VALUES (1,'Ana Maria','1976-06-14','Alameda Dom Predro I','432','IndependÃªncia','SÃ£o Paulo','SP','04470-010','230099165770018','18233799157'),(2,'Marilda Dutra','1979-01-23','Rua Adolfo Belini','621','SÃ£o Francisco','SÃ£o Paulo','SP','01005-020','778693370540008','24698752183'),(3,'AcÃ¡cio Moura','1985-04-29','Avenida General Costa e Silva','908','Vila Militar','SÃ£o Paulo','SP','06442-007','234736304680008','71558660402'),(4,'Gustavo Camilo','1983-08-25','Avenida Siqueira Campos','2784','Centro','Barueri','SP','06411-210','270832524070006','82251731717'),(5,'JosÃ© de Souza','1991-03-17','Avenida Joao Paulo II','3425','Oliveira','SÃ£o Pedro','SP','06172-200','169963985310004','94652218800');
/*!40000 ALTER TABLE `pessoa` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `pessoa_telefone`
--

DROP TABLE IF EXISTS `pessoa_telefone`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `pessoa_telefone` (
  `pessoa_fone_id` int(10) NOT NULL AUTO_INCREMENT,
  `pessoa_id` int(5) NOT NULL,
  `numero` varchar(15) NOT NULL,
  PRIMARY KEY (`pessoa_fone_id`),
  UNIQUE KEY `uk_pt_pesid_tel` (`pessoa_id`,`numero`),
  CONSTRAINT `fk_pt_pesid` FOREIGN KEY (`pessoa_id`) REFERENCES `pessoa` (`pessoa_id`)
) ENGINE=InnoDB AUTO_INCREMENT=7 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `pessoa_telefone`
--

LOCK TABLES `pessoa_telefone` WRITE;
/*!40000 ALTER TABLE `pessoa_telefone` DISABLE KEYS */;
INSERT INTO `pessoa_telefone` VALUES (6,1,'(11) 3213-5890'),(1,1,'(11) 3235-4567'),(2,2,'(11) 3212-3456'),(3,3,'(11) 3879-2123'),(4,4,'(11) 3902-9856'),(5,5,'(11) 3574-9271');
/*!40000 ALTER TABLE `pessoa_telefone` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `pessoa_tipo`
--

DROP TABLE IF EXISTS `pessoa_tipo`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `pessoa_tipo` (
  `pessoa_tipo_id` int(5) NOT NULL AUTO_INCREMENT,
  `pessoa_id` int(5) NOT NULL,
  `tipo_pessoa_id` int(3) NOT NULL,
  PRIMARY KEY (`pessoa_tipo_id`),
  UNIQUE KEY `uk_ptp_pesid_ctppes` (`pessoa_id`,`tipo_pessoa_id`),
  KEY `fk_ptp_tppesid` (`tipo_pessoa_id`),
  CONSTRAINT `fk_ptp_pes_id` FOREIGN KEY (`pessoa_id`) REFERENCES `pessoa` (`pessoa_id`),
  CONSTRAINT `fk_ptp_tppesid` FOREIGN KEY (`tipo_pessoa_id`) REFERENCES `tipo_pessoa` (`tipo_pessoa_id`)
) ENGINE=InnoDB AUTO_INCREMENT=6 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `pessoa_tipo`
--

LOCK TABLES `pessoa_tipo` WRITE;
/*!40000 ALTER TABLE `pessoa_tipo` DISABLE KEYS */;
INSERT INTO `pessoa_tipo` VALUES (1,1,2),(2,2,1),(3,3,2),(4,4,3),(5,5,3);
/*!40000 ALTER TABLE `pessoa_tipo` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `procedimento`
--

DROP TABLE IF EXISTS `procedimento`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `procedimento` (
  `pro_id` int(5) NOT NULL AUTO_INCREMENT,
  `descricao` varchar(50) NOT NULL,
  `tipo` varchar(1) NOT NULL,
  `aparelho` varchar(2) DEFAULT NULL,
  PRIMARY KEY (`pro_id`)
) ENGINE=InnoDB AUTO_INCREMENT=4 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `procedimento`
--

LOCK TABLES `procedimento` WRITE;
/*!40000 ALTER TABLE `procedimento` DISABLE KEYS */;
INSERT INTO `procedimento` VALUES (1,'RAIO X DE TORAX','I','RX'),(2,'ULTRASSONOGRAFIA DE ABDOMEN TOTAL','I','US'),(3,'CONSULTA MÃ‰DICA','C',NULL);
/*!40000 ALTER TABLE `procedimento` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `tipo_pessoa`
--

DROP TABLE IF EXISTS `tipo_pessoa`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `tipo_pessoa` (
  `tipo_pessoa_id` int(3) NOT NULL AUTO_INCREMENT,
  `descricao` varchar(20) NOT NULL,
  PRIMARY KEY (`tipo_pessoa_id`)
) ENGINE=InnoDB AUTO_INCREMENT=4 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `tipo_pessoa`
--

LOCK TABLES `tipo_pessoa` WRITE;
/*!40000 ALTER TABLE `tipo_pessoa` DISABLE KEYS */;
INSERT INTO `tipo_pessoa` VALUES (1,'COLABORADOR'),(2,'MEDICO'),(3,'PACIENTE');
/*!40000 ALTER TABLE `tipo_pessoa` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `worklist_aparelhos`
--

DROP TABLE IF EXISTS `worklist_aparelhos`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `worklist_aparelhos` (
  `worklist_id` int(6) NOT NULL AUTO_INCREMENT,
  `agendamento_id` int(6) NOT NULL,
  `dt_exame` date NOT NULL,
  `paciente` varchar(80) NOT NULL,
  `dt_nascimento` date DEFAULT NULL,
  `convenio` varchar(80) NOT NULL,
  `procedimento` varchar(100) NOT NULL,
  `aparelho` varchar(2) NOT NULL,
  `integrado` varchar(1) DEFAULT 'N',
  PRIMARY KEY (`worklist_id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `worklist_aparelhos`
--

LOCK TABLES `worklist_aparelhos` WRITE;
/*!40000 ALTER TABLE `worklist_aparelhos` DISABLE KEYS */;
/*!40000 ALTER TABLE `worklist_aparelhos` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Dumping events for database 'consultorio'
--

--
-- Dumping routines for database 'consultorio'
--
/*!50003 DROP FUNCTION IF EXISTS `fnc_valor_proc` */;
/*!50003 SET @saved_cs_client      = @@character_set_client */ ;
/*!50003 SET @saved_cs_results     = @@character_set_results */ ;
/*!50003 SET @saved_col_connection = @@collation_connection */ ;
/*!50003 SET character_set_client  = utf8mb4 */ ;
/*!50003 SET character_set_results = utf8mb4 */ ;
/*!50003 SET collation_connection  = utf8mb4_general_ci */ ;
/*!50003 SET @saved_sql_mode       = @@sql_mode */ ;
/*!50003 SET sql_mode              = 'NO_ZERO_IN_DATE,NO_ZERO_DATE,NO_ENGINE_SUBSTITUTION' */ ;
DELIMITER ;;
CREATE DEFINER=`root`@`localhost` FUNCTION `fnc_valor_proc`(cod_convenio int, cod_proc int) RETURNS double
begin
	declare valor_proc double (10,2);
    set valor_proc = (select p.valor from convenio_procedimento_valor p where p.convenio_id = cod_convenio and p.pro_id = cod_proc);
    return valor_proc;
end ;;
DELIMITER ;
/*!50003 SET sql_mode              = @saved_sql_mode */ ;
/*!50003 SET character_set_client  = @saved_cs_client */ ;
/*!50003 SET character_set_results = @saved_cs_results */ ;
/*!50003 SET collation_connection  = @saved_col_connection */ ;
/*!50003 DROP FUNCTION IF EXISTS `tipo_consulta` */;
/*!50003 SET @saved_cs_client      = @@character_set_client */ ;
/*!50003 SET @saved_cs_results     = @@character_set_results */ ;
/*!50003 SET @saved_col_connection = @@collation_connection */ ;
/*!50003 SET character_set_client  = utf8mb4 */ ;
/*!50003 SET character_set_results = utf8mb4 */ ;
/*!50003 SET collation_connection  = utf8mb4_general_ci */ ;
/*!50003 SET @saved_sql_mode       = @@sql_mode */ ;
/*!50003 SET sql_mode              = 'NO_ZERO_IN_DATE,NO_ZERO_DATE,NO_ENGINE_SUBSTITUTION' */ ;
DELIMITER ;;
CREATE DEFINER=`root`@`localhost` FUNCTION `tipo_consulta`(cod_procedimento int) RETURNS varchar(1) CHARSET utf8mb4 COLLATE utf8mb4_general_ci
begin
	declare tipo_procedimento varchar(1);
    set tipo_procedimento = (select pr.tipo from procedimento pr where pr.pro_id = cod_procedimento);
    return tipo_procedimento;
end ;;
DELIMITER ;
/*!50003 SET sql_mode              = @saved_sql_mode */ ;
/*!50003 SET character_set_client  = @saved_cs_client */ ;
/*!50003 SET character_set_results = @saved_cs_results */ ;
/*!50003 SET collation_connection  = @saved_col_connection */ ;
/*!50003 DROP PROCEDURE IF EXISTS `confirmar_realizacao_exame` */;
/*!50003 SET @saved_cs_client      = @@character_set_client */ ;
/*!50003 SET @saved_cs_results     = @@character_set_results */ ;
/*!50003 SET @saved_col_connection = @@collation_connection */ ;
/*!50003 SET character_set_client  = utf8mb4 */ ;
/*!50003 SET character_set_results = utf8mb4 */ ;
/*!50003 SET collation_connection  = utf8mb4_general_ci */ ;
/*!50003 SET @saved_sql_mode       = @@sql_mode */ ;
/*!50003 SET sql_mode              = 'NO_ZERO_IN_DATE,NO_ZERO_DATE,NO_ENGINE_SUBSTITUTION' */ ;
DELIMITER ;;
CREATE DEFINER=`root`@`localhost` PROCEDURE `confirmar_realizacao_exame`(in workl_id int)
begin
 select wa.agendamento_id
 , fnc_valor_proc(a.pro_id, a.convenio_id) valor
into @agend_id
 , @valor
 from worklist_aparelhos wa
 inner join agendamento a on a.agendamento_id = wa.agendamento_id
where wa.worklist_id = workl_id;
update agendamento a
 set a.realizado = 'S'
 , a.valor = @valor
where a.agendamento_id = @agend_id;
end ;;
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

-- Dump completed on 2025-12-04 20:36:15
