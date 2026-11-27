-- -----------------------------------------------------------------
-- Script para la creación y población de la base de datos de E-commerce
-- -----------------------------------------------------------------

-- Para asegurar un entorno limpio, borramos las tablas si ya existen.
-- El orden es importante para no violar las restricciones de clave foránea (primero las que dependen de otras).
DROP TABLE IF EXISTS Ventas;
DROP TABLE IF EXISTS Productos;
DROP TABLE IF EXISTS Categorias;


-- -----------------------------------------------------------------
-- 1. Tabla `Categorias`
-- Almacena las categorías de los productos.
-- -----------------------------------------------------------------
CREATE TABLE Categorias (
    id_categoria INT PRIMARY KEY,
    nombre_categoria VARCHAR(50) NOT NULL
);

-- Inserción de datos en `Categorias`
INSERT INTO Categorias (id_categoria, nombre_categoria) VALUES
(1, 'Periféricos'),
(2, 'Monitores'),
(3, 'Portátiles'),
(4, 'Electrónica de Hogar'); -- Esta categoría no tendrá productos asociados


-- -----------------------------------------------------------------
-- 2. Tabla `Productos`
-- Almacena la información de cada producto.
-- `id_categoria` es una clave foránea que referencia a la tabla `Categorias`.
-- -----------------------------------------------------------------
CREATE TABLE Productos (
    id_producto INT PRIMARY KEY,
    nombre_producto VARCHAR(50) NOT NULL,
    id_categoria INT, -- Puede ser NULL si un producto no tiene categoría
    precio DECIMAL(10, 2),
    stock INT,
    CONSTRAINT fk_categoria FOREIGN KEY (id_categoria) REFERENCES Categorias(id_categoria)
);

-- Inserción de datos en `Productos`
INSERT INTO Productos (id_producto, nombre_producto, id_categoria, precio, stock) VALUES
(101, 'Ratón Inalámbrico MX', 1, 99.99, 150),
(102, 'Monitor Ultrawide 34"', 2, 450.50, 75),
(103, 'Portátil Ligero XPS 13', 3, 1200.00, 40),
(104, 'Webcam HD Pro', 1, 65.00, 200),
(105, 'Teclado Mecánico RGB', 1, 135.00, 110), -- Este producto no tendrá ventas
(106, 'Alfombrilla Gaming', NULL, 25.00, 300); -- Este producto no tiene categoría


-- -----------------------------------------------------------------
-- 3. Tabla `Ventas`
-- Almacena cada transacción de venta.
-- `id_producto` es una clave foránea que referencia a la tabla `Productos`.
-- -----------------------------------------------------------------
CREATE TABLE Ventas (
    id_venta INT PRIMARY KEY AUTO_INCREMENT,
    id_producto INT,
    fecha_venta DATE,
    cantidad_vendida INT,
    CONSTRAINT fk_producto FOREIGN KEY (id_producto) REFERENCES Productos(id_producto)
);

-- Inserción de datos en `Ventas`
INSERT INTO Ventas (id_venta, id_producto, fecha_venta, cantidad_vendida) VALUES
(1, 101, '2023-11-20', 2),
(2, 102, '2023-12-05', 1),
(3, 103, '2024-01-15', 1),
(4, 101, '2024-02-10', 3),
(5, 104, '2024-03-22', 5),
(6, 106, '2024-04-01', 10);