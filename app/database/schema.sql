CREATE DATABASE IF NOT EXISTS kridamarts CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci;

USE kridamarts;

CREATE TABLE IF NOT EXISTS categorias (
    id_categoria INT AUTO_INCREMENT PRIMARY KEY,
    nombre       VARCHAR(60) NOT NULL UNIQUE
);

CREATE TABLE IF NOT EXISTS comunidades (
    id_comunidad INT AUTO_INCREMENT PRIMARY KEY,
    nombre       VARCHAR(100) NOT NULL UNIQUE
);

CREATE TABLE IF NOT EXISTS paises (
    id_pais INT AUTO_INCREMENT PRIMARY KEY,
    nombre  VARCHAR(60) NOT NULL UNIQUE
);

CREATE TABLE IF NOT EXISTS artesanos (
    id_artesano  INT AUTO_INCREMENT PRIMARY KEY,
    nombre       VARCHAR(100) NOT NULL,
    telefono     VARCHAR(20) NULL,
    id_pais      INT NOT NULL DEFAULT 1,
    id_comunidad INT NULL,
    FOREIGN KEY (id_pais) REFERENCES paises(id_pais),
    FOREIGN KEY (id_comunidad) REFERENCES comunidades(id_comunidad)
);

CREATE TABLE IF NOT EXISTS clientes (
    id_cliente INT AUTO_INCREMENT PRIMARY KEY,
    nombre     VARCHAR(100) NOT NULL,
    telefono   VARCHAR(20) NULL,
    correo     VARCHAR(120) NULL
);

CREATE TABLE IF NOT EXISTS usuarios (
    id_usuario      INT AUTO_INCREMENT PRIMARY KEY,
    nombre_usuario  VARCHAR(50)  NOT NULL UNIQUE,
    nombre_completo VARCHAR(100) NOT NULL DEFAULT '',
    password_hash   VARCHAR(255) NOT NULL,
    rol             ENUM('Administrador','Vendedor') NOT NULL,
    activo          TINYINT(1)   NOT NULL DEFAULT 1
);

CREATE TABLE IF NOT EXISTS metodos_pago (
    id_metodo_pago INT PRIMARY KEY,
    descripcion    VARCHAR(30) NOT NULL UNIQUE
);

CREATE TABLE IF NOT EXISTS productos (
    id_producto  INT AUTO_INCREMENT PRIMARY KEY,
    nombre       VARCHAR(100) NOT NULL,
    descripcion  VARCHAR(255) NOT NULL DEFAULT '',
    imagen       VARCHAR(255) NULL,
    id_categoria INT NOT NULL,
    activo       TINYINT(1) NOT NULL DEFAULT 1,
    FOREIGN KEY (id_categoria) REFERENCES categorias(id_categoria)
);

CREATE TABLE IF NOT EXISTS detalle_producto (
    id_producto   INT PRIMARY KEY,
    codigo_barras VARCHAR(50) NULL UNIQUE,
    costo         DECIMAL(10,2) NOT NULL DEFAULT 0 CHECK (costo >= 0),
    precio        DECIMAL(10,2) NOT NULL CHECK (precio > 0),
    id_artesano   INT NULL,
    FOREIGN KEY (id_producto) REFERENCES productos(id_producto) ON DELETE CASCADE,
    FOREIGN KEY (id_artesano) REFERENCES artesanos(id_artesano)
);

CREATE TABLE IF NOT EXISTS inventario (
    id_producto  INT PRIMARY KEY,
    cantidad     INT NOT NULL DEFAULT 0 CHECK (cantidad >= 0),
    stock_minimo INT NOT NULL DEFAULT 2 CHECK (stock_minimo >= 0),
    FOREIGN KEY (id_producto) REFERENCES productos(id_producto) ON DELETE CASCADE
);

CREATE TABLE IF NOT EXISTS ventas (
    id_venta       INT AUTO_INCREMENT PRIMARY KEY,
    fecha          DATETIME NOT NULL DEFAULT CURRENT_TIMESTAMP,
    id_usuario     INT NOT NULL,
    id_cliente     INT NULL,
    id_metodo_pago INT NOT NULL,
    monto_recibido DECIMAL(10,2) NOT NULL,
    estado         ENUM('Completada','Anulada') NOT NULL DEFAULT 'Completada',
    INDEX idx_ventas_fecha (fecha),
    FOREIGN KEY (id_usuario)     REFERENCES usuarios(id_usuario),
    FOREIGN KEY (id_cliente)     REFERENCES clientes(id_cliente),
    FOREIGN KEY (id_metodo_pago) REFERENCES metodos_pago(id_metodo_pago)
);

CREATE TABLE IF NOT EXISTS detalle_ventas (
    id_detalle      INT AUTO_INCREMENT PRIMARY KEY,
    id_venta        INT NOT NULL,
    id_producto     INT NOT NULL,
    cantidad        INT NOT NULL CHECK (cantidad > 0),
    precio_unitario DECIMAL(10,2) NOT NULL,
    FOREIGN KEY (id_venta)    REFERENCES ventas(id_venta),
    FOREIGN KEY (id_producto) REFERENCES productos(id_producto)
);

CREATE OR REPLACE VIEW v_detalle_ventas AS
SELECT d.id_detalle, d.id_venta, d.id_producto, p.nombre AS producto,
       d.cantidad, d.precio_unitario,
       d.cantidad * d.precio_unitario AS subtotal
FROM detalle_ventas d
JOIN productos p ON p.id_producto = d.id_producto;

CREATE OR REPLACE VIEW v_ventas AS
SELECT v.id_venta, v.fecha, v.id_usuario, v.id_cliente, v.id_metodo_pago,
       v.monto_recibido, v.estado,
       COALESCE(t.total, 0) AS total,
       v.monto_recibido - COALESCE(t.total, 0) AS cambio
FROM ventas v
LEFT JOIN (SELECT id_venta, SUM(cantidad * precio_unitario) AS total
           FROM detalle_ventas GROUP BY id_venta) t ON t.id_venta = v.id_venta;
