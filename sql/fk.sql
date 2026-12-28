-- tablas padre (sin FK)

CREATE TABLE paises(
    pais_id INTEGER GENERATED ALWAYS AS IDENTITY PRIMARY KEY,
    nombre  TEXT NOT NULL UNIQUE,
    codigo  VARCHAR(3) NOT NULL UNIQUE
);

CREATE TABLE categorias(
    categoria_id    INTEGER GENERATED ALWAYS AS IDENTITY PRIMARY KEY,
    nombre          TEXT NOT NULL UNIQUE,
);

CREATE TABLE tipo_cliente(
    tipo_cliente_id INTEGER GENERATED ALWAYS AS IDENTITY PRIMARY KEY,
    nombre          TEXT NOT NULL UNIQUE,
);

-- tablas hija (con FK)

CREATE TABLE sucursales(
    sucursal_id INTEGER GENERATED ALWAYS AS IDENTITY PRIMERY KEY,
    nombre      TEXT NOT NULL,
    ciudad      TEXT NOT NULL,
    pais_id     INTEGER NOT NULL REFERENCES paises(pais_id)
);

CREATE TABLE empleados(
    empleado_id     INTEGER GENERATED ALWAYS AS IDENTITY PRIMERY KEY,
    nombre          TEXT NOT NULL,
    cargo           TEXT,
    sucursal_id     INTEGER NOT NULL REFERENCES sucursales(sucursal_id)
);

-- tabla con múltiples FK

CREATE TABLE pedidos(
    pedido_id   INTEGER GENERATED ALWAYS AS IDENTITY PRIMARY KEY,
    fecha       date NOT NULL default current_date,
    cliente_id  INTEGER NOT NULL REFERENCES tipo_cliente(tipo_cliente_id),
    sucursal_id INTEGER NOT NULL REFERENCES sucursales(sucursal_id)
);

-- FALTA CARGAR LA ULTIMA TABLA DEL VIDEO (VER VIDEO DEL CURSO CLASE 9, ULTIMA TABLA)










