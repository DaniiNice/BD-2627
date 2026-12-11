-- Actividad Realizada por Daniel Marcos Ferreira Castaño
-- 1.
SELECT Nombre_Prod, Precio
FROM Productos
WHERE Precio = (
    SELECT Precio
    FROM Productos
    WHERE Nombre_Prod = 'Ratón Óptico'
);

-- 2.
SELECT Nombre
FROM Clientes
WHERE ID_Cliente IN (
    SELECT ID_Cliente
    FROM Pedidos
);

-- 3.
SELECT Nombre_Prod, Categoria
FROM Productos
WHERE ID_Producto NOT IN (
    SELECT ID_Producto
    FROM Pedidos pe
);

-- 4.
SELECT 
    Nombre_Prod,
    Precio,
    Precio - (SELECT AVG(Precio) FROM Productos) AS Diferencia_Media
FROM Productos;

-- 5.
SELECT Nombre
FROM Clientes
WHERE EXISTS (
    SELECT 1
    FROM Pedidos
    WHERE Pais = 'Francia'
);

-- 6.
