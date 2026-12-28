-- crear tablas
-- tabla simple sin llave primaria, solo con tipos de datos

CREATE TABLE demo_tipos(
  id                INTEGER,
  nombre            TEXT,
  precio            NUMERIC(10,2),
  activo            BOOLEAN,
  fecha_ingreso     DATE,
  creado_en         TIMESTAMP
);

-- insertar filas de ejemplo

INSERT INTO demo_tipos VALUES(
  1,
  'Producto Demo',
  29.99,
  TRUE,
  '2026-12-23',
  now()
);

-- selecciono los datos

select * from demo_tipos;

-- crear una llave primaria

-- forma 1: SERIAL (clásica, muy usada)
CREATE TABLE ejemplo_serial(
  id        SERIAL PRIMARY KEY,
  nombre    TEXT NOT NULL
);

-- forma 2: GENERATED ALWAYS AS IDENTITY (estándar moderno, recomendado)
CREATE TABLE ejemplo_identity(
  id        INTEGER GENERATED ALWAYS AS IDENTITY PRIMARY KEY,
  nombre    TEXT NOT NULL
);



