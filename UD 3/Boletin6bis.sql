-- Actividad Realizada por Daniel Marcos Ferreira Castaño y Vincent Leonardo Honorio Benito
-- 1.
SELECT Nombre_Prod
FROM Productos
WHERE Precio > (
    SELECT Precio
    FROM Productos
    WHERE Nombre_Prod = 'Silla de Oficina'
);

-- 2.
SELECT Nombre, Ciudad
FROM Clientes c
WHERE NOT EXISTS (
    SELECT 1
    FROM Pedidos p
    WHERE p.ID_Cliente = c.ID_Cliente
);

-- 3.
SELECT c.Nombre, 
    (SELECT COUNT(p.ID_Pedido)
    FROM Pedidos p
    WHERE p.ID_Cliente = c.ID_Cliente) AS Pedidos_Totales
FROM Clientes c;

-- 4.
SELECT Nombre_Prod
FROM Productos
WHERE ID_Producto = (
    SELECT ID_Producto
    FROM Pedidos
    WHERE YEAR(Fecha_Pedido) = 2023
    GROUP BY ID_Producto
    ORDER BY SUM(Unidades) DESC
    LIMIT 1
);

-- 5.
SELECT DISTINCT Ciudad
FROM Clientes c
WHERE c.ID_Cliente IN (
    SELECT pe.ID_Cliente
    FROM Pedidos pe
    WHERE pe.ID_Producto IN ( 
        SELECT p.ID_Producto
        FROM Productos p
        WHERE p.Categoria = 'Tecnología'
        )
);

-- 6.
SELECT c.Pais, SUM(pe.Unidades * p.Precio) AS Gasto_Total
FROM Clientes c
INNER JOIN Pedidos pe ON c.ID_Cliente = pe.ID_Cliente
INNER JOIN Productos p ON pe.ID_Producto = p.ID_Producto
GROUP BY c.Pais;

-- 7.
SELECT Nombre
FROM Clientes
WHERE ID_Cliente IN (
    SELECT ID_Cliente
    FROM Pedidos
    GROUP BY ID_Cliente
    HAVING COUNT(DISTINCT ID_Producto) > 2
);

-- 8 A.
SELECT Nombre_Prod
FROM Productos
WHERE Precio > (
    SELECT MIN(Precio)
    FROM Productos
    WHERE Categoria = 'Tecnología'
);

-- 8 B.
SELECT Nombre_Prod
FROM Productos
WHERE Precio > (
    SELECT MAX(Precio)
    FROM Productos
    WHERE Categoria = 'Tecnología'
);

-- 9.
SELECT ID_Pedido, Fecha_Pedido 
FROM Pedidos
WHERE ID_Cliente IN (
    SELECT ID_Cliente
    FROM Clientes
    WHERE Pais = 'Francia'
)
ORDER BY Fecha_Pedido DESC
LIMIT 1;

-- 10.
SELECT Categoria
FROM Productos
GROUP BY Categoria
HAVING AVG(Precio) > (
    SELECT AVG(Precio)
    FROM Productos
);