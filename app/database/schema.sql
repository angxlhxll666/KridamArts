CREATE DATABASE IF NOT EXISTS kridamarts CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci;

USE kridamarts;

CREATE TABLE IF NOT EXISTS categorias (
    id_categoria INT AUTO_INCREMENT PRIMARY KEY,
    nombre       VARCHAR(60) NOT NULL UNIQUE
);

CREATE TABLE IF NOT EXISTS artesanos (
    id_artesano INT AUTO_INCREMENT PRIMARY KEY,
    nombre      VARCHAR(100) NOT NULL,
    telefono    VARCHAR(20) NULL,
    comunidad   VARCHAR(100) NULL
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

CREATE TABLE IF NOT EXISTS productos (
    id_producto   INT AUTO_INCREMENT PRIMARY KEY,
    codigo_barras VARCHAR(50) NULL UNIQUE,
    nombre        VARCHAR(100) NOT NULL,
    descripcion   VARCHAR(255) NOT NULL DEFAULT '',
    precio        DECIMAL(10,2) NOT NULL CHECK (precio > 0),
    imagen        VARCHAR(255) NULL,
    id_categoria  INT NOT NULL,
    id_artesano   INT NULL,
    activo        TINYINT(1) NOT NULL DEFAULT 1,
    FOREIGN KEY (id_categoria) REFERENCES categorias(id_categoria),
    FOREIGN KEY (id_artesano)  REFERENCES artesanos(id_artesano)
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
    metodo_pago    ENUM('Efectivo','Tarjeta') NOT NULL,
    total          DECIMAL(10,2) NOT NULL,
    monto_recibido DECIMAL(10,2) NOT NULL,
    cambio         DECIMAL(10,2) NOT NULL DEFAULT 0,
    estado         ENUM('Completada','Anulada') NOT NULL DEFAULT 'Completada',
    FOREIGN KEY (id_usuario) REFERENCES usuarios(id_usuario),
    FOREIGN KEY (id_cliente) REFERENCES clientes(id_cliente)
);

CREATE TABLE IF NOT EXISTS detalle_ventas (
    id_detalle      INT AUTO_INCREMENT PRIMARY KEY,
    id_venta        INT NOT NULL,
    id_producto     INT NOT NULL,
    cantidad        INT NOT NULL CHECK (cantidad > 0),
    precio_unitario DECIMAL(10,2) NOT NULL,
    subtotal        DECIMAL(10,2) NOT NULL,
    FOREIGN KEY (id_venta)    REFERENCES ventas(id_venta),
    FOREIGN KEY (id_producto) REFERENCES productos(id_producto)
);

CREATE INDEX idx_productos_categoria ON productos (id_categoria);
CREATE INDEX idx_ventas_fecha ON ventas (fecha);
CREATE INDEX idx_detalle_venta ON detalle_ventas (id_venta);
CREATE INDEX idx_detalle_producto ON detalle_ventas (id_producto)
