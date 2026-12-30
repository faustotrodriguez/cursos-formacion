-- INSERT basico (siempre especificamos las columnas)
INSERT INTO paises (nombre, codigo) VALUES ('Chile', 'CHL'),
INSERT INTO paises (nombre, codigo) VALUES ('Argentina', 'ARG');

-- INSERT múltiple (varias filas en una sentencia)
INSERT INTO paises (nombre, codigo) VALUES
    ('Colombia', 'COL'),
    ('México', 'MEX'),
    ('Perú', 'PER'),
    ('Brasil' 'BRA');

-- INSERT con RETURNING
INSERT INTO categorias(nombre)
VALUES ('Electrónica')
RETURNING categoria_id, nombre;

INSERT INTO tipo_cliente(nombre) VALUES
    ('Estándar'),
    ('Corporativo'),
    ('Mayorista')
RETURNING tipo_cliente_id, nombre;

-- INSERT con FK, el tipo_cliente_id debe existir
INSERT INTO clientes(nombre, email, tipo_cliente_id)
VALUES ('María González', 'maria@gmail.com', 1)
RETURNING cliente_id, nombre, email, activo, tipo_cliente_id;

-- INSERT múltiple de clientes
-- para 'activo' que es boolean default true, puedo expresarlo de varias maneras
INSERT INTO clientes(nombre, email, activo, tipo_cliente_id) VALUES
    ('Carlos Rodríguez', 'carlos@gmail.com', DEFAULT, 2),
    ('Ana Martínez', 'ana@gmail.com', TRUE, 1),
    ('Luis Vargas', 'luis@gmail.com', FALSE, 3);

SELECT * FROM paises;
SELECT * FROM clientes;

-- TAREAS DE LA CLASE

INSERT INTO paises(nombre, codigo) VALUES
    ('Argentina', 'ARG'),
    ('Chile', 'CHI'),
    ('Colombia', 'COL'),
    ('México', 'MEX'),
    ('Perú', 'PER'),
    ('Brasil', 'BRA'),
    ('Ecuador', 'ECU'),
    ('Bolivia', 'BOL'),
    ('Uruguay', 'URU'),
    ('Paraguay', 'PAR'),
    ('Venezuela', 'VEN'),
    ('Panamá', 'PAN');

INSERT INTO categorias(nombre) VALUES
    ('Hogar y Cocina'),
    ('Indumentaria'),
    ('Deportes'),
    ('Librería y oficina'),
    ('Salud y Belleza'),
    ('Automotor')
ON CONFLICT (nombre) DO NOTHING
RETURNING categoria_id, nombre;
