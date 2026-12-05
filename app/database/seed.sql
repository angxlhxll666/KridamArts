INSERT IGNORE INTO categorias (nombre) VALUES ('Madera tallada');

INSERT IGNORE INTO categorias (nombre) VALUES ('Textiles');

INSERT IGNORE INTO categorias (nombre) VALUES ('Cerámica y barro');

INSERT IGNORE INTO categorias (nombre) VALUES ('Joyería artesanal');

INSERT IGNORE INTO comunidades (nombre) VALUES ('Ixmiquilpan');

INSERT IGNORE INTO comunidades (nombre) VALUES ('Actopan');

INSERT IGNORE INTO comunidades (nombre) VALUES ('Tulancingo');

INSERT IGNORE INTO metodos_pago (id_metodo_pago, descripcion) VALUES (1, 'Efectivo');

INSERT IGNORE INTO metodos_pago (id_metodo_pago, descripcion) VALUES (2, 'Transferencia');

INSERT IGNORE INTO metodos_pago (id_metodo_pago, descripcion) VALUES (3, 'Tarjeta');

INSERT INTO artesanos (nombre, telefono, pais, id_comunidad) SELECT 'Rosa Hernández', '7711234567', 'México', c.id_comunidad FROM comunidades c WHERE c.nombre = 'Ixmiquilpan' AND NOT EXISTS (SELECT 1 FROM artesanos WHERE nombre = 'Rosa Hernández');

INSERT INTO artesanos (nombre, telefono, pais, id_comunidad) SELECT 'Miguel Cruz', '7712345678', 'México', c.id_comunidad FROM comunidades c WHERE c.nombre = 'Actopan' AND NOT EXISTS (SELECT 1 FROM artesanos WHERE nombre = 'Miguel Cruz');

INSERT INTO artesanos (nombre, telefono, pais, id_comunidad) SELECT 'Lucía Ramírez', '7713456789', 'México', c.id_comunidad FROM comunidades c WHERE c.nombre = 'Tulancingo' AND NOT EXISTS (SELECT 1 FROM artesanos WHERE nombre = 'Lucía Ramírez');

INSERT INTO productos (nombre, descripcion, id_categoria) SELECT 'Alebrije mediano', 'Figura de madera pintada a mano', c.id_categoria FROM categorias c WHERE c.nombre = 'Madera tallada' AND NOT EXISTS (SELECT 1 FROM productos WHERE nombre = 'Alebrije mediano');

INSERT IGNORE INTO detalle_producto (id_producto, codigo_barras, costo, precio, id_artesano) SELECT p.id_producto, '7501000000011', 200.00, 350.00, (SELECT a.id_artesano FROM artesanos a WHERE a.nombre = 'Rosa Hernández' LIMIT 1) FROM productos p WHERE p.nombre = 'Alebrije mediano';

INSERT IGNORE INTO inventario (id_producto, cantidad, stock_minimo) SELECT id_producto, 15, 2 FROM detalle_producto WHERE codigo_barras = '7501000000011';

INSERT INTO productos (nombre, descripcion, id_categoria) SELECT 'Alebrije grande', 'Figura de madera pintada a mano, tamaño grande', c.id_categoria FROM categorias c WHERE c.nombre = 'Madera tallada' AND NOT EXISTS (SELECT 1 FROM productos WHERE nombre = 'Alebrije grande');

INSERT IGNORE INTO detalle_producto (id_producto, codigo_barras, costo, precio, id_artesano) SELECT p.id_producto, '7501000000028', 360.00, 620.00, (SELECT a.id_artesano FROM artesanos a WHERE a.nombre = 'Rosa Hernández' LIMIT 1) FROM productos p WHERE p.nombre = 'Alebrije grande';

INSERT IGNORE INTO inventario (id_producto, cantidad, stock_minimo) SELECT id_producto, 6, 2 FROM detalle_producto WHERE codigo_barras = '7501000000028';

INSERT INTO productos (nombre, descripcion, id_categoria) SELECT 'Rebozo de algodón', 'Rebozo tejido en telar de cintura', c.id_categoria FROM categorias c WHERE c.nombre = 'Textiles' AND NOT EXISTS (SELECT 1 FROM productos WHERE nombre = 'Rebozo de algodón');

INSERT IGNORE INTO detalle_producto (id_producto, codigo_barras, costo, precio, id_artesano) SELECT p.id_producto, '7501000000035', 280.00, 480.00, (SELECT a.id_artesano FROM artesanos a WHERE a.nombre = 'Miguel Cruz' LIMIT 1) FROM productos p WHERE p.nombre = 'Rebozo de algodón';

INSERT IGNORE INTO inventario (id_producto, cantidad, stock_minimo) SELECT id_producto, 8, 2 FROM detalle_producto WHERE codigo_barras = '7501000000035';

INSERT INTO productos (nombre, descripcion, id_categoria) SELECT 'Mantel bordado', 'Mantel con bordado tradicional', c.id_categoria FROM categorias c WHERE c.nombre = 'Textiles' AND NOT EXISTS (SELECT 1 FROM productos WHERE nombre = 'Mantel bordado');

INSERT IGNORE INTO detalle_producto (id_producto, codigo_barras, costo, precio, id_artesano) SELECT p.id_producto, '7501000000042', 220.00, 390.00, (SELECT a.id_artesano FROM artesanos a WHERE a.nombre = 'Miguel Cruz' LIMIT 1) FROM productos p WHERE p.nombre = 'Mantel bordado';

INSERT IGNORE INTO inventario (id_producto, cantidad, stock_minimo) SELECT id_producto, 2, 2 FROM detalle_producto WHERE codigo_barras = '7501000000042';

INSERT INTO productos (nombre, descripcion, id_categoria) SELECT 'Jarra de barro', 'Jarra de barro cocido', c.id_categoria FROM categorias c WHERE c.nombre = 'Cerámica y barro' AND NOT EXISTS (SELECT 1 FROM productos WHERE nombre = 'Jarra de barro');

INSERT IGNORE INTO detalle_producto (id_producto, codigo_barras, costo, precio, id_artesano) SELECT p.id_producto, '7501000000059', 60.00, 120.00, (SELECT a.id_artesano FROM artesanos a WHERE a.nombre = 'Lucía Ramírez' LIMIT 1) FROM productos p WHERE p.nombre = 'Jarra de barro';

INSERT IGNORE INTO inventario (id_producto, cantidad, stock_minimo) SELECT id_producto, 25, 2 FROM detalle_producto WHERE codigo_barras = '7501000000059';

INSERT INTO productos (nombre, descripcion, id_categoria) SELECT 'Plato decorativo', 'Plato de barro pintado a mano', c.id_categoria FROM categorias c WHERE c.nombre = 'Cerámica y barro' AND NOT EXISTS (SELECT 1 FROM productos WHERE nombre = 'Plato decorativo');

INSERT IGNORE INTO detalle_producto (id_producto, codigo_barras, costo, precio, id_artesano) SELECT p.id_producto, '7501000000066', 105.00, 190.00, (SELECT a.id_artesano FROM artesanos a WHERE a.nombre = 'Lucía Ramírez' LIMIT 1) FROM productos p WHERE p.nombre = 'Plato decorativo';

INSERT IGNORE INTO inventario (id_producto, cantidad, stock_minimo) SELECT id_producto, 12, 2 FROM detalle_producto WHERE codigo_barras = '7501000000066';

INSERT INTO productos (nombre, descripcion, id_categoria) SELECT 'Aretes de plata', 'Aretes artesanales de plata', c.id_categoria FROM categorias c WHERE c.nombre = 'Joyería artesanal' AND NOT EXISTS (SELECT 1 FROM productos WHERE nombre = 'Aretes de plata');

INSERT IGNORE INTO detalle_producto (id_producto, codigo_barras, costo, precio, id_artesano) SELECT p.id_producto, '7501000000073', 140.00, 260.00, (SELECT a.id_artesano FROM artesanos a WHERE a.nombre = 'Miguel Cruz' LIMIT 1) FROM productos p WHERE p.nombre = 'Aretes de plata';

INSERT IGNORE INTO inventario (id_producto, cantidad, stock_minimo) SELECT id_producto, 20, 2 FROM detalle_producto WHERE codigo_barras = '7501000000073';

INSERT INTO productos (nombre, descripcion, id_categoria) SELECT 'Collar de ámbar', 'Collar artesanal con piedras de ámbar', c.id_categoria FROM categorias c WHERE c.nombre = 'Joyería artesanal' AND NOT EXISTS (SELECT 1 FROM productos WHERE nombre = 'Collar de ámbar');

INSERT IGNORE INTO detalle_producto (id_producto, codigo_barras, costo, precio, id_artesano) SELECT p.id_producto, '7501000000080', 190.00, 340.00, (SELECT a.id_artesano FROM artesanos a WHERE a.nombre = 'Rosa Hernández' LIMIT 1) FROM productos p WHERE p.nombre = 'Collar de ámbar';

INSERT IGNORE INTO inventario (id_producto, cantidad, stock_minimo) SELECT id_producto, 1, 2 FROM detalle_producto WHERE codigo_barras = '7501000000080';

INSERT INTO clientes (nombre, telefono, correo) SELECT 'María López', '7714567890', 'maria.lopez@correo.com' FROM DUAL WHERE NOT EXISTS (SELECT 1 FROM clientes WHERE correo = 'maria.lopez@correo.com');

INSERT INTO clientes (nombre, telefono, correo) SELECT 'Carlos Mendoza', '7715678901', 'carlos.mendoza@correo.com' FROM DUAL WHERE NOT EXISTS (SELECT 1 FROM clientes WHERE correo = 'carlos.mendoza@correo.com');
