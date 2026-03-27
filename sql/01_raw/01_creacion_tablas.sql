---------------------------------------------------Crear los Esquemas (La estructura lógica)--------------------------------------------------------

-- Creamos el esquema para los datos crudos (donde aterrizan los CSV)
CREATE SCHEMA IF NOT EXISTS raw;

-- Creamos el esquema para los datos limpios y listos para el BI
CREATE SCHEMA IF NOT EXISTS analytics;

---------------------------------------------------Crear las Tablas de Dimensiones (El Contexto)-------------------------------------------


-- 1. Dimensión Cliente (Cumpliendo la regla de gobernanza: sin PII como RUT o Nombre)
CREATE TABLE analytics.Dim_Cliente (
    id_cliente VARCHAR(50) PRIMARY KEY,
    segmento VARCHAR(50),      -- Ej: 'Banca Privada', 'Retail', 'Pyme'
    region VARCHAR(100),       -- Ej: 'Metropolitana', 'Valparaíso'
    fecha_registro DATE
);

-- 2. Dimensión Producto
CREATE TABLE analytics.Dim_Producto (
    id_producto VARCHAR(50) PRIMARY KEY,
    nombre_producto VARCHAR(100),
    categoria VARCHAR(50),     -- Ej: 'Tarjeta de Crédito', 'Fondo Mutuo'
    nivel_riesgo VARCHAR(20)   -- Ej: 'Bajo', 'Medio', 'Alto'
);

-- 3. Dimensión Tiempo (Crucial en finanzas para ver tendencias)
CREATE TABLE analytics.Dim_Tiempo (
    id_fecha INT PRIMARY KEY,  -- Formato numérico AAAAMMDD (Ej: 20260324)
    fecha_completa DATE,
    anio INT,
    mes_numero INT,
    mes_nombre VARCHAR(20),
    trimestre VARCHAR(2)       -- Ej: 'Q1', 'Q2'
);


---------------------------------------------------Crear la Tabla de Hechos (Los Números)-------------------------------------------
 
-- 4. Tabla de Hechos: Transacciones
CREATE TABLE analytics.Fact_Transacciones (
    id_transaccion VARCHAR(100) PRIMARY KEY,
    id_cliente VARCHAR(50),
    id_producto VARCHAR(50),
    id_fecha INT,
    monto_operacion DECIMAL(15, 2), -- DECIMAL es vital en finanzas para no perder centavos
    costo_comision DECIMAL(15, 2),
    tipo_operacion VARCHAR(50),     -- Ej: 'Compra', 'Abono', 'Cobro Comisión'
    
    -- Establecemos las relaciones (Foreign Keys)
    FOREIGN KEY (id_cliente) REFERENCES analytics.Dim_Cliente(id_cliente),
    FOREIGN KEY (id_producto) REFERENCES analytics.Dim_Producto(id_producto),
    FOREIGN KEY (id_fecha) REFERENCES analytics.Dim_Tiempo(id_fecha)
);

----------------------------------------------------Aplicar la Gobernanza (Control de Accesos)-------------------------------------------------------

-- Creamos los roles
CREATE ROLE IF NOT EXISTS Data_Engineer;
CREATE ROLE IF NOT EXISTS BI_Analyst;

-- Al Ingeniero de Datos le damos control total para escribir y leer
GRANT ALL PRIVILEGES ON SCHEMA raw TO ROLE Data_Engineer;
GRANT ALL PRIVILEGES ON SCHEMA analytics TO ROLE Data_Engineer;

-- Al Analista BI (quien conecta Power BI/Qlik) SOLO le damos permiso de lectura en analytics
GRANT USAGE ON SCHEMA analytics TO ROLE BI_Analyst;
GRANT SELECT ON ALL TABLES IN SCHEMA analytics TO ROLE BI_Analyst;


