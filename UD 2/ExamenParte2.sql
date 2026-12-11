-- 1.
ALTER TABLE Clientes RENAME TO Compradores;

-- 2.
ALTER TABLE Compradores ADD COLUMN direccion_envio VARCHAR(200);

-- 3.
ALTER TABLE Pedidos MODIFY COLUMN descripcion VARCHAR(250) NOT NULL;

-- 4.
ALTER TABLE Pedidos RENAME COLUMN fecha TO fecha_pedido;

-- 5.
ALTER TABLE Compradores DROP COLUMN telefono;

-- 6.
ALTER TABLE Pedidos ADD CONSTRAINT chk_importe_no_negativo 
	CHECK (importe >= 0);

-- 7.
ALTER TABLE Pedidos DROP CONSTRAINT fk_pedido_cliente;

ALTER TABLE Pedidos ADD CONSTRAINT fk_pedido_cliente
	FOREIGN KEY (id_cliente)
	REFERENCES Compradores (id_cliente)
	ON DELETE SET NULL;

-- 8.
ALTER TABLE Pedidos COMMENT = "Almacena los pedidos realizados por los compradores.";