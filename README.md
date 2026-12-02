Markdown
# Sistema de Control de Préstamos de Equipo Tecnológico

Proyecto integrador para la asignatura **Taller de Base de Datos**.  
**Alumno:** Carlos Daniel Arroyo Aldama  
**Motor de Base de Datos:** MariaDB 11.8.6 (InnoDB / UTF8MB4)  
**Backend y Frontend:** PHP 8.4 (PDO), HTML5, CSS3 y JavaScript  

---

## Descripción de la Aplicación

Sistema web diseñado para administrar y controlar el préstamo de equipo tecnológico dentro de un laboratorio o centro de cómputo. Permite llevar un registro actualizado del inventario disponible, gestionar los usuarios autorizados (administradores, encargados y solicitantes), registrar vales de préstamo mediante transacciones atómicas y documentar el estado físico de cada artículo tanto al entregarse como al devolverse.

---

## Contenido del Repositorio

* **`index.php`**: Panel principal (Dashboard) con indicadores en tiempo real y movimientos recientes.
* **`equipos.php`**: Módulo CRUD para la gestión del inventario de equipos tecnológicos.
* **`solicitantes.php`**: Módulo CRUD para la administración de usuarios, encargados y solicitantes.
* **`prestamos.php`**: Registro de vales de préstamo y control de devoluciones mediante procedimientos almacenados y transacciones PDO.
* **`consultas.php`**: Reportes dinámicos, filtros y consultas multitabla (`JOIN`).
* **`login.php` / `logout.php`**: Control de inicio y cierre de sesión con verificación segura de contraseñas (`password_verify`).
* **`config/conexion.php`**: Plantilla de configuración para la conexión PDO con MariaDB (`db_inventario-03`).
* **`includes/auth.php`**: Verificación de sesiones activas en las vistas protegidas.
* **`css/` y `js/`**: Hojas de estilo e interactividad de la interfaz web.
* **`base_datos.sql`**: Script completo de reconstrucción limpia (`DROP IF EXISTS`) con estructura DDL (3FN), datos iniciales de prueba, disparador (`trg_validar_y_prestar_equipo`), función almacenada (`fn_equipos_activos_solicitante`), procedimientos transaccionales (`sp_registrar_prestamo` y `sp_registrar_devolucion`) y consultas `JOIN`.
* **`usuarios_roles.sql`**: Script administrativo de seguridad con creación de roles (`rol_admin_inventario` y `rol_consulta_inventario`), usuarios y asignación de privilegios mínimos.
* **`Manual_Instalacion.pdf`**: Guía detallada de requisitos, despliegue en servidor Debian/Apache, configuración y operación del sistema.
* **`README.md`**: Documentación general del proyecto y descripción del modelo de datos.

---

## Modelo de Datos (3.ª Forma Normal)

La base de datos (`db_inventario-03`) está estructurada en 5 tablas relacionales bajo el motor **InnoDB**:

1. **`usuarios`**: Almacena los datos de las personas que interactúan con el sistema (alumnos, docentes, encargados y administradores), incluyendo su número de control, correo institucional, contraseña encriptada (`password_hash`) y rol.
2. **`categorias`**: Clasifica los equipos tecnológicos por tipo (Computadoras Portátiles, Proyectores, Equipos de Red, Kits de Electrónica, Adaptadores y Accesorios) para mantener ordenado el catálogo.
3. **`equipos`**: Registra cada dispositivo físico del inventario con su código interno, marca, modelo, número de serie y estado operativo (`disponible`, `prestado`, `mantenimiento`, `baja`).
4. **`prestamos`**: Representa el encabezado o vale de cada operación de préstamo, vinculando al solicitante y al encargado que autoriza la salida, junto con las fechas de préstamo, devolución estimada, devolución real y estatus (`activo`, `devuelto`, `atrasado`, `cancelado`).
5. **`detalle_prestamo`**: Tabla intermedia que desglosa los equipos incluidos en cada vale de préstamo y registra la condición física de entrega y devolución de cada dispositivo.

### Relaciones y Cardinalidades

* **`categorias` (1) ── (N) `equipos`**: Una categoría agrupa múltiples equipos, mientras que cada equipo pertenece a una sola categoría.
* **`usuarios` (1) ── (N) `prestamos`**: Un usuario puede realizar múltiples solicitudes de préstamo (`id_solicitante`) y un encargado puede autorizar múltiples préstamos (`id_encargado`).
* **`prestamos` (N) ── (M) `equipos`** *(resuelta mediante `detalle_prestamo`)*: Un mismo vale de préstamo puede incluir varios equipos simultáneamente, y un equipo puede ser prestado en distintas ocasiones a lo largo del tiempo.

---

## Instalación y Despliegue

1. **Base de datos**: Abrir HeidiSQL o la consola de MariaDB y ejecutar el script **`base_datos.sql`** para crear la base de datos `db_inventario-03`, sus 5 tablas InnoDB, datos de prueba y rutinas almacenadas. *(Opcional en entornos con privilegios `CREATE USER` / `GRANT`: ejecutar **`usuarios_roles.sql`** sustituyendo las contraseñas de plantilla).*
2. **Conexión PHP**: Editar el archivo **`config/conexion.php`** con las credenciales correspondientes de MariaDB (`$user` y `$pass`).
3. **Servidor Web**: Colocar los archivos del proyecto dentro del directorio raíz de Apache (por ejemplo, `/var/www
