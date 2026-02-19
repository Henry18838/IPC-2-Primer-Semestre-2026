-- ======================================================
-- BASE DE DATOS: TechSupply
-- Sistema de Control de Inventario y Ventas
-- ======================================================

-- 1. CREAR BASE DE DATOS
CREATE DATABASE TechSupply_DB;
USE TechSupply_DB;

-- ======================================================
-- 2. TABLA: SUCURSALES
-- ======================================================
CREATE TABLE sucursales (
    id_sucursal INT PRIMARY KEY AUTO_INCREMENT,
    ubicacion VARCHAR(100) NOT NULL
);

-- ======================================================
-- 3. TABLA: PROVEEDORES
-- ======================================================
CREATE TABLE proveedores (
    id_proveedor INT PRIMARY KEY AUTO_INCREMENT,
    nombre VARCHAR(100) NOT NULL,
    direccion VARCHAR(150),
    contacto_principal VARCHAR(100)
);

-- ======================================================
-- 4. TABLA: CLIENTES
-- ======================================================
CREATE TABLE clientes (
    id_cliente INT PRIMARY KEY AUTO_INCREMENT,
    nombre VARCHAR(100) NOT NULL,
    direccion VARCHAR(150),
    tipo_cliente ENUM('individual', 'corporativo') NOT NULL
);

-- ======================================================
-- 5. TABLA: EMPLEADOS
-- Cada empleado pertenece a una sucursal
-- ======================================================
CREATE TABLE empleados (
    id_empleado INT PRIMARY KEY AUTO_INCREMENT,
    nombre VARCHAR(100) NOT NULL,
    cargo VARCHAR(50),
    id_sucursal INT,
    FOREIGN KEY (id_sucursal) REFERENCES sucursales(id_sucursal)
);

-- ======================================================
-- 6. TABLA: PRODUCTOS
-- ======================================================
CREATE TABLE productos (
    codigo_producto INT PRIMARY KEY AUTO_INCREMENT,
    nombre VARCHAR(100) NOT NULL,
    descripcion TEXT,
    precio_unitario DECIMAL(10,2) NOT NULL,
    stock INT NOT NULL DEFAULT 0
);

-- ======================================================
-- 7. RELACIÓN: PROVEEDORES - PRODUCTOS (Muchos a Muchos)
-- Un proveedor puede suministrar varios productos
-- Un producto puede ser suministrado por varios proveedores
-- ======================================================
CREATE TABLE proveedor_productos (
    id_proveedor INT,
    codigo_producto INT,
    PRIMARY KEY (id_proveedor, codigo_producto),
    FOREIGN KEY (id_proveedor) REFERENCES proveedores(id_proveedor),
    FOREIGN KEY (codigo_producto) REFERENCES productos(codigo_producto)
);

-- ======================================================
-- 8. TABLA: PEDIDOS
-- Cada pedido pertenece a un cliente y es gestionado por un empleado
-- ======================================================
CREATE TABLE pedidos (
    numero_pedido INT PRIMARY KEY AUTO_INCREMENT,
    fecha_compra DATE NOT NULL,
    id_cliente INT,
    id_empleado INT,
    FOREIGN KEY (id_cliente) REFERENCES clientes(id_cliente),
    FOREIGN KEY (id_empleado) REFERENCES empleados(id_empleado)
);

-- ======================================================
-- 9. TABLA: DETALLE PEDIDOS (Muchos a Muchos)
-- Un pedido puede tener varios productos
-- Un producto puede estar en varios pedidos
-- ======================================================
CREATE TABLE detalle_pedidos (
    numero_pedido INT,
    codigo_producto INT,
    cantidad INT NOT NULL,
    PRIMARY KEY (numero_pedido, codigo_producto),
    FOREIGN KEY (numero_pedido) REFERENCES pedidos(numero_pedido),
    FOREIGN KEY (codigo_producto) REFERENCES productos(codigo_producto)
);

-- ======================================================
-- 10. TABLA: FACTURAS
-- Cada pedido genera una factura única
-- ======================================================
CREATE TABLE facturas (
    numero_factura INT PRIMARY KEY AUTO_INCREMENT,
    fecha_emision DATE NOT NULL,
    monto_total DECIMAL(10,2) NOT NULL,
    estado_pago ENUM('pendiente', 'pagado') DEFAULT 'pendiente',
    numero_pedido INT UNIQUE,
    id_cliente INT,
    FOREIGN KEY (numero_pedido) REFERENCES pedidos(numero_pedido),
    FOREIGN KEY (id_cliente) REFERENCES clientes(id_cliente)
);

-- ======================================================
-- INSERTS DE PRUEBA (Para que puedas hacer capturas)
-- ======================================================

-- SUCURSALES
INSERT INTO sucursales (ubicacion)
VALUES
('Sucursal Central - Zona 10'),
('Sucursal Norte - Zona 5');

-- PROVEEDORES
INSERT INTO proveedores (nombre, direccion, contacto_principal)
VALUES
('ProveedorTech', 'Zona 10 Guatemala', 'Carlos Pérez'),
('Distribuciones Global', 'Zona 1 Guatemala', 'Ana López');

-- CLIENTES
INSERT INTO clientes (nombre, direccion, tipo_cliente)
VALUES
('Juan Gómez', 'Mixco', 'individual'),
('Empresa ABC', 'Zona 9', 'corporativo');

-- EMPLEADOS
INSERT INTO empleados (nombre, cargo, id_sucursal)
VALUES
('María López', 'Vendedora', 1),
('Pedro Ruiz', 'Supervisor', 2);

-- PRODUCTOS
INSERT INTO productos (nombre, descripcion, precio_unitario, stock)
VALUES
('Laptop Dell', 'Laptop empresarial', 8500.00, 10),
('Mouse Logitech', 'Mouse inalámbrico', 250.00, 50),
('Monitor Samsung', 'Monitor 24 pulgadas', 1200.00, 20);

-- RELACIÓN PROVEEDOR - PRODUCTOS
INSERT INTO proveedor_productos VALUES
(1,1),
(1,2),
(2,3);

-- PEDIDOS
INSERT INTO pedidos (fecha_compra, id_cliente, id_empleado)
VALUES
('2026-02-18', 1, 1),
('2026-02-18', 2, 2);

-- DETALLE PEDIDOS
INSERT INTO detalle_pedidos VALUES
(1,1,1),
(1,2,2),
(2,3,5);

-- FACTURAS
INSERT INTO facturas (fecha_emision, monto_total, estado_pago, numero_pedido, id_cliente)
VALUES
('2026-02-18', 9000.00, 'pagado', 1, 1),
('2026-02-18', 6000.00, 'pendiente', 2, 2);

SHOW TABLES;


-- ======================================================
-- FIN DEL SCRIPT
-- ======================================================
