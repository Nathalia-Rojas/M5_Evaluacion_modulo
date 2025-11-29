CREATE DATABASE GestionInventario;
USE GestionInventario;              

-- 1. Tabla PROVEEDORES
CREATE TABLE Proveedores (
    id_proveedor INT AUTO_INCREMENT PRIMARY KEY,
    nombre VARCHAR(100) NOT NULL,
    direccion VARCHAR(255),
    telefono VARCHAR(20),
    email VARCHAR(100) UNIQUE -- Restricción: No emails repetidos
);

-- 2. Tabla PRODUCTOS
CREATE TABLE Productos (
    id_producto INT AUTO_INCREMENT PRIMARY KEY,
    nombre VARCHAR(100) NOT NULL,
    descripcion TEXT,
    precio DECIMAL(10, 2) NOT NULL,
    cantidad_inventario INT NOT NULL DEFAULT 0,
    -- Restricciones de validación (CHECK)
    CONSTRAINT chk_precio CHECK (precio > 0),
    CONSTRAINT chk_cantidad CHECK (cantidad_inventario >= 0)
);

-- 3. Tabla TRANSACCIONES
CREATE TABLE Transacciones (
    id_transaccion INT AUTO_INCREMENT PRIMARY KEY,
    tipo ENUM('compra', 'venta') NOT NULL, 
    fecha DATETIME DEFAULT CURRENT_TIMESTAMP,
    cantidad INT NOT NULL,
    id_producto INT NOT NULL,
    id_proveedor INT,
    
    CONSTRAINT chk_transaccion_cant CHECK (cantidad > 0),
   
    CONSTRAINT fk_producto FOREIGN KEY (id_producto) 
        REFERENCES Productos(id_producto) ON DELETE RESTRICT,
    CONSTRAINT fk_proveedor FOREIGN KEY (id_proveedor) 
        REFERENCES Proveedores(id_proveedor)
);

-- Insertar Proveedores
INSERT INTO Proveedores (nombre, direccion, telefono, email) VALUES 
('TechGlobal S.A.', 'Av. Siempre Viva 123', '555-0199', 'contacto@techglobal.com'),
('Importadora Sol', 'Calle Luna 45', '555-0200', 'ventas@imposol.com');

-- Insertar Productos
INSERT INTO Productos (nombre, descripcion, precio, cantidad_inventario) VALUES 
('Laptop Gamer', 'Laptop 16GB RAM RTX 3060', 1200.00, 10),
('Mouse Óptico', 'Mouse inalámbrico negro', 25.50, 50),
('Teclado Mecánico', 'Teclado RGB switch azul', 80.00, 20);

-- Insertar Transacciones Históricas
-- Compra de 5 Laptops al proveedor 1
INSERT INTO Transacciones (tipo, fecha, cantidad, id_producto, id_proveedor) 
VALUES ('compra', '2023-10-01 10:00:00', 5, 1, 1);

-- Venta de 2 Mouses (Proveedor NULL porque es venta a cliente final)
INSERT INTO Transacciones (tipo, fecha, cantidad, id_producto, id_proveedor) 
VALUES ('venta', '2023-10-05 14:30:00', 2, 2, NULL);

-- Iniciamos la transacción
START TRANSACTION;

-- Paso 1: Registrar la compra de 10 Teclados al Proveedor 2
INSERT INTO Transacciones (tipo, cantidad, id_producto, id_proveedor) 
VALUES ('compra', 10, 3, 2);

-- Paso 2: Actualizar el inventario (Sumar stock)
UPDATE Productos 
SET cantidad_inventario = cantidad_inventario + 10 
WHERE id_producto = 3;

-- Si no hay errores, guardamos los cambios
COMMIT;
-- Si hubiera un error (ej. disco lleno), usaríamos ROLLBACK;

SELECT nombre, cantidad_inventario 
FROM Productos 
WHERE cantidad_inventario > 0;

SELECT DISTINCT P.nombre 
FROM Proveedores P
JOIN Transacciones T ON P.id_proveedor = T.id_proveedor
WHERE T.id_producto = 1 AND T.tipo = 'compra';

-- Total unidades vendidas
SELECT SUM(cantidad) AS Total_Unidades_Vendidas 
FROM Transacciones 
WHERE tipo = 'venta';

-- Valor total invertido en compras (Cantidad * Precio actual del producto)
SELECT SUM(T.cantidad * P.precio) AS Total_Inversion_Compras
FROM Transacciones T
JOIN Productos P ON T.id_producto = P.id_producto
WHERE T.tipo = 'compra';

SELECT P.nombre, SUM(T.cantidad) as Total_Vendido
FROM Transacciones T
JOIN Productos P ON T.id_producto = P.id_producto
WHERE T.tipo = 'venta' 
AND T.fecha >= DATE_SUB(CURDATE(), INTERVAL 1 MONTH)
GROUP BY P.nombre;

SELECT nombre, descripcion 
FROM Productos 
WHERE id_producto NOT IN (
    SELECT DISTINCT id_producto 
    FROM Transacciones 
    WHERE tipo = 'venta' 
    AND fecha >= DATE_SUB(CURDATE(), INTERVAL 30 DAY)
);

SELECT P.nombre, MAX(T.fecha) as Ultimo_Movimiento
FROM Productos P
LEFT JOIN Transacciones T ON P.id_producto = T.id_producto
GROUP BY P.nombre;

