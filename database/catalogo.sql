-- Tablas que espera producto_service.py (ajústalas a las de Luis Ángel si difieren)
CREATE TABLE IF NOT EXISTS categorias (
    id_categoria INT AUTO_INCREMENT PRIMARY KEY,
    nombre       VARCHAR(60) NOT NULL UNIQUE
);

CREATE TABLE IF NOT EXISTS productos (
    id_producto  INT AUTO_INCREMENT PRIMARY KEY,
    nombre       VARCHAR(100) NOT NULL,
    descripcion  VARCHAR(255) NOT NULL DEFAULT '',
    precio       DECIMAL(10,2) NOT NULL CHECK (precio > 0),
    imagen       VARCHAR(255) NULL,
    id_categoria INT NOT NULL,
    id_artesano  INT NULL,            -- se liga a artesanos cuando exista esa tabla (HU-12)
    activo       TINYINT(1) NOT NULL DEFAULT 1,
    FOREIGN KEY (id_categoria) REFERENCES categorias(id_categoria)
);

CREATE TABLE IF NOT EXISTS inventario (
    id_producto INT PRIMARY KEY,
    cantidad    INT NOT NULL DEFAULT 0 CHECK (cantidad >= 0),
    FOREIGN KEY (id_producto) REFERENCES productos(id_producto) ON DELETE CASCADE
);
