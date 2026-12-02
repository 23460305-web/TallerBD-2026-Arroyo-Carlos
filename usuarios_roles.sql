-- ============================================================================
-- PROYECTO INTEGRADOR: Sistema de Control de Préstamos de Equipo Tecnológico
-- Script Administrativo de Seguridad: Roles, Usuarios y Privilegios
-- Base de Datos: db_inventario-03 (MariaDB 11.8)
-- Nota: Ejecutar con una cuenta con privilegios administrativos (GRANT / CREATE ROLE)
-- ============================================================================

USE `db_inventario-03`;

-- 1. Limpieza previa (si ya existían)
DROP USER IF EXISTS 'usr_app_inventario'@'localhost';
DROP USER IF EXISTS 'usr_app_inventario'@'%';
DROP USER IF EXISTS 'usr_consulta_inv'@'localhost';
DROP USER IF EXISTS 'usr_consulta_inv'@'%';

DROP ROLE IF EXISTS 'rol_admin_inventario';
DROP ROLE IF EXISTS 'rol_consulta_inventario';

-- ============================================================================
-- 2. CREACIÓN DE ROLES (Al menos 2 niveles de acceso)
-- ============================================================================

-- Rol 1: Administrador / Encargado del aplicativo web
-- Puede operar CRUD completo y ejecutar procedimientos/funciones almacenadas.
CREATE ROLE 'rol_admin_inventario';

GRANT SELECT, INSERT, UPDATE, DELETE
  ON `db_inventario-03`.*
  TO 'rol_admin_inventario';

GRANT EXECUTE
  ON PROCEDURE `db_inventario-03`.`sp_registrar_prestamo`
  TO 'rol_admin_inventario';

GRANT EXECUTE
  ON PROCEDURE `db_inventario-03`.`sp_registrar_devolucion`
  TO 'rol_admin_inventario';

GRANT EXECUTE
  ON FUNCTION `db_inventario-03`.`fn_equipos_activos_solicitante`
  TO 'rol_admin_inventario';

-- Rol 2: Consulta / Auditoría (Solo lectura)
-- Puede consultar tablas y usar la función de conteo, pero NO modificar ni borrar.
CREATE ROLE 'rol_consulta_inventario';

GRANT SELECT
  ON `db_inventario-03`.*
  TO 'rol_consulta_inventario';

GRANT EXECUTE
  ON FUNCTION `db_inventario-03`.`fn_equipos_activos_solicitante`
  TO 'rol_consulta_inventario';

-- ============================================================================
-- 3. CREACIÓN DE USUARIOS Y ASIGNACIÓN DE ROLES
-- (Se utilizan contraseñas de plantilla por seguridad del repositorio)
-- ============================================================================

-- Usuario operativo para la conexión del sistema PHP
CREATE USER 'usr_app_inventario'@'localhost' IDENTIFIED BY 'Cambiar_Password_App_2026!';
CREATE USER 'usr_app_inventario'@'%' IDENTIFIED BY 'Cambiar_Password_App_2026!';

GRANT 'rol_admin_inventario' TO 'usr_app_inventario'@'localhost';
GRANT 'rol_admin_inventario' TO 'usr_app_inventario'@'%';
SET DEFAULT ROLE 'rol_admin_inventario' FOR 'usr_app_inventario'@'localhost';
SET DEFAULT ROLE 'rol_admin_inventario' FOR 'usr_app_inventario'@'%';

-- Usuario de solo consulta para reportes o auditoría
CREATE USER 'usr_consulta_inv'@'localhost' IDENTIFIED BY 'Cambiar_Password_Consulta_2026!';
CREATE USER 'usr_consulta_inv'@'%' IDENTIFIED BY 'Cambiar_Password_Consulta_2026!';

GRANT 'rol_consulta_inventario' TO 'usr_consulta_inv'@'localhost';
GRANT 'rol_consulta_inventario' TO 'usr_consulta_inv'@'%';
SET DEFAULT ROLE 'rol_consulta_inventario' FOR 'usr_consulta_inv'@'localhost';
SET DEFAULT ROLE 'rol_consulta_inventario' FOR 'usr_consulta_inv'@'%';

FLUSH PRIVILEGES;

-- Verificación de privilegios asignados
SHOW GRANTS FOR 'rol_admin_inventario';
SHOW GRANTS FOR 'rol_consulta_inventario';