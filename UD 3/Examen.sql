-- Realizado por Daniel Marcos Ferreira Castaño
-- 1.
SELECT CONCAT(nombre, ' ', apellido) AS Programadores
FROM empleados
WHERE puesto = 'programador'
ORDER BY apellido;

-- 2.
SELECT DISTINCT DATE_FORMAT(fecha_alta, '%m-%Y') AS Periodo_Incorporaciones
FROM empleados;

-- 3.
SELECT LOWER(CONCAT(SUBSTR(nombre, 1, 3), '.', apellido, '@empresa.com')) AS email_generado
FROM empleados;

-- 4.
SELECT nombre, 
IF(comision IS NULL, 0, salario + comision) AS remuneracion_total
FROM empleados;

-- 5.
SELECT nombre,
CASE
	WHEN MONTH(fecha_alta) = 1 OR MONTH(fecha_alta) = 2 OR MONTH(fecha_alta) = 3 THEN 'Primer Trimestre'
	WHEN MONTH(fecha_alta) = 4 OR MONTH(fecha_alta) = 5 OR MONTH(fecha_alta) = 6 THEN 'Segundo Trimestre'
	ELSE 'Otro'
END AS trimestre_alta
FROM empleados;

-- 6.
SELECT CONCAT(UPPER(apellido), ',', nombre) AS empleado,
DATE_FORMAT(fecha_alta, '%d/%m/%Y') AS fecha_incorporacion,
salario * 12 AS salario_anual
FROM empleados
WHERE YEAR(fecha_alta) >= 2020 AND salario > 2000
ORDER BY fecha_alta DESC;

-- 7.
SELECT CONCAT(nombre, ' ' , apellido) AS empleado, puesto,
IF(salario >= 3000, 'Alto', 'Estándar') AS nivel_salarial,
CONCAT(CAST(salario AS INT), '€') AS salario_mostrado
FROM empleados
WHERE puesto = 'Programador' OR puesto = 'Ventas'
ORDER BY salario DESC;