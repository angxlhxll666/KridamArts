INSERT IGNORE INTO categorias (nombre) VALUES ('Madera tallada');

INSERT IGNORE INTO categorias (nombre) VALUES ('Textiles');

INSERT IGNORE INTO categorias (nombre) VALUES ('Cerámica y barro');

INSERT IGNORE INTO categorias (nombre) VALUES ('Joyería artesanal');

INSERT IGNORE INTO categorias (nombre) VALUES ('Vidrio soplado');

INSERT IGNORE INTO categorias (nombre) VALUES ('Papel y cartonería');

INSERT IGNORE INTO categorias (nombre) VALUES ('Cestería y palma');

INSERT IGNORE INTO categorias (nombre) VALUES ('Cuero y piel');

INSERT IGNORE INTO comunidades (nombre) VALUES ('Ixmiquilpan');

INSERT IGNORE INTO comunidades (nombre) VALUES ('Actopan');

INSERT IGNORE INTO comunidades (nombre) VALUES ('Tulancingo');

INSERT IGNORE INTO comunidades (nombre) VALUES ('Huejutla de Reyes');

INSERT IGNORE INTO comunidades (nombre) VALUES ('Cardonal');

INSERT IGNORE INTO comunidades (nombre) VALUES ('Tenango de Doria');

INSERT IGNORE INTO metodos_pago (id_metodo_pago, descripcion) VALUES (1, 'Efectivo');

INSERT IGNORE INTO metodos_pago (id_metodo_pago, descripcion) VALUES (2, 'Transferencia');

INSERT IGNORE INTO metodos_pago (id_metodo_pago, descripcion) VALUES (3, 'Tarjeta');

INSERT IGNORE INTO paises (id_pais, nombre) VALUES (1, 'México');

INSERT INTO artesanos (nombre, telefono, id_pais, id_comunidad) SELECT 'Rosa Hernández', '7711234567', 1, c.id_comunidad FROM comunidades c WHERE c.nombre = 'Ixmiquilpan' AND NOT EXISTS (SELECT 1 FROM artesanos WHERE nombre = 'Rosa Hernández');

INSERT INTO artesanos (nombre, telefono, id_pais, id_comunidad) SELECT 'Miguel Cruz', '7712345678', 1, c.id_comunidad FROM comunidades c WHERE c.nombre = 'Actopan' AND NOT EXISTS (SELECT 1 FROM artesanos WHERE nombre = 'Miguel Cruz');

INSERT INTO artesanos (nombre, telefono, id_pais, id_comunidad) SELECT 'Lucía Ramírez', '7713456789', 1, c.id_comunidad FROM comunidades c WHERE c.nombre = 'Tulancingo' AND NOT EXISTS (SELECT 1 FROM artesanos WHERE nombre = 'Lucía Ramírez');

INSERT INTO artesanos (nombre, telefono, id_pais, id_comunidad) SELECT 'Ana Torres', '7714567801', 1, c.id_comunidad FROM comunidades c WHERE c.nombre = 'Huejutla de Reyes' AND NOT EXISTS (SELECT 1 FROM artesanos WHERE nombre = 'Ana Torres');

INSERT INTO artesanos (nombre, telefono, id_pais, id_comunidad) SELECT 'Pedro Vargas', '7715678012', 1, c.id_comunidad FROM comunidades c WHERE c.nombre = 'Cardonal' AND NOT EXISTS (SELECT 1 FROM artesanos WHERE nombre = 'Pedro Vargas');

INSERT INTO artesanos (nombre, telefono, id_pais, id_comunidad) SELECT 'Elena Soto', '7716789123', 1, c.id_comunidad FROM comunidades c WHERE c.nombre = 'Tenango de Doria' AND NOT EXISTS (SELECT 1 FROM artesanos WHERE nombre = 'Elena Soto');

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

INSERT INTO productos (nombre, descripcion, id_categoria) SELECT 'Alebrije jaguar', 'Alebrije jaguar, hecho a mano en Ixmiquilpan', c.id_categoria FROM categorias c WHERE c.nombre = 'Madera tallada' AND NOT EXISTS (SELECT 1 FROM productos WHERE nombre = 'Alebrije jaguar');

INSERT IGNORE INTO detalle_producto (id_producto, codigo_barras, costo, precio, id_artesano) SELECT p.id_producto, '7501000001001', 165.00, 300.00, (SELECT a.id_artesano FROM artesanos a WHERE a.nombre = 'Rosa Hernández' LIMIT 1) FROM productos p WHERE p.nombre = 'Alebrije jaguar';

INSERT IGNORE INTO inventario (id_producto, cantidad, stock_minimo) SELECT id_producto, 19, 2 FROM detalle_producto WHERE codigo_barras = '7501000001001';

INSERT INTO productos (nombre, descripcion, id_categoria) SELECT 'Alebrije zorro', 'Alebrije zorro, hecho a mano en Ixmiquilpan', c.id_categoria FROM categorias c WHERE c.nombre = 'Madera tallada' AND NOT EXISTS (SELECT 1 FROM productos WHERE nombre = 'Alebrije zorro');

INSERT IGNORE INTO detalle_producto (id_producto, codigo_barras, costo, precio, id_artesano) SELECT p.id_producto, '7501000001002', 175.00, 315.00, (SELECT a.id_artesano FROM artesanos a WHERE a.nombre = 'Rosa Hernández' LIMIT 1) FROM productos p WHERE p.nombre = 'Alebrije zorro';

INSERT IGNORE INTO inventario (id_producto, cantidad, stock_minimo) SELECT id_producto, 26, 2 FROM detalle_producto WHERE codigo_barras = '7501000001002';

INSERT INTO productos (nombre, descripcion, id_categoria) SELECT 'Alebrije conejo', 'Alebrije conejo, hecho a mano en Ixmiquilpan', c.id_categoria FROM categorias c WHERE c.nombre = 'Madera tallada' AND NOT EXISTS (SELECT 1 FROM productos WHERE nombre = 'Alebrije conejo');

INSERT IGNORE INTO detalle_producto (id_producto, codigo_barras, costo, precio, id_artesano) SELECT p.id_producto, '7501000001003', 180.00, 330.00, (SELECT a.id_artesano FROM artesanos a WHERE a.nombre = 'Rosa Hernández' LIMIT 1) FROM productos p WHERE p.nombre = 'Alebrije conejo';

INSERT IGNORE INTO inventario (id_producto, cantidad, stock_minimo) SELECT id_producto, 4, 2 FROM detalle_producto WHERE codigo_barras = '7501000001003';

INSERT INTO productos (nombre, descripcion, id_categoria) SELECT 'Alebrije tortuga', 'Alebrije tortuga, hecho a mano en Ixmiquilpan', c.id_categoria FROM categorias c WHERE c.nombre = 'Madera tallada' AND NOT EXISTS (SELECT 1 FROM productos WHERE nombre = 'Alebrije tortuga');

INSERT IGNORE INTO detalle_producto (id_producto, codigo_barras, costo, precio, id_artesano) SELECT p.id_producto, '7501000001004', 190.00, 345.00, (SELECT a.id_artesano FROM artesanos a WHERE a.nombre = 'Rosa Hernández' LIMIT 1) FROM productos p WHERE p.nombre = 'Alebrije tortuga';

INSERT IGNORE INTO inventario (id_producto, cantidad, stock_minimo) SELECT id_producto, 11, 2 FROM detalle_producto WHERE codigo_barras = '7501000001004';

INSERT INTO productos (nombre, descripcion, id_categoria) SELECT 'Alebrije águila', 'Alebrije águila, hecho a mano en Ixmiquilpan', c.id_categoria FROM categorias c WHERE c.nombre = 'Madera tallada' AND NOT EXISTS (SELECT 1 FROM productos WHERE nombre = 'Alebrije águila');

INSERT IGNORE INTO detalle_producto (id_producto, codigo_barras, costo, precio, id_artesano) SELECT p.id_producto, '7501000001005', 165.00, 300.00, (SELECT a.id_artesano FROM artesanos a WHERE a.nombre = 'Rosa Hernández' LIMIT 1) FROM productos p WHERE p.nombre = 'Alebrije águila';

INSERT IGNORE INTO inventario (id_producto, cantidad, stock_minimo) SELECT id_producto, 18, 2 FROM detalle_producto WHERE codigo_barras = '7501000001005';

INSERT INTO productos (nombre, descripcion, id_categoria) SELECT 'Alebrije búho', 'Alebrije búho, hecho a mano en Ixmiquilpan', c.id_categoria FROM categorias c WHERE c.nombre = 'Madera tallada' AND NOT EXISTS (SELECT 1 FROM productos WHERE nombre = 'Alebrije búho');

INSERT IGNORE INTO detalle_producto (id_producto, codigo_barras, costo, precio, id_artesano) SELECT p.id_producto, '7501000001006', 175.00, 315.00, (SELECT a.id_artesano FROM artesanos a WHERE a.nombre = 'Rosa Hernández' LIMIT 1) FROM productos p WHERE p.nombre = 'Alebrije búho';

INSERT IGNORE INTO inventario (id_producto, cantidad, stock_minimo) SELECT id_producto, 25, 2 FROM detalle_producto WHERE codigo_barras = '7501000001006';

INSERT INTO productos (nombre, descripcion, id_categoria) SELECT 'Alebrije perro', 'Alebrije perro, hecho a mano en Ixmiquilpan', c.id_categoria FROM categorias c WHERE c.nombre = 'Madera tallada' AND NOT EXISTS (SELECT 1 FROM productos WHERE nombre = 'Alebrije perro');

INSERT IGNORE INTO detalle_producto (id_producto, codigo_barras, costo, precio, id_artesano) SELECT p.id_producto, '7501000001007', 180.00, 330.00, (SELECT a.id_artesano FROM artesanos a WHERE a.nombre = 'Rosa Hernández' LIMIT 1) FROM productos p WHERE p.nombre = 'Alebrije perro';

INSERT IGNORE INTO inventario (id_producto, cantidad, stock_minimo) SELECT id_producto, 3, 2 FROM detalle_producto WHERE codigo_barras = '7501000001007';

INSERT INTO productos (nombre, descripcion, id_categoria) SELECT 'Alebrije gato', 'Alebrije gato, hecho a mano en Ixmiquilpan', c.id_categoria FROM categorias c WHERE c.nombre = 'Madera tallada' AND NOT EXISTS (SELECT 1 FROM productos WHERE nombre = 'Alebrije gato');

INSERT IGNORE INTO detalle_producto (id_producto, codigo_barras, costo, precio, id_artesano) SELECT p.id_producto, '7501000001008', 190.00, 345.00, (SELECT a.id_artesano FROM artesanos a WHERE a.nombre = 'Rosa Hernández' LIMIT 1) FROM productos p WHERE p.nombre = 'Alebrije gato';

INSERT IGNORE INTO inventario (id_producto, cantidad, stock_minimo) SELECT id_producto, 10, 2 FROM detalle_producto WHERE codigo_barras = '7501000001008';

INSERT INTO productos (nombre, descripcion, id_categoria) SELECT 'Alebrije lagarto', 'Alebrije lagarto, hecho a mano en Ixmiquilpan', c.id_categoria FROM categorias c WHERE c.nombre = 'Madera tallada' AND NOT EXISTS (SELECT 1 FROM productos WHERE nombre = 'Alebrije lagarto');

INSERT IGNORE INTO detalle_producto (id_producto, codigo_barras, costo, precio, id_artesano) SELECT p.id_producto, '7501000001009', 165.00, 300.00, (SELECT a.id_artesano FROM artesanos a WHERE a.nombre = 'Rosa Hernández' LIMIT 1) FROM productos p WHERE p.nombre = 'Alebrije lagarto';

INSERT IGNORE INTO inventario (id_producto, cantidad, stock_minimo) SELECT id_producto, 17, 2 FROM detalle_producto WHERE codigo_barras = '7501000001009';

INSERT INTO productos (nombre, descripcion, id_categoria) SELECT 'Alebrije venado', 'Alebrije venado, hecho a mano en Ixmiquilpan', c.id_categoria FROM categorias c WHERE c.nombre = 'Madera tallada' AND NOT EXISTS (SELECT 1 FROM productos WHERE nombre = 'Alebrije venado');

INSERT IGNORE INTO detalle_producto (id_producto, codigo_barras, costo, precio, id_artesano) SELECT p.id_producto, '7501000001010', 175.00, 315.00, (SELECT a.id_artesano FROM artesanos a WHERE a.nombre = 'Rosa Hernández' LIMIT 1) FROM productos p WHERE p.nombre = 'Alebrije venado';

INSERT IGNORE INTO inventario (id_producto, cantidad, stock_minimo) SELECT id_producto, 24, 2 FROM detalle_producto WHERE codigo_barras = '7501000001010';

INSERT INTO productos (nombre, descripcion, id_categoria) SELECT 'Máscara tallada de jaguar', 'Máscara tallada de jaguar, hecho a mano en Ixmiquilpan', c.id_categoria FROM categorias c WHERE c.nombre = 'Madera tallada' AND NOT EXISTS (SELECT 1 FROM productos WHERE nombre = 'Máscara tallada de jaguar');

INSERT IGNORE INTO detalle_producto (id_producto, codigo_barras, costo, precio, id_artesano) SELECT p.id_producto, '7501000001011', 230.00, 420.00, (SELECT a.id_artesano FROM artesanos a WHERE a.nombre = 'Rosa Hernández' LIMIT 1) FROM productos p WHERE p.nombre = 'Máscara tallada de jaguar';

INSERT IGNORE INTO inventario (id_producto, cantidad, stock_minimo) SELECT id_producto, 2, 2 FROM detalle_producto WHERE codigo_barras = '7501000001011';

INSERT INTO productos (nombre, descripcion, id_categoria) SELECT 'Máscara tallada de diablo', 'Máscara tallada de diablo, hecho a mano en Ixmiquilpan', c.id_categoria FROM categorias c WHERE c.nombre = 'Madera tallada' AND NOT EXISTS (SELECT 1 FROM productos WHERE nombre = 'Máscara tallada de diablo');

INSERT IGNORE INTO detalle_producto (id_producto, codigo_barras, costo, precio, id_artesano) SELECT p.id_producto, '7501000001012', 240.00, 435.00, (SELECT a.id_artesano FROM artesanos a WHERE a.nombre = 'Rosa Hernández' LIMIT 1) FROM productos p WHERE p.nombre = 'Máscara tallada de diablo';

INSERT IGNORE INTO inventario (id_producto, cantidad, stock_minimo) SELECT id_producto, 1, 2 FROM detalle_producto WHERE codigo_barras = '7501000001012';

INSERT INTO productos (nombre, descripcion, id_categoria) SELECT 'Máscara tallada de viejo', 'Máscara tallada de viejo, hecho a mano en Ixmiquilpan', c.id_categoria FROM categorias c WHERE c.nombre = 'Madera tallada' AND NOT EXISTS (SELECT 1 FROM productos WHERE nombre = 'Máscara tallada de viejo');

INSERT IGNORE INTO detalle_producto (id_producto, codigo_barras, costo, precio, id_artesano) SELECT p.id_producto, '7501000001013', 250.00, 450.00, (SELECT a.id_artesano FROM artesanos a WHERE a.nombre = 'Rosa Hernández' LIMIT 1) FROM productos p WHERE p.nombre = 'Máscara tallada de viejo';

INSERT IGNORE INTO inventario (id_producto, cantidad, stock_minimo) SELECT id_producto, 16, 2 FROM detalle_producto WHERE codigo_barras = '7501000001013';

INSERT INTO productos (nombre, descripcion, id_categoria) SELECT 'Máscara tallada de venado', 'Máscara tallada de venado, hecho a mano en Ixmiquilpan', c.id_categoria FROM categorias c WHERE c.nombre = 'Madera tallada' AND NOT EXISTS (SELECT 1 FROM productos WHERE nombre = 'Máscara tallada de venado');

INSERT IGNORE INTO detalle_producto (id_producto, codigo_barras, costo, precio, id_artesano) SELECT p.id_producto, '7501000001014', 255.00, 465.00, (SELECT a.id_artesano FROM artesanos a WHERE a.nombre = 'Rosa Hernández' LIMIT 1) FROM productos p WHERE p.nombre = 'Máscara tallada de venado';

INSERT IGNORE INTO inventario (id_producto, cantidad, stock_minimo) SELECT id_producto, 23, 2 FROM detalle_producto WHERE codigo_barras = '7501000001014';

INSERT INTO productos (nombre, descripcion, id_categoria) SELECT 'Máscara tallada de tigre', 'Máscara tallada de tigre, hecho a mano en Ixmiquilpan', c.id_categoria FROM categorias c WHERE c.nombre = 'Madera tallada' AND NOT EXISTS (SELECT 1 FROM productos WHERE nombre = 'Máscara tallada de tigre');

INSERT IGNORE INTO detalle_producto (id_producto, codigo_barras, costo, precio, id_artesano) SELECT p.id_producto, '7501000001015', 230.00, 420.00, (SELECT a.id_artesano FROM artesanos a WHERE a.nombre = 'Rosa Hernández' LIMIT 1) FROM productos p WHERE p.nombre = 'Máscara tallada de tigre';

INSERT IGNORE INTO inventario (id_producto, cantidad, stock_minimo) SELECT id_producto, 1, 2 FROM detalle_producto WHERE codigo_barras = '7501000001015';

INSERT INTO productos (nombre, descripcion, id_categoria) SELECT 'Máscara tallada de calavera', 'Máscara tallada de calavera, hecho a mano en Ixmiquilpan', c.id_categoria FROM categorias c WHERE c.nombre = 'Madera tallada' AND NOT EXISTS (SELECT 1 FROM productos WHERE nombre = 'Máscara tallada de calavera');

INSERT IGNORE INTO detalle_producto (id_producto, codigo_barras, costo, precio, id_artesano) SELECT p.id_producto, '7501000001016', 240.00, 435.00, (SELECT a.id_artesano FROM artesanos a WHERE a.nombre = 'Rosa Hernández' LIMIT 1) FROM productos p WHERE p.nombre = 'Máscara tallada de calavera';

INSERT IGNORE INTO inventario (id_producto, cantidad, stock_minimo) SELECT id_producto, 8, 2 FROM detalle_producto WHERE codigo_barras = '7501000001016';

INSERT INTO productos (nombre, descripcion, id_categoria) SELECT 'Cuchara de madera chica', 'Cuchara de madera chica, hecho a mano en Ixmiquilpan', c.id_categoria FROM categorias c WHERE c.nombre = 'Madera tallada' AND NOT EXISTS (SELECT 1 FROM productos WHERE nombre = 'Cuchara de madera chica');

INSERT IGNORE INTO detalle_producto (id_producto, codigo_barras, costo, precio, id_artesano) SELECT p.id_producto, '7501000001017', 25.00, 45.00, (SELECT a.id_artesano FROM artesanos a WHERE a.nombre = 'Rosa Hernández' LIMIT 1) FROM productos p WHERE p.nombre = 'Cuchara de madera chica';

INSERT IGNORE INTO inventario (id_producto, cantidad, stock_minimo) SELECT id_producto, 15, 2 FROM detalle_producto WHERE codigo_barras = '7501000001017';

INSERT INTO productos (nombre, descripcion, id_categoria) SELECT 'Cuchara de madera mediana', 'Cuchara de madera mediana, hecho a mano en Ixmiquilpan', c.id_categoria FROM categorias c WHERE c.nombre = 'Madera tallada' AND NOT EXISTS (SELECT 1 FROM productos WHERE nombre = 'Cuchara de madera mediana');

INSERT IGNORE INTO detalle_producto (id_producto, codigo_barras, costo, precio, id_artesano) SELECT p.id_producto, '7501000001018', 35.00, 60.00, (SELECT a.id_artesano FROM artesanos a WHERE a.nombre = 'Rosa Hernández' LIMIT 1) FROM productos p WHERE p.nombre = 'Cuchara de madera mediana';

INSERT IGNORE INTO inventario (id_producto, cantidad, stock_minimo) SELECT id_producto, 22, 2 FROM detalle_producto WHERE codigo_barras = '7501000001018';

INSERT INTO productos (nombre, descripcion, id_categoria) SELECT 'Cuchara de madera grande', 'Cuchara de madera grande, hecho a mano en Ixmiquilpan', c.id_categoria FROM categorias c WHERE c.nombre = 'Madera tallada' AND NOT EXISTS (SELECT 1 FROM productos WHERE nombre = 'Cuchara de madera grande');

INSERT IGNORE INTO detalle_producto (id_producto, codigo_barras, costo, precio, id_artesano) SELECT p.id_producto, '7501000001019', 40.00, 75.00, (SELECT a.id_artesano FROM artesanos a WHERE a.nombre = 'Rosa Hernández' LIMIT 1) FROM productos p WHERE p.nombre = 'Cuchara de madera grande';

INSERT IGNORE INTO inventario (id_producto, cantidad, stock_minimo) SELECT id_producto, 29, 2 FROM detalle_producto WHERE codigo_barras = '7501000001019';

INSERT INTO productos (nombre, descripcion, id_categoria) SELECT 'Cuchara de madera para mole', 'Cuchara de madera para mole, hecho a mano en Ixmiquilpan', c.id_categoria FROM categorias c WHERE c.nombre = 'Madera tallada' AND NOT EXISTS (SELECT 1 FROM productos WHERE nombre = 'Cuchara de madera para mole');

INSERT IGNORE INTO detalle_producto (id_producto, codigo_barras, costo, precio, id_artesano) SELECT p.id_producto, '7501000001020', 50.00, 90.00, (SELECT a.id_artesano FROM artesanos a WHERE a.nombre = 'Rosa Hernández' LIMIT 1) FROM productos p WHERE p.nombre = 'Cuchara de madera para mole';

INSERT IGNORE INTO inventario (id_producto, cantidad, stock_minimo) SELECT id_producto, 7, 2 FROM detalle_producto WHERE codigo_barras = '7501000001020';

INSERT INTO productos (nombre, descripcion, id_categoria) SELECT 'Caja de madera chica', 'Caja de madera chica, hecho a mano en Ixmiquilpan', c.id_categoria FROM categorias c WHERE c.nombre = 'Madera tallada' AND NOT EXISTS (SELECT 1 FROM productos WHERE nombre = 'Caja de madera chica');

INSERT IGNORE INTO detalle_producto (id_producto, codigo_barras, costo, precio, id_artesano) SELECT p.id_producto, '7501000001021', 80.00, 150.00, (SELECT a.id_artesano FROM artesanos a WHERE a.nombre = 'Rosa Hernández' LIMIT 1) FROM productos p WHERE p.nombre = 'Caja de madera chica';

INSERT IGNORE INTO inventario (id_producto, cantidad, stock_minimo) SELECT id_producto, 14, 2 FROM detalle_producto WHERE codigo_barras = '7501000001021';

INSERT INTO productos (nombre, descripcion, id_categoria) SELECT 'Caja de madera mediana', 'Caja de madera mediana, hecho a mano en Ixmiquilpan', c.id_categoria FROM categorias c WHERE c.nombre = 'Madera tallada' AND NOT EXISTS (SELECT 1 FROM productos WHERE nombre = 'Caja de madera mediana');

INSERT IGNORE INTO detalle_producto (id_producto, codigo_barras, costo, precio, id_artesano) SELECT p.id_producto, '7501000001022', 90.00, 165.00, (SELECT a.id_artesano FROM artesanos a WHERE a.nombre = 'Rosa Hernández' LIMIT 1) FROM productos p WHERE p.nombre = 'Caja de madera mediana';

INSERT IGNORE INTO inventario (id_producto, cantidad, stock_minimo) SELECT id_producto, 21, 2 FROM detalle_producto WHERE codigo_barras = '7501000001022';

INSERT INTO productos (nombre, descripcion, id_categoria) SELECT 'Caja de madera grande', 'Caja de madera grande, hecho a mano en Ixmiquilpan', c.id_categoria FROM categorias c WHERE c.nombre = 'Madera tallada' AND NOT EXISTS (SELECT 1 FROM productos WHERE nombre = 'Caja de madera grande');

INSERT IGNORE INTO detalle_producto (id_producto, codigo_barras, costo, precio, id_artesano) SELECT p.id_producto, '7501000001023', 100.00, 180.00, (SELECT a.id_artesano FROM artesanos a WHERE a.nombre = 'Rosa Hernández' LIMIT 1) FROM productos p WHERE p.nombre = 'Caja de madera grande';

INSERT IGNORE INTO inventario (id_producto, cantidad, stock_minimo) SELECT id_producto, 28, 2 FROM detalle_producto WHERE codigo_barras = '7501000001023';

INSERT INTO productos (nombre, descripcion, id_categoria) SELECT 'Caja de madera con tapa', 'Caja de madera con tapa, hecho a mano en Ixmiquilpan', c.id_categoria FROM categorias c WHERE c.nombre = 'Madera tallada' AND NOT EXISTS (SELECT 1 FROM productos WHERE nombre = 'Caja de madera con tapa');

INSERT IGNORE INTO detalle_producto (id_producto, codigo_barras, costo, precio, id_artesano) SELECT p.id_producto, '7501000001024', 105.00, 195.00, (SELECT a.id_artesano FROM artesanos a WHERE a.nombre = 'Rosa Hernández' LIMIT 1) FROM productos p WHERE p.nombre = 'Caja de madera con tapa';

INSERT IGNORE INTO inventario (id_producto, cantidad, stock_minimo) SELECT id_producto, 6, 2 FROM detalle_producto WHERE codigo_barras = '7501000001024';

INSERT INTO productos (nombre, descripcion, id_categoria) SELECT 'Tabla de cocina chica', 'Tabla de cocina chica, hecho a mano en Ixmiquilpan', c.id_categoria FROM categorias c WHERE c.nombre = 'Madera tallada' AND NOT EXISTS (SELECT 1 FROM productos WHERE nombre = 'Tabla de cocina chica');

INSERT IGNORE INTO detalle_producto (id_producto, codigo_barras, costo, precio, id_artesano) SELECT p.id_producto, '7501000001025', 95.00, 170.00, (SELECT a.id_artesano FROM artesanos a WHERE a.nombre = 'Rosa Hernández' LIMIT 1) FROM productos p WHERE p.nombre = 'Tabla de cocina chica';

INSERT IGNORE INTO inventario (id_producto, cantidad, stock_minimo) SELECT id_producto, 13, 2 FROM detalle_producto WHERE codigo_barras = '7501000001025';

INSERT INTO productos (nombre, descripcion, id_categoria) SELECT 'Tabla de cocina mediana', 'Tabla de cocina mediana, hecho a mano en Ixmiquilpan', c.id_categoria FROM categorias c WHERE c.nombre = 'Madera tallada' AND NOT EXISTS (SELECT 1 FROM productos WHERE nombre = 'Tabla de cocina mediana');

INSERT IGNORE INTO detalle_producto (id_producto, codigo_barras, costo, precio, id_artesano) SELECT p.id_producto, '7501000001026', 100.00, 185.00, (SELECT a.id_artesano FROM artesanos a WHERE a.nombre = 'Rosa Hernández' LIMIT 1) FROM productos p WHERE p.nombre = 'Tabla de cocina mediana';

INSERT IGNORE INTO inventario (id_producto, cantidad, stock_minimo) SELECT id_producto, 20, 2 FROM detalle_producto WHERE codigo_barras = '7501000001026';

INSERT INTO productos (nombre, descripcion, id_categoria) SELECT 'Tabla de cocina grande', 'Tabla de cocina grande, hecho a mano en Ixmiquilpan', c.id_categoria FROM categorias c WHERE c.nombre = 'Madera tallada' AND NOT EXISTS (SELECT 1 FROM productos WHERE nombre = 'Tabla de cocina grande');

INSERT IGNORE INTO detalle_producto (id_producto, codigo_barras, costo, precio, id_artesano) SELECT p.id_producto, '7501000001027', 110.00, 200.00, (SELECT a.id_artesano FROM artesanos a WHERE a.nombre = 'Rosa Hernández' LIMIT 1) FROM productos p WHERE p.nombre = 'Tabla de cocina grande';

INSERT IGNORE INTO inventario (id_producto, cantidad, stock_minimo) SELECT id_producto, 27, 2 FROM detalle_producto WHERE codigo_barras = '7501000001027';

INSERT INTO productos (nombre, descripcion, id_categoria) SELECT 'Tabla de cocina redonda', 'Tabla de cocina redonda, hecho a mano en Ixmiquilpan', c.id_categoria FROM categorias c WHERE c.nombre = 'Madera tallada' AND NOT EXISTS (SELECT 1 FROM productos WHERE nombre = 'Tabla de cocina redonda');

INSERT IGNORE INTO detalle_producto (id_producto, codigo_barras, costo, precio, id_artesano) SELECT p.id_producto, '7501000001028', 120.00, 215.00, (SELECT a.id_artesano FROM artesanos a WHERE a.nombre = 'Rosa Hernández' LIMIT 1) FROM productos p WHERE p.nombre = 'Tabla de cocina redonda';

INSERT IGNORE INTO inventario (id_producto, cantidad, stock_minimo) SELECT id_producto, 5, 2 FROM detalle_producto WHERE codigo_barras = '7501000001028';

INSERT INTO productos (nombre, descripcion, id_categoria) SELECT 'Portavasos de madera set de 4', 'Portavasos de madera set de 4, hecho a mano en Ixmiquilpan', c.id_categoria FROM categorias c WHERE c.nombre = 'Madera tallada' AND NOT EXISTS (SELECT 1 FROM productos WHERE nombre = 'Portavasos de madera set de 4');

INSERT IGNORE INTO detalle_producto (id_producto, codigo_barras, costo, precio, id_artesano) SELECT p.id_producto, '7501000001029', 45.00, 80.00, (SELECT a.id_artesano FROM artesanos a WHERE a.nombre = 'Rosa Hernández' LIMIT 1) FROM productos p WHERE p.nombre = 'Portavasos de madera set de 4';

INSERT IGNORE INTO inventario (id_producto, cantidad, stock_minimo) SELECT id_producto, 12, 2 FROM detalle_producto WHERE codigo_barras = '7501000001029';

INSERT INTO productos (nombre, descripcion, id_categoria) SELECT 'Portavasos de madera set de 6', 'Portavasos de madera set de 6, hecho a mano en Ixmiquilpan', c.id_categoria FROM categorias c WHERE c.nombre = 'Madera tallada' AND NOT EXISTS (SELECT 1 FROM productos WHERE nombre = 'Portavasos de madera set de 6');

INSERT IGNORE INTO detalle_producto (id_producto, codigo_barras, costo, precio, id_artesano) SELECT p.id_producto, '7501000001030', 50.00, 95.00, (SELECT a.id_artesano FROM artesanos a WHERE a.nombre = 'Rosa Hernández' LIMIT 1) FROM productos p WHERE p.nombre = 'Portavasos de madera set de 6';

INSERT IGNORE INTO inventario (id_producto, cantidad, stock_minimo) SELECT id_producto, 19, 2 FROM detalle_producto WHERE codigo_barras = '7501000001030';

INSERT INTO productos (nombre, descripcion, id_categoria) SELECT 'Portavasos de madera redondo', 'Portavasos de madera redondo, hecho a mano en Ixmiquilpan', c.id_categoria FROM categorias c WHERE c.nombre = 'Madera tallada' AND NOT EXISTS (SELECT 1 FROM productos WHERE nombre = 'Portavasos de madera redondo');

INSERT IGNORE INTO detalle_producto (id_producto, codigo_barras, costo, precio, id_artesano) SELECT p.id_producto, '7501000001031', 60.00, 110.00, (SELECT a.id_artesano FROM artesanos a WHERE a.nombre = 'Rosa Hernández' LIMIT 1) FROM productos p WHERE p.nombre = 'Portavasos de madera redondo';

INSERT IGNORE INTO inventario (id_producto, cantidad, stock_minimo) SELECT id_producto, 26, 2 FROM detalle_producto WHERE codigo_barras = '7501000001031';

INSERT INTO productos (nombre, descripcion, id_categoria) SELECT 'Portavasos de madera cuadrado', 'Portavasos de madera cuadrado, hecho a mano en Ixmiquilpan', c.id_categoria FROM categorias c WHERE c.nombre = 'Madera tallada' AND NOT EXISTS (SELECT 1 FROM productos WHERE nombre = 'Portavasos de madera cuadrado');

INSERT IGNORE INTO detalle_producto (id_producto, codigo_barras, costo, precio, id_artesano) SELECT p.id_producto, '7501000001032', 70.00, 125.00, (SELECT a.id_artesano FROM artesanos a WHERE a.nombre = 'Rosa Hernández' LIMIT 1) FROM productos p WHERE p.nombre = 'Portavasos de madera cuadrado';

INSERT IGNORE INTO inventario (id_producto, cantidad, stock_minimo) SELECT id_producto, 4, 2 FROM detalle_producto WHERE codigo_barras = '7501000001032';

INSERT INTO productos (nombre, descripcion, id_categoria) SELECT 'Rebozo azul', 'Rebozo azul, hecho a mano en Actopan', c.id_categoria FROM categorias c WHERE c.nombre = 'Textiles' AND NOT EXISTS (SELECT 1 FROM productos WHERE nombre = 'Rebozo azul');

INSERT IGNORE INTO detalle_producto (id_producto, codigo_barras, costo, precio, id_artesano) SELECT p.id_producto, '7501000001033', 240.00, 440.00, (SELECT a.id_artesano FROM artesanos a WHERE a.nombre = 'Miguel Cruz' LIMIT 1) FROM productos p WHERE p.nombre = 'Rebozo azul';

INSERT IGNORE INTO inventario (id_producto, cantidad, stock_minimo) SELECT id_producto, 11, 2 FROM detalle_producto WHERE codigo_barras = '7501000001033';

INSERT INTO productos (nombre, descripcion, id_categoria) SELECT 'Rebozo rojo', 'Rebozo rojo, hecho a mano en Actopan', c.id_categoria FROM categorias c WHERE c.nombre = 'Textiles' AND NOT EXISTS (SELECT 1 FROM productos WHERE nombre = 'Rebozo rojo');

INSERT IGNORE INTO detalle_producto (id_producto, codigo_barras, costo, precio, id_artesano) SELECT p.id_producto, '7501000001034', 250.00, 455.00, (SELECT a.id_artesano FROM artesanos a WHERE a.nombre = 'Miguel Cruz' LIMIT 1) FROM productos p WHERE p.nombre = 'Rebozo rojo';

INSERT IGNORE INTO inventario (id_producto, cantidad, stock_minimo) SELECT id_producto, 18, 2 FROM detalle_producto WHERE codigo_barras = '7501000001034';

INSERT INTO productos (nombre, descripcion, id_categoria) SELECT 'Rebozo negro', 'Rebozo negro, hecho a mano en Actopan', c.id_categoria FROM categorias c WHERE c.nombre = 'Textiles' AND NOT EXISTS (SELECT 1 FROM productos WHERE nombre = 'Rebozo negro');

INSERT IGNORE INTO detalle_producto (id_producto, codigo_barras, costo, precio, id_artesano) SELECT p.id_producto, '7501000001035', 260.00, 470.00, (SELECT a.id_artesano FROM artesanos a WHERE a.nombre = 'Miguel Cruz' LIMIT 1) FROM productos p WHERE p.nombre = 'Rebozo negro';

INSERT IGNORE INTO inventario (id_producto, cantidad, stock_minimo) SELECT id_producto, 2, 2 FROM detalle_producto WHERE codigo_barras = '7501000001035';

INSERT INTO productos (nombre, descripcion, id_categoria) SELECT 'Rebozo verde', 'Rebozo verde, hecho a mano en Actopan', c.id_categoria FROM categorias c WHERE c.nombre = 'Textiles' AND NOT EXISTS (SELECT 1 FROM productos WHERE nombre = 'Rebozo verde');

INSERT IGNORE INTO detalle_producto (id_producto, codigo_barras, costo, precio, id_artesano) SELECT p.id_producto, '7501000001036', 265.00, 485.00, (SELECT a.id_artesano FROM artesanos a WHERE a.nombre = 'Miguel Cruz' LIMIT 1) FROM productos p WHERE p.nombre = 'Rebozo verde';

INSERT IGNORE INTO inventario (id_producto, cantidad, stock_minimo) SELECT id_producto, 0, 2 FROM detalle_producto WHERE codigo_barras = '7501000001036';

INSERT INTO productos (nombre, descripcion, id_categoria) SELECT 'Rebozo gris', 'Rebozo gris, hecho a mano en Actopan', c.id_categoria FROM categorias c WHERE c.nombre = 'Textiles' AND NOT EXISTS (SELECT 1 FROM productos WHERE nombre = 'Rebozo gris');

INSERT IGNORE INTO detalle_producto (id_producto, codigo_barras, costo, precio, id_artesano) SELECT p.id_producto, '7501000001037', 240.00, 440.00, (SELECT a.id_artesano FROM artesanos a WHERE a.nombre = 'Miguel Cruz' LIMIT 1) FROM productos p WHERE p.nombre = 'Rebozo gris';

INSERT IGNORE INTO inventario (id_producto, cantidad, stock_minimo) SELECT id_producto, 10, 2 FROM detalle_producto WHERE codigo_barras = '7501000001037';

INSERT INTO productos (nombre, descripcion, id_categoria) SELECT 'Rebozo mostaza', 'Rebozo mostaza, hecho a mano en Actopan', c.id_categoria FROM categorias c WHERE c.nombre = 'Textiles' AND NOT EXISTS (SELECT 1 FROM productos WHERE nombre = 'Rebozo mostaza');

INSERT IGNORE INTO detalle_producto (id_producto, codigo_barras, costo, precio, id_artesano) SELECT p.id_producto, '7501000001038', 250.00, 455.00, (SELECT a.id_artesano FROM artesanos a WHERE a.nombre = 'Miguel Cruz' LIMIT 1) FROM productos p WHERE p.nombre = 'Rebozo mostaza';

INSERT IGNORE INTO inventario (id_producto, cantidad, stock_minimo) SELECT id_producto, 17, 2 FROM detalle_producto WHERE codigo_barras = '7501000001038';

INSERT INTO productos (nombre, descripcion, id_categoria) SELECT 'Rebozo rosa', 'Rebozo rosa, hecho a mano en Actopan', c.id_categoria FROM categorias c WHERE c.nombre = 'Textiles' AND NOT EXISTS (SELECT 1 FROM productos WHERE nombre = 'Rebozo rosa');

INSERT IGNORE INTO detalle_producto (id_producto, codigo_barras, costo, precio, id_artesano) SELECT p.id_producto, '7501000001039', 260.00, 470.00, (SELECT a.id_artesano FROM artesanos a WHERE a.nombre = 'Miguel Cruz' LIMIT 1) FROM productos p WHERE p.nombre = 'Rebozo rosa';

INSERT IGNORE INTO inventario (id_producto, cantidad, stock_minimo) SELECT id_producto, 24, 2 FROM detalle_producto WHERE codigo_barras = '7501000001039';

INSERT INTO productos (nombre, descripcion, id_categoria) SELECT 'Servilleta bordada de flores', 'Servilleta bordada de flores, hecho a mano en Actopan', c.id_categoria FROM categorias c WHERE c.nombre = 'Textiles' AND NOT EXISTS (SELECT 1 FROM productos WHERE nombre = 'Servilleta bordada de flores');

INSERT IGNORE INTO detalle_producto (id_producto, codigo_barras, costo, precio, id_artesano) SELECT p.id_producto, '7501000001040', 35.00, 60.00, (SELECT a.id_artesano FROM artesanos a WHERE a.nombre = 'Miguel Cruz' LIMIT 1) FROM productos p WHERE p.nombre = 'Servilleta bordada de flores';

INSERT IGNORE INTO inventario (id_producto, cantidad, stock_minimo) SELECT id_producto, 2, 2 FROM detalle_producto WHERE codigo_barras = '7501000001040';

INSERT INTO productos (nombre, descripcion, id_categoria) SELECT 'Servilleta bordada de aves', 'Servilleta bordada de aves, hecho a mano en Actopan', c.id_categoria FROM categorias c WHERE c.nombre = 'Textiles' AND NOT EXISTS (SELECT 1 FROM productos WHERE nombre = 'Servilleta bordada de aves');

INSERT IGNORE INTO detalle_producto (id_producto, codigo_barras, costo, precio, id_artesano) SELECT p.id_producto, '7501000001041', 40.00, 75.00, (SELECT a.id_artesano FROM artesanos a WHERE a.nombre = 'Miguel Cruz' LIMIT 1) FROM productos p WHERE p.nombre = 'Servilleta bordada de aves';

INSERT IGNORE INTO inventario (id_producto, cantidad, stock_minimo) SELECT id_producto, 9, 2 FROM detalle_producto WHERE codigo_barras = '7501000001041';

INSERT INTO productos (nombre, descripcion, id_categoria) SELECT 'Servilleta bordada de mariposas', 'Servilleta bordada de mariposas, hecho a mano en Actopan', c.id_categoria FROM categorias c WHERE c.nombre = 'Textiles' AND NOT EXISTS (SELECT 1 FROM productos WHERE nombre = 'Servilleta bordada de mariposas');

INSERT IGNORE INTO detalle_producto (id_producto, codigo_barras, costo, precio, id_artesano) SELECT p.id_producto, '7501000001042', 50.00, 90.00, (SELECT a.id_artesano FROM artesanos a WHERE a.nombre = 'Miguel Cruz' LIMIT 1) FROM productos p WHERE p.nombre = 'Servilleta bordada de mariposas';

INSERT IGNORE INTO inventario (id_producto, cantidad, stock_minimo) SELECT id_producto, 16, 2 FROM detalle_producto WHERE codigo_barras = '7501000001042';

INSERT INTO productos (nombre, descripcion, id_categoria) SELECT 'Servilleta bordada geométrica', 'Servilleta bordada geométrica, hecho a mano en Actopan', c.id_categoria FROM categorias c WHERE c.nombre = 'Textiles' AND NOT EXISTS (SELECT 1 FROM productos WHERE nombre = 'Servilleta bordada geométrica');

INSERT IGNORE INTO detalle_producto (id_producto, codigo_barras, costo, precio, id_artesano) SELECT p.id_producto, '7501000001043', 60.00, 105.00, (SELECT a.id_artesano FROM artesanos a WHERE a.nombre = 'Miguel Cruz' LIMIT 1) FROM productos p WHERE p.nombre = 'Servilleta bordada geométrica';

INSERT IGNORE INTO inventario (id_producto, cantidad, stock_minimo) SELECT id_producto, 23, 2 FROM detalle_producto WHERE codigo_barras = '7501000001043';

INSERT INTO productos (nombre, descripcion, id_categoria) SELECT 'Tapete de lana chico', 'Tapete de lana chico, hecho a mano en Actopan', c.id_categoria FROM categorias c WHERE c.nombre = 'Textiles' AND NOT EXISTS (SELECT 1 FROM productos WHERE nombre = 'Tapete de lana chico');

INSERT IGNORE INTO detalle_producto (id_producto, codigo_barras, costo, precio, id_artesano) SELECT p.id_producto, '7501000001044', 210.00, 380.00, (SELECT a.id_artesano FROM artesanos a WHERE a.nombre = 'Miguel Cruz' LIMIT 1) FROM productos p WHERE p.nombre = 'Tapete de lana chico';

INSERT IGNORE INTO inventario (id_producto, cantidad, stock_minimo) SELECT id_producto, 1, 2 FROM detalle_producto WHERE codigo_barras = '7501000001044';

INSERT INTO productos (nombre, descripcion, id_categoria) SELECT 'Tapete de lana mediano', 'Tapete de lana mediano, hecho a mano en Actopan', c.id_categoria FROM categorias c WHERE c.nombre = 'Textiles' AND NOT EXISTS (SELECT 1 FROM productos WHERE nombre = 'Tapete de lana mediano');

INSERT IGNORE INTO detalle_producto (id_producto, codigo_barras, costo, precio, id_artesano) SELECT p.id_producto, '7501000001045', 215.00, 395.00, (SELECT a.id_artesano FROM artesanos a WHERE a.nombre = 'Miguel Cruz' LIMIT 1) FROM productos p WHERE p.nombre = 'Tapete de lana mediano';

INSERT IGNORE INTO inventario (id_producto, cantidad, stock_minimo) SELECT id_producto, 8, 2 FROM detalle_producto WHERE codigo_barras = '7501000001045';

INSERT INTO productos (nombre, descripcion, id_categoria) SELECT 'Tapete de lana grande', 'Tapete de lana grande, hecho a mano en Actopan', c.id_categoria FROM categorias c WHERE c.nombre = 'Textiles' AND NOT EXISTS (SELECT 1 FROM productos WHERE nombre = 'Tapete de lana grande');

INSERT IGNORE INTO detalle_producto (id_producto, codigo_barras, costo, precio, id_artesano) SELECT p.id_producto, '7501000001046', 225.00, 410.00, (SELECT a.id_artesano FROM artesanos a WHERE a.nombre = 'Miguel Cruz' LIMIT 1) FROM productos p WHERE p.nombre = 'Tapete de lana grande';

INSERT IGNORE INTO inventario (id_producto, cantidad, stock_minimo) SELECT id_producto, 15, 2 FROM detalle_producto WHERE codigo_barras = '7501000001046';

INSERT INTO productos (nombre, descripcion, id_categoria) SELECT 'Tapete de lana rojo', 'Tapete de lana rojo, hecho a mano en Actopan', c.id_categoria FROM categorias c WHERE c.nombre = 'Textiles' AND NOT EXISTS (SELECT 1 FROM productos WHERE nombre = 'Tapete de lana rojo');

INSERT IGNORE INTO detalle_producto (id_producto, codigo_barras, costo, precio, id_artesano) SELECT p.id_producto, '7501000001047', 235.00, 425.00, (SELECT a.id_artesano FROM artesanos a WHERE a.nombre = 'Miguel Cruz' LIMIT 1) FROM productos p WHERE p.nombre = 'Tapete de lana rojo';

INSERT IGNORE INTO inventario (id_producto, cantidad, stock_minimo) SELECT id_producto, 22, 2 FROM detalle_producto WHERE codigo_barras = '7501000001047';

INSERT INTO productos (nombre, descripcion, id_categoria) SELECT 'Tapete de lana azul', 'Tapete de lana azul, hecho a mano en Actopan', c.id_categoria FROM categorias c WHERE c.nombre = 'Textiles' AND NOT EXISTS (SELECT 1 FROM productos WHERE nombre = 'Tapete de lana azul');

INSERT IGNORE INTO detalle_producto (id_producto, codigo_barras, costo, precio, id_artesano) SELECT p.id_producto, '7501000001048', 210.00, 380.00, (SELECT a.id_artesano FROM artesanos a WHERE a.nombre = 'Miguel Cruz' LIMIT 1) FROM productos p WHERE p.nombre = 'Tapete de lana azul';

INSERT IGNORE INTO inventario (id_producto, cantidad, stock_minimo) SELECT id_producto, 29, 2 FROM detalle_producto WHERE codigo_barras = '7501000001048';

INSERT INTO productos (nombre, descripcion, id_categoria) SELECT 'Camino de mesa de flores', 'Camino de mesa de flores, hecho a mano en Actopan', c.id_categoria FROM categorias c WHERE c.nombre = 'Textiles' AND NOT EXISTS (SELECT 1 FROM productos WHERE nombre = 'Camino de mesa de flores');

INSERT IGNORE INTO detalle_producto (id_producto, codigo_barras, costo, precio, id_artesano) SELECT p.id_producto, '7501000001049', 115.00, 210.00, (SELECT a.id_artesano FROM artesanos a WHERE a.nombre = 'Miguel Cruz' LIMIT 1) FROM productos p WHERE p.nombre = 'Camino de mesa de flores';

INSERT IGNORE INTO inventario (id_producto, cantidad, stock_minimo) SELECT id_producto, 7, 2 FROM detalle_producto WHERE codigo_barras = '7501000001049';

INSERT INTO productos (nombre, descripcion, id_categoria) SELECT 'Camino de mesa otomí', 'Camino de mesa otomí, hecho a mano en Actopan', c.id_categoria FROM categorias c WHERE c.nombre = 'Textiles' AND NOT EXISTS (SELECT 1 FROM productos WHERE nombre = 'Camino de mesa otomí');

INSERT IGNORE INTO detalle_producto (id_producto, codigo_barras, costo, precio, id_artesano) SELECT p.id_producto, '7501000001050', 125.00, 225.00, (SELECT a.id_artesano FROM artesanos a WHERE a.nombre = 'Miguel Cruz' LIMIT 1) FROM productos p WHERE p.nombre = 'Camino de mesa otomí';

INSERT IGNORE INTO inventario (id_producto, cantidad, stock_minimo) SELECT id_producto, 14, 2 FROM detalle_producto WHERE codigo_barras = '7501000001050';

INSERT INTO productos (nombre, descripcion, id_categoria) SELECT 'Camino de mesa geométrico', 'Camino de mesa geométrico, hecho a mano en Actopan', c.id_categoria FROM categorias c WHERE c.nombre = 'Textiles' AND NOT EXISTS (SELECT 1 FROM productos WHERE nombre = 'Camino de mesa geométrico');

INSERT IGNORE INTO detalle_producto (id_producto, codigo_barras, costo, precio, id_artesano) SELECT p.id_producto, '7501000001051', 130.00, 240.00, (SELECT a.id_artesano FROM artesanos a WHERE a.nombre = 'Miguel Cruz' LIMIT 1) FROM productos p WHERE p.nombre = 'Camino de mesa geométrico';

INSERT IGNORE INTO inventario (id_producto, cantidad, stock_minimo) SELECT id_producto, 21, 2 FROM detalle_producto WHERE codigo_barras = '7501000001051';

INSERT INTO productos (nombre, descripcion, id_categoria) SELECT 'Camino de mesa tricolor', 'Camino de mesa tricolor, hecho a mano en Actopan', c.id_categoria FROM categorias c WHERE c.nombre = 'Textiles' AND NOT EXISTS (SELECT 1 FROM productos WHERE nombre = 'Camino de mesa tricolor');

INSERT IGNORE INTO detalle_producto (id_producto, codigo_barras, costo, precio, id_artesano) SELECT p.id_producto, '7501000001052', 140.00, 255.00, (SELECT a.id_artesano FROM artesanos a WHERE a.nombre = 'Miguel Cruz' LIMIT 1) FROM productos p WHERE p.nombre = 'Camino de mesa tricolor';

INSERT IGNORE INTO inventario (id_producto, cantidad, stock_minimo) SELECT id_producto, 28, 2 FROM detalle_producto WHERE codigo_barras = '7501000001052';

INSERT INTO productos (nombre, descripcion, id_categoria) SELECT 'Bolsa de manta chica', 'Bolsa de manta chica, hecho a mano en Actopan', c.id_categoria FROM categorias c WHERE c.nombre = 'Textiles' AND NOT EXISTS (SELECT 1 FROM productos WHERE nombre = 'Bolsa de manta chica');

INSERT IGNORE INTO detalle_producto (id_producto, codigo_barras, costo, precio, id_artesano) SELECT p.id_producto, '7501000001053', 75.00, 140.00, (SELECT a.id_artesano FROM artesanos a WHERE a.nombre = 'Miguel Cruz' LIMIT 1) FROM productos p WHERE p.nombre = 'Bolsa de manta chica';

INSERT IGNORE INTO inventario (id_producto, cantidad, stock_minimo) SELECT id_producto, 6, 2 FROM detalle_producto WHERE codigo_barras = '7501000001053';

INSERT INTO productos (nombre, descripcion, id_categoria) SELECT 'Bolsa de manta mediana', 'Bolsa de manta mediana, hecho a mano en Actopan', c.id_categoria FROM categorias c WHERE c.nombre = 'Textiles' AND NOT EXISTS (SELECT 1 FROM productos WHERE nombre = 'Bolsa de manta mediana');

INSERT IGNORE INTO detalle_producto (id_producto, codigo_barras, costo, precio, id_artesano) SELECT p.id_producto, '7501000001054', 85.00, 155.00, (SELECT a.id_artesano FROM artesanos a WHERE a.nombre = 'Miguel Cruz' LIMIT 1) FROM productos p WHERE p.nombre = 'Bolsa de manta mediana';

INSERT IGNORE INTO inventario (id_producto, cantidad, stock_minimo) SELECT id_producto, 13, 2 FROM detalle_producto WHERE codigo_barras = '7501000001054';

INSERT INTO productos (nombre, descripcion, id_categoria) SELECT 'Bolsa de manta grande', 'Bolsa de manta grande, hecho a mano en Actopan', c.id_categoria FROM categorias c WHERE c.nombre = 'Textiles' AND NOT EXISTS (SELECT 1 FROM productos WHERE nombre = 'Bolsa de manta grande');

INSERT IGNORE INTO detalle_producto (id_producto, codigo_barras, costo, precio, id_artesano) SELECT p.id_producto, '7501000001055', 95.00, 170.00, (SELECT a.id_artesano FROM artesanos a WHERE a.nombre = 'Miguel Cruz' LIMIT 1) FROM productos p WHERE p.nombre = 'Bolsa de manta grande';

INSERT IGNORE INTO inventario (id_producto, cantidad, stock_minimo) SELECT id_producto, 20, 2 FROM detalle_producto WHERE codigo_barras = '7501000001055';

INSERT INTO productos (nombre, descripcion, id_categoria) SELECT 'Bolsa de manta bordada', 'Bolsa de manta bordada, hecho a mano en Actopan', c.id_categoria FROM categorias c WHERE c.nombre = 'Textiles' AND NOT EXISTS (SELECT 1 FROM productos WHERE nombre = 'Bolsa de manta bordada');

INSERT IGNORE INTO detalle_producto (id_producto, codigo_barras, costo, precio, id_artesano) SELECT p.id_producto, '7501000001056', 100.00, 185.00, (SELECT a.id_artesano FROM artesanos a WHERE a.nombre = 'Miguel Cruz' LIMIT 1) FROM productos p WHERE p.nombre = 'Bolsa de manta bordada';

INSERT IGNORE INTO inventario (id_producto, cantidad, stock_minimo) SELECT id_producto, 27, 2 FROM detalle_producto WHERE codigo_barras = '7501000001056';

INSERT INTO productos (nombre, descripcion, id_categoria) SELECT 'Cojín otomí azul', 'Cojín otomí azul, hecho a mano en Actopan', c.id_categoria FROM categorias c WHERE c.nombre = 'Textiles' AND NOT EXISTS (SELECT 1 FROM productos WHERE nombre = 'Cojín otomí azul');

INSERT IGNORE INTO detalle_producto (id_producto, codigo_barras, costo, precio, id_artesano) SELECT p.id_producto, '7501000001057', 105.00, 190.00, (SELECT a.id_artesano FROM artesanos a WHERE a.nombre = 'Miguel Cruz' LIMIT 1) FROM productos p WHERE p.nombre = 'Cojín otomí azul';

INSERT IGNORE INTO inventario (id_producto, cantidad, stock_minimo) SELECT id_producto, 5, 2 FROM detalle_producto WHERE codigo_barras = '7501000001057';

INSERT INTO productos (nombre, descripcion, id_categoria) SELECT 'Cojín otomí rojo', 'Cojín otomí rojo, hecho a mano en Actopan', c.id_categoria FROM categorias c WHERE c.nombre = 'Textiles' AND NOT EXISTS (SELECT 1 FROM productos WHERE nombre = 'Cojín otomí rojo');

INSERT IGNORE INTO detalle_producto (id_producto, codigo_barras, costo, precio, id_artesano) SELECT p.id_producto, '7501000001058', 115.00, 205.00, (SELECT a.id_artesano FROM artesanos a WHERE a.nombre = 'Miguel Cruz' LIMIT 1) FROM productos p WHERE p.nombre = 'Cojín otomí rojo';

INSERT IGNORE INTO inventario (id_producto, cantidad, stock_minimo) SELECT id_producto, 1, 2 FROM detalle_producto WHERE codigo_barras = '7501000001058';

INSERT INTO productos (nombre, descripcion, id_categoria) SELECT 'Cojín otomí verde', 'Cojín otomí verde, hecho a mano en Actopan', c.id_categoria FROM categorias c WHERE c.nombre = 'Textiles' AND NOT EXISTS (SELECT 1 FROM productos WHERE nombre = 'Cojín otomí verde');

INSERT IGNORE INTO detalle_producto (id_producto, codigo_barras, costo, precio, id_artesano) SELECT p.id_producto, '7501000001059', 120.00, 220.00, (SELECT a.id_artesano FROM artesanos a WHERE a.nombre = 'Miguel Cruz' LIMIT 1) FROM productos p WHERE p.nombre = 'Cojín otomí verde';

INSERT IGNORE INTO inventario (id_producto, cantidad, stock_minimo) SELECT id_producto, 19, 2 FROM detalle_producto WHERE codigo_barras = '7501000001059';

INSERT INTO productos (nombre, descripcion, id_categoria) SELECT 'Cojín otomí amarillo', 'Cojín otomí amarillo, hecho a mano en Actopan', c.id_categoria FROM categorias c WHERE c.nombre = 'Textiles' AND NOT EXISTS (SELECT 1 FROM productos WHERE nombre = 'Cojín otomí amarillo');

INSERT IGNORE INTO detalle_producto (id_producto, codigo_barras, costo, precio, id_artesano) SELECT p.id_producto, '7501000001060', 130.00, 235.00, (SELECT a.id_artesano FROM artesanos a WHERE a.nombre = 'Miguel Cruz' LIMIT 1) FROM productos p WHERE p.nombre = 'Cojín otomí amarillo';

INSERT IGNORE INTO inventario (id_producto, cantidad, stock_minimo) SELECT id_producto, 26, 2 FROM detalle_producto WHERE codigo_barras = '7501000001060';

INSERT INTO productos (nombre, descripcion, id_categoria) SELECT 'Delantal bordado de flores', 'Delantal bordado de flores, hecho a mano en Actopan', c.id_categoria FROM categorias c WHERE c.nombre = 'Textiles' AND NOT EXISTS (SELECT 1 FROM productos WHERE nombre = 'Delantal bordado de flores');

INSERT IGNORE INTO detalle_producto (id_producto, codigo_barras, costo, precio, id_artesano) SELECT p.id_producto, '7501000001061', 95.00, 170.00, (SELECT a.id_artesano FROM artesanos a WHERE a.nombre = 'Miguel Cruz' LIMIT 1) FROM productos p WHERE p.nombre = 'Delantal bordado de flores';

INSERT IGNORE INTO inventario (id_producto, cantidad, stock_minimo) SELECT id_producto, 4, 2 FROM detalle_producto WHERE codigo_barras = '7501000001061';

INSERT INTO productos (nombre, descripcion, id_categoria) SELECT 'Delantal bordado tradicional', 'Delantal bordado tradicional, hecho a mano en Actopan', c.id_categoria FROM categorias c WHERE c.nombre = 'Textiles' AND NOT EXISTS (SELECT 1 FROM productos WHERE nombre = 'Delantal bordado tradicional');

INSERT IGNORE INTO detalle_producto (id_producto, codigo_barras, costo, precio, id_artesano) SELECT p.id_producto, '7501000001062', 100.00, 185.00, (SELECT a.id_artesano FROM artesanos a WHERE a.nombre = 'Miguel Cruz' LIMIT 1) FROM productos p WHERE p.nombre = 'Delantal bordado tradicional';

INSERT IGNORE INTO inventario (id_producto, cantidad, stock_minimo) SELECT id_producto, 11, 2 FROM detalle_producto WHERE codigo_barras = '7501000001062';

INSERT INTO productos (nombre, descripcion, id_categoria) SELECT 'Delantal bordado liso', 'Delantal bordado liso, hecho a mano en Actopan', c.id_categoria FROM categorias c WHERE c.nombre = 'Textiles' AND NOT EXISTS (SELECT 1 FROM productos WHERE nombre = 'Delantal bordado liso');

INSERT IGNORE INTO detalle_producto (id_producto, codigo_barras, costo, precio, id_artesano) SELECT p.id_producto, '7501000001063', 110.00, 200.00, (SELECT a.id_artesano FROM artesanos a WHERE a.nombre = 'Miguel Cruz' LIMIT 1) FROM productos p WHERE p.nombre = 'Delantal bordado liso';

INSERT IGNORE INTO inventario (id_producto, cantidad, stock_minimo) SELECT id_producto, 18, 2 FROM detalle_producto WHERE codigo_barras = '7501000001063';

INSERT INTO productos (nombre, descripcion, id_categoria) SELECT 'Delantal bordado de cocina', 'Delantal bordado de cocina, hecho a mano en Actopan', c.id_categoria FROM categorias c WHERE c.nombre = 'Textiles' AND NOT EXISTS (SELECT 1 FROM productos WHERE nombre = 'Delantal bordado de cocina');

INSERT IGNORE INTO detalle_producto (id_producto, codigo_barras, costo, precio, id_artesano) SELECT p.id_producto, '7501000001064', 120.00, 215.00, (SELECT a.id_artesano FROM artesanos a WHERE a.nombre = 'Miguel Cruz' LIMIT 1) FROM productos p WHERE p.nombre = 'Delantal bordado de cocina';

INSERT IGNORE INTO inventario (id_producto, cantidad, stock_minimo) SELECT id_producto, 25, 2 FROM detalle_producto WHERE codigo_barras = '7501000001064';

INSERT INTO productos (nombre, descripcion, id_categoria) SELECT 'Jarra de barro chica', 'Jarra de barro chica, hecho a mano en Tulancingo', c.id_categoria FROM categorias c WHERE c.nombre = 'Cerámica y barro' AND NOT EXISTS (SELECT 1 FROM productos WHERE nombre = 'Jarra de barro chica');

INSERT IGNORE INTO detalle_producto (id_producto, codigo_barras, costo, precio, id_artesano) SELECT p.id_producto, '7501000001065', 60.00, 110.00, (SELECT a.id_artesano FROM artesanos a WHERE a.nombre = 'Lucía Ramírez' LIMIT 1) FROM productos p WHERE p.nombre = 'Jarra de barro chica';

INSERT IGNORE INTO inventario (id_producto, cantidad, stock_minimo) SELECT id_producto, 3, 2 FROM detalle_producto WHERE codigo_barras = '7501000001065';

INSERT INTO productos (nombre, descripcion, id_categoria) SELECT 'Jarra de barro grande', 'Jarra de barro grande, hecho a mano en Tulancingo', c.id_categoria FROM categorias c WHERE c.nombre = 'Cerámica y barro' AND NOT EXISTS (SELECT 1 FROM productos WHERE nombre = 'Jarra de barro grande');

INSERT IGNORE INTO detalle_producto (id_producto, codigo_barras, costo, precio, id_artesano) SELECT p.id_producto, '7501000001066', 70.00, 125.00, (SELECT a.id_artesano FROM artesanos a WHERE a.nombre = 'Lucía Ramírez' LIMIT 1) FROM productos p WHERE p.nombre = 'Jarra de barro grande';

INSERT IGNORE INTO inventario (id_producto, cantidad, stock_minimo) SELECT id_producto, 10, 2 FROM detalle_producto WHERE codigo_barras = '7501000001066';

INSERT INTO productos (nombre, descripcion, id_categoria) SELECT 'Jarra de barro vidriada', 'Jarra de barro vidriada, hecho a mano en Tulancingo', c.id_categoria FROM categorias c WHERE c.nombre = 'Cerámica y barro' AND NOT EXISTS (SELECT 1 FROM productos WHERE nombre = 'Jarra de barro vidriada');

INSERT IGNORE INTO detalle_producto (id_producto, codigo_barras, costo, precio, id_artesano) SELECT p.id_producto, '7501000001067', 75.00, 140.00, (SELECT a.id_artesano FROM artesanos a WHERE a.nombre = 'Lucía Ramírez' LIMIT 1) FROM productos p WHERE p.nombre = 'Jarra de barro vidriada';

INSERT IGNORE INTO inventario (id_producto, cantidad, stock_minimo) SELECT id_producto, 17, 2 FROM detalle_producto WHERE codigo_barras = '7501000001067';

INSERT INTO productos (nombre, descripcion, id_categoria) SELECT 'Jarra de barro azul', 'Jarra de barro azul, hecho a mano en Tulancingo', c.id_categoria FROM categorias c WHERE c.nombre = 'Cerámica y barro' AND NOT EXISTS (SELECT 1 FROM productos WHERE nombre = 'Jarra de barro azul');

INSERT IGNORE INTO detalle_producto (id_producto, codigo_barras, costo, precio, id_artesano) SELECT p.id_producto, '7501000001068', 85.00, 155.00, (SELECT a.id_artesano FROM artesanos a WHERE a.nombre = 'Lucía Ramírez' LIMIT 1) FROM productos p WHERE p.nombre = 'Jarra de barro azul';

INSERT IGNORE INTO inventario (id_producto, cantidad, stock_minimo) SELECT id_producto, 24, 2 FROM detalle_producto WHERE codigo_barras = '7501000001068';

INSERT INTO productos (nombre, descripcion, id_categoria) SELECT 'Plato de barro hondo', 'Plato de barro hondo, hecho a mano en Tulancingo', c.id_categoria FROM categorias c WHERE c.nombre = 'Cerámica y barro' AND NOT EXISTS (SELECT 1 FROM productos WHERE nombre = 'Plato de barro hondo');

INSERT IGNORE INTO detalle_producto (id_producto, codigo_barras, costo, precio, id_artesano) SELECT p.id_producto, '7501000001069', 45.00, 85.00, (SELECT a.id_artesano FROM artesanos a WHERE a.nombre = 'Lucía Ramírez' LIMIT 1) FROM productos p WHERE p.nombre = 'Plato de barro hondo';

INSERT IGNORE INTO inventario (id_producto, cantidad, stock_minimo) SELECT id_producto, 2, 2 FROM detalle_producto WHERE codigo_barras = '7501000001069';

INSERT INTO productos (nombre, descripcion, id_categoria) SELECT 'Plato de barro extendido', 'Plato de barro extendido, hecho a mano en Tulancingo', c.id_categoria FROM categorias c WHERE c.nombre = 'Cerámica y barro' AND NOT EXISTS (SELECT 1 FROM productos WHERE nombre = 'Plato de barro extendido');

INSERT IGNORE INTO detalle_producto (id_producto, codigo_barras, costo, precio, id_artesano) SELECT p.id_producto, '7501000001070', 55.00, 100.00, (SELECT a.id_artesano FROM artesanos a WHERE a.nombre = 'Lucía Ramírez' LIMIT 1) FROM productos p WHERE p.nombre = 'Plato de barro extendido';

INSERT IGNORE INTO inventario (id_producto, cantidad, stock_minimo) SELECT id_producto, 9, 2 FROM detalle_producto WHERE codigo_barras = '7501000001070';

INSERT INTO productos (nombre, descripcion, id_categoria) SELECT 'Plato de barro pequeño', 'Plato de barro pequeño, hecho a mano en Tulancingo', c.id_categoria FROM categorias c WHERE c.nombre = 'Cerámica y barro' AND NOT EXISTS (SELECT 1 FROM productos WHERE nombre = 'Plato de barro pequeño');

INSERT IGNORE INTO detalle_producto (id_producto, codigo_barras, costo, precio, id_artesano) SELECT p.id_producto, '7501000001071', 65.00, 115.00, (SELECT a.id_artesano FROM artesanos a WHERE a.nombre = 'Lucía Ramírez' LIMIT 1) FROM productos p WHERE p.nombre = 'Plato de barro pequeño';

INSERT IGNORE INTO inventario (id_producto, cantidad, stock_minimo) SELECT id_producto, 16, 2 FROM detalle_producto WHERE codigo_barras = '7501000001071';

INSERT INTO productos (nombre, descripcion, id_categoria) SELECT 'Plato de barro grande', 'Plato de barro grande, hecho a mano en Tulancingo', c.id_categoria FROM categorias c WHERE c.nombre = 'Cerámica y barro' AND NOT EXISTS (SELECT 1 FROM productos WHERE nombre = 'Plato de barro grande');

INSERT IGNORE INTO detalle_producto (id_producto, codigo_barras, costo, precio, id_artesano) SELECT p.id_producto, '7501000001072', 70.00, 130.00, (SELECT a.id_artesano FROM artesanos a WHERE a.nombre = 'Lucía Ramírez' LIMIT 1) FROM productos p WHERE p.nombre = 'Plato de barro grande';

INSERT IGNORE INTO inventario (id_producto, cantidad, stock_minimo) SELECT id_producto, 23, 2 FROM detalle_producto WHERE codigo_barras = '7501000001072';

INSERT INTO productos (nombre, descripcion, id_categoria) SELECT 'Plato de barro blanco', 'Plato de barro blanco, hecho a mano en Tulancingo', c.id_categoria FROM categorias c WHERE c.nombre = 'Cerámica y barro' AND NOT EXISTS (SELECT 1 FROM productos WHERE nombre = 'Plato de barro blanco');

INSERT IGNORE INTO detalle_producto (id_producto, codigo_barras, costo, precio, id_artesano) SELECT p.id_producto, '7501000001073', 45.00, 85.00, (SELECT a.id_artesano FROM artesanos a WHERE a.nombre = 'Lucía Ramírez' LIMIT 1) FROM productos p WHERE p.nombre = 'Plato de barro blanco';

INSERT IGNORE INTO inventario (id_producto, cantidad, stock_minimo) SELECT id_producto, 0, 2 FROM detalle_producto WHERE codigo_barras = '7501000001073';

INSERT INTO productos (nombre, descripcion, id_categoria) SELECT 'Plato de barro azul', 'Plato de barro azul, hecho a mano en Tulancingo', c.id_categoria FROM categorias c WHERE c.nombre = 'Cerámica y barro' AND NOT EXISTS (SELECT 1 FROM productos WHERE nombre = 'Plato de barro azul');

INSERT IGNORE INTO detalle_producto (id_producto, codigo_barras, costo, precio, id_artesano) SELECT p.id_producto, '7501000001074', 55.00, 100.00, (SELECT a.id_artesano FROM artesanos a WHERE a.nombre = 'Lucía Ramírez' LIMIT 1) FROM productos p WHERE p.nombre = 'Plato de barro azul';

INSERT IGNORE INTO inventario (id_producto, cantidad, stock_minimo) SELECT id_producto, 8, 2 FROM detalle_producto WHERE codigo_barras = '7501000001074';

INSERT INTO productos (nombre, descripcion, id_categoria) SELECT 'Taza de barro blanca', 'Taza de barro blanca, hecho a mano en Tulancingo', c.id_categoria FROM categorias c WHERE c.nombre = 'Cerámica y barro' AND NOT EXISTS (SELECT 1 FROM productos WHERE nombre = 'Taza de barro blanca');

INSERT IGNORE INTO detalle_producto (id_producto, codigo_barras, costo, precio, id_artesano) SELECT p.id_producto, '7501000001075', 40.00, 70.00, (SELECT a.id_artesano FROM artesanos a WHERE a.nombre = 'Lucía Ramírez' LIMIT 1) FROM productos p WHERE p.nombre = 'Taza de barro blanca';

INSERT IGNORE INTO inventario (id_producto, cantidad, stock_minimo) SELECT id_producto, 15, 2 FROM detalle_producto WHERE codigo_barras = '7501000001075';

INSERT INTO productos (nombre, descripcion, id_categoria) SELECT 'Taza de barro azul', 'Taza de barro azul, hecho a mano en Tulancingo', c.id_categoria FROM categorias c WHERE c.nombre = 'Cerámica y barro' AND NOT EXISTS (SELECT 1 FROM productos WHERE nombre = 'Taza de barro azul');

INSERT IGNORE INTO detalle_producto (id_producto, codigo_barras, costo, precio, id_artesano) SELECT p.id_producto, '7501000001076', 45.00, 85.00, (SELECT a.id_artesano FROM artesanos a WHERE a.nombre = 'Lucía Ramírez' LIMIT 1) FROM productos p WHERE p.nombre = 'Taza de barro azul';

INSERT IGNORE INTO inventario (id_producto, cantidad, stock_minimo) SELECT id_producto, 22, 2 FROM detalle_producto WHERE codigo_barras = '7501000001076';

INSERT INTO productos (nombre, descripcion, id_categoria) SELECT 'Taza de barro verde', 'Taza de barro verde, hecho a mano en Tulancingo', c.id_categoria FROM categorias c WHERE c.nombre = 'Cerámica y barro' AND NOT EXISTS (SELECT 1 FROM productos WHERE nombre = 'Taza de barro verde');

INSERT IGNORE INTO detalle_producto (id_producto, codigo_barras, costo, precio, id_artesano) SELECT p.id_producto, '7501000001077', 55.00, 100.00, (SELECT a.id_artesano FROM artesanos a WHERE a.nombre = 'Lucía Ramírez' LIMIT 1) FROM productos p WHERE p.nombre = 'Taza de barro verde';

INSERT IGNORE INTO inventario (id_producto, cantidad, stock_minimo) SELECT id_producto, 29, 2 FROM detalle_producto WHERE codigo_barras = '7501000001077';

INSERT INTO productos (nombre, descripcion, id_categoria) SELECT 'Taza de barro con asa grande', 'Taza de barro con asa grande, hecho a mano en Tulancingo', c.id_categoria FROM categorias c WHERE c.nombre = 'Cerámica y barro' AND NOT EXISTS (SELECT 1 FROM productos WHERE nombre = 'Taza de barro con asa grande');

INSERT IGNORE INTO detalle_producto (id_producto, codigo_barras, costo, precio, id_artesano) SELECT p.id_producto, '7501000001078', 65.00, 115.00, (SELECT a.id_artesano FROM artesanos a WHERE a.nombre = 'Lucía Ramírez' LIMIT 1) FROM productos p WHERE p.nombre = 'Taza de barro con asa grande';

INSERT IGNORE INTO inventario (id_producto, cantidad, stock_minimo) SELECT id_producto, 7, 2 FROM detalle_producto WHERE codigo_barras = '7501000001078';

INSERT INTO productos (nombre, descripcion, id_categoria) SELECT 'Taza de barro para café', 'Taza de barro para café, hecho a mano en Tulancingo', c.id_categoria FROM categorias c WHERE c.nombre = 'Cerámica y barro' AND NOT EXISTS (SELECT 1 FROM productos WHERE nombre = 'Taza de barro para café');

INSERT IGNORE INTO detalle_producto (id_producto, codigo_barras, costo, precio, id_artesano) SELECT p.id_producto, '7501000001079', 40.00, 70.00, (SELECT a.id_artesano FROM artesanos a WHERE a.nombre = 'Lucía Ramírez' LIMIT 1) FROM productos p WHERE p.nombre = 'Taza de barro para café';

INSERT IGNORE INTO inventario (id_producto, cantidad, stock_minimo) SELECT id_producto, 14, 2 FROM detalle_producto WHERE codigo_barras = '7501000001079';

INSERT INTO productos (nombre, descripcion, id_categoria) SELECT 'Cazuela chica', 'Cazuela chica, hecho a mano en Tulancingo', c.id_categoria FROM categorias c WHERE c.nombre = 'Cerámica y barro' AND NOT EXISTS (SELECT 1 FROM productos WHERE nombre = 'Cazuela chica');

INSERT IGNORE INTO detalle_producto (id_producto, codigo_barras, costo, precio, id_artesano) SELECT p.id_producto, '7501000001080', 90.00, 160.00, (SELECT a.id_artesano FROM artesanos a WHERE a.nombre = 'Lucía Ramírez' LIMIT 1) FROM productos p WHERE p.nombre = 'Cazuela chica';

INSERT IGNORE INTO inventario (id_producto, cantidad, stock_minimo) SELECT id_producto, 21, 2 FROM detalle_producto WHERE codigo_barras = '7501000001080';

INSERT INTO productos (nombre, descripcion, id_categoria) SELECT 'Cazuela mediana', 'Cazuela mediana, hecho a mano en Tulancingo', c.id_categoria FROM categorias c WHERE c.nombre = 'Cerámica y barro' AND NOT EXISTS (SELECT 1 FROM productos WHERE nombre = 'Cazuela mediana');

INSERT IGNORE INTO detalle_producto (id_producto, codigo_barras, costo, precio, id_artesano) SELECT p.id_producto, '7501000001081', 95.00, 175.00, (SELECT a.id_artesano FROM artesanos a WHERE a.nombre = 'Lucía Ramírez' LIMIT 1) FROM productos p WHERE p.nombre = 'Cazuela mediana';

INSERT IGNORE INTO inventario (id_producto, cantidad, stock_minimo) SELECT id_producto, 2, 2 FROM detalle_producto WHERE codigo_barras = '7501000001081';

INSERT INTO productos (nombre, descripcion, id_categoria) SELECT 'Cazuela grande', 'Cazuela grande, hecho a mano en Tulancingo', c.id_categoria FROM categorias c WHERE c.nombre = 'Cerámica y barro' AND NOT EXISTS (SELECT 1 FROM productos WHERE nombre = 'Cazuela grande');

INSERT IGNORE INTO detalle_producto (id_producto, codigo_barras, costo, precio, id_artesano) SELECT p.id_producto, '7501000001082', 105.00, 190.00, (SELECT a.id_artesano FROM artesanos a WHERE a.nombre = 'Lucía Ramírez' LIMIT 1) FROM productos p WHERE p.nombre = 'Cazuela grande';

INSERT IGNORE INTO inventario (id_producto, cantidad, stock_minimo) SELECT id_producto, 6, 2 FROM detalle_producto WHERE codigo_barras = '7501000001082';

INSERT INTO productos (nombre, descripcion, id_categoria) SELECT 'Cazuela con tapa', 'Cazuela con tapa, hecho a mano en Tulancingo', c.id_categoria FROM categorias c WHERE c.nombre = 'Cerámica y barro' AND NOT EXISTS (SELECT 1 FROM productos WHERE nombre = 'Cazuela con tapa');

INSERT IGNORE INTO detalle_producto (id_producto, codigo_barras, costo, precio, id_artesano) SELECT p.id_producto, '7501000001083', 115.00, 205.00, (SELECT a.id_artesano FROM artesanos a WHERE a.nombre = 'Lucía Ramírez' LIMIT 1) FROM productos p WHERE p.nombre = 'Cazuela con tapa';

INSERT IGNORE INTO inventario (id_producto, cantidad, stock_minimo) SELECT id_producto, 13, 2 FROM detalle_producto WHERE codigo_barras = '7501000001083';

INSERT INTO productos (nombre, descripcion, id_categoria) SELECT 'Maceta de barro chica', 'Maceta de barro chica, hecho a mano en Tulancingo', c.id_categoria FROM categorias c WHERE c.nombre = 'Cerámica y barro' AND NOT EXISTS (SELECT 1 FROM productos WHERE nombre = 'Maceta de barro chica');

INSERT IGNORE INTO detalle_producto (id_producto, codigo_barras, costo, precio, id_artesano) SELECT p.id_producto, '7501000001084', 50.00, 90.00, (SELECT a.id_artesano FROM artesanos a WHERE a.nombre = 'Lucía Ramírez' LIMIT 1) FROM productos p WHERE p.nombre = 'Maceta de barro chica';

INSERT IGNORE INTO inventario (id_producto, cantidad, stock_minimo) SELECT id_producto, 20, 2 FROM detalle_producto WHERE codigo_barras = '7501000001084';

INSERT INTO productos (nombre, descripcion, id_categoria) SELECT 'Maceta de barro mediana', 'Maceta de barro mediana, hecho a mano en Tulancingo', c.id_categoria FROM categorias c WHERE c.nombre = 'Cerámica y barro' AND NOT EXISTS (SELECT 1 FROM productos WHERE nombre = 'Maceta de barro mediana');

INSERT IGNORE INTO detalle_producto (id_producto, codigo_barras, costo, precio, id_artesano) SELECT p.id_producto, '7501000001085', 60.00, 105.00, (SELECT a.id_artesano FROM artesanos a WHERE a.nombre = 'Lucía Ramírez' LIMIT 1) FROM productos p WHERE p.nombre = 'Maceta de barro mediana';

INSERT IGNORE INTO inventario (id_producto, cantidad, stock_minimo) SELECT id_producto, 27, 2 FROM detalle_producto WHERE codigo_barras = '7501000001085';

INSERT INTO productos (nombre, descripcion, id_categoria) SELECT 'Maceta de barro grande', 'Maceta de barro grande, hecho a mano en Tulancingo', c.id_categoria FROM categorias c WHERE c.nombre = 'Cerámica y barro' AND NOT EXISTS (SELECT 1 FROM productos WHERE nombre = 'Maceta de barro grande');

INSERT IGNORE INTO detalle_producto (id_producto, codigo_barras, costo, precio, id_artesano) SELECT p.id_producto, '7501000001086', 65.00, 120.00, (SELECT a.id_artesano FROM artesanos a WHERE a.nombre = 'Lucía Ramírez' LIMIT 1) FROM productos p WHERE p.nombre = 'Maceta de barro grande';

INSERT IGNORE INTO inventario (id_producto, cantidad, stock_minimo) SELECT id_producto, 5, 2 FROM detalle_producto WHERE codigo_barras = '7501000001086';

INSERT INTO productos (nombre, descripcion, id_categoria) SELECT 'Maceta de barro pintada', 'Maceta de barro pintada, hecho a mano en Tulancingo', c.id_categoria FROM categorias c WHERE c.nombre = 'Cerámica y barro' AND NOT EXISTS (SELECT 1 FROM productos WHERE nombre = 'Maceta de barro pintada');

INSERT IGNORE INTO detalle_producto (id_producto, codigo_barras, costo, precio, id_artesano) SELECT p.id_producto, '7501000001087', 75.00, 135.00, (SELECT a.id_artesano FROM artesanos a WHERE a.nombre = 'Lucía Ramírez' LIMIT 1) FROM productos p WHERE p.nombre = 'Maceta de barro pintada';

INSERT IGNORE INTO inventario (id_producto, cantidad, stock_minimo) SELECT id_producto, 12, 2 FROM detalle_producto WHERE codigo_barras = '7501000001087';

INSERT INTO productos (nombre, descripcion, id_categoria) SELECT 'Florero de barro alto', 'Florero de barro alto, hecho a mano en Tulancingo', c.id_categoria FROM categorias c WHERE c.nombre = 'Cerámica y barro' AND NOT EXISTS (SELECT 1 FROM productos WHERE nombre = 'Florero de barro alto');

INSERT IGNORE INTO detalle_producto (id_producto, codigo_barras, costo, precio, id_artesano) SELECT p.id_producto, '7501000001088', 70.00, 130.00, (SELECT a.id_artesano FROM artesanos a WHERE a.nombre = 'Lucía Ramírez' LIMIT 1) FROM productos p WHERE p.nombre = 'Florero de barro alto';

INSERT IGNORE INTO inventario (id_producto, cantidad, stock_minimo) SELECT id_producto, 19, 2 FROM detalle_producto WHERE codigo_barras = '7501000001088';

INSERT INTO productos (nombre, descripcion, id_categoria) SELECT 'Florero de barro bajo', 'Florero de barro bajo, hecho a mano en Tulancingo', c.id_categoria FROM categorias c WHERE c.nombre = 'Cerámica y barro' AND NOT EXISTS (SELECT 1 FROM productos WHERE nombre = 'Florero de barro bajo');

INSERT IGNORE INTO detalle_producto (id_producto, codigo_barras, costo, precio, id_artesano) SELECT p.id_producto, '7501000001089', 80.00, 145.00, (SELECT a.id_artesano FROM artesanos a WHERE a.nombre = 'Lucía Ramírez' LIMIT 1) FROM productos p WHERE p.nombre = 'Florero de barro bajo';

INSERT IGNORE INTO inventario (id_producto, cantidad, stock_minimo) SELECT id_producto, 26, 2 FROM detalle_producto WHERE codigo_barras = '7501000001089';

INSERT INTO productos (nombre, descripcion, id_categoria) SELECT 'Florero de barro pintado', 'Florero de barro pintado, hecho a mano en Tulancingo', c.id_categoria FROM categorias c WHERE c.nombre = 'Cerámica y barro' AND NOT EXISTS (SELECT 1 FROM productos WHERE nombre = 'Florero de barro pintado');

INSERT IGNORE INTO detalle_producto (id_producto, codigo_barras, costo, precio, id_artesano) SELECT p.id_producto, '7501000001090', 90.00, 160.00, (SELECT a.id_artesano FROM artesanos a WHERE a.nombre = 'Lucía Ramírez' LIMIT 1) FROM productos p WHERE p.nombre = 'Florero de barro pintado';

INSERT IGNORE INTO inventario (id_producto, cantidad, stock_minimo) SELECT id_producto, 4, 2 FROM detalle_producto WHERE codigo_barras = '7501000001090';

INSERT INTO productos (nombre, descripcion, id_categoria) SELECT 'Florero de barro negro', 'Florero de barro negro, hecho a mano en Tulancingo', c.id_categoria FROM categorias c WHERE c.nombre = 'Cerámica y barro' AND NOT EXISTS (SELECT 1 FROM productos WHERE nombre = 'Florero de barro negro');

INSERT IGNORE INTO detalle_producto (id_producto, codigo_barras, costo, precio, id_artesano) SELECT p.id_producto, '7501000001091', 95.00, 175.00, (SELECT a.id_artesano FROM artesanos a WHERE a.nombre = 'Lucía Ramírez' LIMIT 1) FROM productos p WHERE p.nombre = 'Florero de barro negro';

INSERT IGNORE INTO inventario (id_producto, cantidad, stock_minimo) SELECT id_producto, 11, 2 FROM detalle_producto WHERE codigo_barras = '7501000001091';

INSERT INTO productos (nombre, descripcion, id_categoria) SELECT 'Salero de barro chico', 'Salero de barro chico, hecho a mano en Tulancingo', c.id_categoria FROM categorias c WHERE c.nombre = 'Cerámica y barro' AND NOT EXISTS (SELECT 1 FROM productos WHERE nombre = 'Salero de barro chico');

INSERT IGNORE INTO detalle_producto (id_producto, codigo_barras, costo, precio, id_artesano) SELECT p.id_producto, '7501000001092', 30.00, 50.00, (SELECT a.id_artesano FROM artesanos a WHERE a.nombre = 'Lucía Ramírez' LIMIT 1) FROM productos p WHERE p.nombre = 'Salero de barro chico';

INSERT IGNORE INTO inventario (id_producto, cantidad, stock_minimo) SELECT id_producto, 18, 2 FROM detalle_producto WHERE codigo_barras = '7501000001092';

INSERT INTO productos (nombre, descripcion, id_categoria) SELECT 'Salero de barro grande', 'Salero de barro grande, hecho a mano en Tulancingo', c.id_categoria FROM categorias c WHERE c.nombre = 'Cerámica y barro' AND NOT EXISTS (SELECT 1 FROM productos WHERE nombre = 'Salero de barro grande');

INSERT IGNORE INTO detalle_producto (id_producto, codigo_barras, costo, precio, id_artesano) SELECT p.id_producto, '7501000001093', 35.00, 65.00, (SELECT a.id_artesano FROM artesanos a WHERE a.nombre = 'Lucía Ramírez' LIMIT 1) FROM productos p WHERE p.nombre = 'Salero de barro grande';

INSERT IGNORE INTO inventario (id_producto, cantidad, stock_minimo) SELECT id_producto, 25, 2 FROM detalle_producto WHERE codigo_barras = '7501000001093';

INSERT INTO productos (nombre, descripcion, id_categoria) SELECT 'Salero de barro con tapa', 'Salero de barro con tapa, hecho a mano en Tulancingo', c.id_categoria FROM categorias c WHERE c.nombre = 'Cerámica y barro' AND NOT EXISTS (SELECT 1 FROM productos WHERE nombre = 'Salero de barro con tapa');

INSERT IGNORE INTO detalle_producto (id_producto, codigo_barras, costo, precio, id_artesano) SELECT p.id_producto, '7501000001094', 45.00, 80.00, (SELECT a.id_artesano FROM artesanos a WHERE a.nombre = 'Lucía Ramírez' LIMIT 1) FROM productos p WHERE p.nombre = 'Salero de barro con tapa';

INSERT IGNORE INTO inventario (id_producto, cantidad, stock_minimo) SELECT id_producto, 3, 2 FROM detalle_producto WHERE codigo_barras = '7501000001094';

INSERT INTO productos (nombre, descripcion, id_categoria) SELECT 'Aretes de plata lisos', 'Aretes de plata lisos, hecho a mano en Actopan', c.id_categoria FROM categorias c WHERE c.nombre = 'Joyería artesanal' AND NOT EXISTS (SELECT 1 FROM productos WHERE nombre = 'Aretes de plata lisos');

INSERT IGNORE INTO detalle_producto (id_producto, codigo_barras, costo, precio, id_artesano) SELECT p.id_producto, '7501000001095', 115.00, 210.00, (SELECT a.id_artesano FROM artesanos a WHERE a.nombre = 'Miguel Cruz' LIMIT 1) FROM productos p WHERE p.nombre = 'Aretes de plata lisos';

INSERT IGNORE INTO inventario (id_producto, cantidad, stock_minimo) SELECT id_producto, 10, 2 FROM detalle_producto WHERE codigo_barras = '7501000001095';

INSERT INTO productos (nombre, descripcion, id_categoria) SELECT 'Aretes de plata con piedra', 'Aretes de plata con piedra, hecho a mano en Actopan', c.id_categoria FROM categorias c WHERE c.nombre = 'Joyería artesanal' AND NOT EXISTS (SELECT 1 FROM productos WHERE nombre = 'Aretes de plata con piedra');

INSERT IGNORE INTO detalle_producto (id_producto, codigo_barras, costo, precio, id_artesano) SELECT p.id_producto, '7501000001096', 125.00, 225.00, (SELECT a.id_artesano FROM artesanos a WHERE a.nombre = 'Miguel Cruz' LIMIT 1) FROM productos p WHERE p.nombre = 'Aretes de plata con piedra';

INSERT IGNORE INTO inventario (id_producto, cantidad, stock_minimo) SELECT id_producto, 17, 2 FROM detalle_producto WHERE codigo_barras = '7501000001096';

INSERT INTO productos (nombre, descripcion, id_categoria) SELECT 'Aretes de ámbar', 'Aretes de ámbar, hecho a mano en Actopan', c.id_categoria FROM categorias c WHERE c.nombre = 'Joyería artesanal' AND NOT EXISTS (SELECT 1 FROM productos WHERE nombre = 'Aretes de ámbar');

INSERT IGNORE INTO detalle_producto (id_producto, codigo_barras, costo, precio, id_artesano) SELECT p.id_producto, '7501000001097', 130.00, 240.00, (SELECT a.id_artesano FROM artesanos a WHERE a.nombre = 'Miguel Cruz' LIMIT 1) FROM productos p WHERE p.nombre = 'Aretes de ámbar';

INSERT IGNORE INTO inventario (id_producto, cantidad, stock_minimo) SELECT id_producto, 24, 2 FROM detalle_producto WHERE codigo_barras = '7501000001097';

INSERT INTO productos (nombre, descripcion, id_categoria) SELECT 'Aretes de obsidiana', 'Aretes de obsidiana, hecho a mano en Actopan', c.id_categoria FROM categorias c WHERE c.nombre = 'Joyería artesanal' AND NOT EXISTS (SELECT 1 FROM productos WHERE nombre = 'Aretes de obsidiana');

INSERT IGNORE INTO detalle_producto (id_producto, codigo_barras, costo, precio, id_artesano) SELECT p.id_producto, '7501000001098', 140.00, 255.00, (SELECT a.id_artesano FROM artesanos a WHERE a.nombre = 'Miguel Cruz' LIMIT 1) FROM productos p WHERE p.nombre = 'Aretes de obsidiana';

INSERT IGNORE INTO inventario (id_producto, cantidad, stock_minimo) SELECT id_producto, 2, 2 FROM detalle_producto WHERE codigo_barras = '7501000001098';

INSERT INTO productos (nombre, descripcion, id_categoria) SELECT 'Aretes de turquesa', 'Aretes de turquesa, hecho a mano en Actopan', c.id_categoria FROM categorias c WHERE c.nombre = 'Joyería artesanal' AND NOT EXISTS (SELECT 1 FROM productos WHERE nombre = 'Aretes de turquesa');

INSERT IGNORE INTO detalle_producto (id_producto, codigo_barras, costo, precio, id_artesano) SELECT p.id_producto, '7501000001099', 115.00, 210.00, (SELECT a.id_artesano FROM artesanos a WHERE a.nombre = 'Miguel Cruz' LIMIT 1) FROM productos p WHERE p.nombre = 'Aretes de turquesa';

INSERT IGNORE INTO inventario (id_producto, cantidad, stock_minimo) SELECT id_producto, 9, 2 FROM detalle_producto WHERE codigo_barras = '7501000001099';

INSERT INTO productos (nombre, descripcion, id_categoria) SELECT 'Aretes de jade', 'Aretes de jade, hecho a mano en Actopan', c.id_categoria FROM categorias c WHERE c.nombre = 'Joyería artesanal' AND NOT EXISTS (SELECT 1 FROM productos WHERE nombre = 'Aretes de jade');

INSERT IGNORE INTO detalle_producto (id_producto, codigo_barras, costo, precio, id_artesano) SELECT p.id_producto, '7501000001100', 125.00, 225.00, (SELECT a.id_artesano FROM artesanos a WHERE a.nombre = 'Miguel Cruz' LIMIT 1) FROM productos p WHERE p.nombre = 'Aretes de jade';

INSERT IGNORE INTO inventario (id_producto, cantidad, stock_minimo) SELECT id_producto, 16, 2 FROM detalle_producto WHERE codigo_barras = '7501000001100';

INSERT INTO productos (nombre, descripcion, id_categoria) SELECT 'Collar de obsidiana', 'Collar de obsidiana, hecho a mano en Actopan', c.id_categoria FROM categorias c WHERE c.nombre = 'Joyería artesanal' AND NOT EXISTS (SELECT 1 FROM productos WHERE nombre = 'Collar de obsidiana');

INSERT IGNORE INTO detalle_producto (id_producto, codigo_barras, costo, precio, id_artesano) SELECT p.id_producto, '7501000001101', 160.00, 290.00, (SELECT a.id_artesano FROM artesanos a WHERE a.nombre = 'Miguel Cruz' LIMIT 1) FROM productos p WHERE p.nombre = 'Collar de obsidiana';

INSERT IGNORE INTO inventario (id_producto, cantidad, stock_minimo) SELECT id_producto, 23, 2 FROM detalle_producto WHERE codigo_barras = '7501000001101';

INSERT INTO productos (nombre, descripcion, id_categoria) SELECT 'Collar de jade', 'Collar de jade, hecho a mano en Actopan', c.id_categoria FROM categorias c WHERE c.nombre = 'Joyería artesanal' AND NOT EXISTS (SELECT 1 FROM productos WHERE nombre = 'Collar de jade');

INSERT IGNORE INTO detalle_producto (id_producto, codigo_barras, costo, precio, id_artesano) SELECT p.id_producto, '7501000001102', 170.00, 305.00, (SELECT a.id_artesano FROM artesanos a WHERE a.nombre = 'Miguel Cruz' LIMIT 1) FROM productos p WHERE p.nombre = 'Collar de jade';

INSERT IGNORE INTO inventario (id_producto, cantidad, stock_minimo) SELECT id_producto, 1, 2 FROM detalle_producto WHERE codigo_barras = '7501000001102';

INSERT INTO productos (nombre, descripcion, id_categoria) SELECT 'Collar de turquesa', 'Collar de turquesa, hecho a mano en Actopan', c.id_categoria FROM categorias c WHERE c.nombre = 'Joyería artesanal' AND NOT EXISTS (SELECT 1 FROM productos WHERE nombre = 'Collar de turquesa');

INSERT IGNORE INTO detalle_producto (id_producto, codigo_barras, costo, precio, id_artesano) SELECT p.id_producto, '7501000001103', 175.00, 320.00, (SELECT a.id_artesano FROM artesanos a WHERE a.nombre = 'Miguel Cruz' LIMIT 1) FROM productos p WHERE p.nombre = 'Collar de turquesa';

INSERT IGNORE INTO inventario (id_producto, cantidad, stock_minimo) SELECT id_producto, 8, 2 FROM detalle_producto WHERE codigo_barras = '7501000001103';

INSERT INTO productos (nombre, descripcion, id_categoria) SELECT 'Collar de semillas', 'Collar de semillas, hecho a mano en Actopan', c.id_categoria FROM categorias c WHERE c.nombre = 'Joyería artesanal' AND NOT EXISTS (SELECT 1 FROM productos WHERE nombre = 'Collar de semillas');

INSERT IGNORE INTO detalle_producto (id_producto, codigo_barras, costo, precio, id_artesano) SELECT p.id_producto, '7501000001104', 185.00, 335.00, (SELECT a.id_artesano FROM artesanos a WHERE a.nombre = 'Miguel Cruz' LIMIT 1) FROM productos p WHERE p.nombre = 'Collar de semillas';

INSERT IGNORE INTO inventario (id_producto, cantidad, stock_minimo) SELECT id_producto, 1, 2 FROM detalle_producto WHERE codigo_barras = '7501000001104';

INSERT INTO productos (nombre, descripcion, id_categoria) SELECT 'Collar de coral', 'Collar de coral, hecho a mano en Actopan', c.id_categoria FROM categorias c WHERE c.nombre = 'Joyería artesanal' AND NOT EXISTS (SELECT 1 FROM productos WHERE nombre = 'Collar de coral');

INSERT IGNORE INTO detalle_producto (id_producto, codigo_barras, costo, precio, id_artesano) SELECT p.id_producto, '7501000001105', 160.00, 290.00, (SELECT a.id_artesano FROM artesanos a WHERE a.nombre = 'Miguel Cruz' LIMIT 1) FROM productos p WHERE p.nombre = 'Collar de coral';

INSERT IGNORE INTO inventario (id_producto, cantidad, stock_minimo) SELECT id_producto, 22, 2 FROM detalle_producto WHERE codigo_barras = '7501000001105';

INSERT INTO productos (nombre, descripcion, id_categoria) SELECT 'Pulsera de plata', 'Pulsera de plata, hecho a mano en Actopan', c.id_categoria FROM categorias c WHERE c.nombre = 'Joyería artesanal' AND NOT EXISTS (SELECT 1 FROM productos WHERE nombre = 'Pulsera de plata');

INSERT IGNORE INTO detalle_producto (id_producto, codigo_barras, costo, precio, id_artesano) SELECT p.id_producto, '7501000001106', 65.00, 120.00, (SELECT a.id_artesano FROM artesanos a WHERE a.nombre = 'Miguel Cruz' LIMIT 1) FROM productos p WHERE p.nombre = 'Pulsera de plata';

INSERT IGNORE INTO inventario (id_producto, cantidad, stock_minimo) SELECT id_producto, 29, 2 FROM detalle_producto WHERE codigo_barras = '7501000001106';

INSERT INTO productos (nombre, descripcion, id_categoria) SELECT 'Pulsera de cuentas', 'Pulsera de cuentas, hecho a mano en Actopan', c.id_categoria FROM categorias c WHERE c.nombre = 'Joyería artesanal' AND NOT EXISTS (SELECT 1 FROM productos WHERE nombre = 'Pulsera de cuentas');

INSERT IGNORE INTO detalle_producto (id_producto, codigo_barras, costo, precio, id_artesano) SELECT p.id_producto, '7501000001107', 75.00, 135.00, (SELECT a.id_artesano FROM artesanos a WHERE a.nombre = 'Miguel Cruz' LIMIT 1) FROM productos p WHERE p.nombre = 'Pulsera de cuentas';

INSERT IGNORE INTO inventario (id_producto, cantidad, stock_minimo) SELECT id_producto, 7, 2 FROM detalle_producto WHERE codigo_barras = '7501000001107';

INSERT INTO productos (nombre, descripcion, id_categoria) SELECT 'Pulsera de cuero trenzado', 'Pulsera de cuero trenzado, hecho a mano en Actopan', c.id_categoria FROM categorias c WHERE c.nombre = 'Joyería artesanal' AND NOT EXISTS (SELECT 1 FROM productos WHERE nombre = 'Pulsera de cuero trenzado');

INSERT IGNORE INTO detalle_producto (id_producto, codigo_barras, costo, precio, id_artesano) SELECT p.id_producto, '7501000001108', 80.00, 150.00, (SELECT a.id_artesano FROM artesanos a WHERE a.nombre = 'Miguel Cruz' LIMIT 1) FROM productos p WHERE p.nombre = 'Pulsera de cuero trenzado';

INSERT IGNORE INTO inventario (id_producto, cantidad, stock_minimo) SELECT id_producto, 14, 2 FROM detalle_producto WHERE codigo_barras = '7501000001108';

INSERT INTO productos (nombre, descripcion, id_categoria) SELECT 'Pulsera de ámbar', 'Pulsera de ámbar, hecho a mano en Actopan', c.id_categoria FROM categorias c WHERE c.nombre = 'Joyería artesanal' AND NOT EXISTS (SELECT 1 FROM productos WHERE nombre = 'Pulsera de ámbar');

INSERT IGNORE INTO detalle_producto (id_producto, codigo_barras, costo, precio, id_artesano) SELECT p.id_producto, '7501000001109', 90.00, 165.00, (SELECT a.id_artesano FROM artesanos a WHERE a.nombre = 'Miguel Cruz' LIMIT 1) FROM productos p WHERE p.nombre = 'Pulsera de ámbar';

INSERT IGNORE INTO inventario (id_producto, cantidad, stock_minimo) SELECT id_producto, 21, 2 FROM detalle_producto WHERE codigo_barras = '7501000001109';

INSERT INTO productos (nombre, descripcion, id_categoria) SELECT 'Pulsera de hilo', 'Pulsera de hilo, hecho a mano en Actopan', c.id_categoria FROM categorias c WHERE c.nombre = 'Joyería artesanal' AND NOT EXISTS (SELECT 1 FROM productos WHERE nombre = 'Pulsera de hilo');

INSERT IGNORE INTO detalle_producto (id_producto, codigo_barras, costo, precio, id_artesano) SELECT p.id_producto, '7501000001110', 65.00, 120.00, (SELECT a.id_artesano FROM artesanos a WHERE a.nombre = 'Miguel Cruz' LIMIT 1) FROM productos p WHERE p.nombre = 'Pulsera de hilo';

INSERT IGNORE INTO inventario (id_producto, cantidad, stock_minimo) SELECT id_producto, 0, 2 FROM detalle_producto WHERE codigo_barras = '7501000001110';

INSERT INTO productos (nombre, descripcion, id_categoria) SELECT 'Anillo de plata', 'Anillo de plata, hecho a mano en Actopan', c.id_categoria FROM categorias c WHERE c.nombre = 'Joyería artesanal' AND NOT EXISTS (SELECT 1 FROM productos WHERE nombre = 'Anillo de plata');

INSERT IGNORE INTO detalle_producto (id_producto, codigo_barras, costo, precio, id_artesano) SELECT p.id_producto, '7501000001111', 100.00, 180.00, (SELECT a.id_artesano FROM artesanos a WHERE a.nombre = 'Miguel Cruz' LIMIT 1) FROM productos p WHERE p.nombre = 'Anillo de plata';

INSERT IGNORE INTO inventario (id_producto, cantidad, stock_minimo) SELECT id_producto, 6, 2 FROM detalle_producto WHERE codigo_barras = '7501000001111';

INSERT INTO productos (nombre, descripcion, id_categoria) SELECT 'Anillo de ónix', 'Anillo de ónix, hecho a mano en Actopan', c.id_categoria FROM categorias c WHERE c.nombre = 'Joyería artesanal' AND NOT EXISTS (SELECT 1 FROM productos WHERE nombre = 'Anillo de ónix');

INSERT IGNORE INTO detalle_producto (id_producto, codigo_barras, costo, precio, id_artesano) SELECT p.id_producto, '7501000001112', 105.00, 195.00, (SELECT a.id_artesano FROM artesanos a WHERE a.nombre = 'Miguel Cruz' LIMIT 1) FROM productos p WHERE p.nombre = 'Anillo de ónix';

INSERT IGNORE INTO inventario (id_producto, cantidad, stock_minimo) SELECT id_producto, 13, 2 FROM detalle_producto WHERE codigo_barras = '7501000001112';

INSERT INTO productos (nombre, descripcion, id_categoria) SELECT 'Anillo de turquesa', 'Anillo de turquesa, hecho a mano en Actopan', c.id_categoria FROM categorias c WHERE c.nombre = 'Joyería artesanal' AND NOT EXISTS (SELECT 1 FROM productos WHERE nombre = 'Anillo de turquesa');

INSERT IGNORE INTO detalle_producto (id_producto, codigo_barras, costo, precio, id_artesano) SELECT p.id_producto, '7501000001113', 115.00, 210.00, (SELECT a.id_artesano FROM artesanos a WHERE a.nombre = 'Miguel Cruz' LIMIT 1) FROM productos p WHERE p.nombre = 'Anillo de turquesa';

INSERT IGNORE INTO inventario (id_producto, cantidad, stock_minimo) SELECT id_producto, 20, 2 FROM detalle_producto WHERE codigo_barras = '7501000001113';

INSERT INTO productos (nombre, descripcion, id_categoria) SELECT 'Anillo de ámbar', 'Anillo de ámbar, hecho a mano en Actopan', c.id_categoria FROM categorias c WHERE c.nombre = 'Joyería artesanal' AND NOT EXISTS (SELECT 1 FROM productos WHERE nombre = 'Anillo de ámbar');

INSERT IGNORE INTO detalle_producto (id_producto, codigo_barras, costo, precio, id_artesano) SELECT p.id_producto, '7501000001114', 125.00, 225.00, (SELECT a.id_artesano FROM artesanos a WHERE a.nombre = 'Miguel Cruz' LIMIT 1) FROM productos p WHERE p.nombre = 'Anillo de ámbar';

INSERT IGNORE INTO inventario (id_producto, cantidad, stock_minimo) SELECT id_producto, 27, 2 FROM detalle_producto WHERE codigo_barras = '7501000001114';

INSERT INTO productos (nombre, descripcion, id_categoria) SELECT 'Copa de vidrio azul', 'Copa de vidrio azul, hecho a mano en Huejutla de Reyes', c.id_categoria FROM categorias c WHERE c.nombre = 'Vidrio soplado' AND NOT EXISTS (SELECT 1 FROM productos WHERE nombre = 'Copa de vidrio azul');

INSERT IGNORE INTO detalle_producto (id_producto, codigo_barras, costo, precio, id_artesano) SELECT p.id_producto, '7501000001115', 50.00, 95.00, (SELECT a.id_artesano FROM artesanos a WHERE a.nombre = 'Ana Torres' LIMIT 1) FROM productos p WHERE p.nombre = 'Copa de vidrio azul';

INSERT IGNORE INTO inventario (id_producto, cantidad, stock_minimo) SELECT id_producto, 5, 2 FROM detalle_producto WHERE codigo_barras = '7501000001115';

INSERT INTO productos (nombre, descripcion, id_categoria) SELECT 'Copa de vidrio verde', 'Copa de vidrio verde, hecho a mano en Huejutla de Reyes', c.id_categoria FROM categorias c WHERE c.nombre = 'Vidrio soplado' AND NOT EXISTS (SELECT 1 FROM productos WHERE nombre = 'Copa de vidrio verde');

INSERT IGNORE INTO detalle_producto (id_producto, codigo_barras, costo, precio, id_artesano) SELECT p.id_producto, '7501000001116', 60.00, 110.00, (SELECT a.id_artesano FROM artesanos a WHERE a.nombre = 'Ana Torres' LIMIT 1) FROM productos p WHERE p.nombre = 'Copa de vidrio verde';

INSERT IGNORE INTO inventario (id_producto, cantidad, stock_minimo) SELECT id_producto, 12, 2 FROM detalle_producto WHERE codigo_barras = '7501000001116';

INSERT INTO productos (nombre, descripcion, id_categoria) SELECT 'Copa de vidrio ámbar', 'Copa de vidrio ámbar, hecho a mano en Huejutla de Reyes', c.id_categoria FROM categorias c WHERE c.nombre = 'Vidrio soplado' AND NOT EXISTS (SELECT 1 FROM productos WHERE nombre = 'Copa de vidrio ámbar');

INSERT IGNORE INTO detalle_producto (id_producto, codigo_barras, costo, precio, id_artesano) SELECT p.id_producto, '7501000001117', 70.00, 125.00, (SELECT a.id_artesano FROM artesanos a WHERE a.nombre = 'Ana Torres' LIMIT 1) FROM productos p WHERE p.nombre = 'Copa de vidrio ámbar';

INSERT IGNORE INTO inventario (id_producto, cantidad, stock_minimo) SELECT id_producto, 19, 2 FROM detalle_producto WHERE codigo_barras = '7501000001117';

INSERT INTO productos (nombre, descripcion, id_categoria) SELECT 'Copa de vidrio transparente', 'Copa de vidrio transparente, hecho a mano en Huejutla de Reyes', c.id_categoria FROM categorias c WHERE c.nombre = 'Vidrio soplado' AND NOT EXISTS (SELECT 1 FROM productos WHERE nombre = 'Copa de vidrio transparente');

INSERT IGNORE INTO detalle_producto (id_producto, codigo_barras, costo, precio, id_artesano) SELECT p.id_producto, '7501000001118', 75.00, 140.00, (SELECT a.id_artesano FROM artesanos a WHERE a.nombre = 'Ana Torres' LIMIT 1) FROM productos p WHERE p.nombre = 'Copa de vidrio transparente';

INSERT IGNORE INTO inventario (id_producto, cantidad, stock_minimo) SELECT id_producto, 26, 2 FROM detalle_producto WHERE codigo_barras = '7501000001118';

INSERT INTO productos (nombre, descripcion, id_categoria) SELECT 'Copa de vidrio rosa', 'Copa de vidrio rosa, hecho a mano en Huejutla de Reyes', c.id_categoria FROM categorias c WHERE c.nombre = 'Vidrio soplado' AND NOT EXISTS (SELECT 1 FROM productos WHERE nombre = 'Copa de vidrio rosa');

INSERT IGNORE INTO detalle_producto (id_producto, codigo_barras, costo, precio, id_artesano) SELECT p.id_producto, '7501000001119', 50.00, 95.00, (SELECT a.id_artesano FROM artesanos a WHERE a.nombre = 'Ana Torres' LIMIT 1) FROM productos p WHERE p.nombre = 'Copa de vidrio rosa';

INSERT IGNORE INTO inventario (id_producto, cantidad, stock_minimo) SELECT id_producto, 4, 2 FROM detalle_producto WHERE codigo_barras = '7501000001119';

INSERT INTO productos (nombre, descripcion, id_categoria) SELECT 'Vaso de vidrio azul', 'Vaso de vidrio azul, hecho a mano en Huejutla de Reyes', c.id_categoria FROM categorias c WHERE c.nombre = 'Vidrio soplado' AND NOT EXISTS (SELECT 1 FROM productos WHERE nombre = 'Vaso de vidrio azul');

INSERT IGNORE INTO detalle_producto (id_producto, codigo_barras, costo, precio, id_artesano) SELECT p.id_producto, '7501000001120', 40.00, 70.00, (SELECT a.id_artesano FROM artesanos a WHERE a.nombre = 'Ana Torres' LIMIT 1) FROM productos p WHERE p.nombre = 'Vaso de vidrio azul';

INSERT IGNORE INTO inventario (id_producto, cantidad, stock_minimo) SELECT id_producto, 11, 2 FROM detalle_producto WHERE codigo_barras = '7501000001120';

INSERT INTO productos (nombre, descripcion, id_categoria) SELECT 'Vaso de vidrio verde', 'Vaso de vidrio verde, hecho a mano en Huejutla de Reyes', c.id_categoria FROM categorias c WHERE c.nombre = 'Vidrio soplado' AND NOT EXISTS (SELECT 1 FROM productos WHERE nombre = 'Vaso de vidrio verde');

INSERT IGNORE INTO detalle_producto (id_producto, codigo_barras, costo, precio, id_artesano) SELECT p.id_producto, '7501000001121', 45.00, 85.00, (SELECT a.id_artesano FROM artesanos a WHERE a.nombre = 'Ana Torres' LIMIT 1) FROM productos p WHERE p.nombre = 'Vaso de vidrio verde';

INSERT IGNORE INTO inventario (id_producto, cantidad, stock_minimo) SELECT id_producto, 18, 2 FROM detalle_producto WHERE codigo_barras = '7501000001121';

INSERT INTO productos (nombre, descripcion, id_categoria) SELECT 'Vaso de vidrio ámbar', 'Vaso de vidrio ámbar, hecho a mano en Huejutla de Reyes', c.id_categoria FROM categorias c WHERE c.nombre = 'Vidrio soplado' AND NOT EXISTS (SELECT 1 FROM productos WHERE nombre = 'Vaso de vidrio ámbar');

INSERT IGNORE INTO detalle_producto (id_producto, codigo_barras, costo, precio, id_artesano) SELECT p.id_producto, '7501000001122', 55.00, 100.00, (SELECT a.id_artesano FROM artesanos a WHERE a.nombre = 'Ana Torres' LIMIT 1) FROM productos p WHERE p.nombre = 'Vaso de vidrio ámbar';

INSERT IGNORE INTO inventario (id_producto, cantidad, stock_minimo) SELECT id_producto, 25, 2 FROM detalle_producto WHERE codigo_barras = '7501000001122';

INSERT INTO productos (nombre, descripcion, id_categoria) SELECT 'Vaso de vidrio burbuja', 'Vaso de vidrio burbuja, hecho a mano en Huejutla de Reyes', c.id_categoria FROM categorias c WHERE c.nombre = 'Vidrio soplado' AND NOT EXISTS (SELECT 1 FROM productos WHERE nombre = 'Vaso de vidrio burbuja');

INSERT IGNORE INTO detalle_producto (id_producto, codigo_barras, costo, precio, id_artesano) SELECT p.id_producto, '7501000001123', 65.00, 115.00, (SELECT a.id_artesano FROM artesanos a WHERE a.nombre = 'Ana Torres' LIMIT 1) FROM productos p WHERE p.nombre = 'Vaso de vidrio burbuja';

INSERT IGNORE INTO inventario (id_producto, cantidad, stock_minimo) SELECT id_producto, 3, 2 FROM detalle_producto WHERE codigo_barras = '7501000001123';

INSERT INTO productos (nombre, descripcion, id_categoria) SELECT 'Jarrón de vidrio chico', 'Jarrón de vidrio chico, hecho a mano en Huejutla de Reyes', c.id_categoria FROM categorias c WHERE c.nombre = 'Vidrio soplado' AND NOT EXISTS (SELECT 1 FROM productos WHERE nombre = 'Jarrón de vidrio chico');

INSERT IGNORE INTO detalle_producto (id_producto, codigo_barras, costo, precio, id_artesano) SELECT p.id_producto, '7501000001124', 145.00, 260.00, (SELECT a.id_artesano FROM artesanos a WHERE a.nombre = 'Ana Torres' LIMIT 1) FROM productos p WHERE p.nombre = 'Jarrón de vidrio chico';

INSERT IGNORE INTO inventario (id_producto, cantidad, stock_minimo) SELECT id_producto, 10, 2 FROM detalle_producto WHERE codigo_barras = '7501000001124';

INSERT INTO productos (nombre, descripcion, id_categoria) SELECT 'Jarrón de vidrio mediano', 'Jarrón de vidrio mediano, hecho a mano en Huejutla de Reyes', c.id_categoria FROM categorias c WHERE c.nombre = 'Vidrio soplado' AND NOT EXISTS (SELECT 1 FROM productos WHERE nombre = 'Jarrón de vidrio mediano');

INSERT IGNORE INTO detalle_producto (id_producto, codigo_barras, costo, precio, id_artesano) SELECT p.id_producto, '7501000001125', 150.00, 275.00, (SELECT a.id_artesano FROM artesanos a WHERE a.nombre = 'Ana Torres' LIMIT 1) FROM productos p WHERE p.nombre = 'Jarrón de vidrio mediano';

INSERT IGNORE INTO inventario (id_producto, cantidad, stock_minimo) SELECT id_producto, 17, 2 FROM detalle_producto WHERE codigo_barras = '7501000001125';

INSERT INTO productos (nombre, descripcion, id_categoria) SELECT 'Jarrón de vidrio grande', 'Jarrón de vidrio grande, hecho a mano en Huejutla de Reyes', c.id_categoria FROM categorias c WHERE c.nombre = 'Vidrio soplado' AND NOT EXISTS (SELECT 1 FROM productos WHERE nombre = 'Jarrón de vidrio grande');

INSERT IGNORE INTO detalle_producto (id_producto, codigo_barras, costo, precio, id_artesano) SELECT p.id_producto, '7501000001126', 160.00, 290.00, (SELECT a.id_artesano FROM artesanos a WHERE a.nombre = 'Ana Torres' LIMIT 1) FROM productos p WHERE p.nombre = 'Jarrón de vidrio grande';

INSERT IGNORE INTO inventario (id_producto, cantidad, stock_minimo) SELECT id_producto, 24, 2 FROM detalle_producto WHERE codigo_barras = '7501000001126';

INSERT INTO productos (nombre, descripcion, id_categoria) SELECT 'Jarrón de vidrio azul cobalto', 'Jarrón de vidrio azul cobalto, hecho a mano en Huejutla de Reyes', c.id_categoria FROM categorias c WHERE c.nombre = 'Vidrio soplado' AND NOT EXISTS (SELECT 1 FROM productos WHERE nombre = 'Jarrón de vidrio azul cobalto');

INSERT IGNORE INTO detalle_producto (id_producto, codigo_barras, costo, precio, id_artesano) SELECT p.id_producto, '7501000001127', 170.00, 305.00, (SELECT a.id_artesano FROM artesanos a WHERE a.nombre = 'Ana Torres' LIMIT 1) FROM productos p WHERE p.nombre = 'Jarrón de vidrio azul cobalto';

INSERT IGNORE INTO inventario (id_producto, cantidad, stock_minimo) SELECT id_producto, 2, 2 FROM detalle_producto WHERE codigo_barras = '7501000001127';

INSERT INTO productos (nombre, descripcion, id_categoria) SELECT 'Figura de vidrio pez', 'Figura de vidrio pez, hecho a mano en Huejutla de Reyes', c.id_categoria FROM categorias c WHERE c.nombre = 'Vidrio soplado' AND NOT EXISTS (SELECT 1 FROM productos WHERE nombre = 'Figura de vidrio pez');

INSERT IGNORE INTO detalle_producto (id_producto, codigo_barras, costo, precio, id_artesano) SELECT p.id_producto, '7501000001128', 80.00, 150.00, (SELECT a.id_artesano FROM artesanos a WHERE a.nombre = 'Ana Torres' LIMIT 1) FROM productos p WHERE p.nombre = 'Figura de vidrio pez';

INSERT IGNORE INTO inventario (id_producto, cantidad, stock_minimo) SELECT id_producto, 9, 2 FROM detalle_producto WHERE codigo_barras = '7501000001128';

INSERT INTO productos (nombre, descripcion, id_categoria) SELECT 'Figura de vidrio colibrí', 'Figura de vidrio colibrí, hecho a mano en Huejutla de Reyes', c.id_categoria FROM categorias c WHERE c.nombre = 'Vidrio soplado' AND NOT EXISTS (SELECT 1 FROM productos WHERE nombre = 'Figura de vidrio colibrí');

INSERT IGNORE INTO detalle_producto (id_producto, codigo_barras, costo, precio, id_artesano) SELECT p.id_producto, '7501000001129', 90.00, 165.00, (SELECT a.id_artesano FROM artesanos a WHERE a.nombre = 'Ana Torres' LIMIT 1) FROM productos p WHERE p.nombre = 'Figura de vidrio colibrí';

INSERT IGNORE INTO inventario (id_producto, cantidad, stock_minimo) SELECT id_producto, 16, 2 FROM detalle_producto WHERE codigo_barras = '7501000001129';

INSERT INTO productos (nombre, descripcion, id_categoria) SELECT 'Figura de vidrio flor', 'Figura de vidrio flor, hecho a mano en Huejutla de Reyes', c.id_categoria FROM categorias c WHERE c.nombre = 'Vidrio soplado' AND NOT EXISTS (SELECT 1 FROM productos WHERE nombre = 'Figura de vidrio flor');

INSERT IGNORE INTO detalle_producto (id_producto, codigo_barras, costo, precio, id_artesano) SELECT p.id_producto, '7501000001130', 100.00, 180.00, (SELECT a.id_artesano FROM artesanos a WHERE a.nombre = 'Ana Torres' LIMIT 1) FROM productos p WHERE p.nombre = 'Figura de vidrio flor';

INSERT IGNORE INTO inventario (id_producto, cantidad, stock_minimo) SELECT id_producto, 23, 2 FROM detalle_producto WHERE codigo_barras = '7501000001130';

INSERT INTO productos (nombre, descripcion, id_categoria) SELECT 'Figura de vidrio tortuga', 'Figura de vidrio tortuga, hecho a mano en Huejutla de Reyes', c.id_categoria FROM categorias c WHERE c.nombre = 'Vidrio soplado' AND NOT EXISTS (SELECT 1 FROM productos WHERE nombre = 'Figura de vidrio tortuga');

INSERT IGNORE INTO detalle_producto (id_producto, codigo_barras, costo, precio, id_artesano) SELECT p.id_producto, '7501000001131', 105.00, 195.00, (SELECT a.id_artesano FROM artesanos a WHERE a.nombre = 'Ana Torres' LIMIT 1) FROM productos p WHERE p.nombre = 'Figura de vidrio tortuga';

INSERT IGNORE INTO inventario (id_producto, cantidad, stock_minimo) SELECT id_producto, 1, 2 FROM detalle_producto WHERE codigo_barras = '7501000001131';

INSERT INTO productos (nombre, descripcion, id_categoria) SELECT 'Candelero de vidrio chico', 'Candelero de vidrio chico, hecho a mano en Huejutla de Reyes', c.id_categoria FROM categorias c WHERE c.nombre = 'Vidrio soplado' AND NOT EXISTS (SELECT 1 FROM productos WHERE nombre = 'Candelero de vidrio chico');

INSERT IGNORE INTO detalle_producto (id_producto, codigo_barras, costo, precio, id_artesano) SELECT p.id_producto, '7501000001132', 65.00, 120.00, (SELECT a.id_artesano FROM artesanos a WHERE a.nombre = 'Ana Torres' LIMIT 1) FROM productos p WHERE p.nombre = 'Candelero de vidrio chico';

INSERT IGNORE INTO inventario (id_producto, cantidad, stock_minimo) SELECT id_producto, 8, 2 FROM detalle_producto WHERE codigo_barras = '7501000001132';

INSERT INTO productos (nombre, descripcion, id_categoria) SELECT 'Candelero de vidrio mediano', 'Candelero de vidrio mediano, hecho a mano en Huejutla de Reyes', c.id_categoria FROM categorias c WHERE c.nombre = 'Vidrio soplado' AND NOT EXISTS (SELECT 1 FROM productos WHERE nombre = 'Candelero de vidrio mediano');

INSERT IGNORE INTO detalle_producto (id_producto, codigo_barras, costo, precio, id_artesano) SELECT p.id_producto, '7501000001133', 75.00, 135.00, (SELECT a.id_artesano FROM artesanos a WHERE a.nombre = 'Ana Torres' LIMIT 1) FROM productos p WHERE p.nombre = 'Candelero de vidrio mediano';

INSERT IGNORE INTO inventario (id_producto, cantidad, stock_minimo) SELECT id_producto, 15, 2 FROM detalle_producto WHERE codigo_barras = '7501000001133';

INSERT INTO productos (nombre, descripcion, id_categoria) SELECT 'Candelero de vidrio grande', 'Candelero de vidrio grande, hecho a mano en Huejutla de Reyes', c.id_categoria FROM categorias c WHERE c.nombre = 'Vidrio soplado' AND NOT EXISTS (SELECT 1 FROM productos WHERE nombre = 'Candelero de vidrio grande');

INSERT IGNORE INTO detalle_producto (id_producto, codigo_barras, costo, precio, id_artesano) SELECT p.id_producto, '7501000001134', 80.00, 150.00, (SELECT a.id_artesano FROM artesanos a WHERE a.nombre = 'Ana Torres' LIMIT 1) FROM productos p WHERE p.nombre = 'Candelero de vidrio grande';

INSERT IGNORE INTO inventario (id_producto, cantidad, stock_minimo) SELECT id_producto, 22, 2 FROM detalle_producto WHERE codigo_barras = '7501000001134';

INSERT INTO productos (nombre, descripcion, id_categoria) SELECT 'Piñata estrella', 'Piñata estrella, hecho a mano en Cardonal', c.id_categoria FROM categorias c WHERE c.nombre = 'Papel y cartonería' AND NOT EXISTS (SELECT 1 FROM productos WHERE nombre = 'Piñata estrella');

INSERT IGNORE INTO detalle_producto (id_producto, codigo_barras, costo, precio, id_artesano) SELECT p.id_producto, '7501000001135', 100.00, 180.00, (SELECT a.id_artesano FROM artesanos a WHERE a.nombre = 'Pedro Vargas' LIMIT 1) FROM productos p WHERE p.nombre = 'Piñata estrella';

INSERT IGNORE INTO inventario (id_producto, cantidad, stock_minimo) SELECT id_producto, 29, 2 FROM detalle_producto WHERE codigo_barras = '7501000001135';

INSERT INTO productos (nombre, descripcion, id_categoria) SELECT 'Piñata burro', 'Piñata burro, hecho a mano en Cardonal', c.id_categoria FROM categorias c WHERE c.nombre = 'Papel y cartonería' AND NOT EXISTS (SELECT 1 FROM productos WHERE nombre = 'Piñata burro');

INSERT IGNORE INTO detalle_producto (id_producto, codigo_barras, costo, precio, id_artesano) SELECT p.id_producto, '7501000001136', 105.00, 195.00, (SELECT a.id_artesano FROM artesanos a WHERE a.nombre = 'Pedro Vargas' LIMIT 1) FROM productos p WHERE p.nombre = 'Piñata burro';

INSERT IGNORE INTO inventario (id_producto, cantidad, stock_minimo) SELECT id_producto, 7, 2 FROM detalle_producto WHERE codigo_barras = '7501000001136';

INSERT INTO productos (nombre, descripcion, id_categoria) SELECT 'Piñata chica', 'Piñata chica, hecho a mano en Cardonal', c.id_categoria FROM categorias c WHERE c.nombre = 'Papel y cartonería' AND NOT EXISTS (SELECT 1 FROM productos WHERE nombre = 'Piñata chica');

INSERT IGNORE INTO detalle_producto (id_producto, codigo_barras, costo, precio, id_artesano) SELECT p.id_producto, '7501000001137', 115.00, 210.00, (SELECT a.id_artesano FROM artesanos a WHERE a.nombre = 'Pedro Vargas' LIMIT 1) FROM productos p WHERE p.nombre = 'Piñata chica';

INSERT IGNORE INTO inventario (id_producto, cantidad, stock_minimo) SELECT id_producto, 14, 2 FROM detalle_producto WHERE codigo_barras = '7501000001137';

INSERT INTO productos (nombre, descripcion, id_categoria) SELECT 'Piñata mediana', 'Piñata mediana, hecho a mano en Cardonal', c.id_categoria FROM categorias c WHERE c.nombre = 'Papel y cartonería' AND NOT EXISTS (SELECT 1 FROM productos WHERE nombre = 'Piñata mediana');

INSERT IGNORE INTO detalle_producto (id_producto, codigo_barras, costo, precio, id_artesano) SELECT p.id_producto, '7501000001138', 125.00, 225.00, (SELECT a.id_artesano FROM artesanos a WHERE a.nombre = 'Pedro Vargas' LIMIT 1) FROM productos p WHERE p.nombre = 'Piñata mediana';

INSERT IGNORE INTO inventario (id_producto, cantidad, stock_minimo) SELECT id_producto, 21, 2 FROM detalle_producto WHERE codigo_barras = '7501000001138';

INSERT INTO productos (nombre, descripcion, id_categoria) SELECT 'Papel picado de flores', 'Papel picado de flores, hecho a mano en Cardonal', c.id_categoria FROM categorias c WHERE c.nombre = 'Papel y cartonería' AND NOT EXISTS (SELECT 1 FROM productos WHERE nombre = 'Papel picado de flores');

INSERT IGNORE INTO detalle_producto (id_producto, codigo_barras, costo, precio, id_artesano) SELECT p.id_producto, '7501000001139', 30.00, 55.00, (SELECT a.id_artesano FROM artesanos a WHERE a.nombre = 'Pedro Vargas' LIMIT 1) FROM productos p WHERE p.nombre = 'Papel picado de flores';

INSERT IGNORE INTO inventario (id_producto, cantidad, stock_minimo) SELECT id_producto, 28, 2 FROM detalle_producto WHERE codigo_barras = '7501000001139';

INSERT INTO productos (nombre, descripcion, id_categoria) SELECT 'Papel picado de calaveras', 'Papel picado de calaveras, hecho a mano en Cardonal', c.id_categoria FROM categorias c WHERE c.nombre = 'Papel y cartonería' AND NOT EXISTS (SELECT 1 FROM productos WHERE nombre = 'Papel picado de calaveras');

INSERT IGNORE INTO detalle_producto (id_producto, codigo_barras, costo, precio, id_artesano) SELECT p.id_producto, '7501000001140', 40.00, 70.00, (SELECT a.id_artesano FROM artesanos a WHERE a.nombre = 'Pedro Vargas' LIMIT 1) FROM productos p WHERE p.nombre = 'Papel picado de calaveras';

INSERT IGNORE INTO inventario (id_producto, cantidad, stock_minimo) SELECT id_producto, 6, 2 FROM detalle_producto WHERE codigo_barras = '7501000001140';

INSERT INTO productos (nombre, descripcion, id_categoria) SELECT 'Papel picado de aves', 'Papel picado de aves, hecho a mano en Cardonal', c.id_categoria FROM categorias c WHERE c.nombre = 'Papel y cartonería' AND NOT EXISTS (SELECT 1 FROM productos WHERE nombre = 'Papel picado de aves');

INSERT IGNORE INTO detalle_producto (id_producto, codigo_barras, costo, precio, id_artesano) SELECT p.id_producto, '7501000001141', 45.00, 85.00, (SELECT a.id_artesano FROM artesanos a WHERE a.nombre = 'Pedro Vargas' LIMIT 1) FROM productos p WHERE p.nombre = 'Papel picado de aves';

INSERT IGNORE INTO inventario (id_producto, cantidad, stock_minimo) SELECT id_producto, 13, 2 FROM detalle_producto WHERE codigo_barras = '7501000001141';

INSERT INTO productos (nombre, descripcion, id_categoria) SELECT 'Papel picado tricolor', 'Papel picado tricolor, hecho a mano en Cardonal', c.id_categoria FROM categorias c WHERE c.nombre = 'Papel y cartonería' AND NOT EXISTS (SELECT 1 FROM productos WHERE nombre = 'Papel picado tricolor');

INSERT IGNORE INTO detalle_producto (id_producto, codigo_barras, costo, precio, id_artesano) SELECT p.id_producto, '7501000001142', 55.00, 100.00, (SELECT a.id_artesano FROM artesanos a WHERE a.nombre = 'Pedro Vargas' LIMIT 1) FROM productos p WHERE p.nombre = 'Papel picado tricolor';

INSERT IGNORE INTO inventario (id_producto, cantidad, stock_minimo) SELECT id_producto, 20, 2 FROM detalle_producto WHERE codigo_barras = '7501000001142';

INSERT INTO productos (nombre, descripcion, id_categoria) SELECT 'Papel picado de Navidad', 'Papel picado de Navidad, hecho a mano en Cardonal', c.id_categoria FROM categorias c WHERE c.nombre = 'Papel y cartonería' AND NOT EXISTS (SELECT 1 FROM productos WHERE nombre = 'Papel picado de Navidad');

INSERT IGNORE INTO detalle_producto (id_producto, codigo_barras, costo, precio, id_artesano) SELECT p.id_producto, '7501000001143', 30.00, 55.00, (SELECT a.id_artesano FROM artesanos a WHERE a.nombre = 'Pedro Vargas' LIMIT 1) FROM productos p WHERE p.nombre = 'Papel picado de Navidad';

INSERT IGNORE INTO inventario (id_producto, cantidad, stock_minimo) SELECT id_producto, 27, 2 FROM detalle_producto WHERE codigo_barras = '7501000001143';

INSERT INTO productos (nombre, descripcion, id_categoria) SELECT 'Calavera de cartón chica', 'Calavera de cartón chica, hecho a mano en Cardonal', c.id_categoria FROM categorias c WHERE c.nombre = 'Papel y cartonería' AND NOT EXISTS (SELECT 1 FROM productos WHERE nombre = 'Calavera de cartón chica');

INSERT IGNORE INTO detalle_producto (id_producto, codigo_barras, costo, precio, id_artesano) SELECT p.id_producto, '7501000001144', 65.00, 120.00, (SELECT a.id_artesano FROM artesanos a WHERE a.nombre = 'Pedro Vargas' LIMIT 1) FROM productos p WHERE p.nombre = 'Calavera de cartón chica';

INSERT IGNORE INTO inventario (id_producto, cantidad, stock_minimo) SELECT id_producto, 5, 2 FROM detalle_producto WHERE codigo_barras = '7501000001144';

INSERT INTO productos (nombre, descripcion, id_categoria) SELECT 'Calavera de cartón mediana', 'Calavera de cartón mediana, hecho a mano en Cardonal', c.id_categoria FROM categorias c WHERE c.nombre = 'Papel y cartonería' AND NOT EXISTS (SELECT 1 FROM productos WHERE nombre = 'Calavera de cartón mediana');

INSERT IGNORE INTO detalle_producto (id_producto, codigo_barras, costo, precio, id_artesano) SELECT p.id_producto, '7501000001145', 75.00, 135.00, (SELECT a.id_artesano FROM artesanos a WHERE a.nombre = 'Pedro Vargas' LIMIT 1) FROM productos p WHERE p.nombre = 'Calavera de cartón mediana';

INSERT IGNORE INTO inventario (id_producto, cantidad, stock_minimo) SELECT id_producto, 12, 2 FROM detalle_producto WHERE codigo_barras = '7501000001145';

INSERT INTO productos (nombre, descripcion, id_categoria) SELECT 'Calavera de cartón grande', 'Calavera de cartón grande, hecho a mano en Cardonal', c.id_categoria FROM categorias c WHERE c.nombre = 'Papel y cartonería' AND NOT EXISTS (SELECT 1 FROM productos WHERE nombre = 'Calavera de cartón grande');

INSERT IGNORE INTO detalle_producto (id_producto, codigo_barras, costo, precio, id_artesano) SELECT p.id_producto, '7501000001146', 80.00, 150.00, (SELECT a.id_artesano FROM artesanos a WHERE a.nombre = 'Pedro Vargas' LIMIT 1) FROM productos p WHERE p.nombre = 'Calavera de cartón grande';

INSERT IGNORE INTO inventario (id_producto, cantidad, stock_minimo) SELECT id_producto, 19, 2 FROM detalle_producto WHERE codigo_barras = '7501000001146';

INSERT INTO productos (nombre, descripcion, id_categoria) SELECT 'Calavera de cartón catrina', 'Calavera de cartón catrina, hecho a mano en Cardonal', c.id_categoria FROM categorias c WHERE c.nombre = 'Papel y cartonería' AND NOT EXISTS (SELECT 1 FROM productos WHERE nombre = 'Calavera de cartón catrina');

INSERT IGNORE INTO detalle_producto (id_producto, codigo_barras, costo, precio, id_artesano) SELECT p.id_producto, '7501000001147', 90.00, 165.00, (SELECT a.id_artesano FROM artesanos a WHERE a.nombre = 'Pedro Vargas' LIMIT 1) FROM productos p WHERE p.nombre = 'Calavera de cartón catrina';

INSERT IGNORE INTO inventario (id_producto, cantidad, stock_minimo) SELECT id_producto, 0, 2 FROM detalle_producto WHERE codigo_barras = '7501000001147';

INSERT INTO productos (nombre, descripcion, id_categoria) SELECT 'Alebrije de cartón chico', 'Alebrije de cartón chico, hecho a mano en Cardonal', c.id_categoria FROM categorias c WHERE c.nombre = 'Papel y cartonería' AND NOT EXISTS (SELECT 1 FROM productos WHERE nombre = 'Alebrije de cartón chico');

INSERT IGNORE INTO detalle_producto (id_producto, codigo_barras, costo, precio, id_artesano) SELECT p.id_producto, '7501000001148', 90.00, 160.00, (SELECT a.id_artesano FROM artesanos a WHERE a.nombre = 'Pedro Vargas' LIMIT 1) FROM productos p WHERE p.nombre = 'Alebrije de cartón chico';

INSERT IGNORE INTO inventario (id_producto, cantidad, stock_minimo) SELECT id_producto, 4, 2 FROM detalle_producto WHERE codigo_barras = '7501000001148';

INSERT INTO productos (nombre, descripcion, id_categoria) SELECT 'Alebrije de cartón mediano', 'Alebrije de cartón mediano, hecho a mano en Cardonal', c.id_categoria FROM categorias c WHERE c.nombre = 'Papel y cartonería' AND NOT EXISTS (SELECT 1 FROM productos WHERE nombre = 'Alebrije de cartón mediano');

INSERT IGNORE INTO detalle_producto (id_producto, codigo_barras, costo, precio, id_artesano) SELECT p.id_producto, '7501000001149', 95.00, 175.00, (SELECT a.id_artesano FROM artesanos a WHERE a.nombre = 'Pedro Vargas' LIMIT 1) FROM productos p WHERE p.nombre = 'Alebrije de cartón mediano';

INSERT IGNORE INTO inventario (id_producto, cantidad, stock_minimo) SELECT id_producto, 11, 2 FROM detalle_producto WHERE codigo_barras = '7501000001149';

INSERT INTO productos (nombre, descripcion, id_categoria) SELECT 'Alebrije de cartón grande', 'Alebrije de cartón grande, hecho a mano en Cardonal', c.id_categoria FROM categorias c WHERE c.nombre = 'Papel y cartonería' AND NOT EXISTS (SELECT 1 FROM productos WHERE nombre = 'Alebrije de cartón grande');

INSERT IGNORE INTO detalle_producto (id_producto, codigo_barras, costo, precio, id_artesano) SELECT p.id_producto, '7501000001150', 105.00, 190.00, (SELECT a.id_artesano FROM artesanos a WHERE a.nombre = 'Pedro Vargas' LIMIT 1) FROM productos p WHERE p.nombre = 'Alebrije de cartón grande';

INSERT IGNORE INTO inventario (id_producto, cantidad, stock_minimo) SELECT id_producto, 1, 2 FROM detalle_producto WHERE codigo_barras = '7501000001150';

INSERT INTO productos (nombre, descripcion, id_categoria) SELECT 'Alebrije de cartón dragón', 'Alebrije de cartón dragón, hecho a mano en Cardonal', c.id_categoria FROM categorias c WHERE c.nombre = 'Papel y cartonería' AND NOT EXISTS (SELECT 1 FROM productos WHERE nombre = 'Alebrije de cartón dragón');

INSERT IGNORE INTO detalle_producto (id_producto, codigo_barras, costo, precio, id_artesano) SELECT p.id_producto, '7501000001151', 115.00, 205.00, (SELECT a.id_artesano FROM artesanos a WHERE a.nombre = 'Pedro Vargas' LIMIT 1) FROM productos p WHERE p.nombre = 'Alebrije de cartón dragón';

INSERT IGNORE INTO inventario (id_producto, cantidad, stock_minimo) SELECT id_producto, 25, 2 FROM detalle_producto WHERE codigo_barras = '7501000001151';

INSERT INTO productos (nombre, descripcion, id_categoria) SELECT 'Canasta de palma chica', 'Canasta de palma chica, hecho a mano en Tenango de Doria', c.id_categoria FROM categorias c WHERE c.nombre = 'Cestería y palma' AND NOT EXISTS (SELECT 1 FROM productos WHERE nombre = 'Canasta de palma chica');

INSERT IGNORE INTO detalle_producto (id_producto, codigo_barras, costo, precio, id_artesano) SELECT p.id_producto, '7501000001152', 70.00, 130.00, (SELECT a.id_artesano FROM artesanos a WHERE a.nombre = 'Elena Soto' LIMIT 1) FROM productos p WHERE p.nombre = 'Canasta de palma chica';

INSERT IGNORE INTO inventario (id_producto, cantidad, stock_minimo) SELECT id_producto, 3, 2 FROM detalle_producto WHERE codigo_barras = '7501000001152';

INSERT INTO productos (nombre, descripcion, id_categoria) SELECT 'Canasta de palma mediana', 'Canasta de palma mediana, hecho a mano en Tenango de Doria', c.id_categoria FROM categorias c WHERE c.nombre = 'Cestería y palma' AND NOT EXISTS (SELECT 1 FROM productos WHERE nombre = 'Canasta de palma mediana');

INSERT IGNORE INTO detalle_producto (id_producto, codigo_barras, costo, precio, id_artesano) SELECT p.id_producto, '7501000001153', 80.00, 145.00, (SELECT a.id_artesano FROM artesanos a WHERE a.nombre = 'Elena Soto' LIMIT 1) FROM productos p WHERE p.nombre = 'Canasta de palma mediana';

INSERT IGNORE INTO inventario (id_producto, cantidad, stock_minimo) SELECT id_producto, 10, 2 FROM detalle_producto WHERE codigo_barras = '7501000001153';

INSERT INTO productos (nombre, descripcion, id_categoria) SELECT 'Canasta de palma grande', 'Canasta de palma grande, hecho a mano en Tenango de Doria', c.id_categoria FROM categorias c WHERE c.nombre = 'Cestería y palma' AND NOT EXISTS (SELECT 1 FROM productos WHERE nombre = 'Canasta de palma grande');

INSERT IGNORE INTO detalle_producto (id_producto, codigo_barras, costo, precio, id_artesano) SELECT p.id_producto, '7501000001154', 90.00, 160.00, (SELECT a.id_artesano FROM artesanos a WHERE a.nombre = 'Elena Soto' LIMIT 1) FROM productos p WHERE p.nombre = 'Canasta de palma grande';

INSERT IGNORE INTO inventario (id_producto, cantidad, stock_minimo) SELECT id_producto, 17, 2 FROM detalle_producto WHERE codigo_barras = '7501000001154';

INSERT INTO productos (nombre, descripcion, id_categoria) SELECT 'Canasta de palma con tapa', 'Canasta de palma con tapa, hecho a mano en Tenango de Doria', c.id_categoria FROM categorias c WHERE c.nombre = 'Cestería y palma' AND NOT EXISTS (SELECT 1 FROM productos WHERE nombre = 'Canasta de palma con tapa');

INSERT IGNORE INTO detalle_producto (id_producto, codigo_barras, costo, precio, id_artesano) SELECT p.id_producto, '7501000001155', 95.00, 175.00, (SELECT a.id_artesano FROM artesanos a WHERE a.nombre = 'Elena Soto' LIMIT 1) FROM productos p WHERE p.nombre = 'Canasta de palma con tapa';

INSERT IGNORE INTO inventario (id_producto, cantidad, stock_minimo) SELECT id_producto, 24, 2 FROM detalle_producto WHERE codigo_barras = '7501000001155';

INSERT INTO productos (nombre, descripcion, id_categoria) SELECT 'Canasta de palma con asas', 'Canasta de palma con asas, hecho a mano en Tenango de Doria', c.id_categoria FROM categorias c WHERE c.nombre = 'Cestería y palma' AND NOT EXISTS (SELECT 1 FROM productos WHERE nombre = 'Canasta de palma con asas');

INSERT IGNORE INTO detalle_producto (id_producto, codigo_barras, costo, precio, id_artesano) SELECT p.id_producto, '7501000001156', 70.00, 130.00, (SELECT a.id_artesano FROM artesanos a WHERE a.nombre = 'Elena Soto' LIMIT 1) FROM productos p WHERE p.nombre = 'Canasta de palma con asas';

INSERT IGNORE INTO inventario (id_producto, cantidad, stock_minimo) SELECT id_producto, 2, 2 FROM detalle_producto WHERE codigo_barras = '7501000001156';

INSERT INTO productos (nombre, descripcion, id_categoria) SELECT 'Sombrero de palma chico', 'Sombrero de palma chico, hecho a mano en Tenango de Doria', c.id_categoria FROM categorias c WHERE c.nombre = 'Cestería y palma' AND NOT EXISTS (SELECT 1 FROM productos WHERE nombre = 'Sombrero de palma chico');

INSERT IGNORE INTO detalle_producto (id_producto, codigo_barras, costo, precio, id_artesano) SELECT p.id_producto, '7501000001157', 80.00, 150.00, (SELECT a.id_artesano FROM artesanos a WHERE a.nombre = 'Elena Soto' LIMIT 1) FROM productos p WHERE p.nombre = 'Sombrero de palma chico';

INSERT IGNORE INTO inventario (id_producto, cantidad, stock_minimo) SELECT id_producto, 9, 2 FROM detalle_producto WHERE codigo_barras = '7501000001157';

INSERT INTO productos (nombre, descripcion, id_categoria) SELECT 'Sombrero de palma mediano', 'Sombrero de palma mediano, hecho a mano en Tenango de Doria', c.id_categoria FROM categorias c WHERE c.nombre = 'Cestería y palma' AND NOT EXISTS (SELECT 1 FROM productos WHERE nombre = 'Sombrero de palma mediano');

INSERT IGNORE INTO detalle_producto (id_producto, codigo_barras, costo, precio, id_artesano) SELECT p.id_producto, '7501000001158', 90.00, 165.00, (SELECT a.id_artesano FROM artesanos a WHERE a.nombre = 'Elena Soto' LIMIT 1) FROM productos p WHERE p.nombre = 'Sombrero de palma mediano';

INSERT IGNORE INTO inventario (id_producto, cantidad, stock_minimo) SELECT id_producto, 16, 2 FROM detalle_producto WHERE codigo_barras = '7501000001158';

INSERT INTO productos (nombre, descripcion, id_categoria) SELECT 'Sombrero de palma grande', 'Sombrero de palma grande, hecho a mano en Tenango de Doria', c.id_categoria FROM categorias c WHERE c.nombre = 'Cestería y palma' AND NOT EXISTS (SELECT 1 FROM productos WHERE nombre = 'Sombrero de palma grande');

INSERT IGNORE INTO detalle_producto (id_producto, codigo_barras, costo, precio, id_artesano) SELECT p.id_producto, '7501000001159', 100.00, 180.00, (SELECT a.id_artesano FROM artesanos a WHERE a.nombre = 'Elena Soto' LIMIT 1) FROM productos p WHERE p.nombre = 'Sombrero de palma grande';

INSERT IGNORE INTO inventario (id_producto, cantidad, stock_minimo) SELECT id_producto, 23, 2 FROM detalle_producto WHERE codigo_barras = '7501000001159';

INSERT INTO productos (nombre, descripcion, id_categoria) SELECT 'Sombrero de palma de ala ancha', 'Sombrero de palma de ala ancha, hecho a mano en Tenango de Doria', c.id_categoria FROM categorias c WHERE c.nombre = 'Cestería y palma' AND NOT EXISTS (SELECT 1 FROM productos WHERE nombre = 'Sombrero de palma de ala ancha');

INSERT IGNORE INTO detalle_producto (id_producto, codigo_barras, costo, precio, id_artesano) SELECT p.id_producto, '7501000001160', 105.00, 195.00, (SELECT a.id_artesano FROM artesanos a WHERE a.nombre = 'Elena Soto' LIMIT 1) FROM productos p WHERE p.nombre = 'Sombrero de palma de ala ancha';

INSERT IGNORE INTO inventario (id_producto, cantidad, stock_minimo) SELECT id_producto, 1, 2 FROM detalle_producto WHERE codigo_barras = '7501000001160';

INSERT INTO productos (nombre, descripcion, id_categoria) SELECT 'Petate chico', 'Petate chico, hecho a mano en Tenango de Doria', c.id_categoria FROM categorias c WHERE c.nombre = 'Cestería y palma' AND NOT EXISTS (SELECT 1 FROM productos WHERE nombre = 'Petate chico');

INSERT IGNORE INTO detalle_producto (id_producto, codigo_barras, costo, precio, id_artesano) SELECT p.id_producto, '7501000001161', 110.00, 200.00, (SELECT a.id_artesano FROM artesanos a WHERE a.nombre = 'Elena Soto' LIMIT 1) FROM productos p WHERE p.nombre = 'Petate chico';

INSERT IGNORE INTO inventario (id_producto, cantidad, stock_minimo) SELECT id_producto, 8, 2 FROM detalle_producto WHERE codigo_barras = '7501000001161';

INSERT INTO productos (nombre, descripcion, id_categoria) SELECT 'Petate mediano', 'Petate mediano, hecho a mano en Tenango de Doria', c.id_categoria FROM categorias c WHERE c.nombre = 'Cestería y palma' AND NOT EXISTS (SELECT 1 FROM productos WHERE nombre = 'Petate mediano');

INSERT IGNORE INTO detalle_producto (id_producto, codigo_barras, costo, precio, id_artesano) SELECT p.id_producto, '7501000001162', 120.00, 215.00, (SELECT a.id_artesano FROM artesanos a WHERE a.nombre = 'Elena Soto' LIMIT 1) FROM productos p WHERE p.nombre = 'Petate mediano';

INSERT IGNORE INTO inventario (id_producto, cantidad, stock_minimo) SELECT id_producto, 15, 2 FROM detalle_producto WHERE codigo_barras = '7501000001162';

INSERT INTO productos (nombre, descripcion, id_categoria) SELECT 'Petate grande', 'Petate grande, hecho a mano en Tenango de Doria', c.id_categoria FROM categorias c WHERE c.nombre = 'Cestería y palma' AND NOT EXISTS (SELECT 1 FROM productos WHERE nombre = 'Petate grande');

INSERT IGNORE INTO detalle_producto (id_producto, codigo_barras, costo, precio, id_artesano) SELECT p.id_producto, '7501000001163', 125.00, 230.00, (SELECT a.id_artesano FROM artesanos a WHERE a.nombre = 'Elena Soto' LIMIT 1) FROM productos p WHERE p.nombre = 'Petate grande';

INSERT IGNORE INTO inventario (id_producto, cantidad, stock_minimo) SELECT id_producto, 22, 2 FROM detalle_producto WHERE codigo_barras = '7501000001163';

INSERT INTO productos (nombre, descripcion, id_categoria) SELECT 'Cesto de ropa', 'Cesto de ropa, hecho a mano en Tenango de Doria', c.id_categoria FROM categorias c WHERE c.nombre = 'Cestería y palma' AND NOT EXISTS (SELECT 1 FROM productos WHERE nombre = 'Cesto de ropa');

INSERT IGNORE INTO detalle_producto (id_producto, codigo_barras, costo, precio, id_artesano) SELECT p.id_producto, '7501000001164', 60.00, 110.00, (SELECT a.id_artesano FROM artesanos a WHERE a.nombre = 'Elena Soto' LIMIT 1) FROM productos p WHERE p.nombre = 'Cesto de ropa';

INSERT IGNORE INTO inventario (id_producto, cantidad, stock_minimo) SELECT id_producto, 29, 2 FROM detalle_producto WHERE codigo_barras = '7501000001164';

INSERT INTO productos (nombre, descripcion, id_categoria) SELECT 'Cesto de papel', 'Cesto de papel, hecho a mano en Tenango de Doria', c.id_categoria FROM categorias c WHERE c.nombre = 'Cestería y palma' AND NOT EXISTS (SELECT 1 FROM productos WHERE nombre = 'Cesto de papel');

INSERT IGNORE INTO detalle_producto (id_producto, codigo_barras, costo, precio, id_artesano) SELECT p.id_producto, '7501000001165', 70.00, 125.00, (SELECT a.id_artesano FROM artesanos a WHERE a.nombre = 'Elena Soto' LIMIT 1) FROM productos p WHERE p.nombre = 'Cesto de papel';

INSERT IGNORE INTO inventario (id_producto, cantidad, stock_minimo) SELECT id_producto, 7, 2 FROM detalle_producto WHERE codigo_barras = '7501000001165';

INSERT INTO productos (nombre, descripcion, id_categoria) SELECT 'Cesto de fruta', 'Cesto de fruta, hecho a mano en Tenango de Doria', c.id_categoria FROM categorias c WHERE c.nombre = 'Cestería y palma' AND NOT EXISTS (SELECT 1 FROM productos WHERE nombre = 'Cesto de fruta');

INSERT IGNORE INTO detalle_producto (id_producto, codigo_barras, costo, precio, id_artesano) SELECT p.id_producto, '7501000001166', 75.00, 140.00, (SELECT a.id_artesano FROM artesanos a WHERE a.nombre = 'Elena Soto' LIMIT 1) FROM productos p WHERE p.nombre = 'Cesto de fruta';

INSERT IGNORE INTO inventario (id_producto, cantidad, stock_minimo) SELECT id_producto, 14, 2 FROM detalle_producto WHERE codigo_barras = '7501000001166';

INSERT INTO productos (nombre, descripcion, id_categoria) SELECT 'Cesto de pan', 'Cesto de pan, hecho a mano en Tenango de Doria', c.id_categoria FROM categorias c WHERE c.nombre = 'Cestería y palma' AND NOT EXISTS (SELECT 1 FROM productos WHERE nombre = 'Cesto de pan');

INSERT IGNORE INTO detalle_producto (id_producto, codigo_barras, costo, precio, id_artesano) SELECT p.id_producto, '7501000001167', 85.00, 155.00, (SELECT a.id_artesano FROM artesanos a WHERE a.nombre = 'Elena Soto' LIMIT 1) FROM productos p WHERE p.nombre = 'Cesto de pan';

INSERT IGNORE INTO inventario (id_producto, cantidad, stock_minimo) SELECT id_producto, 21, 2 FROM detalle_producto WHERE codigo_barras = '7501000001167';

INSERT INTO productos (nombre, descripcion, id_categoria) SELECT 'Tortillero de palma chico', 'Tortillero de palma chico, hecho a mano en Tenango de Doria', c.id_categoria FROM categorias c WHERE c.nombre = 'Cestería y palma' AND NOT EXISTS (SELECT 1 FROM productos WHERE nombre = 'Tortillero de palma chico');

INSERT IGNORE INTO detalle_producto (id_producto, codigo_barras, costo, precio, id_artesano) SELECT p.id_producto, '7501000001168', 45.00, 80.00, (SELECT a.id_artesano FROM artesanos a WHERE a.nombre = 'Elena Soto' LIMIT 1) FROM productos p WHERE p.nombre = 'Tortillero de palma chico';

INSERT IGNORE INTO inventario (id_producto, cantidad, stock_minimo) SELECT id_producto, 28, 2 FROM detalle_producto WHERE codigo_barras = '7501000001168';

INSERT INTO productos (nombre, descripcion, id_categoria) SELECT 'Tortillero de palma mediano', 'Tortillero de palma mediano, hecho a mano en Tenango de Doria', c.id_categoria FROM categorias c WHERE c.nombre = 'Cestería y palma' AND NOT EXISTS (SELECT 1 FROM productos WHERE nombre = 'Tortillero de palma mediano');

INSERT IGNORE INTO detalle_producto (id_producto, codigo_barras, costo, precio, id_artesano) SELECT p.id_producto, '7501000001169', 50.00, 95.00, (SELECT a.id_artesano FROM artesanos a WHERE a.nombre = 'Elena Soto' LIMIT 1) FROM productos p WHERE p.nombre = 'Tortillero de palma mediano';

INSERT IGNORE INTO inventario (id_producto, cantidad, stock_minimo) SELECT id_producto, 6, 2 FROM detalle_producto WHERE codigo_barras = '7501000001169';

INSERT INTO productos (nombre, descripcion, id_categoria) SELECT 'Tortillero de palma grande', 'Tortillero de palma grande, hecho a mano en Tenango de Doria', c.id_categoria FROM categorias c WHERE c.nombre = 'Cestería y palma' AND NOT EXISTS (SELECT 1 FROM productos WHERE nombre = 'Tortillero de palma grande');

INSERT IGNORE INTO detalle_producto (id_producto, codigo_barras, costo, precio, id_artesano) SELECT p.id_producto, '7501000001170', 60.00, 110.00, (SELECT a.id_artesano FROM artesanos a WHERE a.nombre = 'Elena Soto' LIMIT 1) FROM productos p WHERE p.nombre = 'Tortillero de palma grande';

INSERT IGNORE INTO inventario (id_producto, cantidad, stock_minimo) SELECT id_producto, 13, 2 FROM detalle_producto WHERE codigo_barras = '7501000001170';

INSERT INTO productos (nombre, descripcion, id_categoria) SELECT 'Tortillero de palma bordado', 'Tortillero de palma bordado, hecho a mano en Tenango de Doria', c.id_categoria FROM categorias c WHERE c.nombre = 'Cestería y palma' AND NOT EXISTS (SELECT 1 FROM productos WHERE nombre = 'Tortillero de palma bordado');

INSERT IGNORE INTO detalle_producto (id_producto, codigo_barras, costo, precio, id_artesano) SELECT p.id_producto, '7501000001171', 70.00, 125.00, (SELECT a.id_artesano FROM artesanos a WHERE a.nombre = 'Elena Soto' LIMIT 1) FROM productos p WHERE p.nombre = 'Tortillero de palma bordado';

INSERT IGNORE INTO inventario (id_producto, cantidad, stock_minimo) SELECT id_producto, 20, 2 FROM detalle_producto WHERE codigo_barras = '7501000001171';

INSERT INTO productos (nombre, descripcion, id_categoria) SELECT 'Cinturón de cuero café', 'Cinturón de cuero café, hecho a mano en Cardonal', c.id_categoria FROM categorias c WHERE c.nombre = 'Cuero y piel' AND NOT EXISTS (SELECT 1 FROM productos WHERE nombre = 'Cinturón de cuero café');

INSERT IGNORE INTO detalle_producto (id_producto, codigo_barras, costo, precio, id_artesano) SELECT p.id_producto, '7501000001172', 145.00, 260.00, (SELECT a.id_artesano FROM artesanos a WHERE a.nombre = 'Pedro Vargas' LIMIT 1) FROM productos p WHERE p.nombre = 'Cinturón de cuero café';

INSERT IGNORE INTO inventario (id_producto, cantidad, stock_minimo) SELECT id_producto, 27, 2 FROM detalle_producto WHERE codigo_barras = '7501000001172';

INSERT INTO productos (nombre, descripcion, id_categoria) SELECT 'Cinturón de cuero negro', 'Cinturón de cuero negro, hecho a mano en Cardonal', c.id_categoria FROM categorias c WHERE c.nombre = 'Cuero y piel' AND NOT EXISTS (SELECT 1 FROM productos WHERE nombre = 'Cinturón de cuero negro');

INSERT IGNORE INTO detalle_producto (id_producto, codigo_barras, costo, precio, id_artesano) SELECT p.id_producto, '7501000001173', 150.00, 275.00, (SELECT a.id_artesano FROM artesanos a WHERE a.nombre = 'Pedro Vargas' LIMIT 1) FROM productos p WHERE p.nombre = 'Cinturón de cuero negro';

INSERT IGNORE INTO inventario (id_producto, cantidad, stock_minimo) SELECT id_producto, 2, 2 FROM detalle_producto WHERE codigo_barras = '7501000001173';

INSERT INTO productos (nombre, descripcion, id_categoria) SELECT 'Cinturón de cuero tejido', 'Cinturón de cuero tejido, hecho a mano en Cardonal', c.id_categoria FROM categorias c WHERE c.nombre = 'Cuero y piel' AND NOT EXISTS (SELECT 1 FROM productos WHERE nombre = 'Cinturón de cuero tejido');

INSERT IGNORE INTO detalle_producto (id_producto, codigo_barras, costo, precio, id_artesano) SELECT p.id_producto, '7501000001174', 160.00, 290.00, (SELECT a.id_artesano FROM artesanos a WHERE a.nombre = 'Pedro Vargas' LIMIT 1) FROM productos p WHERE p.nombre = 'Cinturón de cuero tejido';

INSERT IGNORE INTO inventario (id_producto, cantidad, stock_minimo) SELECT id_producto, 12, 2 FROM detalle_producto WHERE codigo_barras = '7501000001174';

INSERT INTO productos (nombre, descripcion, id_categoria) SELECT 'Cinturón de cuero grabado', 'Cinturón de cuero grabado, hecho a mano en Cardonal', c.id_categoria FROM categorias c WHERE c.nombre = 'Cuero y piel' AND NOT EXISTS (SELECT 1 FROM productos WHERE nombre = 'Cinturón de cuero grabado');

INSERT IGNORE INTO detalle_producto (id_producto, codigo_barras, costo, precio, id_artesano) SELECT p.id_producto, '7501000001175', 170.00, 305.00, (SELECT a.id_artesano FROM artesanos a WHERE a.nombre = 'Pedro Vargas' LIMIT 1) FROM productos p WHERE p.nombre = 'Cinturón de cuero grabado';

INSERT IGNORE INTO inventario (id_producto, cantidad, stock_minimo) SELECT id_producto, 19, 2 FROM detalle_producto WHERE codigo_barras = '7501000001175';

INSERT INTO productos (nombre, descripcion, id_categoria) SELECT 'Cartera de piel café', 'Cartera de piel café, hecho a mano en Cardonal', c.id_categoria FROM categorias c WHERE c.nombre = 'Cuero y piel' AND NOT EXISTS (SELECT 1 FROM productos WHERE nombre = 'Cartera de piel café');

INSERT IGNORE INTO detalle_producto (id_producto, codigo_barras, costo, precio, id_artesano) SELECT p.id_producto, '7501000001176', 175.00, 320.00, (SELECT a.id_artesano FROM artesanos a WHERE a.nombre = 'Pedro Vargas' LIMIT 1) FROM productos p WHERE p.nombre = 'Cartera de piel café';

INSERT IGNORE INTO inventario (id_producto, cantidad, stock_minimo) SELECT id_producto, 26, 2 FROM detalle_producto WHERE codigo_barras = '7501000001176';

INSERT INTO productos (nombre, descripcion, id_categoria) SELECT 'Cartera de piel negra', 'Cartera de piel negra, hecho a mano en Cardonal', c.id_categoria FROM categorias c WHERE c.nombre = 'Cuero y piel' AND NOT EXISTS (SELECT 1 FROM productos WHERE nombre = 'Cartera de piel negra');

INSERT IGNORE INTO detalle_producto (id_producto, codigo_barras, costo, precio, id_artesano) SELECT p.id_producto, '7501000001177', 185.00, 335.00, (SELECT a.id_artesano FROM artesanos a WHERE a.nombre = 'Pedro Vargas' LIMIT 1) FROM productos p WHERE p.nombre = 'Cartera de piel negra';

INSERT IGNORE INTO inventario (id_producto, cantidad, stock_minimo) SELECT id_producto, 4, 2 FROM detalle_producto WHERE codigo_barras = '7501000001177';

INSERT INTO productos (nombre, descripcion, id_categoria) SELECT 'Cartera de piel grande', 'Cartera de piel grande, hecho a mano en Cardonal', c.id_categoria FROM categorias c WHERE c.nombre = 'Cuero y piel' AND NOT EXISTS (SELECT 1 FROM productos WHERE nombre = 'Cartera de piel grande');

INSERT IGNORE INTO detalle_producto (id_producto, codigo_barras, costo, precio, id_artesano) SELECT p.id_producto, '7501000001178', 195.00, 350.00, (SELECT a.id_artesano FROM artesanos a WHERE a.nombre = 'Pedro Vargas' LIMIT 1) FROM productos p WHERE p.nombre = 'Cartera de piel grande';

INSERT IGNORE INTO inventario (id_producto, cantidad, stock_minimo) SELECT id_producto, 11, 2 FROM detalle_producto WHERE codigo_barras = '7501000001178';

INSERT INTO productos (nombre, descripcion, id_categoria) SELECT 'Cartera de piel chica', 'Cartera de piel chica, hecho a mano en Cardonal', c.id_categoria FROM categorias c WHERE c.nombre = 'Cuero y piel' AND NOT EXISTS (SELECT 1 FROM productos WHERE nombre = 'Cartera de piel chica');

INSERT IGNORE INTO detalle_producto (id_producto, codigo_barras, costo, precio, id_artesano) SELECT p.id_producto, '7501000001179', 200.00, 365.00, (SELECT a.id_artesano FROM artesanos a WHERE a.nombre = 'Pedro Vargas' LIMIT 1) FROM productos p WHERE p.nombre = 'Cartera de piel chica';

INSERT IGNORE INTO inventario (id_producto, cantidad, stock_minimo) SELECT id_producto, 18, 2 FROM detalle_producto WHERE codigo_barras = '7501000001179';

INSERT INTO productos (nombre, descripcion, id_categoria) SELECT 'Huarache chico', 'Huarache chico, hecho a mano en Cardonal', c.id_categoria FROM categorias c WHERE c.nombre = 'Cuero y piel' AND NOT EXISTS (SELECT 1 FROM productos WHERE nombre = 'Huarache chico');

INSERT IGNORE INTO detalle_producto (id_producto, codigo_barras, costo, precio, id_artesano) SELECT p.id_producto, '7501000001180', 185.00, 340.00, (SELECT a.id_artesano FROM artesanos a WHERE a.nombre = 'Pedro Vargas' LIMIT 1) FROM productos p WHERE p.nombre = 'Huarache chico';

INSERT IGNORE INTO inventario (id_producto, cantidad, stock_minimo) SELECT id_producto, 25, 2 FROM detalle_producto WHERE codigo_barras = '7501000001180';

INSERT INTO productos (nombre, descripcion, id_categoria) SELECT 'Huarache mediano', 'Huarache mediano, hecho a mano en Cardonal', c.id_categoria FROM categorias c WHERE c.nombre = 'Cuero y piel' AND NOT EXISTS (SELECT 1 FROM productos WHERE nombre = 'Huarache mediano');

INSERT IGNORE INTO detalle_producto (id_producto, codigo_barras, costo, precio, id_artesano) SELECT p.id_producto, '7501000001181', 195.00, 355.00, (SELECT a.id_artesano FROM artesanos a WHERE a.nombre = 'Pedro Vargas' LIMIT 1) FROM productos p WHERE p.nombre = 'Huarache mediano';

INSERT IGNORE INTO inventario (id_producto, cantidad, stock_minimo) SELECT id_producto, 3, 2 FROM detalle_producto WHERE codigo_barras = '7501000001181';

INSERT INTO productos (nombre, descripcion, id_categoria) SELECT 'Huarache grande', 'Huarache grande, hecho a mano en Cardonal', c.id_categoria FROM categorias c WHERE c.nombre = 'Cuero y piel' AND NOT EXISTS (SELECT 1 FROM productos WHERE nombre = 'Huarache grande');

INSERT IGNORE INTO detalle_producto (id_producto, codigo_barras, costo, precio, id_artesano) SELECT p.id_producto, '7501000001182', 205.00, 370.00, (SELECT a.id_artesano FROM artesanos a WHERE a.nombre = 'Pedro Vargas' LIMIT 1) FROM productos p WHERE p.nombre = 'Huarache grande';

INSERT IGNORE INTO inventario (id_producto, cantidad, stock_minimo) SELECT id_producto, 10, 2 FROM detalle_producto WHERE codigo_barras = '7501000001182';

INSERT INTO productos (nombre, descripcion, id_categoria) SELECT 'Huarache tejido', 'Huarache tejido, hecho a mano en Cardonal', c.id_categoria FROM categorias c WHERE c.nombre = 'Cuero y piel' AND NOT EXISTS (SELECT 1 FROM productos WHERE nombre = 'Huarache tejido');

INSERT IGNORE INTO detalle_producto (id_producto, codigo_barras, costo, precio, id_artesano) SELECT p.id_producto, '7501000001183', 210.00, 385.00, (SELECT a.id_artesano FROM artesanos a WHERE a.nombre = 'Pedro Vargas' LIMIT 1) FROM productos p WHERE p.nombre = 'Huarache tejido';

INSERT IGNORE INTO inventario (id_producto, cantidad, stock_minimo) SELECT id_producto, 17, 2 FROM detalle_producto WHERE codigo_barras = '7501000001183';

INSERT INTO productos (nombre, descripcion, id_categoria) SELECT 'Huarache grabado', 'Huarache grabado, hecho a mano en Cardonal', c.id_categoria FROM categorias c WHERE c.nombre = 'Cuero y piel' AND NOT EXISTS (SELECT 1 FROM productos WHERE nombre = 'Huarache grabado');

INSERT IGNORE INTO detalle_producto (id_producto, codigo_barras, costo, precio, id_artesano) SELECT p.id_producto, '7501000001184', 185.00, 340.00, (SELECT a.id_artesano FROM artesanos a WHERE a.nombre = 'Pedro Vargas' LIMIT 1) FROM productos p WHERE p.nombre = 'Huarache grabado';

INSERT IGNORE INTO inventario (id_producto, cantidad, stock_minimo) SELECT id_producto, 0, 2 FROM detalle_producto WHERE codigo_barras = '7501000001184';

INSERT INTO productos (nombre, descripcion, id_categoria) SELECT 'Bolsa de cuero chica', 'Bolsa de cuero chica, hecho a mano en Cardonal', c.id_categoria FROM categorias c WHERE c.nombre = 'Cuero y piel' AND NOT EXISTS (SELECT 1 FROM productos WHERE nombre = 'Bolsa de cuero chica');

INSERT IGNORE INTO detalle_producto (id_producto, codigo_barras, costo, precio, id_artesano) SELECT p.id_producto, '7501000001185', 265.00, 480.00, (SELECT a.id_artesano FROM artesanos a WHERE a.nombre = 'Pedro Vargas' LIMIT 1) FROM productos p WHERE p.nombre = 'Bolsa de cuero chica';

INSERT IGNORE INTO inventario (id_producto, cantidad, stock_minimo) SELECT id_producto, 2, 2 FROM detalle_producto WHERE codigo_barras = '7501000001185';

INSERT INTO productos (nombre, descripcion, id_categoria) SELECT 'Bolsa de cuero mediana', 'Bolsa de cuero mediana, hecho a mano en Cardonal', c.id_categoria FROM categorias c WHERE c.nombre = 'Cuero y piel' AND NOT EXISTS (SELECT 1 FROM productos WHERE nombre = 'Bolsa de cuero mediana');

INSERT IGNORE INTO detalle_producto (id_producto, codigo_barras, costo, precio, id_artesano) SELECT p.id_producto, '7501000001186', 270.00, 495.00, (SELECT a.id_artesano FROM artesanos a WHERE a.nombre = 'Pedro Vargas' LIMIT 1) FROM productos p WHERE p.nombre = 'Bolsa de cuero mediana';

INSERT IGNORE INTO inventario (id_producto, cantidad, stock_minimo) SELECT id_producto, 9, 2 FROM detalle_producto WHERE codigo_barras = '7501000001186';

INSERT INTO productos (nombre, descripcion, id_categoria) SELECT 'Bolsa de cuero grande', 'Bolsa de cuero grande, hecho a mano en Cardonal', c.id_categoria FROM categorias c WHERE c.nombre = 'Cuero y piel' AND NOT EXISTS (SELECT 1 FROM productos WHERE nombre = 'Bolsa de cuero grande');

INSERT IGNORE INTO detalle_producto (id_producto, codigo_barras, costo, precio, id_artesano) SELECT p.id_producto, '7501000001187', 280.00, 510.00, (SELECT a.id_artesano FROM artesanos a WHERE a.nombre = 'Pedro Vargas' LIMIT 1) FROM productos p WHERE p.nombre = 'Bolsa de cuero grande';

INSERT IGNORE INTO inventario (id_producto, cantidad, stock_minimo) SELECT id_producto, 16, 2 FROM detalle_producto WHERE codigo_barras = '7501000001187';

INSERT INTO productos (nombre, descripcion, id_categoria) SELECT 'Bolsa de cuero de mano', 'Bolsa de cuero de mano, hecho a mano en Cardonal', c.id_categoria FROM categorias c WHERE c.nombre = 'Cuero y piel' AND NOT EXISTS (SELECT 1 FROM productos WHERE nombre = 'Bolsa de cuero de mano');

INSERT IGNORE INTO detalle_producto (id_producto, codigo_barras, costo, precio, id_artesano) SELECT p.id_producto, '7501000001188', 290.00, 525.00, (SELECT a.id_artesano FROM artesanos a WHERE a.nombre = 'Pedro Vargas' LIMIT 1) FROM productos p WHERE p.nombre = 'Bolsa de cuero de mano';

INSERT IGNORE INTO inventario (id_producto, cantidad, stock_minimo) SELECT id_producto, 23, 2 FROM detalle_producto WHERE codigo_barras = '7501000001188';

INSERT INTO productos (nombre, descripcion, id_categoria) SELECT 'Llavero de cuero liso', 'Llavero de cuero liso, hecho a mano en Cardonal', c.id_categoria FROM categorias c WHERE c.nombre = 'Cuero y piel' AND NOT EXISTS (SELECT 1 FROM productos WHERE nombre = 'Llavero de cuero liso');

INSERT IGNORE INTO detalle_producto (id_producto, codigo_barras, costo, precio, id_artesano) SELECT p.id_producto, '7501000001189', 25.00, 45.00, (SELECT a.id_artesano FROM artesanos a WHERE a.nombre = 'Pedro Vargas' LIMIT 1) FROM productos p WHERE p.nombre = 'Llavero de cuero liso';

INSERT IGNORE INTO inventario (id_producto, cantidad, stock_minimo) SELECT id_producto, 1, 2 FROM detalle_producto WHERE codigo_barras = '7501000001189';

INSERT INTO productos (nombre, descripcion, id_categoria) SELECT 'Llavero de cuero grabado', 'Llavero de cuero grabado, hecho a mano en Cardonal', c.id_categoria FROM categorias c WHERE c.nombre = 'Cuero y piel' AND NOT EXISTS (SELECT 1 FROM productos WHERE nombre = 'Llavero de cuero grabado');

INSERT IGNORE INTO detalle_producto (id_producto, codigo_barras, costo, precio, id_artesano) SELECT p.id_producto, '7501000001190', 35.00, 60.00, (SELECT a.id_artesano FROM artesanos a WHERE a.nombre = 'Pedro Vargas' LIMIT 1) FROM productos p WHERE p.nombre = 'Llavero de cuero grabado';

INSERT IGNORE INTO inventario (id_producto, cantidad, stock_minimo) SELECT id_producto, 8, 2 FROM detalle_producto WHERE codigo_barras = '7501000001190';

INSERT INTO productos (nombre, descripcion, id_categoria) SELECT 'Llavero de cuero trenzado', 'Llavero de cuero trenzado, hecho a mano en Cardonal', c.id_categoria FROM categorias c WHERE c.nombre = 'Cuero y piel' AND NOT EXISTS (SELECT 1 FROM productos WHERE nombre = 'Llavero de cuero trenzado');

INSERT IGNORE INTO detalle_producto (id_producto, codigo_barras, costo, precio, id_artesano) SELECT p.id_producto, '7501000001191', 40.00, 75.00, (SELECT a.id_artesano FROM artesanos a WHERE a.nombre = 'Pedro Vargas' LIMIT 1) FROM productos p WHERE p.nombre = 'Llavero de cuero trenzado';

INSERT IGNORE INTO inventario (id_producto, cantidad, stock_minimo) SELECT id_producto, 15, 2 FROM detalle_producto WHERE codigo_barras = '7501000001191';

INSERT INTO productos (nombre, descripcion, id_categoria) SELECT 'Llavero de cuero con figura', 'Llavero de cuero con figura, hecho a mano en Cardonal', c.id_categoria FROM categorias c WHERE c.nombre = 'Cuero y piel' AND NOT EXISTS (SELECT 1 FROM productos WHERE nombre = 'Llavero de cuero con figura');

INSERT IGNORE INTO detalle_producto (id_producto, codigo_barras, costo, precio, id_artesano) SELECT p.id_producto, '7501000001192', 50.00, 90.00, (SELECT a.id_artesano FROM artesanos a WHERE a.nombre = 'Pedro Vargas' LIMIT 1) FROM productos p WHERE p.nombre = 'Llavero de cuero con figura';

INSERT IGNORE INTO inventario (id_producto, cantidad, stock_minimo) SELECT id_producto, 22, 2 FROM detalle_producto WHERE codigo_barras = '7501000001192';

INSERT INTO clientes (nombre, telefono, correo) SELECT 'María López', '7714567890', 'maria.lopez@correo.com' FROM DUAL WHERE NOT EXISTS (SELECT 1 FROM clientes WHERE correo = 'maria.lopez@correo.com');

INSERT INTO clientes (nombre, telefono, correo) SELECT 'Carlos Mendoza', '7715678901', 'carlos.mendoza@correo.com' FROM DUAL WHERE NOT EXISTS (SELECT 1 FROM clientes WHERE correo = 'carlos.mendoza@correo.com');
