-- Tabla de Hechos (Movimientos)
CREATE TABLE Fact_Transacciones (
    id_transaccion INT PRIMARY KEY,
    id_cliente INT,
    id_producto INT,
    id_fecha INT,
    monto_operacion DECIMAL(18, 2),
    costo_comision DECIMAL(18, 2),
    
    -- Estableciendo las relaciones (Foreign Keys)
    FOREIGN KEY (id_cliente) REFERENCES Dim_Cliente(id_cliente),
    FOREIGN KEY (id_producto) REFERENCES Dim_Producto(id_producto),
    FOREIGN KEY (id_fecha) REFERENCES Dim_Tiempo(id_fecha)
);