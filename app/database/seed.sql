INSERT IGNORE INTO categorias (nombre) VALUES ('Madera tallada');

INSERT IGNORE INTO categorias (nombre) VALUES ('Textiles');

INSERT IGNORE INTO categorias (nombre) VALUES ('Cerámica y barro');

INSERT IGNORE INTO categorias (nombre) VALUES ('Joyería artesanal');

INSERT INTO artesanos (nombre, telefono, comunidad) SELECT 'Rosa Hernández', '7711234567', 'Ixmiquilpan' FROM DUAL WHERE NOT EXISTS (SELECT 1 FROM artesanos WHERE nombre = 'Rosa Hernández');

INSERT INTO artesanos (nombre, telefono, comunidad) SELECT 'Miguel Cruz', '7712345678', 'Actopan' FROM DUAL WHERE NOT EXISTS (SELECT 1 FROM artesanos WHERE nombre = 'Miguel Cruz');

INSERT INTO artesanos (nombre, telefono, comunidad) SELECT 'Lucía Ramírez', '7713456789', 'Tulancingo' FROM DUAL WHERE NOT EXISTS (SELECT 1 FROM artesanos WHERE nombre = 'Lucía Ramírez');

INSERT IGNORE INTO productos (codigo_barras, nombre, descripcion, precio, id_categoria, id_artesano) SELECT '7501000000011', 'Alebrije mediano', 'Figura de madera pintada a mano', 350.00, c.id_categoria, (SELECT a.id_artesano FROM artesanos a WHERE a.nombre = 'Rosa Hernández' LIMIT 1) FROM categorias c WHERE c.nombre = 'Madera tallada';

INSERT IGNORE INTO productos (codigo_barras, nombre, descripcion, precio, id_categoria, id_artesano) SELECT '7501000000028', 'Alebrije grande', 'Figura de madera pintada a mano, tamaño grande', 620.00, c.id_categoria, (SELECT a.id_artesano FROM artesanos a WHERE a.nombre = 'Rosa Hernández' LIMIT 1) FROM categorias c WHERE c.nombre = 'Madera tallada';

INSERT IGNORE INTO productos (codigo_barras, nombre, descripcion, precio, id_categoria, id_artesano) SELECT '7501000000035', 'Rebozo de algodón', 'Rebozo tejido en telar de cintura', 480.00, c.id_categoria, (SELECT a.id_artesano FROM artesanos a WHERE a.nombre = 'Miguel Cruz' LIMIT 1) FROM categorias c WHERE c.nombre = 'Textiles';

INSERT IGNORE INTO productos (codigo_barras, nombre, descripcion, precio, id_categoria, id_artesano) SELECT '7501000000042', 'Mantel bordado', 'Mantel con bordado tradicional', 390.00, c.id_categoria, (SELECT a.id_artesano FROM artesanos a WHERE a.nombre = 'Miguel Cruz' LIMIT 1) FROM categorias c WHERE c.nombre = 'Textiles';

INSERT IGNORE INTO productos (codigo_barras, nombre, descripcion, precio, id_categoria, id_artesano) SELECT '7501000000059', 'Jarra de barro', 'Jarra de barro cocido', 120.00, c.id_categoria, (SELECT a.id_artesano FROM artesanos a WHERE a.nombre = 'Lucía Ramírez' LIMIT 1) FROM categorias c WHERE c.nombre = 'Cerámica y barro';

INSERT IGNORE INTO productos (codigo_barras, nombre, descripcion, precio, id_categoria, id_artesano) SELECT '7501000000066', 'Plato decorativo', 'Plato de barro pintado a mano', 190.00, c.id_categoria, (SELECT a.id_artesano FROM artesanos a WHERE a.nombre = 'Lucía Ramírez' LIMIT 1) FROM categorias c WHERE c.nombre = 'Cerámica y barro';

INSERT IGNORE INTO productos (codigo_barras, nombre, descripcion, precio, id_categoria, id_artesano) SELECT '7501000000073', 'Aretes de plata', 'Aretes artesanales de plata', 260.00, c.id_categoria, (SELECT a.id_artesano FROM artesanos a WHERE a.nombre = 'Miguel Cruz' LIMIT 1) FROM categorias c WHERE c.nombre = 'Joyería artesanal';

INSERT IGNORE INTO productos (codigo_barras, nombre, descripcion, precio, id_categoria, id_artesano) SELECT '7501000000080', 'Collar de ámbar', 'Collar artesanal con piedras de ámbar', 340.00, c.id_categoria, (SELECT a.id_artesano FROM artesanos a WHERE a.nombre = 'Rosa Hernández' LIMIT 1) FROM categorias c WHERE c.nombre = 'Joyería artesanal';

INSERT IGNORE INTO inventario (id_producto, cantidad, stock_minimo) SELECT id_producto, 15, 2 FROM productos WHERE codigo_barras = '7501000000011';

INSERT IGNORE INTO inventario (id_producto, cantidad, stock_minimo) SELECT id_producto, 6, 2 FROM productos WHERE codigo_barras = '7501000000028';

INSERT IGNORE INTO inventario (id_producto, cantidad, stock_minimo) SELECT id_producto, 8, 2 FROM productos WHERE codigo_barras = '7501000000035';

INSERT IGNORE INTO inventario (id_producto, cantidad, stock_minimo) SELECT id_producto, 2, 2 FROM productos WHERE codigo_barras = '7501000000042';

INSERT IGNORE INTO inventario (id_producto, cantidad, stock_minimo) SELECT id_producto, 25, 2 FROM productos WHERE codigo_barras = '7501000000059';

INSERT IGNORE INTO inventario (id_producto, cantidad, stock_minimo) SELECT id_producto, 12, 2 FROM productos WHERE codigo_barras = '7501000000066';

INSERT IGNORE INTO inventario (id_producto, cantidad, stock_minimo) SELECT id_producto, 20, 2 FROM productos WHERE codigo_barras = '7501000000073';

INSERT IGNORE INTO inventario (id_producto, cantidad, stock_minimo) SELECT id_producto, 1, 2 FROM productos WHERE codigo_barras = '7501000000080';

INSERT INTO clientes (nombre, telefono, correo) SELECT 'María López', '7714567890', 'maria.lopez@correo.com' FROM DUAL WHERE NOT EXISTS (SELECT 1 FROM clientes WHERE correo = 'maria.lopez@correo.com');

INSERT INTO clientes (nombre, telefono, correo) SELECT 'Carlos Mendoza', '7715678901', 'carlos.mendoza@correo.com' FROM DUAL WHERE NOT EXISTS (SELECT 1 FROM clientes WHERE correo = 'carlos.mendoza@correo.com');
