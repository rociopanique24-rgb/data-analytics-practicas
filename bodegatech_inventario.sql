-- BodegaTech — Script de inventario
-- Autor: Rocio Panique
-- Fecha: 04/12/2026

-- SECCIÓN DDL: crear la estructura del inventario
DROP TABLE IF EXISTS inventario;
GO

CREATE TABLE inventario (
    -- INT permite identificar cada producto con un número entero.
    id_producto INT PRIMARY KEY,
    -- VARCHAR guarda textos de longitud variable hasta el límite indicado.
    nombre_producto VARCHAR(100) NOT NULL,
    categoria VARCHAR(50) NOT NULL,
    -- DECIMAL mantiene el precio exacto en USD con dos decimales.
    precio_unitario DECIMAL(10,2) NOT NULL,
    stock_actual INT NOT NULL,
    stock_minimo INT NOT NULL,
    -- DATE guarda el día de ingreso sin la hora.
    fecha_ingreso DATE NOT NULL,
    -- BIT representa los dos estados: 1 disponible y 0 descontinuado.
    activo BIT NOT NULL
);

-- SECCIÓN DML: cargar los 10 productos iniciales
INSERT INTO inventario (
    id_producto, nombre_producto, categoria, precio_unitario,
    stock_actual, stock_minimo, fecha_ingreso, activo
)
VALUES
    (1, 'Laptop Pro 15', 'Computación', 1200.00, 15, 3, '2024-01-10', 1),
    (2, 'Mouse Inalámbrico', 'Accesorios', 28.00, 80, 10, '2024-01-10', 1),
    (3, 'Monitor 4K 27"', 'Computación', 450.00, 12, 2, '2024-01-15', 1),
    (4, 'Teclado Mecánico', 'Accesorios', 95.00, 40, 5, '2024-01-15', 1),
    (5, 'Laptop Basic 14', 'Computación', 650.00, 20, 3, '2024-02-01', 1),
    (6, 'Auriculares BT Pro', 'Audio', 120.00, 35, 5, '2024-02-01', 1),
    (7, 'Hub USB-C 7 puertos', 'Accesorios', 45.00, 60, 10, '2024-02-10', 1),
    (8, 'Webcam HD 1080p', 'Accesorios', 85.00, 25, 5, '2024-02-10', 1),
    (9, 'SSD Externo 1TB', 'Almacenamiento', 130.00, 18, 3, '2024-03-01', 1),
    (10, 'Parlante Bluetooth', 'Audio', 60.00, 45, 8, '2024-03-01', 1);

-- Registrar las tres ventas del día
UPDATE inventario SET stock_actual = stock_actual - 3 WHERE id_producto = 1;
UPDATE inventario SET stock_actual = stock_actual - 12 WHERE id_producto = 2;
UPDATE inventario SET stock_actual = stock_actual - 5 WHERE id_producto = 6;

-- Marcar la webcam como descontinuada y conservar sus unidades en stock
UPDATE inventario SET activo = 0 WHERE id_producto = 8;

-- Validar la carga y las operaciones del día
SELECT * FROM inventario;
