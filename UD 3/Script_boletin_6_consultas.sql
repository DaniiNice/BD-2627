DROP TABLE IF EXISTS Pedidos;
DROP TABLE IF EXISTS Productos;
DROP TABLE IF EXISTS Clientes;


-- Tabla de Clientes
CREATE TABLE Clientes (
    ID_Cliente INT PRIMARY KEY,
    Nombre VARCHAR(255) NOT NULL,
    Ciudad VARCHAR(255),
    Pais VARCHAR(255)
);

-- Tabla de Productos
CREATE TABLE Productos (
    ID_Producto INT PRIMARY KEY,
    Nombre_Prod VARCHAR(255) NOT NULL,
    Categoria VARCHAR(255),
    Precio DECIMAL(10, 2)
);

-- Tabla de Pedidos
CREATE TABLE Pedidos (
    ID_Pedido INT PRIMARY KEY,
    ID_Cliente INT,
    ID_Producto INT,
    Unidades INT,
    Fecha_Pedido DATE,
    FOREIGN KEY (ID_Cliente) REFERENCES Clientes(ID_Cliente),
    FOREIGN KEY (ID_Producto) REFERENCES Productos(ID_Producto)
);


-- Insertar datos en Clientes
INSERT INTO Clientes (ID_Cliente, Nombre, Ciudad, Pais) VALUES
(1, 'Carlos Ruiz', 'Madrid', 'España'),
(2, 'Ana García', 'Barcelona', 'España'),
(3, 'Jean Pierre', 'París', 'Francia'),
(4, 'Maria Schmidt', 'Berlín', 'Alemania'),
(5, 'John Smith', 'Londres', 'Reino Unido'); -- Cliente sin pedidos

-- Insertar datos en Productos
INSERT INTO Productos (ID_Producto, Nombre_Prod, Categoria, Precio) VALUES
(101, 'Portátil Pro', 'Tecnología', 1200.00),
(102, 'Ratón Óptico', 'Tecnología', 25.00),
(103, 'Silla de Oficina', 'Hogar', 150.00),
(104, 'Teclado Mecánico', 'Tecnología', 95.00),
(105, 'Mesa de Roble', 'Hogar', 350.00),
(106, 'Webcam HD', 'Tecnología', 60.00); -- Producto sin ventas

-- Insertar datos en Pedidos
INSERT INTO Pedidos (ID_Pedido, ID_Cliente, ID_Producto, Unidades, Fecha_Pedido) VALUES
(1001, 1, 101, 1, '2023-03-15'),
(1002, 2, 103, 2, '2023-04-20'),
(1003, 1, 102, 3, '2023-05-01'),
(1004, 3, 101, 1, '2024-01-10'),
(1005, 2, 104, 1, '2023-06-12'),
(1006, 4, 105, 1, '2024-02-22'),
(1007, 1, 103, 1, '2024-03-05');