-- Actividad Realizada por Daniel Marcos Ferreira Castaño y Vincent Leonardo Honorio Benito
-- 1.
SELECT
    v.fecha_venta,
    v.cantidad_vendida,
    p.nombre_producto,
    c.nombre_categoria
FROM
    Productos p
INNER JOIN
    Ventas v ON p.id_producto = v.id_producto
INNER JOIN
    Categorias c ON p.id_categoria = c.id_categoria;

-- 2.
SELECT
	p.nombre_producto,
	c.nombre_categoria,
	v.fecha_venta
FROM
	Productos p
LEFT JOIN
	Categorias c ON p.id_categoria = c.id_categoria
LEFT JOIN
	Ventas v ON p.id_producto = v.id_producto;

-- 3.
SELECT
    c.nombre_categoria
FROM
    Categorias c 
INNER JOIN
    Productos p ON c.id_categoria = p.id_producto
INNER JOIN
     ON

-- 5.
SELECT DISTINCT
    c.nombre_categoria
FROM
    Categorias c
INNER JOIN
    Productos p ON c.id_categoria = p.id_categoria
INNER JOIN
    Ventas v ON p.id_producto = v.id_producto;