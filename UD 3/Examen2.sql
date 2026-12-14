-- 1.
SELECT CONCAT(apellido1, ' ', nombre) AS nombre_primer_apellido, fecha_nacimiento
FROM pacientes
WHERE YEAR(fecha_nacimiento) < 2000
ORDER BY fecha_nacimiento DESC;

-- 2.
SELECT t.nombre AS tratamientos_medicos, t.coste, m.nombre AS nombre_medico, m.apellido1 AS primer_apellido_medico
FROM tratamientos t
INNER JOIN medicos m ON t.id = m.id;

-- 3.
SELECT e.*, IF(e.id IS NOT NULL, m.apellido1, NULL) AS medico_asignado
FROM especialidades e
LEFT JOIN medicos m ON e.id = m.id;

-- 4.
SELECT nombre, (
	SELECT AVG(valoracion)
	FROM ingresos
	WHERE tipo_ingreso = 'Ordinario'
	) AS Valoracion_Media
FROM tratamientos
GROUP BY id
ORDER BY Valoracion_Media DESC;

-- 5.
SELECT CONCAT(p.nombre, ' ', p.apellido1) AS nombre_completo_paciente, CONCAT(m.nombre, ' ', m.apellido1) AS nombre_completo_medico, IF(p.nombre = p.id, 'Paciente', 'Médico') AS ocupacion
FROM pacientes p
LEFT JOIN medicos m ON p.id = m.id
GROUP BY p.nombre
ORDER BY p.apellido1 AND m.apellido1, p.apellido1 AND m.nombre;

-- 6.
SELECT nombre, apellido1, apellido2
FROM pacientes
WHERE id IN (
	SELECT id_paciente
	FROM ingresos
	WHERE id_tratamiento IN (
		SELECT id
		FROM medicos
		WHERE CONCAT(nombre, ' ', apellido1) = 'Roberto Sanz'
	)
);

-- 7 A.
EXPLAIN SELECT * FROM pacientes 
WHERE id = 3;

-- 7 B.
EXPLAIN SELECT * FROM pacientes 
WHERE CAST(id AS CHAR) = '3';

-- 8.
SELECT nombre, apellido1, salario, (salario - AVG(salario)) AS Diferencia_Global
FROM medicos
WHERE salario < AVG(salario);