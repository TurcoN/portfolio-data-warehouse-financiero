-- Insertando clientes reales en la capa Raw
INSERT INTO Raw_Clientes (id_cliente, nombre_completo, rut, correo, segmento, region)
VALUES 
(101, 'Felipe Soto', '17.123.456-7', 'felipe@correo.cl', 'Banca Privada', 'Metropolitana'),
(102, 'Carlos Valenzuela', '18.987.654-3', 'carlos@correo.cl', 'Pyme', 'Valparaíso');

-- Insertando sus movimientos de dinero
INSERT INTO Raw_Transacciones (id_transaccion, id_cliente, id_producto, id_fecha, monto_operacion, costo_comision)
VALUES 
(5001, 101, 10, 20260324, 1500000.00, 2500.00),
(5002, 102, 20, 20260324, 850000.00, 1200.00);