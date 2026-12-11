-- phpMyAdmin SQL Dump
-- version 5.2.1
-- https://www.phpmyadmin.net/
--
-- Servidor: localhost
-- Temps de generació: 10-12-2026 a les 19:19:26
-- Versió del servidor: 10.4.32-MariaDB
-- Versió de PHP: 8.2.12

SET SQL_MODE = "NO_AUTO_VALUE_ON_ZERO";
START TRANSACTION;
SET time_zone = "+00:00";


/*!40101 SET @OLD_CHARACTER_SET_CLIENT=@@CHARACTER_SET_CLIENT */;
/*!40101 SET @OLD_CHARACTER_SET_RESULTS=@@CHARACTER_SET_RESULTS */;
/*!40101 SET @OLD_COLLATION_CONNECTION=@@COLLATION_CONNECTION */;
/*!40101 SET NAMES utf8mb4 */;

--
-- Base de dades: `seguridad_db`
--

-- --------------------------------------------------------

--
-- Estructura de la taula `Ataque_Log`
--

CREATE TABLE `Ataque_Log` (
  `id_ataque` int(11) NOT NULL,
  `tipo_ransomware` varchar(100) NOT NULL,
  `fecha_hora` datetime NOT NULL DEFAULT current_timestamp(),
  `ruta_archivo` varchar(255) DEFAULT NULL,
  `corte_conexion` varchar(100) DEFAULT NULL,
  `dni` varchar(20) NOT NULL,
  `leido` tinyint(1) NOT NULL DEFAULT 0
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- --------------------------------------------------------

--
-- Estructura de la taula `Cliente`
--

CREATE TABLE `Cliente` (
  `dni` varchar(20) NOT NULL,
  `nombre` varchar(100) NOT NULL,
  `email` varchar(120) NOT NULL,
  `password` varchar(255) NOT NULL,
  `foto_perfil` varchar(255) DEFAULT NULL,
  `rol` varchar(20) NOT NULL DEFAULT 'cliente'
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Bolcament de dades per a la taula `Cliente`
--

INSERT INTO `Cliente` (`dni`, `nombre`, `email`, `password`, `foto_perfil`, `rol`) VALUES
('0934123A', 'Kevin Martines', 'kevinm4t@gmail.com', '$2y$10$Mw2qgTOPXSlSdLfuI6IvGuqfX15tuDnIk0Qzbu40J8xxTLKJu921q', NULL, 'cliente'),
('0934123B', 'Mario Luigi', 'mario@gmail.com', '$2y$10$lBYdum5R04FA3J0SEAhoD.T/aXusNlbR0XmhksBnUAwhPyjS.uQJO', 'uploads/perfiles/perfil_0934123B_1796056127.webp', 'cliente'),
('123456789K', 'Conguito Supremo', 'cayan72737@dvdee.com', '$2y$10$gIQ4JmdehQumvtRUlNOHf.ah7s94JtcqErbb2vmFYz8G31hNIQ6Me', 'uploads/perfiles/perfil_123456789K_1795532942.png', 'cliente'),
('7548231C', 'Administrador', 'administrador@tpearls.com', '$2y$10$cUJ1KpOMgvo0PSj.CIBU2uy.7dVrQL2RLaRdwH2zoTqlfTEmyHX/G', NULL, 'admin'),
('9874243B', 'Jk', 'jk@gmail.com', '$2y$10$TACdyJKRIpJezjrheBix.uzBMyMOyQjVDnkRaKbGYOEyDwCuZGY62', NULL, 'cliente');

-- --------------------------------------------------------

--
-- Estructura de la taula `Dispositivo`
--

CREATE TABLE `Dispositivo` (
  `id_dispositivo` int(11) NOT NULL,
  `dni` varchar(20) NOT NULL,
  `nombre_equipo` varchar(100) NOT NULL,
  `sistema_operativo` varchar(60) NOT NULL DEFAULT 'Windows 11',
  `inicio_sesion` datetime NOT NULL DEFAULT current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- --------------------------------------------------------

--
-- Estructura de la taula `Firewall`
--

CREATE TABLE `Firewall` (
  `corte_conexion` varchar(100) NOT NULL,
  `estado` varchar(30) NOT NULL DEFAULT 'Activo'
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- --------------------------------------------------------

--
-- Estructura de la taula `Honeypot`
--

CREATE TABLE `Honeypot` (
  `ruta_archivo` varchar(255) NOT NULL,
  `id_dispositivo` int(11) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- --------------------------------------------------------

--
-- Estructura de la taula `Notificacion`
--

CREATE TABLE `Notificacion` (
  `id_notificacion` int(11) NOT NULL,
  `dni` varchar(20) NOT NULL,
  `mensaje` varchar(255) NOT NULL,
  `leida` tinyint(1) NOT NULL DEFAULT 0,
  `fecha` datetime NOT NULL DEFAULT current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Bolcament de dades per a la taula `Notificacion`
--

INSERT INTO `Notificacion` (`id_notificacion`, `dni`, `mensaje`, `leida`, `fecha`) VALUES
(2, '123456789K', 'Foto de perfil actualizada correctamente.', 1, '2026-11-24 16:09:02'),
(4, '123456789K', 'Pago realizado con tarjeta **** 0000. Plan Empresa activado correctamente.', 1, '2026-11-24 16:10:18'),
(5, '0934123B', 'Cuenta creada correctamente.', 1, '2026-11-30 17:14:37'),
(6, '0934123B', 'Sesión iniciada correctamente.', 1, '2026-11-30 17:27:38'),
(7, '0934123B', 'Foto de perfil actualizada correctamente.', 1, '2026-11-30 17:28:30'),
(8, '0934123B', 'Foto de perfil actualizada correctamente.', 1, '2026-11-30 17:28:35'),
(9, '0934123B', 'Foto de perfil actualizada correctamente.', 1, '2026-11-30 17:28:47'),
(36, '9874243B', 'Sesión iniciada correctamente.', 1, '2026-12-10 19:00:28'),
(37, '7548231C', '[SOPORTE] Pinga (xonokec913@meetincome.com): Hola estoy muy triste', 1, '2026-12-10 19:01:08'),
(38, '7548231C', '[SOPORTE] Ana Badeia (anabadeia@waifubasics101.com): mi compañero de tpearl toma batidos de melatonina cada dia en horas lectivas', 1, '2026-12-10 19:01:46'),
(39, '9874243B', 'Tu consulta de soporte se ha enviado correctamente.', 0, '2026-12-10 19:01:46');

-- --------------------------------------------------------

--
-- Estructura de la taula `Pago`
--

CREATE TABLE `Pago` (
  `id_pago` int(11) NOT NULL,
  `dni` varchar(20) NOT NULL,
  `id_tarifa` int(11) NOT NULL,
  `titular` varchar(100) NOT NULL,
  `ultimos_digitos` varchar(4) NOT NULL,
  `importe` decimal(6,2) NOT NULL,
  `fecha_pago` datetime NOT NULL DEFAULT current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Bolcament de dades per a la taula `Pago`
--

INSERT INTO `Pago` (`id_pago`, `dni`, `id_tarifa`, `titular`, `ultimos_digitos`, `importe`, `fecha_pago`) VALUES
(1, '0934123A', 2, 'kevin', '1111', 19.99, '2026-11-23 17:59:38'),
(2, '666666666', 3, 'Juan Carlos Santana Diaz', '1999', 29.99, '2026-11-24 15:28:14'),
(3, '123456789K', 3, 'Titulo', '1111', 29.99, '2026-11-24 15:28:46'),
(4, '123456789K', 3, 'Conguito Supremo', '0000', 29.99, '2026-11-24 16:10:18'),
(5, '9874243B', 1, 'Johan Kensi', '5555', 9.99, '2026-12-03 19:12:37');

-- --------------------------------------------------------

--
-- Estructura de la taula `Soporte`
--

CREATE TABLE `Soporte` (
  `id_soporte` int(11) NOT NULL,
  `dni` varchar(20) DEFAULT NULL,
  `nombre` varchar(100) NOT NULL,
  `email` varchar(120) NOT NULL,
  `mensaje` text NOT NULL,
  `fecha` datetime NOT NULL DEFAULT current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Bolcament de dades per a la taula `Soporte`
--

INSERT INTO `Soporte` (`id_soporte`, `dni`, `nombre`, `email`, `mensaje`, `fecha`) VALUES
(1, NULL, 'Pinga', 'xonokec913@meetincome.com', 'Hola estoy muy triste', '2026-12-10 19:01:08'),
(2, '9874243B', 'Ana Badeia', 'anabadeia@waifubasics101.com', 'mi compañero de tpearl toma batidos de melatonina cada dia en horas lectivas', '2026-12-10 19:01:46');

-- --------------------------------------------------------

--
-- Estructura de la taula `Suscripcion`
--

CREATE TABLE `Suscripcion` (
  `id_suscripcion` int(11) NOT NULL,
  `dni` varchar(20) NOT NULL,
  `id_tarifa` int(11) NOT NULL,
  `estado` varchar(20) NOT NULL DEFAULT 'Activa',
  `fecha_inicio` datetime NOT NULL DEFAULT current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Bolcament de dades per a la taula `Suscripcion`
--

INSERT INTO `Suscripcion` (`id_suscripcion`, `dni`, `id_tarifa`, `estado`, `fecha_inicio`) VALUES
(4, '0934123A', 2, 'Activa', '2026-11-23 17:59:38'),
(7, '123456789K', 3, 'Activa', '2026-11-24 16:10:17');

-- --------------------------------------------------------

--
-- Estructura de la taula `Tarifa`
--

CREATE TABLE `Tarifa` (
  `id_tarifa` int(11) NOT NULL,
  `plan` varchar(50) NOT NULL,
  `precio` decimal(6,2) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Bolcament de dades per a la taula `Tarifa`
--

INSERT INTO `Tarifa` (`id_tarifa`, `plan`, `precio`) VALUES
(1, 'Básico', 9.99),
(2, 'Premium', 19.99),
(3, 'Empresa', 29.99);

--
-- Índexs per a les taules bolcades
--

--
-- Índexs per a la taula `Ataque_Log`
--
ALTER TABLE `Ataque_Log`
  ADD PRIMARY KEY (`id_ataque`),
  ADD KEY `ruta_archivo` (`ruta_archivo`),
  ADD KEY `corte_conexion` (`corte_conexion`),
  ADD KEY `dni` (`dni`);

--
-- Índexs per a la taula `Cliente`
--
ALTER TABLE `Cliente`
  ADD PRIMARY KEY (`dni`),
  ADD UNIQUE KEY `email` (`email`);

--
-- Índexs per a la taula `Dispositivo`
--
ALTER TABLE `Dispositivo`
  ADD PRIMARY KEY (`id_dispositivo`),
  ADD KEY `dni` (`dni`);

--
-- Índexs per a la taula `Firewall`
--
ALTER TABLE `Firewall`
  ADD PRIMARY KEY (`corte_conexion`);

--
-- Índexs per a la taula `Honeypot`
--
ALTER TABLE `Honeypot`
  ADD PRIMARY KEY (`ruta_archivo`),
  ADD KEY `id_dispositivo` (`id_dispositivo`);

--
-- Índexs per a la taula `Notificacion`
--
ALTER TABLE `Notificacion`
  ADD PRIMARY KEY (`id_notificacion`),
  ADD KEY `dni` (`dni`);

--
-- Índexs per a la taula `Pago`
--
ALTER TABLE `Pago`
  ADD PRIMARY KEY (`id_pago`);

--
-- Índexs per a la taula `Soporte`
--
ALTER TABLE `Soporte`
  ADD PRIMARY KEY (`id_soporte`);

--
-- Índexs per a la taula `Suscripcion`
--
ALTER TABLE `Suscripcion`
  ADD PRIMARY KEY (`id_suscripcion`),
  ADD UNIQUE KEY `dni` (`dni`),
  ADD KEY `id_tarifa` (`id_tarifa`);

--
-- Índexs per a la taula `Tarifa`
--
ALTER TABLE `Tarifa`
  ADD PRIMARY KEY (`id_tarifa`);

--
-- AUTO_INCREMENT per les taules bolcades
--

--
-- AUTO_INCREMENT per la taula `Ataque_Log`
--
ALTER TABLE `Ataque_Log`
  MODIFY `id_ataque` int(11) NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT per la taula `Dispositivo`
--
ALTER TABLE `Dispositivo`
  MODIFY `id_dispositivo` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=6;

--
-- AUTO_INCREMENT per la taula `Notificacion`
--
ALTER TABLE `Notificacion`
  MODIFY `id_notificacion` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=40;

--
-- AUTO_INCREMENT per la taula `Pago`
--
ALTER TABLE `Pago`
  MODIFY `id_pago` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=6;

--
-- AUTO_INCREMENT per la taula `Soporte`
--
ALTER TABLE `Soporte`
  MODIFY `id_soporte` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=3;

--
-- AUTO_INCREMENT per la taula `Suscripcion`
--
ALTER TABLE `Suscripcion`
  MODIFY `id_suscripcion` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=9;

--
-- Restriccions per a les taules bolcades
--

--
-- Restriccions per a la taula `Ataque_Log`
--
ALTER TABLE `Ataque_Log`
  ADD CONSTRAINT `Ataque_Log_ibfk_1` FOREIGN KEY (`ruta_archivo`) REFERENCES `Honeypot` (`ruta_archivo`) ON DELETE SET NULL,
  ADD CONSTRAINT `Ataque_Log_ibfk_2` FOREIGN KEY (`corte_conexion`) REFERENCES `Firewall` (`corte_conexion`) ON DELETE SET NULL,
  ADD CONSTRAINT `Ataque_Log_ibfk_3` FOREIGN KEY (`dni`) REFERENCES `Cliente` (`dni`) ON DELETE CASCADE;

--
-- Restriccions per a la taula `Dispositivo`
--
ALTER TABLE `Dispositivo`
  ADD CONSTRAINT `Dispositivo_ibfk_1` FOREIGN KEY (`dni`) REFERENCES `Cliente` (`dni`) ON DELETE CASCADE;

--
-- Restriccions per a la taula `Honeypot`
--
ALTER TABLE `Honeypot`
  ADD CONSTRAINT `Honeypot_ibfk_1` FOREIGN KEY (`id_dispositivo`) REFERENCES `Dispositivo` (`id_dispositivo`) ON DELETE CASCADE;

--
-- Restriccions per a la taula `Notificacion`
--
ALTER TABLE `Notificacion`
  ADD CONSTRAINT `Notificacion_ibfk_1` FOREIGN KEY (`dni`) REFERENCES `Cliente` (`dni`) ON DELETE CASCADE;

--
-- Restriccions per a la taula `Suscripcion`
--
ALTER TABLE `Suscripcion`
  ADD CONSTRAINT `Suscripcion_ibfk_1` FOREIGN KEY (`dni`) REFERENCES `Cliente` (`dni`) ON DELETE CASCADE,
  ADD CONSTRAINT `Suscripcion_ibfk_2` FOREIGN KEY (`id_tarifa`) REFERENCES `Tarifa` (`id_tarifa`);
COMMIT;

/*!40101 SET CHARACTER_SET_CLIENT=@OLD_CHARACTER_SET_CLIENT */;
/*!40101 SET CHARACTER_SET_RESULTS=@OLD_CHARACTER_SET_RESULTS */;
/*!40101 SET COLLATION_CONNECTION=@OLD_COLLATION_CONNECTION */;
