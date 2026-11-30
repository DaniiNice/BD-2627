-- Actividad Realizada por Daniel Marcos Ferreira Castaño y Vincent Leonardo Honorio Benito
-- 10.
SELECT 
    p.Categoria,
    SUM(pe.Unidades) AS total_unidades
FROM
    Productos p
INNER JOIN
    Pedidos pe ON p.ID_producto = pe.ID_producto
WHERE
    YEAR(pe.Fecha_Pedido) = 2023
GROUP BY
    p.Categoria
HAVING
    SUM(pe.Unidades) > 10;