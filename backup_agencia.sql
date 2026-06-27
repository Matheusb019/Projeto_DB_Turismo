-- MySQL dump 10.13  Distrib 8.0.44, for Win64 (x86_64)
--
-- Host: localhost    Database: ea_viagens
-- ------------------------------------------------------
-- Server version	8.0.44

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
-- Table structure for table `cliente`
--

DROP TABLE IF EXISTS `cliente`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `cliente` (
  `id_cliente` int NOT NULL AUTO_INCREMENT,
  `doc_pf` char(11) DEFAULT NULL,
  `dt_nascimento` date DEFAULT NULL,
  `documento_pj` char(14) DEFAULT NULL,
  `nome` varchar(60) NOT NULL,
  `telefone` char(11) NOT NULL,
  `email` varchar(60) NOT NULL,
  PRIMARY KEY (`id_cliente`),
  UNIQUE KEY `documento_pj` (`documento_pj`),
  UNIQUE KEY `doc_pf` (`doc_pf`),
  UNIQUE KEY `doc_pf_2` (`doc_pf`),
  UNIQUE KEY `documento_pj_2` (`documento_pj`)
) ENGINE=InnoDB AUTO_INCREMENT=61 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `cliente`
--

LOCK TABLES `cliente` WRITE;
/*!40000 ALTER TABLE `cliente` DISABLE KEYS */;
INSERT INTO `cliente` VALUES (1,'12345678900','1965-03-12',NULL,'Maria Souza','21999991111','maria.souza@email.com'),(2,'98765432100','1970-07-25',NULL,'João Pereira','11988882222','joao.pereira@email.com'),(3,'45678912300','1962-11-08',NULL,'Ana Oliveira','31977773333','ana.oliveira@email.com'),(4,'32165498700','1968-05-19',NULL,'Carlos Mendes','41966664444','carlos.mendes@email.com'),(5,'78912345600','1960-09-30',NULL,'Fernanda Lima','51955555555','fernanda.lima@email.com'),(6,'15975348601','1967-02-14',NULL,'Roberto Alves','61944446666','roberto.alves@email.com'),(7,'75315985202','1963-06-21',NULL,'Patricia Gomes','71933337777','patricia.gomes@email.com'),(8,'85245615903','1969-12-10',NULL,'Ricardo Martins','81922228888','ricardo.martins@email.com'),(9,'74185296304','1961-01-18',NULL,'Claudia Rocha','85911119999','claudia.rocha@email.com'),(10,'36925814705','1966-08-27',NULL,'Eduardo Nunes','91900001010','eduardo.nunes@email.com'),(11,'25836914706','1964-04-03',NULL,'Helena Duarte','21988771111','helena.duarte@email.com'),(12,'14725836907','1962-09-09',NULL,'Paulo Freitas','11977662222','paulo.freitas@email.com'),(13,'36914725808','1965-12-22',NULL,'Luciana Batista','31966553333','luciana.batista@email.com'),(14,'95135725809','1968-03-30',NULL,'Marcos Ribeiro','41955444444','marcos.ribeiro@email.com'),(17,'85274196312','1963-02-28',NULL,'Juliana Pires','71922117777','juliana.pires@email.com'),(18,'15985245613','1969-06-16',NULL,'Felipe Andrade','81911008888','felipe.andrade@email.com'),(19,'35795185214','1961-11-23',NULL,'Beatriz Farias','85900999999','beatriz.farias@email.com'),(22,'14736925817','1962-01-26',NULL,'Luiz Henrique','11966662323','luiz.henrique@email.com'),(23,'36925814718','1965-06-14',NULL,'Vanessa Castro','31955553434','vanessa.castro@email.com'),(24,'75395125819','1968-09-02',NULL,'Bruno Rezende','41944444545','bruno.rezende@email.com'),(25,'85235715920','1960-12-18',NULL,'Carla Monteiro','51933335656','carla.monteiro@email.com'),(26,NULL,NULL,'12345678000190','Turismo Feliz LTDA','2131110001','contato@turismofeliz.com'),(27,NULL,NULL,'98765432000110','Melhor Idade Viagens SA','1132220002','atendimento@melhoridade.com'),(28,NULL,NULL,'45678123000155','Grupo Vida & Viagem','3133330003','contato@vidaviagem.com'),(29,NULL,NULL,'78912345000188','Experiência Sênior Turismo','4134440004','contato@senior.com');
/*!40000 ALTER TABLE `cliente` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `gerenciamento_pg`
--

DROP TABLE IF EXISTS `gerenciamento_pg`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `gerenciamento_pg` (
  `id_pg` int NOT NULL AUTO_INCREMENT,
  `forma_pg` varchar(60) NOT NULL,
  `dt_pg` date NOT NULL,
  `valor` decimal(10,2) NOT NULL,
  `id_cliente` int DEFAULT NULL,
  `id_pacote` int DEFAULT NULL,
  PRIMARY KEY (`id_pg`),
  KEY `id_pacote` (`id_pacote`),
  KEY `id_cliente` (`id_cliente`),
  CONSTRAINT `gerenciamento_pg_ibfk_1` FOREIGN KEY (`id_pacote`) REFERENCES `pacote` (`id_pacote`),
  CONSTRAINT `gerenciamento_pg_ibfk_2` FOREIGN KEY (`id_cliente`) REFERENCES `cliente` (`id_cliente`)
) ENGINE=InnoDB AUTO_INCREMENT=49 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `gerenciamento_pg`
--

LOCK TABLES `gerenciamento_pg` WRITE;
/*!40000 ALTER TABLE `gerenciamento_pg` DISABLE KEYS */;
INSERT INTO `gerenciamento_pg` VALUES (1,'Pix','2026-04-01',6800.00,1,1),(2,'Boleto','2026-04-02',8500.00,2,2),(3,'Cartão de Crédito - 3x','2026-04-03',4200.00,3,3),(4,'Pix','2026-04-04',5600.00,4,4),(5,'Boleto','2026-04-05',5900.00,5,5),(6,'Cartão de Crédito - 2x','2026-04-06',6800.00,6,1),(7,'Pix','2026-04-07',8500.00,7,2),(8,'Boleto','2026-04-08',4200.00,8,3),(9,'Cartão de Crédito','2026-04-09',5600.00,9,4),(10,'Pix','2026-04-10',5900.00,10,5),(11,'Cartão de Crédito - 5x','2026-04-11',18900.00,11,6),(12,'Boleto','2026-04-12',6800.00,26,1),(13,'Cartão de Crédito - 4x','2026-04-13',19800.00,27,8),(14,'Pix','2026-04-14',14500.00,12,7),(15,'Cartão de Crédito','2026-04-15',16200.00,13,9),(16,'Boleto','2026-04-16',22500.00,14,10);
/*!40000 ALTER TABLE `gerenciamento_pg` ENABLE KEYS */;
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
/*!50003 CREATE*/ /*!50017 DEFINER=`TH`@`localhost`*/ /*!50003 TRIGGER `validar_valor_pagamento` BEFORE INSERT ON `gerenciamento_pg` FOR EACH ROW begin
    declare valor_do_pacote decimal(10,2);
    select vl_pacote into valor_do_pacote 
    from pacote 
    where id_pacote = new.id_pacote;
    if new.valor <> valor_do_pacote then
        signal sqlstate '45000'
        set message_text = 'erro: o valor do pagamento deve ser igual ao valor do pacote.';
    end if;
end */;;
DELIMITER ;
/*!50003 SET sql_mode              = @saved_sql_mode */ ;
/*!50003 SET character_set_client  = @saved_cs_client */ ;
/*!50003 SET character_set_results = @saved_cs_results */ ;
/*!50003 SET collation_connection  = @saved_col_connection */ ;

--
-- Table structure for table `morto_cliente`
--

DROP TABLE IF EXISTS `morto_cliente`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `morto_cliente` (
  `id_cliente` int NOT NULL AUTO_INCREMENT,
  `doc_pf` char(11) DEFAULT NULL,
  `dt_nascimento` date DEFAULT NULL,
  `documento_pj` char(14) DEFAULT NULL,
  `nome` varchar(60) NOT NULL,
  `telefone` char(11) NOT NULL,
  `email` varchar(60) NOT NULL,
  PRIMARY KEY (`id_cliente`),
  UNIQUE KEY `doc_pf` (`doc_pf`),
  UNIQUE KEY `documento_pj` (`documento_pj`)
) ENGINE=InnoDB AUTO_INCREMENT=31 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `morto_cliente`
--

LOCK TABLES `morto_cliente` WRITE;
/*!40000 ALTER TABLE `morto_cliente` DISABLE KEYS */;
INSERT INTO `morto_cliente` VALUES (15,'75325895110','1960-07-11',NULL,'Sandra Teixeira','51944335555','sandra.teixeira@email.com'),(16,'65498732111','1967-10-05',NULL,'Antonio Cardoso','61933226666','antonio.cardoso@email.com'),(20,'95185235715','1966-05-07',NULL,'Renato Lopes','91988880000','renato.lopes@email.com'),(21,'25814736916','1964-08-19',NULL,'Cristina Moura','21977771212','cristina.moura@email.com'),(30,NULL,NULL,'11222333000199','Destino Pleno LTDA','5135550005','contato@destinopleno.com');
/*!40000 ALTER TABLE `morto_cliente` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `pacote`
--

DROP TABLE IF EXISTS `pacote`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `pacote` (
  `id_pacote` int NOT NULL AUTO_INCREMENT,
  `destino` varchar(60) NOT NULL,
  `dt_inicio` date NOT NULL,
  `dt_fim` date NOT NULL,
  `vagas` int NOT NULL,
  `nome_pacote` varchar(60) NOT NULL,
  `vl_pacote` decimal(10,2) NOT NULL,
  PRIMARY KEY (`id_pacote`)
) ENGINE=InnoDB AUTO_INCREMENT=14 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `pacote`
--

LOCK TABLES `pacote` WRITE;
/*!40000 ALTER TABLE `pacote` DISABLE KEYS */;
INSERT INTO `pacote` VALUES (1,'Nordeste do Brasil','2026-09-10','2026-09-17',20,'Alma Nordestina',6800.00),(2,'Floresta Amazônica','2026-07-05','2026-07-11',12,'Essência Amazônica',8500.00),(3,'Minas Gerais','2026-05-15','2026-05-20',15,'Serenidade Mineira',4200.00),(4,'Serra Gaúcha','2026-08-01','2026-08-07',18,'Encantos da Alma',5600.00),(5,'Chapada dos Veadeiros','2026-06-10','2026-06-15',12,'Refúgio Essencial',5900.00),(6,'Itália','2026-04-20','2026-04-30',17,'Alma Mediterrânea',18900.00),(7,'Portugal','2026-05-10','2026-05-19',12,'Essência Lusitana',14500.00),(8,'França','2026-09-05','2026-09-15',14,'Caminhos da Alma',19800.00),(9,'Espanha','2026-06-01','2026-06-10',16,'Tempo de Viver',16200.00),(10,'Suíça','2026-12-05','2026-12-13',0,'Essência Alpina',22500.00),(11,'Inglaterra','2020-12-17','2020-12-20',5,'Recanto Inglês',20000.00);
/*!40000 ALTER TABLE `pacote` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `reserva`
--

DROP TABLE IF EXISTS `reserva`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `reserva` (
  `id_reserva` int NOT NULL AUTO_INCREMENT,
  `dt_reserva` date NOT NULL,
  `status_` varchar(60) NOT NULL,
  `id_pacote` int DEFAULT NULL,
  `id_pg` int DEFAULT NULL,
  `id_cliente` int DEFAULT NULL,
  PRIMARY KEY (`id_reserva`),
  KEY `id_pacote` (`id_pacote`),
  KEY `id_pg` (`id_pg`),
  KEY `id_cliente` (`id_cliente`),
  CONSTRAINT `reserva_ibfk_1` FOREIGN KEY (`id_pacote`) REFERENCES `pacote` (`id_pacote`),
  CONSTRAINT `reserva_ibfk_2` FOREIGN KEY (`id_pg`) REFERENCES `gerenciamento_pg` (`id_pg`),
  CONSTRAINT `reserva_ibfk_3` FOREIGN KEY (`id_cliente`) REFERENCES `cliente` (`id_cliente`)
) ENGINE=InnoDB AUTO_INCREMENT=19 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `reserva`
--

LOCK TABLES `reserva` WRITE;
/*!40000 ALTER TABLE `reserva` DISABLE KEYS */;
INSERT INTO `reserva` VALUES (1,'2026-04-01','pendente',6,11,11),(2,'2026-04-02','confirmada',1,12,26),(3,'2026-04-03','cancelada',8,13,27),(4,'2026-04-04','confirmada',7,14,12),(5,'2026-04-05','pendente',9,15,13),(6,'2026-04-06','confirmada',10,16,14),(7,'2026-04-07','cancelada',1,6,6),(8,'2026-04-08','pendente',1,1,1),(9,'2026-04-09','confirmada',NULL,NULL,NULL),(10,'2026-04-10','pendente',NULL,NULL,NULL);
/*!40000 ALTER TABLE `reserva` ENABLE KEYS */;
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
/*!50003 CREATE*/ /*!50017 DEFINER=`TH`@`localhost`*/ /*!50003 TRIGGER `tr_validar_viagem_futura` BEFORE INSERT ON `reserva` FOR EACH ROW begin
    declare data_inicio_viagem date;
    select dt_inicio into data_inicio_viagem
    from pacote
    where id_pacote = new.id_pacote;
    if data_inicio_viagem <= curdate() then
        signal sqlstate '45000'
        set message_text = 'erro: não é possível reservar um pacote que já iniciou ou expirou.';
    end if;
    if new.dt_reserva < curdate() then
        signal sqlstate '45000'
        set message_text = 'erro: a data do registro da reserva não pode ser no passado.';
    end if;
end */;;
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
/*!50003 CREATE*/ /*!50017 DEFINER=`TH`@`localhost`*/ /*!50003 TRIGGER `validar_pagamento_cliente` BEFORE INSERT ON `reserva` FOR EACH ROW begin
    declare cliente_pagamento int;
    if new.id_pg is null then
        signal sqlstate '45000'
        set message_text = 'erro: não é permitido criar reserva sem um id de pagamento.';
    end if;
    select id_cliente into cliente_pagamento 
    from gerenciamento_pg 
    where id_pg = new.id_pg;
    if cliente_pagamento <> new.id_cliente then
        signal sqlstate '45000'
        set message_text = 'erro: o pagamento informado não pertence ao cliente da reserva.';
    end if;
end */;;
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
/*!50003 CREATE*/ /*!50017 DEFINER=`TH`@`localhost`*/ /*!50003 TRIGGER `valida_vagas_reserva` BEFORE INSERT ON `reserva` FOR EACH ROW begin
    declare total_reservas int;
    declare limite_vagas int;
    select vagas into limite_vagas 
    from pacote 
    where id_pacote = new.id_pacote;
    select count(*) into total_reservas 
    from Reserva 
    where id_pacote = new.id_pacote;
    if total_reservas >= limite_vagas then
        signal sqlstate '45000' 
        set message_text = 'Erro: Limite de vagas para este pacote esgotado!';
    end if;
end */;;
DELIMITER ;
/*!50003 SET sql_mode              = @saved_sql_mode */ ;
/*!50003 SET character_set_client  = @saved_cs_client */ ;
/*!50003 SET character_set_results = @saved_cs_results */ ;
/*!50003 SET collation_connection  = @saved_col_connection */ ;

--
-- Temporary view structure for view `resumo_financeiro_pacote`
--

DROP TABLE IF EXISTS `resumo_financeiro_pacote`;
/*!50001 DROP VIEW IF EXISTS `resumo_financeiro_pacote`*/;
SET @saved_cs_client     = @@character_set_client;
/*!50503 SET character_set_client = utf8mb4 */;
/*!50001 CREATE VIEW `resumo_financeiro_pacote` AS SELECT 
 1 AS `id_pacote`,
 1 AS `nome_pacote`,
 1 AS `destino`,
 1 AS `vagas_totais`,
 1 AS `vagas_ocupadas`,
 1 AS `vagas_disponiveis`,
 1 AS `total_arrecadado`,
 1 AS `status_vagas`*/;
SET character_set_client = @saved_cs_client;

--
-- Final view structure for view `resumo_financeiro_pacote`
--

/*!50001 DROP VIEW IF EXISTS `resumo_financeiro_pacote`*/;
/*!50001 SET @saved_cs_client          = @@character_set_client */;
/*!50001 SET @saved_cs_results         = @@character_set_results */;
/*!50001 SET @saved_col_connection     = @@collation_connection */;
/*!50001 SET character_set_client      = utf8mb4 */;
/*!50001 SET character_set_results     = utf8mb4 */;
/*!50001 SET collation_connection      = utf8mb4_0900_ai_ci */;
/*!50001 CREATE ALGORITHM=UNDEFINED */
/*!50013 DEFINER=`TH`@`localhost` SQL SECURITY DEFINER */
/*!50001 VIEW `resumo_financeiro_pacote` AS select `p`.`id_pacote` AS `id_pacote`,`p`.`nome_pacote` AS `nome_pacote`,`p`.`destino` AS `destino`,`p`.`vagas` AS `vagas_totais`,count(`r`.`id_reserva`) AS `vagas_ocupadas`,(`p`.`vagas` - count(`r`.`id_reserva`)) AS `vagas_disponiveis`,coalesce(sum(`g`.`valor`),0) AS `total_arrecadado`,(case when (count(`r`.`id_reserva`) >= `p`.`vagas`) then 'esgotado' else 'disponível' end) AS `status_vagas` from ((`pacote` `p` left join `reserva` `r` on((`p`.`id_pacote` = `r`.`id_pacote`))) left join `gerenciamento_pg` `g` on((`p`.`id_pacote` = `g`.`id_pacote`))) group by `p`.`id_pacote` */;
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

-- Dump completed on 2026-04-14 19:32:14
