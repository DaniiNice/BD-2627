-- Actividad Realizada por Daniel Marcos Ferreira Castaño y Vincent Leonardo Honorio Benito
-- 9.
SELECT ID_Pedido, Fecha_Pedido 
FROM Pedidos
WHERE (
    SELECT 1
    FROM Clientes
    WHERE Pais = 'Francia'
)
ORDER BY Fecha_Pedido DESC;