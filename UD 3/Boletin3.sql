-- Actividad Realizada por Daniel Marcos Ferreira Castaño
-- 1.
SELECT
    e.nombre,
    e.apellido,
    d.nombre_depto
FROM
    Empleados e
INNER JOIN
    Departamentos d ON e.id_depto = d.id_depto;

-- 2.
SELECT
    e.nombre,
    e.apellido,
    d.nombre_depto
FROM
    Empleados e
LEFT JOIN
    Departamentos d ON e.id_depto = d.id_depto;

-- 3.
SELECT
    e.nombre,
    e.apellido,
    d.nombre_depto
FROM
    Empleados e
RIGHT JOIN
    Departamentos d ON e.id_depto = d.id_depto;

SELECT
    e.nombre,
    e.apellido,
    d.nombre_depto
FROM
    Departamentos d
LEFT JOIN
    Empleados e ON d.id_depto = e.id_depto;

-- 4.
SELECT
    e.nombre,
    e.apellido,
    d.nombre_depto
FROM
    Empleados e
LEFT JOIN
    Departamentos d ON e.id_depto = d.id_depto

UNION

SELECT
    e.nombre,
    e.apellido,
    d.nombre_depto
FROM
    Empleados e
RIGHT JOIN
    Departamentos d ON e.id_depto = d.id_depto;