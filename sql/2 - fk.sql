-- tablas padre (sin FK)

CREATE TABLE paises(
    pais_id INTEGER GENERATED ALWAYS AS IDENTITY PRIMARY KEY,
    nombre  TEXT NOT NULL UNIQUE,
    codigo  VARCHAR(3) NOT NULL UNIQUE
);

CREATE TABLE categorias(
    categoria_id    INTEGER GENERATED ALWAYS AS IDENTITY PRIMARY KEY,
    nombre          TEXT NOT NULL UNIQUE
);

CREATE TABLE tipo_cliente(
    tipo_cliente_id INTEGER GENERATED ALWAYS AS IDENTITY PRIMARY KEY,
    nombre          TEXT NOT NULL UNIQUE
);

CREATE TABLE clientes(
    cliente_id          INTEGER GENERATED ALWAYS AS IDENTITY PRIMARY KEY,
    nombre              TEXT NOT NULL,
    email               VARCHAR(100) NOT NULL UNIQUE,
    activo              BOOLEAN DEFAULT TRUE,
    tipo_cliente_id     INTEGER NOT NULL REFERENCES tipo_cliente(tipo_cliente_id)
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

CREATE TABLE empleados(
    empleado_id INTEGER GENERATED ALWAYS AS IDENTITY PRIMARY KEY,
    nombre TEXT NOT NULL,
    apellido TEXT NOT NULL,
    correo TEXT UNIQUE NOT NULL CHECK (correo LIKE '%@%'),
    fecha_ingreso DATE NOT NULL DEFAULT CURRENT_DATE,
    activo BOOLEAN DEFAULT TRUE
);

-- tabla intermedia N:M con FK compuesta

CREATE TABLE detalle_pedidos(
    detalle_id  INTEGER GENERATED ALWAYS AS IDENTITY PRIMARY KEY,
    pedido_id   INTEGER         NOT NULL REFERENCES pedidos(pedido_id),
-- tabla producto no existe
    producto_id INTEGER         NOT NULL REFERENCES producto(producto_id),
    cantidad    INTEGER         NOT NULL DEFAULT 1,
    precio_unit NUMERIC(10,2)   NOT NULL
);









