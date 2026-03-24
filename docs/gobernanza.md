# Definición de Gobernanza (Reglas Claras)

En la industria financiera, la seguridad de la información es crítica. A continuación, se detallan las tres reglas básicas de este proyecto:

### 1. Clasificación de Datos
* **PII (Personal Identifiable Information / Datos Sensibles):** Nombres, RUTs y correos de los clientes.
* **Datos de Negocio:** Montos de transacciones y tipos de productos.

### 2. Política de Enmascaramiento
En la capa analítica (la que se conecta al dashboard de Power BI/Qlik), los datos **PII no deben existir**. Solo trabajaremos con un `id_cliente` anonimizado para agrupar comportamientos sin saber quién es la persona exacta.

### 3. Control de Accesos (RBAC - Role Based Access Control)
* **Rol `Data_Engineer`:** Tiene permisos para leer los archivos crudos y escribir en todas las tablas.
* **Rol `BI_Analyst`:** Solo tiene permisos de lectura sobre el esquema `analytics` (donde los datos ya están limpios y enmascarados).  