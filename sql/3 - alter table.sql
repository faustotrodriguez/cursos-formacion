-- ALTER TABLE

-- tabla de ejemplo
CREATE TABLE empleados_demo(
    empleado_id     INTEGER GENERATED ALWAYS AS IDENTITY PRIMARY KEY,
    nombre          TEXT NOT NULL,
    cargo           TEXT
);

-- AGREGAR COLUMNA NUEVA
ALTER TABLE empleados_demo
ADD COLUMN email TEXT;

ALTER TABLE empleados_demo
ADD COLUMN fecha_ingreso DATE NOT NULL DEFAULT CURRENT_DATE

ALTER TABLE empleados_demo
ADD COLUMN activo BOOLEAN NOT NULL DEFAULT TRUE

-- verificar resultados
SELECT COLUMN_NAME, data_type, column_default
FROM information_schema.columns
WHERE table_name = 'empleados_demo'
ORDER BY ordinal_position

-- cambiar tipo de dato de una columna
ALTER TABLE empleados_demo
ALTER COLUMN email TYPE VARCHAR(100),
-- cambair una restricción de una columna
ALTER COLUMN email SET NOT NULL

-- renombrar columnas
ALTER TABLE empleados_demo
RENAME COLUMN cargo TO puesto

-- agregar una restricción
ALTER TABLE empleados_demo
ADD CONSTRAINT email_unico UNIQUE(email)

-- eliminar una restricción
ALTER TABLE empleados_demo
DROP CONSTRAINT email_unico

-- eliminar una columna ("IRREVERSIBLE")
ALTER TABLE empleados_demo
DROP COLUMN activo

-- renombrar una tabla
ALTER TABLE empleados_demo
RENAME TO empleados_v2

-- TAREAS DE LA CLASE
ALTER TABLE empleados_v2
ADD COLUMN fecha_nacimiento DATE NOT NULL;

ALTER TABLE empleados_v2
RENAME fecha_nacimiento TO nacimiento

ALTER TABLE empleados_v2
DROP COLUMN nacimiento