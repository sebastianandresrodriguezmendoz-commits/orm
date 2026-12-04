-- Base de datos de la actividad (MySQL 8 / MariaDB).
-- Las tablas las crea automáticamente SQLAlchemy con db.create_all() al iniciar main.py;
-- el DDL se incluye solo como referencia del modelo físico.
CREATE DATABASE IF NOT EXISTS db_products CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci;
USE db_products;

CREATE TABLE `categorias` (
 `categoria_id` int(11) NOT NULL AUTO_INCREMENT,
 `categoria_nombre` varchar(50) NOT NULL,
 `descripcion` varchar(150) NOT NULL,
 PRIMARY KEY (`categoria_id`),
 UNIQUE KEY `categoria_nombre` (`categoria_nombre`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4;

CREATE TABLE `productos` (
 `producto_id` int(11) NOT NULL AUTO_INCREMENT,
 `nombre` varchar(150) NOT NULL,
 `descripcion` text DEFAULT NULL,
 `precio` decimal(10,2) DEFAULT NULL,
 `stock_min` int(11) NOT NULL,
 `fecha_registro` date NOT NULL,
 `disponible` tinyint(1) NOT NULL,
 `categoria_id` int(11) NOT NULL,
 PRIMARY KEY (`producto_id`),
 KEY `categoria_id` (`categoria_id`),
 CONSTRAINT `productos_ibfk_1` FOREIGN KEY (`categoria_id`) REFERENCES `categorias` (`categoria_id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4;

CREATE TABLE `entradas` (
 `entra_id` int(11) NOT NULL AUTO_INCREMENT,
 `entra_producto_id` int(11) NOT NULL,
 `entra_cantidad` int(11) NOT NULL,
 `entra_factura` varchar(100) NOT NULL,
 `entra_stand` varchar(50) NOT NULL,
 `entra_ubicacion` varchar(100) NOT NULL,
 `entra_fecha` date NOT NULL,
 PRIMARY KEY (`entra_id`),
 KEY `entra_producto_id` (`entra_producto_id`),
 CONSTRAINT `entradas_ibfk_1` FOREIGN KEY (`entra_producto_id`) REFERENCES `productos` (`producto_id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4;
