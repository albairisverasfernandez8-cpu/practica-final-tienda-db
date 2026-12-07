-- =====================================================
-- PARTE 1.2: INSERCIÓN DE REGISTROS (mínimo 15 por tabla)
-- Ejecutar después de 01_crear_tablas.sql
-- =====================================================

USE tienda_DB;

-- ---------- clientes (15 registros) ----------
INSERT INTO clientes (nombre, apellido, email, telefono, ciudad) VALUES
('Juan',     'Pérez',     'juan.perez@mail.com',      '809-555-0101', 'Moca'),
('María',    'Gómez',     'maria.gomez@mail.com',     '809-555-0102', 'Santiago'),
('José',     'Martínez',  'jose.martinez@mail.com',   '809-555-0103', 'La Vega'),
('Ana',      'Rodríguez', 'ana.rodriguez@mail.com',   '809-555-0104', 'Moca'),
('Carlos',   'Sánchez',   'carlos.sanchez@mail.com',  '809-555-0105', 'Santo Domingo'),
('Julia',    'Fernández', 'julia.fernandez@mail.com', '809-555-0106', 'Puerto Plata'),
('Luis',     'Ramírez',   'luis.ramirez@mail.com',    '809-555-0107', 'Santiago'),
('Laura',    'Torres',    'laura.torres@mail.com',    '809-555-0108', 'San Francisco'),
('Jorge',    'Díaz',      'jorge.diaz@mail.com',      '809-555-0109', 'Moca'),
('Sofía',    'Castillo',  'sofia.castillo@mail.com',  '809-555-0110', 'La Vega'),
('Pedro',    'Herrera',   'pedro.herrera@mail.com',   '809-555-0111', 'Santo Domingo'),
('Carmen',   'Núñez',     'carmen.nunez@mail.com',    '809-555-0112', 'Santiago'),
('Miguel',   'Santos',    'miguel.santos@mail.com',   '809-555-0113', 'Puerto Plata'),
('Josefina', 'Reyes',     'josefina.reyes@mail.com',  '809-555-0114', 'Moca'),
('Rafael',   'Peña',      'rafael.pena@mail.com',     '809-555-0115', 'San Francisco');

-- ---------- productos (15 registros) ----------
INSERT INTO productos (nombre, categoria, precio, stock) VALUES
('Laptop',               'Computadoras', 850.00, 10),
('Mouse inalámbrico',    'Accesorios',    25.50, 100),
('Teclado mecánico',     'Accesorios',   120.00, 40),
('Monitor 24 pulgadas',  'Monitores',    180.00, 25),
('Impresora',            'Oficina',      210.00, 15),
('Audífonos',            'Audio',         45.00, 60),
('Webcam',               'Accesorios',    60.00, 35),
('Disco duro externo',   'Almacenamiento',95.00, 30),
('Memoria USB 32GB',     'Almacenamiento',12.00, 200),
('Tablet',               'Móviles',      320.00, 20),
('Smartphone',           'Móviles',      600.00, 18),
('Router WiFi',          'Redes',         75.00, 45),
('Cargador portátil',    'Accesorios',    30.00, 80),
('Bocina Bluetooth',     'Audio',        110.00, 50),
('Silla gamer',          'Muebles',      250.00, 12);

-- ---------- pedidos (15 registros) ----------
INSERT INTO pedidos (id_cliente, fecha, estado) VALUES
(1,  '2026-01-10', 'Entregado'),
(2,  '2026-01-15', 'Entregado'),
(3,  '2026-01-20', 'Entregado'),
(1,  '2026-02-02', 'Entregado'),
(4,  '2026-02-10', 'Entregado'),
(5,  '2026-02-18', 'Cancelado'),
(6,  '2026-03-01', 'Entregado'),
(7,  '2026-03-12', 'Entregado'),
(8,  '2026-03-25', 'Enviado'),
(9,  '2026-04-05', 'Entregado'),
(10, '2026-04-14', 'Enviado'),
(1,  '2026-04-22', 'Pendiente'),
(11, '2026-05-03', 'Entregado'),
(12, '2026-05-15', 'Pendiente'),
(13, '2026-05-28', 'Enviado');

-- ---------- detalles_pedidos (20 registros) ----------
INSERT INTO detalles_pedidos (id_pedido, id_producto, cantidad, precio_unitario) VALUES
(1,  1,  1, 850.00),
(1,  2,  2,  25.50),
(2,  3,  1, 120.00),
(3,  4,  2, 180.00),
(4,  6,  1,  45.00),
(4,  9,  3,  12.00),
(5,  5,  1, 210.00),
(6,  7,  1,  60.00),
(7,  10, 1, 320.00),
(8,  11, 1, 600.00),
(9,  12, 2,  75.00),
(10, 8,  1,  95.00),
(11, 13, 4,  30.00),
(12, 14, 1, 110.00),
(12, 2,  1,  25.50),
(13, 15, 1, 250.00),
(14, 3,  2, 120.00),
(15, 9,  5,  12.00),
(2,  6,  2,  45.00),
(3,  1,  1, 850.00);
