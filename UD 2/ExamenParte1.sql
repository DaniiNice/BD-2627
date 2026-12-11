CREATE TABLE IF NOT EXISTS Categorias (
	id_categoria INT PRIMARY KEY AUTO_INCREMENT,
	nombre_categoria VARCHAR(80) NOT NULL UNIQUE,
	descripcion VARCHAR(200) 
);


CREATE TABLE IF NOT EXISTS Productos (
	id_producto INT PRIMARY KEY AUTO_INCREMENT,
	codigo_producto VARCHAR(8) NOT NULL UNIQUE,
	nombre_producto VARCHAR(150) NOT NULL,
	precio DECIMAL(10, 2) NOT NULL,
	stock INT NOT NULL,
	fecha_alta DATE NOT NULL,
	id_categoria INT NOT NULL,

	CONSTRAINT fk_id_categoria
	FOREIGN KEY (id_categoria) REFERENCES Categorias (id_categoria),

	CHECK (precio >= 0),
	CHECK (stock >= 0)	
);