-- Tablas que espera venta_service.py (ajústalas a las de Luis Ángel si difieren)
CREATE TABLE IF NOT EXISTS ventas (
    id_venta       INT AUTO_INCREMENT PRIMARY KEY,   -- el folio del recibo
    fecha          DATETIME NOT NULL DEFAULT CURRENT_TIMESTAMP,
    id_usuario     INT NOT NULL,
    id_cliente     INT NULL,                          -- para HU-17 (después)
    metodo_pago    ENUM('Efectivo','Tarjeta') NOT NULL,
    total          DECIMAL(10,2) NOT NULL,
    monto_recibido DECIMAL(10,2) NOT NULL,
    cambio         DECIMAL(10,2) NOT NULL DEFAULT 0,
    estado         ENUM('Completada','Anulada') NOT NULL DEFAULT 'Completada',
    FOREIGN KEY (id_usuario) REFERENCES usuarios(id_usuario)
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
