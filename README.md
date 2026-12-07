# 🛒 tienda_DB

Práctica final de bases de datos: creación de la base de datos `tienda_DB` en MySQL, inserción de registros y consultas SQL con su correspondiente álgebra relacional.

## 📁 Estructura del proyecto

| Archivo | Descripción |
|---|---|
| `01_crear_tablas.sql` | Crea la base de datos `tienda_DB` y las 4 tablas |
| `02_insertar_registros.sql` | Inserta los registros de prueba (mínimo 15 por tabla) |
| `03_consultas.sql` | Contiene los 5 ejercicios de consultas |

## 🗄️ Modelo de datos

- **clientes**: `id_cliente`, `nombre`, `apellido`, `email`, `telefono`, `ciudad`
- **productos**: `id_producto`, `nombre`, `categoria`, `precio`, `stock`
- **pedidos**: `id_pedido`, `id_cliente`, `fecha`, `estado`
- **detalles_pedidos**: `id_detalle`, `id_pedido`, `id_producto`, `cantidad`, `precio_unitario`

### Relaciones

```
clientes (1) ────< pedidos (1) ────< detalles_pedidos >──── (1) productos
```

## 📊 Registros incluidos

| Tabla | Registros |
|---|---|
| clientes | 15 |
| productos | 15 |
| pedidos | 15 |
| detalles_pedidos | 20 |

## 🔍 Consultas

| # | Ejercicio | Álgebra relacional |
|---|---|---|
| 1 | Clientes cuyo nombre empieza con J | σ nombre LIKE 'J%' (clientes) |
| 2 | Productos con precio mayor a 100 | σ precio > 100 (productos) |
| 3 | Clientes junto con los productos que compraron | π (clientes ⋈ pedidos ⋈ detalles_pedidos ⋈ productos) |
| 4 | Pedidos del cliente con id = 1 | σ id_cliente = 1 (pedidos) |
| 5 | Total gastado por cada cliente | 𝒢 SUM(cantidad × precio_unitario) (clientes ⋈ pedidos ⋈ detalles_pedidos) |

## ▶️ Cómo ejecutarlo

Ejecuta los scripts en este orden:

```bash
mysql -u root -p < 01_crear_tablas.sql
mysql -u root -p < 02_insertar_registros.sql
mysql -u root -p < 03_consultas.sql
```

O ábrelos uno por uno en MySQL Workbench, phpMyAdmin o DBeaver.

## 🛠️ Tecnologías

- MySQL 8
- SQL

## 👤 Autor

Alba Iris Veras Fernández
