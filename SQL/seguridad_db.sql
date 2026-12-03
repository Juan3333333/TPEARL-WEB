-- MariaDB dump 10.19  Distrib 10.4.32-MariaDB, for Linux (x86_64)
--
-- Host: localhost    Database: seguridad_db
-- ------------------------------------------------------
-- Server version	10.4.32-MariaDB

/*!40101 SET @OLD_CHARACTER_SET_CLIENT=@@CHARACTER_SET_CLIENT */;
/*!40101 SET @OLD_CHARACTER_SET_RESULTS=@@CHARACTER_SET_RESULTS */;
/*!40101 SET @OLD_COLLATION_CONNECTION=@@COLLATION_CONNECTION */;
/*!40101 SET NAMES utf8mb4 */;
/*!40103 SET @OLD_TIME_ZONE=@@TIME_ZONE */;
/*!40103 SET TIME_ZONE='+00:00' */;
/*!40014 SET @OLD_UNIQUE_CHECKS=@@UNIQUE_CHECKS, UNIQUE_CHECKS=0 */;
/*!40014 SET @OLD_FOREIGN_KEY_CHECKS=@@FOREIGN_KEY_CHECKS, FOREIGN_KEY_CHECKS=0 */;
/*!40101 SET @OLD_SQL_MODE=@@SQL_MODE, SQL_MODE='NO_AUTO_VALUE_ON_ZERO' */;
/*!40111 SET @OLD_SQL_NOTES=@@SQL_NOTES, SQL_NOTES=0 */;

--
-- Table structure for table `Ataque_Log`
--

DROP TABLE IF EXISTS `Ataque_Log`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8 */;
CREATE TABLE `Ataque_Log` (
  `id_ataque` int(11) NOT NULL AUTO_INCREMENT,
  `tipo_ransomware` varchar(100) NOT NULL,
  `fecha_hora` datetime NOT NULL DEFAULT current_timestamp(),
  `ruta_archivo` varchar(255) DEFAULT NULL,
  `corte_conexion` varchar(100) DEFAULT NULL,
  `dni` varchar(20) NOT NULL,
  `leido` tinyint(1) NOT NULL DEFAULT 0,
  PRIMARY KEY (`id_ataque`),
  KEY `ruta_archivo` (`ruta_archivo`),
  KEY `corte_conexion` (`corte_conexion`),
  KEY `dni` (`dni`),
  CONSTRAINT `Ataque_Log_ibfk_1` FOREIGN KEY (`ruta_archivo`) REFERENCES `Honeypot` (`ruta_archivo`) ON DELETE SET NULL,
  CONSTRAINT `Ataque_Log_ibfk_2` FOREIGN KEY (`corte_conexion`) REFERENCES `Firewall` (`corte_conexion`) ON DELETE SET NULL,
  CONSTRAINT `Ataque_Log_ibfk_3` FOREIGN KEY (`dni`) REFERENCES `Cliente` (`dni`) ON DELETE CASCADE
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `Ataque_Log`
--

LOCK TABLES `Ataque_Log` WRITE;
/*!40000 ALTER TABLE `Ataque_Log` DISABLE KEYS */;
/*!40000 ALTER TABLE `Ataque_Log` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `Cliente`
--

DROP TABLE IF EXISTS `Cliente`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8 */;
CREATE TABLE `Cliente` (
  `dni` varchar(20) NOT NULL,
  `nombre` varchar(100) NOT NULL,
  `email` varchar(120) NOT NULL,
  `password` varchar(255) NOT NULL,
  `foto_perfil` varchar(255) DEFAULT NULL,
  `rol` varchar(20) NOT NULL DEFAULT 'cliente',
  PRIMARY KEY (`dni`),
  UNIQUE KEY `email` (`email`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `Cliente`
--

LOCK TABLES `Cliente` WRITE;
/*!40000 ALTER TABLE `Cliente` DISABLE KEYS */;
INSERT INTO `Cliente` VALUES ('0934123A','Kevin Martines','kevinm4t@gmail.com','$2y$10$Mw2qgTOPXSlSdLfuI6IvGuqfX15tuDnIk0Qzbu40J8xxTLKJu921q',NULL,'cliente'),('0934123B','Mario Luigi','mario@gmail.com','$2y$10$lBYdum5R04FA3J0SEAhoD.T/aXusNlbR0XmhksBnUAwhPyjS.uQJO','uploads/perfiles/perfil_0934123B_1796056127.webp','cliente'),('123456789K','Conguito Supremo','cayan72737@dvdee.com','$2y$10$gIQ4JmdehQumvtRUlNOHf.ah7s94JtcqErbb2vmFYz8G31hNIQ6Me','uploads/perfiles/perfil_123456789K_1795532942.png','cliente'),('7548231C','Administrador','administrador@tpearls.com','$2y$10$cUJ1KpOMgvo0PSj.CIBU2uy.7dVrQL2RLaRdwH2zoTqlfTEmyHX/G',NULL,'admin'),('9874243B','Jk','jk@gmail.com','$2y$10$TACdyJKRIpJezjrheBix.uzBMyMOyQjVDnkRaKbGYOEyDwCuZGY62',NULL,'cliente');
/*!40000 ALTER TABLE `Cliente` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `Dispositivo`
--

DROP TABLE IF EXISTS `Dispositivo`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8 */;
CREATE TABLE `Dispositivo` (
  `id_dispositivo` int(11) NOT NULL AUTO_INCREMENT,
  `dni` varchar(20) NOT NULL,
  `nombre_equipo` varchar(100) NOT NULL,
  `sistema_operativo` varchar(60) NOT NULL DEFAULT 'Windows 11',
  `inicio_sesion` datetime NOT NULL DEFAULT current_timestamp(),
  PRIMARY KEY (`id_dispositivo`),
  KEY `dni` (`dni`),
  CONSTRAINT `Dispositivo_ibfk_1` FOREIGN KEY (`dni`) REFERENCES `Cliente` (`dni`) ON DELETE CASCADE
) ENGINE=InnoDB AUTO_INCREMENT=6 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `Dispositivo`
--

LOCK TABLES `Dispositivo` WRITE;
/*!40000 ALTER TABLE `Dispositivo` DISABLE KEYS */;
/*!40000 ALTER TABLE `Dispositivo` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `Firewall`
--

DROP TABLE IF EXISTS `Firewall`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8 */;
CREATE TABLE `Firewall` (
  `corte_conexion` varchar(100) NOT NULL,
  `estado` varchar(30) NOT NULL DEFAULT 'Activo',
  PRIMARY KEY (`corte_conexion`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `Firewall`
--

LOCK TABLES `Firewall` WRITE;
/*!40000 ALTER TABLE `Firewall` DISABLE KEYS */;
/*!40000 ALTER TABLE `Firewall` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `Honeypot`
--

DROP TABLE IF EXISTS `Honeypot`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8 */;
CREATE TABLE `Honeypot` (
  `ruta_archivo` varchar(255) NOT NULL,
  `id_dispositivo` int(11) NOT NULL,
  PRIMARY KEY (`ruta_archivo`),
  KEY `id_dispositivo` (`id_dispositivo`),
  CONSTRAINT `Honeypot_ibfk_1` FOREIGN KEY (`id_dispositivo`) REFERENCES `Dispositivo` (`id_dispositivo`) ON DELETE CASCADE
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `Honeypot`
--

LOCK TABLES `Honeypot` WRITE;
/*!40000 ALTER TABLE `Honeypot` DISABLE KEYS */;
/*!40000 ALTER TABLE `Honeypot` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `Notificacion`
--

DROP TABLE IF EXISTS `Notificacion`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8 */;
CREATE TABLE `Notificacion` (
  `id_notificacion` int(11) NOT NULL AUTO_INCREMENT,
  `dni` varchar(20) NOT NULL,
  `mensaje` varchar(255) NOT NULL,
  `leida` tinyint(1) NOT NULL DEFAULT 0,
  `fecha` datetime NOT NULL DEFAULT current_timestamp(),
  PRIMARY KEY (`id_notificacion`),
  KEY `dni` (`dni`),
  CONSTRAINT `Notificacion_ibfk_1` FOREIGN KEY (`dni`) REFERENCES `Cliente` (`dni`) ON DELETE CASCADE
) ENGINE=InnoDB AUTO_INCREMENT=28 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `Notificacion`
--

LOCK TABLES `Notificacion` WRITE;
/*!40000 ALTER TABLE `Notificacion` DISABLE KEYS */;
INSERT INTO `Notificacion` VALUES (2,'123456789K','Foto de perfil actualizada correctamente.',1,'2026-11-24 16:09:02'),(4,'123456789K','Pago realizado con tarjeta **** 0000. Plan Empresa activado correctamente.',1,'2026-11-24 16:10:18'),(5,'0934123B','Cuenta creada correctamente.',1,'2026-11-30 17:14:37'),(6,'0934123B','Sesión iniciada correctamente.',1,'2026-11-30 17:27:38'),(7,'0934123B','Foto de perfil actualizada correctamente.',1,'2026-11-30 17:28:30'),(8,'0934123B','Foto de perfil actualizada correctamente.',1,'2026-11-30 17:28:35'),(9,'0934123B','Foto de perfil actualizada correctamente.',1,'2026-11-30 17:28:47'),(15,'9874243B','Sesión iniciada correctamente.',1,'2026-12-03 19:11:54'),(16,'9874243B','Pago realizado con tarjeta **** 5555. Plan Básico activado correctamente.',1,'2026-12-03 19:12:38'),(17,'9874243B','Sesión iniciada correctamente.',1,'2026-12-03 19:13:03'),(18,'7548231C','Sesión iniciada correctamente.',1,'2026-12-03 19:13:18'),(19,'9874243B','[ALERTA ADMIN] El 12 de agosto se te cobrara automaticamente el plan al que estas suscrito',1,'2026-12-03 19:14:02'),(20,'9874243B','Sesión iniciada correctamente.',1,'2026-12-03 19:14:33'),(21,'7548231C','Sesión iniciada correctamente.',0,'2026-12-03 19:17:55'),(22,'7548231C','Usuario 666666666 y registros asociados eliminados.',0,'2026-12-03 19:18:14'),(23,'9874243B','Sesión iniciada correctamente.',1,'2026-12-03 19:18:33'),(24,'9874243B','[ALERTA ADMIN] Alerta de intruso sospechoso',1,'2026-12-03 19:19:23'),(25,'9874243B','Sesión iniciada correctamente.',1,'2026-12-03 19:21:23'),(26,'9874243B','Suscripción cancelada.',1,'2026-12-03 19:23:04'),(27,'7548231C','Sesión iniciada correctamente.',0,'2026-12-03 19:23:45');
/*!40000 ALTER TABLE `Notificacion` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `Pago`
--

DROP TABLE IF EXISTS `Pago`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8 */;
CREATE TABLE `Pago` (
  `id_pago` int(11) NOT NULL AUTO_INCREMENT,
  `dni` varchar(20) NOT NULL,
  `id_tarifa` int(11) NOT NULL,
  `titular` varchar(100) NOT NULL,
  `ultimos_digitos` varchar(4) NOT NULL,
  `importe` decimal(6,2) NOT NULL,
  `fecha_pago` datetime NOT NULL DEFAULT current_timestamp(),
  PRIMARY KEY (`id_pago`)
) ENGINE=InnoDB AUTO_INCREMENT=6 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `Pago`
--

LOCK TABLES `Pago` WRITE;
/*!40000 ALTER TABLE `Pago` DISABLE KEYS */;
INSERT INTO `Pago` VALUES (1,'0934123A',2,'kevin','1111',19.99,'2026-11-23 17:59:38'),(2,'666666666',3,'Juan Carlos Santana Diaz','1999',29.99,'2026-11-24 15:28:14'),(3,'123456789K',3,'Titulo','1111',29.99,'2026-11-24 15:28:46'),(4,'123456789K',3,'Conguito Supremo','0000',29.99,'2026-11-24 16:10:18'),(5,'9874243B',1,'Johan Kensi','5555',9.99,'2026-12-03 19:12:37');
/*!40000 ALTER TABLE `Pago` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `Suscripcion`
--

DROP TABLE IF EXISTS `Suscripcion`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8 */;
CREATE TABLE `Suscripcion` (
  `id_suscripcion` int(11) NOT NULL AUTO_INCREMENT,
  `dni` varchar(20) NOT NULL,
  `id_tarifa` int(11) NOT NULL,
  `estado` varchar(20) NOT NULL DEFAULT 'Activa',
  `fecha_inicio` datetime NOT NULL DEFAULT current_timestamp(),
  PRIMARY KEY (`id_suscripcion`),
  UNIQUE KEY `dni` (`dni`),
  KEY `id_tarifa` (`id_tarifa`),
  CONSTRAINT `Suscripcion_ibfk_1` FOREIGN KEY (`dni`) REFERENCES `Cliente` (`dni`) ON DELETE CASCADE,
  CONSTRAINT `Suscripcion_ibfk_2` FOREIGN KEY (`id_tarifa`) REFERENCES `Tarifa` (`id_tarifa`)
) ENGINE=InnoDB AUTO_INCREMENT=9 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `Suscripcion`
--

LOCK TABLES `Suscripcion` WRITE;
/*!40000 ALTER TABLE `Suscripcion` DISABLE KEYS */;
INSERT INTO `Suscripcion` VALUES (4,'0934123A',2,'Activa','2026-11-23 17:59:38'),(7,'123456789K',3,'Activa','2026-11-24 16:10:17');
/*!40000 ALTER TABLE `Suscripcion` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `Tarifa`
--

DROP TABLE IF EXISTS `Tarifa`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8 */;
CREATE TABLE `Tarifa` (
  `id_tarifa` int(11) NOT NULL,
  `plan` varchar(50) NOT NULL,
  `precio` decimal(6,2) NOT NULL,
  PRIMARY KEY (`id_tarifa`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `Tarifa`
--

LOCK TABLES `Tarifa` WRITE;
/*!40000 ALTER TABLE `Tarifa` DISABLE KEYS */;
INSERT INTO `Tarifa` VALUES (1,'Básico',9.99),(2,'Premium',19.99),(3,'Empresa',29.99);
/*!40000 ALTER TABLE `Tarifa` ENABLE KEYS */;
UNLOCK TABLES;
/*!40103 SET TIME_ZONE=@OLD_TIME_ZONE */;

/*!40101 SET SQL_MODE=@OLD_SQL_MODE */;
/*!40014 SET FOREIGN_KEY_CHECKS=@OLD_FOREIGN_KEY_CHECKS */;
/*!40014 SET UNIQUE_CHECKS=@OLD_UNIQUE_CHECKS */;
/*!40101 SET CHARACTER_SET_CLIENT=@OLD_CHARACTER_SET_CLIENT */;
/*!40101 SET CHARACTER_SET_RESULTS=@OLD_CHARACTER_SET_RESULTS */;
/*!40101 SET COLLATION_CONNECTION=@OLD_COLLATION_CONNECTION */;
/*!40111 SET SQL_NOTES=@OLD_SQL_NOTES */;

-- Dump completed on 2026-12-03 19:44:32
