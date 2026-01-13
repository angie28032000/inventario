-- =========================
-- CATEGORIAS
-- =========================
CREATE TABLE categorias (
    codigo_cat SERIAL PRIMARY KEY,
    nombre VARCHAR(100) NOT NULL,
    categoria_padre INT,
    FOREIGN KEY (categoria_padre) REFERENCES categorias(codigo_cat)
);

INSERT INTO categorias(nombre,categoria_padre) VALUES
('Materia Prima',NULL),
('Proteina',1),
('Salsas',1),
('Punto de venta',NULL),
('Bebidas',4),
('Con Alcohol',5),
('Sin Alcohol',5);

-- =========================
-- CATEGORIA UNIDAD MEDIDA
-- =========================
CREATE TABLE categorias_unidad_medida (
    codigo_udm CHAR(1) PRIMARY KEY,
    nombre VARCHAR(100) NOT NULL
);

INSERT INTO categorias_unidad_medida VALUES
('U','Unidades'),
('V','Volumen'),
('P','Peso');

-- =========================
-- UNIDADES DE MEDIDA
-- =========================
CREATE TABLE unidades_medida (
    codigo_udm CHAR(2) PRIMARY KEY,
    nombre VARCHAR(100) NOT NULL,
    descripcion VARCHAR(100) NOT NULL,
    categoria_udm CHAR(1) NOT NULL,
    FOREIGN KEY (categoria_udm) REFERENCES categorias_unidad_medida(codigo_udm)
);

INSERT INTO unidades_medida VALUES
('ml','ml','mililitros','V'),
('l','l','litros','V'),
('u','u','unidades','U'),
('d','d','docena','U'),
('g','g','gramos','P'),
('kg','kg','kilogramos','P'),
('lb','lb','libras','P');

-- =========================
-- TIPO DOCUMENTOS
-- =========================
CREATE TABLE tipo_documentos (
    codigo CHAR(1) PRIMARY KEY,
    descripcion VARCHAR(100) NOT NULL
);

INSERT INTO tipo_documentos VALUES
('C','Cedula'),
('R','RUC');

-- =========================
-- ESTADO PEDIDO
-- =========================
CREATE TABLE estado_pedido (
    codigo CHAR(1) PRIMARY KEY,
    descripcion VARCHAR(100) NOT NULL
);

INSERT INTO estado_pedido VALUES
('S','Solicitado'),
('R','Recibido');

-- =========================
-- PROVEEDORES
-- =========================
CREATE TABLE proveedores (
    identificador INT PRIMARY KEY,
    tipo_documento CHAR(1) NOT NULL,
    nombre VARCHAR(100) NOT NULL,
    telefono VARCHAR(20),
    correo VARCHAR(100),
    direccion VARCHAR(100),
    FOREIGN KEY (tipo_documento) REFERENCES tipo_documentos(codigo)
);

INSERT INTO proveedores VALUES
(1004641658,'C','Angie Mora','0939079750','angie.mora28@hotmail.com','Calderon'),
(1001639184,'R','Wilson Mora','0989846388','morawilson@hotmail.com','Carapungo');

-- =========================
-- PRODUCTOS
-- =========================
CREATE TABLE productos (
    codigo_producto CHAR(4) PRIMARY KEY,
    nombre VARCHAR(100) NOT NULL,
    codigo_udm CHAR(2) NOT NULL,
    precio_venta NUMERIC(10,2) NOT NULL,
    tiene_iva BOOLEAN NOT NULL,
    coste_producto NUMERIC(10,2) NOT NULL,
    categoria INT NOT NULL,
    stock INT NOT NULL,
    FOREIGN KEY (codigo_udm) REFERENCES unidades_medida(codigo_udm),
    FOREIGN KEY (categoria) REFERENCES categorias(codigo_cat)
);

INSERT INTO productos VALUES
('P001','Cola cola pequeña','u',0.58,true,0.37,7,110),
('P002','Salsa de tomate','kg',0.94,true,0.87,3,0),
('P003','Mostaza','kg',0.95,true,0.89,3,0);

-- =========================
-- CABECERA VENTAS
-- =========================
CREATE TABLE cabecera_ventas (
    codigo SERIAL PRIMARY KEY,
    fecha TIMESTAMP NOT NULL,
    total_sin_iva NUMERIC(10,2),
    iva NUMERIC(10,2),
    total NUMERIC(10,2)
);

INSERT INTO cabecera_ventas VALUES
(1,'2023-11-20 20:00',3.26,0.39,3.65);

-- =========================
-- DETALLE VENTAS
-- =========================
CREATE TABLE detalle_ventas (
    codigo SERIAL PRIMARY KEY,
    cabecera_ventas INT,
    codigo_producto CHAR(4),
    cantidad INT,
    precio_venta NUMERIC(10,2),
    subtotal NUMERIC(10,2),
    subtotal_con_iva NUMERIC(10,2),
    FOREIGN KEY (cabecera_ventas) REFERENCES cabecera_ventas(codigo),
    FOREIGN KEY (codigo_producto) REFERENCES productos(codigo_producto)
);

INSERT INTO detalle_ventas VALUES
(1,1,'P001',5,0.58,2.90,3.25);

-- =========================
-- HISTORIAL STOCK
-- =========================
CREATE TABLE historial_stock (
    codigo SERIAL PRIMARY KEY,
    fecha TIMESTAMP,
    referencia VARCHAR(100),
    codigo_producto CHAR(4),
    cantidad INT,
    FOREIGN KEY (codigo_producto) REFERENCES productos(codigo_producto)
);

INSERT INTO historial_stock VALUES
(1,'2023-11-20 19:59','Pedido','P001',100);
