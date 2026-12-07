-- =====================================================
-- PARTE 1.1: CREACIÓN DE LA BASE DE DATOS Y TABLAS
-- Base de datos: tienda_DB (MySQL)
-- =====================================================

DROP DATABASE IF EXISTS tienda_DB;
CREATE DATABASE tienda_DB CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci;
USE tienda_DB;

-- 1. Tabla clientes
CREATE TABLE clientes (
    id_cliente INT AUTO_INCREMENT PRIMARY KEY,
    nombre     VARCHAR(50)  NOT NULL,
    apellido   VARCHAR(50)  NOT NULL,
    email      VARCHAR(100) NOT NULL UNIQUE,
    telefono   VARCHAR(20),
    ciudad     VARCHAR(50)
);

-- 2. Tabla productos
CREATE TABLE productos (
    id_producto INT AUTO_INCREMENT PRIMARY KEY,
    nombre      VARCHAR(100)  NOT NULL,
    categoria   VARCHAR(50),
    precio      DECIMAL(10,2) NOT NULL CHECK (precio >= 0),
    stock       INT           NOT NULL DEFAULT 0
);

-- 3. Tabla pedidos
CREATE TABLE pedidos (
    id_pedido  INT AUTO_INCREMENT PRIMARY KEY,
    id_cliente INT         NOT NULL,
    fecha      DATE        NOT NULL,
    estado     VARCHAR(20) NOT NULL DEFAULT 'Pendiente',
    FOREIGN KEY (id_cliente) REFERENCES clientes(id_cliente)
);

-- 4. Tabla detalles_pedidos
CREATE TABLE detalles_pedidos (
    id_detalle      INT AUTO_INCREMENT PRIMARY KEY,
    id_pedido       INT           NOT NULL,
    id_producto     INT           NOT NULL,
    cantidad        INT           NOT NULL CHECK (cantidad > 0),
    precio_unitario DECIMAL(10,2) NOT NULL,
    FOREIGN KEY (id_pedido)   REFERENCES pedidos(id_pedido),
    FOREIGN KEY (id_producto) REFERENCES productos(id_producto)
);
