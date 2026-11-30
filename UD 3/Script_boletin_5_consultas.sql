-- Creación de Tablas
CREATE TABLE Clientes (
    ID_Cliente INT PRIMARY KEY,
    Nombre VARCHAR(255),
    Ciudad VARCHAR(255),
    Pais VARCHAR(255)
);

CREATE TABLE Productos (
    ID_Producto INT PRIMARY KEY,
    Nombre_Prod VARCHAR(255),
    Categoria VARCHAR(255),
    Precio DECIMAL(10, 2)
);

CREATE TABLE Pedidos (
    ID_Pedido INT PRIMARY KEY,
    ID_Cliente INT,
    ID_Producto INT,
    Unidades INT,
    Fecha_Pedido DATE,
    FOREIGN KEY (ID_Cliente) REFERENCES Clientes(ID_Cliente),
    FOREIGN KEY (ID_Producto) REFERENCES Productos(ID_Producto)
);

-- Inserción de Datos de Ejemplo
INSERT INTO Clientes VALUES
(1, 'Carlos Ruiz', 'Madrid', 'España'),
(2, 'Ana García', 'Barcelona', 'España'),
(3, 'Jean Pierre', 'París', 'Francia'),
(4, 'Maria Schmidt', 'Berlín', 'Alemania');

INSERT INTO Productos VALUES
(101, 'Portátil Pro', 'Tecnología', 1200.00),
(102, 'Ratón Óptico', 'Tecnología', 25.00),
(103, 'Silla de Oficina', 'Hogar', 150.00),
(104, 'Teclado Mecánico', 'Tecnología', 95.00),
(105, 'Mesa de Roble', 'Hogar', 350.00);

INSERT INTO Pedidos VALUES
(1001, 1, 101, 1, '2023-03-15'),
(1002, 2, 103, 2, '2023-04-20'),
(1003, 1, 102, 3, '2023-05-01'),
(1004, 3, 101, 1, '2024-01-10'),
(1005, 2, 104, 1, '2023-06-12'),
(1006, 4, 105, 1, '2024-02-22'),
(1007, 1, 103, 1, '2024-03-05');