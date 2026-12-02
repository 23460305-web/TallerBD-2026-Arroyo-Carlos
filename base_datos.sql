-- --------------------------------------------------------
-- Host:                         192.168.110.210
-- Versión del servidor:         11.8.6-MariaDB-0+deb13u1 from Debian-log - -- Please help get to 10k stars at https://github.com/MariaDB/Server
-- SO del servidor:              debian-linux-gnu
-- HeidiSQL Versión:             12.21.0.7344
-- --------------------------------------------------------

/*!40101 SET @OLD_CHARACTER_SET_CLIENT=@@CHARACTER_SET_CLIENT */;
/*!40101 SET NAMES utf8 */;
/*!50503 SET NAMES utf8mb4 */;
/*!40103 SET @OLD_TIME_ZONE=@@TIME_ZONE */;
/*!40103 SET TIME_ZONE='+00:00' */;
/*!40014 SET @OLD_FOREIGN_KEY_CHECKS=@@FOREIGN_KEY_CHECKS, FOREIGN_KEY_CHECKS=0 */;
/*!40101 SET @OLD_SQL_MODE=@@SQL_MODE, SQL_MODE='NO_AUTO_VALUE_ON_ZERO' */;
/*!40111 SET @OLD_SQL_NOTES=@@SQL_NOTES, SQL_NOTES=0 */;


-- Volcando estructura de base de datos para db_inventario-03
CREATE DATABASE IF NOT EXISTS `db_inventario-03` /*!40100 DEFAULT CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci */;
USE `db_inventario-03`;

-- Volcando estructura para tabla db_inventario-03.categorias
CREATE TABLE IF NOT EXISTS `categorias` (
  `id_categoria` int(11) NOT NULL AUTO_INCREMENT,
  `nombre` varchar(80) NOT NULL,
  `descripcion` varchar(255) DEFAULT NULL,
  PRIMARY KEY (`id_categoria`),
  UNIQUE KEY `uq_categorias_nombre` (`nombre`)
) ENGINE=InnoDB AUTO_INCREMENT=6 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- Volcando datos para la tabla db_inventario-03.categorias: ~5 rows (aproximadamente)
INSERT INTO `categorias` (`id_categoria`, `nombre`, `descripcion`) VALUES
	(1, 'Computadoras Portátiles', 'Laptops para prácticas, desarrollo y presentaciones'),
	(2, 'Proyectores', 'Proyectores multimedia HDMI/VGA para aulas y auditorios'),
	(3, 'Equipos de Red', 'Switches, routers, puntos de acceso y crimpeadoras'),
	(4, 'Kits de Electrónica', 'Placas Arduino, Raspberry Pi, sensores y protoboards'),
	(5, 'Adaptadores y Accesorios', 'Convertidores HDMI, cargadores y extensiones');

-- Volcando estructura para tabla db_inventario-03.detalle_prestamo
CREATE TABLE IF NOT EXISTS `detalle_prestamo` (
  `id_detalle` int(11) NOT NULL AUTO_INCREMENT,
  `id_prestamo` int(11) NOT NULL,
  `id_equipo` int(11) NOT NULL,
  `condicion_entrega` varchar(150) NOT NULL DEFAULT 'Buen estado',
  `condicion_devolucion` varchar(150) DEFAULT NULL,
  PRIMARY KEY (`id_detalle`),
  UNIQUE KEY `uq_detalle_prestamo_equipo` (`id_prestamo`,`id_equipo`),
  KEY `fk_detalle_equipo` (`id_equipo`),
  CONSTRAINT `fk_detalle_equipo` FOREIGN KEY (`id_equipo`) REFERENCES `equipos` (`id_equipo`) ON UPDATE CASCADE,
  CONSTRAINT `fk_detalle_prestamo` FOREIGN KEY (`id_prestamo`) REFERENCES `prestamos` (`id_prestamo`) ON DELETE CASCADE ON UPDATE CASCADE
) ENGINE=InnoDB AUTO_INCREMENT=4 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- Volcando datos para la tabla db_inventario-03.detalle_prestamo: ~3 rows (aproximadamente)
INSERT INTO `detalle_prestamo` (`id_detalle`, `id_prestamo`, `id_equipo`, `condicion_entrega`, `condicion_devolucion`) VALUES
	(1, 98, 2, 'Buen estado con cargador', 'Buen estado, sin daños'),
	(2, 101, 4, 'Buen estado con control y cable HDMI', NULL),
	(3, 104, 1, 'Buen estado con cargador 65W', 'Buen estado');

-- Volcando estructura para tabla db_inventario-03.equipos
CREATE TABLE IF NOT EXISTS `equipos` (
  `id_equipo` int(11) NOT NULL AUTO_INCREMENT,
  `id_categoria` int(11) NOT NULL,
  `codigo_inventario` varchar(50) NOT NULL,
  `nombre` varchar(100) NOT NULL,
  `marca` varchar(60) NOT NULL,
  `modelo` varchar(60) NOT NULL,
  `numero_serie` varchar(80) NOT NULL,
  `estado` enum('disponible','prestado','mantenimiento','baja') NOT NULL DEFAULT 'disponible',
  `observaciones` text DEFAULT NULL,
  `fecha_alta` timestamp NOT NULL DEFAULT current_timestamp(),
  PRIMARY KEY (`id_equipo`),
  UNIQUE KEY `uq_equipos_codigo_inventario` (`codigo_inventario`),
  UNIQUE KEY `uq_equipos_numero_serie` (`numero_serie`),
  KEY `fk_equipos_categoria` (`id_categoria`),
  CONSTRAINT `fk_equipos_categoria` FOREIGN KEY (`id_categoria`) REFERENCES `categorias` (`id_categoria`) ON UPDATE CASCADE
) ENGINE=InnoDB AUTO_INCREMENT=7 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- Volcando datos para la tabla db_inventario-03.equipos: ~6 rows (aproximadamente)
INSERT INTO `equipos` (`id_equipo`, `id_categoria`, `codigo_inventario`, `nombre`, `marca`, `modelo`, `numero_serie`, `estado`, `observaciones`, `fecha_alta`) VALUES
	(1, 1, 'INV-LAP-001', 'Laptop Dell Latitude 5430', 'Dell', 'Latitude 5430', 'DL5430-881', 'disponible', 'Incluye cargador original 65W y mochila', '2026-11-25 15:04:23'),
	(2, 1, 'INV-LAP-002', 'Laptop Dell Latitude 5430', 'Dell', 'Latitude 5430', 'DL5430-882', 'disponible', 'Lista para entrega inmediata', '2026-11-25 15:04:23'),
	(3, 1, 'INV-LAP-003', 'Laptop Lenovo ThinkPad T14', 'Lenovo', 'ThinkPad T14 Gen 3', 'PF3X992A', 'disponible', 'Con Windows 11 Pro y suite de desarrollo', '2026-11-25 15:04:23'),
	(4, 2, 'INV-PROY-003', 'Proyector Epson PowerLite X49', 'Epson', 'X49', 'EPX49-302', 'prestado', 'Incluye control remoto y cable HDMI de 3m', '2026-11-25 15:04:23'),
	(5, 3, 'INV-RED-004', 'Switch Cisco Catalyst 2960-X', 'Cisco', '2960-X', 'CSC2960-44', 'mantenimiento', 'Revisión de puerto consola en laboratorio', '2026-11-25 15:04:23'),
	(6, 4, 'INV-KIT-001', 'Kit Arduino Mega Completo', 'Arduino', 'Mega 2560 R3', 'ARD-9901', 'disponible', 'Caja plástica con 25 sensores y cables jumper', '2026-11-25 15:04:23');

-- Volcando estructura para función db_inventario-03.fn_equipos_activos_solicitante
DELIMITER //
CREATE FUNCTION `fn_equipos_activos_solicitante`(p_id_solicitante INT) RETURNS int(11)
    READS SQL DATA
    DETERMINISTIC
BEGIN
    DECLARE v_total INT DEFAULT 0;

    SELECT COUNT(dp.id_detalle) INTO v_total
    FROM `prestamos` p
    INNER JOIN `detalle_prestamo` dp ON p.id_prestamo = dp.id_prestamo
    WHERE p.id_solicitante = p_id_solicitante
      AND p.estado IN ('activo', 'atrasado');

    RETURN v_total;
END//
DELIMITER ;

-- Volcando estructura para tabla db_inventario-03.prestamos
CREATE TABLE IF NOT EXISTS `prestamos` (
  `id_prestamo` int(11) NOT NULL AUTO_INCREMENT,
  `id_solicitante` int(11) NOT NULL,
  `id_encargado` int(11) NOT NULL,
  `fecha_prestamo` datetime NOT NULL DEFAULT current_timestamp(),
  `fecha_devolucion_estimada` datetime NOT NULL,
  `fecha_devolucion_real` datetime DEFAULT NULL,
  `estado` enum('activo','devuelto','atrasado','cancelado') NOT NULL DEFAULT 'activo',
  `motivo_uso` varchar(255) DEFAULT NULL,
  PRIMARY KEY (`id_prestamo`),
  KEY `fk_prestamos_solicitante` (`id_solicitante`),
  KEY `fk_prestamos_encargado` (`id_encargado`),
  CONSTRAINT `fk_prestamos_encargado` FOREIGN KEY (`id_encargado`) REFERENCES `usuarios` (`id_usuario`) ON UPDATE CASCADE,
  CONSTRAINT `fk_prestamos_solicitante` FOREIGN KEY (`id_solicitante`) REFERENCES `usuarios` (`id_usuario`) ON UPDATE CASCADE
) ENGINE=InnoDB AUTO_INCREMENT=105 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- Volcando datos para la tabla db_inventario-03.prestamos: ~3 rows (aproximadamente)
INSERT INTO `prestamos` (`id_prestamo`, `id_solicitante`, `id_encargado`, `fecha_prestamo`, `fecha_devolucion_estimada`, `fecha_devolucion_real`, `estado`, `motivo_uso`) VALUES
	(98, 5, 2, '2026-11-10 08:30:00', '2026-11-10 15:00:00', '2026-11-10 14:45:00', 'devuelto', 'Práctica de redes locales Aula C2'),
	(101, 4, 1, '2026-11-20 10:00:00', '2026-11-22 14:00:00', NULL, 'atrasado', 'Exposición de proyecto en Sala Audiovisual'),
	(104, 3, 2, '2026-11-25 08:00:00', '2026-11-25 18:00:00', '2026-11-26 16:34:15', 'devuelto', 'Práctica Taller de Base de Datos Lab 1');

-- Volcando estructura para procedimiento db_inventario-03.sp_registrar_devolucion
DELIMITER //
CREATE PROCEDURE `sp_registrar_devolucion`(
    IN p_id_prestamo INT,
    IN p_condicion_devolucion VARCHAR(150),
    IN p_enviar_mantenimiento TINYINT(1)
)
BEGIN
    DECLARE v_estado_equipo VARCHAR(20);

    DECLARE EXIT HANDLER FOR SQLEXCEPTION
    BEGIN
        ROLLBACK;
        RESIGNAL;
    END;

    SET v_estado_equipo = IF(p_enviar_mantenimiento = 1, 'mantenimiento', 'disponible');

    START TRANSACTION;

        UPDATE `equipos` e
        INNER JOIN `detalle_prestamo` dp ON e.id_equipo = dp.id_equipo
        SET e.estado = v_estado_equipo
        WHERE dp.id_prestamo = p_id_prestamo;

        UPDATE `detalle_prestamo`
        SET `condicion_devolucion` = p_condicion_devolucion
        WHERE `id_prestamo` = p_id_prestamo;

        UPDATE `prestamos`
        SET `fecha_devolucion_real` = NOW(),
            `estado` = 'devuelto'
        WHERE `id_prestamo` = p_id_prestamo;

    COMMIT;
END//
DELIMITER ;

-- Volcando estructura para procedimiento db_inventario-03.sp_registrar_prestamo
DELIMITER //
CREATE PROCEDURE `sp_registrar_prestamo`(
    IN p_id_solicitante INT,
    IN p_id_encargado INT,
    IN p_id_equipo INT,
    IN p_fecha_estimada DATETIME,
    IN p_motivo_uso VARCHAR(255),
    IN p_condicion_entrega VARCHAR(150)
)
BEGIN
    DECLARE v_id_prestamo INT;

    DECLARE EXIT HANDLER FOR SQLEXCEPTION
    BEGIN
        ROLLBACK;
        RESIGNAL;
    END;

    START TRANSACTION;

        INSERT INTO `prestamos` (
            `id_solicitante`, `id_encargado`, `fecha_prestamo`,
            `fecha_devolucion_estimada`, `estado`, `motivo_uso`
        ) VALUES (
            p_id_solicitante, p_id_encargado, NOW(),
            p_fecha_estimada, 'activo', p_motivo_uso
        );

        SET v_id_prestamo = LAST_INSERT_ID();

        INSERT INTO `detalle_prestamo` (
            `id_prestamo`, `id_equipo`, `condicion_entrega`
        ) VALUES (
            v_id_prestamo, p_id_equipo, p_condicion_entrega
        );

    COMMIT;
END//
DELIMITER ;

-- Volcando estructura para tabla db_inventario-03.usuarios
CREATE TABLE IF NOT EXISTS `usuarios` (
  `id_usuario` int(11) NOT NULL AUTO_INCREMENT,
  `numero_control` varchar(20) NOT NULL,
  `nombre` varchar(100) NOT NULL,
  `apellidos` varchar(100) NOT NULL,
  `correo` varchar(120) NOT NULL,
  `password_hash` varchar(255) NOT NULL,
  `telefono` varchar(15) DEFAULT NULL,
  `rol` enum('administrador','encargado','solicitante') NOT NULL DEFAULT 'solicitante',
  `activo` tinyint(1) NOT NULL DEFAULT 1,
  `fecha_registro` timestamp NOT NULL DEFAULT current_timestamp(),
  PRIMARY KEY (`id_usuario`),
  UNIQUE KEY `uq_usuarios_numero_control` (`numero_control`),
  UNIQUE KEY `uq_usuarios_correo` (`correo`)
) ENGINE=InnoDB AUTO_INCREMENT=6 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- Volcando datos para la tabla db_inventario-03.usuarios: ~5 rows (aproximadamente)
INSERT INTO `usuarios` (`id_usuario`, `numero_control`, `nombre`, `apellidos`, `correo`, `password_hash`, `telefono`, `rol`, `activo`, `fecha_registro`) VALUES
	(1, 'EMP-001', 'Roberto', 'Gómez Díaz', 'roberto.gomez@institucion.edu.mx', '$2y$12$y67IPFKX.GyCm4b8tXkIx.An6vsZ1lCD.tQxgSUm0dretgRpUUpM2', '3121002233', 'administrador', 1, '2026-11-25 15:04:23'),
	(2, 'EMP-014', 'Mariana', 'Salgado Torres', 'mariana.salgado@institucion.edu.mx', '$2y$12$y67IPFKX.GyCm4b8tXkIx.An6vsZ1lCD.tQxgSUm0dretgRpUUpM2', '3121556677', 'encargado', 1, '2026-11-25 15:04:23'),
	(3, '20460115', 'Carlos', 'Méndez Ruiz', 'carlos.mendez@institucion.edu.mx', '$2y$12$y67IPFKX.GyCm4b8tXkIx.An6vsZ1lCD.tQxgSUm0dretgRpUUpM2', '3121998877', 'solicitante', 1, '2026-11-25 15:04:23'),
	(4, 'EMP-089', 'Ana', 'Morales Vega', 'ana.morales@institucion.edu.mx', '$2y$12$y67IPFKX.GyCm4b8tXkIx.An6vsZ1lCD.tQxgSUm0dretgRpUUpM2', '3121445566', 'solicitante', 1, '2026-11-25 15:04:23'),
	(5, '21460090', 'Luis', 'Herrera Campos', 'luis.herrera@institucion.edu.mx', '$2y$12$y67IPFKX.GyCm4b8tXkIx.An6vsZ1lCD.tQxgSUm0dretgRpUUpM2', '3121778899', 'solicitante', 1, '2026-11-25 15:04:23');

-- Volcando estructura para disparador db_inventario-03.trg_validar_y_prestar_equipo
SET @OLDTMP_SQL_MODE=@@SQL_MODE, SQL_MODE='NO_AUTO_VALUE_ON_ZERO';
DELIMITER //
CREATE TRIGGER `trg_validar_y_prestar_equipo`
BEFORE INSERT ON `detalle_prestamo`
FOR EACH ROW
BEGIN
    DECLARE v_estado VARCHAR(20);

    SELECT `estado` INTO v_estado
    FROM `equipos`
    WHERE `id_equipo` = NEW.id_equipo
    FOR UPDATE;

    IF v_estado IS NULL THEN
        SIGNAL SQLSTATE '45000'
            SET MESSAGE_TEXT = 'Error: El equipo especificado no existe en el inventario.';
    ELSEIF v_estado <> 'disponible' THEN
        SIGNAL SQLSTATE '45000'
            SET MESSAGE_TEXT = 'Operación bloqueada: El equipo ya está prestado, en mantenimiento o dado de baja.';
    ELSE
        UPDATE `equipos`
        SET `estado` = 'prestado'
        WHERE `id_equipo` = NEW.id_equipo;
    END IF;
END//
DELIMITER ;
SET SQL_MODE=@OLDTMP_SQL_MODE;

/*!40103 SET TIME_ZONE=IFNULL(@OLD_TIME_ZONE, 'system') */;
/*!40101 SET SQL_MODE=IFNULL(@OLD_SQL_MODE, '') */;
/*!40014 SET FOREIGN_KEY_CHECKS=IFNULL(@OLD_FOREIGN_KEY_CHECKS, 1) */;
/*!40101 SET CHARACTER_SET_CLIENT=@OLD_CHARACTER_SET_CLIENT */;
/*!40111 SET SQL_NOTES=IFNULL(@OLD_SQL_NOTES, 1) */;
