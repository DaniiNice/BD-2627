CREATE TABLE especialidades (
    id INT UNSIGNED AUTO_INCREMENT PRIMARY KEY,
    nombre VARCHAR(50) NOT NULL,
    presupuesto DECIMAL(10, 2)
);

CREATE TABLE medicos (
    id INT UNSIGNED AUTO_INCREMENT PRIMARY KEY,
    nombre VARCHAR(50) NOT NULL,
    apellido1 VARCHAR(50) NOT NULL,
    apellido2 VARCHAR(50),
    salario DECIMAL(10, 2),
    id_especialidad INT UNSIGNED,
    FOREIGN KEY (id_especialidad) REFERENCES especialidades(id)
);

CREATE TABLE tratamientos (
    id INT UNSIGNED AUTO_INCREMENT PRIMARY KEY,
    nombre VARCHAR(100) NOT NULL,
    coste DECIMAL(10, 2) NOT NULL,
    duracion_horas INT,
    id_medico_responsable INT UNSIGNED,
    FOREIGN KEY (id_medico_responsable) REFERENCES medicos(id)
);

CREATE TABLE pacientes (
    id INT UNSIGNED AUTO_INCREMENT PRIMARY KEY,
    nombre VARCHAR(50) NOT NULL,
    apellido1 VARCHAR(50) NOT NULL,
    apellido2 VARCHAR(50),
    fecha_nacimiento DATE NOT NULL
);

CREATE TABLE ingresos (
    id_paciente INT UNSIGNED,
    id_tratamiento INT UNSIGNED,
    valoracion DECIMAL(4, 2), -- Equivalente a "nota" (0 a 10)
    tipo_ingreso VARCHAR(20) DEFAULT 'Ordinario',
    fecha_ingreso DATE,
    PRIMARY KEY (id_paciente, id_tratamiento, fecha_ingreso),
    FOREIGN KEY (id_paciente) REFERENCES pacientes(id),
    FOREIGN KEY (id_tratamiento) REFERENCES tratamientos(id)
);


INSERT INTO especialidades (nombre, presupuesto) VALUES 
('Cardiología', 250000), ('Pediatría', 180000), ('Traumatología', 200000), ('Dermatología', 90000);

INSERT INTO medicos (nombre, apellido1, apellido2, salario, id_especialidad) VALUES 
('Roberto', 'Sanz', 'Gil', 3500, 1),
('Elena', 'Vargas', 'Rios', 3800, 1),
('Javier', 'Pardo', 'Mendez', 3200, 2),
('Lucía', 'Gallo', 'Vega', 3000, 2),
('Antonio', 'Recio', 'Matamoros', 2900, NULL);

INSERT INTO tratamientos (nombre, coste, duracion_horas, id_medico_responsable) VALUES 
('Cateterismo', 1200, 2, 1),
('Revisión General', 100, 1, 2),
('Vacunación', 50, 1, 3),
('Fisioterapia', 300, 5, 4),
('Resonancia', 500, 1, NULL),
('Ecografía 4D', 150, 1, NULL); 

INSERT INTO pacientes (nombre, apellido1, apellido2, fecha_nacimiento) VALUES 
('Daniel', 'Torres', 'Paz', '1995-02-20'),
('Sara', 'Molina', 'Cruz', '1988-07-14'),
('Pablo', 'Iglesias', 'Sola', '2010-05-30'),
('Marta', 'Rubio', 'Lara', '1975-12-01');

INSERT INTO ingresos (id_paciente, id_tratamiento, valoracion, tipo_ingreso, fecha_ingreso) VALUES 
(1, 1, 9.5, 'Urgente', '2023-01-10'), 
(1, 2, 8.0, 'Ordinario', '2023-02-15'),
(2, 1, 4.0, 'Ordinario', '2023-03-01'),
(2, 4, 6.5, 'Ordinario', '2023-03-05'),
(3, 3, 10.0, 'Ordinario', '2023-06-20'),
(4, 1, 3.0, 'Urgente', '2023-07-01');