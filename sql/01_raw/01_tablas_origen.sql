-- Tabla cruda de clientes (CONTIENE PII)
CREATE TABLE Raw_Clientes (
    id_cliente INT,
    nombre_completo VARCHAR(150), -- Dato Sensible (PII)
    rut VARCHAR(12),              -- Dato Sensible (PII)
    correo VARCHAR(100),          -- Dato Sensible (PII)
    segmento VARCHAR(50),
    region VARCHAR(100)
);

-- Tabla cruda de transacciones 
CREATE TABLE Raw_Transacciones (
    id_transaccion INT,
    id_cliente INT,
    id_producto INT,
    id_fecha INT,
    monto_operacion DECIMAL(18, 2),
    costo_comision DECIMAL(18, 2)
);