-- =====================================================
-- PARTE 2: CONSULTAS
-- Ejecutar después de 01_crear_tablas.sql y 02_insertar_registros.sql
-- =====================================================

USE tienda_DB;

-- -----------------------------------------------------
-- EJERCICIO 1: Clientes cuyo nombre empieza con J
-- -----------------------------------------------------
SELECT *
FROM clientes
WHERE nombre LIKE 'J%';


-- -----------------------------------------------------
-- EJERCICIO 2: Productos con precio mayor a 100
-- -----------------------------------------------------
SELECT *
FROM productos
WHERE precio > 100;


-- -----------------------------------------------------
-- EJERCICIO 3: Nombre de los clientes junto con los productos que compraron
-- -----------------------------------------------------
SELECT c.nombre   AS cliente,
       p.nombre   AS producto
FROM clientes c
JOIN pedidos pe           ON c.id_cliente   = pe.id_cliente
JOIN detalles_pedidos dp  ON pe.id_pedido   = dp.id_pedido
JOIN productos p          ON dp.id_producto = p.id_producto;


-- -----------------------------------------------------
-- EJERCICIO 4: Pedidos realizados por el cliente con id = 1
-- -----------------------------------------------------
SELECT *
FROM pedidos
WHERE id_cliente = 1;


-- -----------------------------------------------------
-- EJERCICIO 5: Total de dinero gastado por cada cliente
-- -----------------------------------------------------
SELECT c.id_cliente,
       c.nombre,
       c.apellido,
       SUM(dp.cantidad * dp.precio_unitario) AS total_gastado
FROM clientes c
JOIN pedidos pe          ON c.id_cliente = pe.id_cliente
JOIN detalles_pedidos dp ON pe.id_pedido = dp.id_pedido
GROUP BY c.id_cliente, c.nombre, c.apellido
ORDER BY total_gastado DESC;
