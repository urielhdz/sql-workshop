# Ejercicios SQL - Dataset Webshop

## Parte 1: JOINs

### Ejercicio 1 - JOIN Simple
Obtén una lista de todos los clientes junto con su dirección actual. Muestra: nombre completo del cliente, email, ciudad y código postal.

```sql
SELECT cliente.firstname || ' ' || cliente.lastname AS full_name, cliente.email, direccion.city, direccion.zip
  FROM webshop.customer AS cliente
  INNER JOIN webshop.address AS direccion ON cliente.currentaddressid = direccion.id;
```

---

### Ejercicio 2 - JOIN con Filtro
Lista todos los pedidos realizados en el último año. Muestra: nombre del cliente, fecha del pedido, total y costo de envío. Ordena por fecha de forma descendente.

```sql
SELECT cliente.firstname nombre_cliente, pedido.ordertimestamp AS fecha_pedido, pedido.total AS total_pedido, pedido.shippingcost AS costo_envio_pedido
  FROM webshop.customer cliente
  INNER JOIN webshop.order pedido ON pedido.customer = cliente.id
  WHERE date_part('year', pedido.ordertimestamp) = date_part('year', CURRENT_DATE);

  SELECT COUNT(*), date_part('year',o.ordertimestamp) yyear FROM we
bshop.order o GROUP BY yyear;

SELECT cliente.id, cliente.firstname nombre_cliente, pedido.ordertimestamp AS fecha_pedido, pedido.total AS total_pedido, pedido.shippingcost AS costo_envio_pedido
  FROM webshop.customer cliente
  INNER JOIN webshop.order pedido ON pedido.customer = cliente.id
  WHERE date_part('year', pedido.ordertimestamp) = 2018;

UPDATE webshop.order
SET ordertimestamp = CURRENT_TIMESTAMP
WHERE date_part('year', webshop.order.ordertimestamp) = 2018
AND webshop.order.customer = 229;
```

---

### Ejercicio 3 - Múltiples JOINs
Obtén el detalle de cada pedido mostrando: nombre del cliente, fecha del pedido, nombre del producto, color, talla, cantidad y precio unitario.

customer, order, order_position, articles, products, colors, sizes

```sql
SELECT cliente.firstname, pedido.ordertimestamp, productos.name, colores.name, tallas.size, detalle.amount, detalle.price
  FROM webshop.order pedido
  INNER JOIN webshop.customer cliente ON cliente.id = pedido.customer
  INNER JOIN webshop.order_positions detalle ON detalle.orderid = pedido.id
  INNER JOIN webshop.articles articulos ON articulos.id = detalle.articleid
  INNER JOIN webshop.products productos ON productos.id = articulos.productid
  INNER JOIN webshop.colors colores ON colores.id = articulos.colorid
  INNER JOIN webshop.sizes tallas ON tallas.id = articulos.size;
```

---

### Ejercicio 4 - JOIN con Agregación
Para cada cliente, calcula el total gastado en todas sus compras y la cantidad de pedidos realizados. Muestra solo los clientes que hayan realizado más de 3 pedidos. Ordena por total gastado de mayor a menor.

customer, order

```sql
SELECT MAX(cliente.firstname), SUM(pedidos.total) as total_gastado, COUNT(pedidos.id) AS pedidos_realizados
  FROM webshop.customer cliente
  INNER JOIN webshop.order pedidos ON pedidos.customer = cliente.id
  GROUP BY cliente.id
  HAVING COUNT(pedidos.id) > 3
  ORDER BY total_gastado DESC;
```

---

### Ejercicio 5 - JOIN Complejo con Subconsulta
Encuentra los 10 productos más vendidos (por cantidad de artículos) junto con: nombre del producto, marca (label), total de unidades vendidas, ingreso total generado, y el nombre del cliente que más unidades compró de cada producto.

No usar window functions. JOINs y subconsultas

```sql

```

---

## Parte 2: Operaciones de Conjuntos

### Ejercicio 6 - UNION
Genera un listado unificado de contactos que incluya tanto clientes como direcciones de envío. El listado debe contener: nombre completo, ciudad, y un campo "tipo" que indique si es "Cliente" o "Dirección de envío".

```sql
SELECT cliente.firstname || ' ' || cliente.lastname, direccion.city,  'Cliente'
  FROM webshop.customer cliente
  INNER JOIN webshop.address direccion ON direccion.id = cliente.currentaddressid
UNION
SELECT cliente.firstname || ' ' || cliente.lastname, direccion.city, 'Dirección de envío'
  FROM webshop.address direccion
  INNER JOIN webshop.customer cliente ON cliente.currentaddressid = direccion.id;

```

---

### Ejercicio 7 - INTERSECT
Encuentra los clientes cuya dirección actual coincide con al menos una dirección de envío utilizada en sus pedidos. Muestra el id y nombre completo del cliente.

```sql
SELECT clientes.currentaddressid
  FROM webshop.customer clientes
INTERSECT
SELECT pedidos.shippingaddressid
  FROM webshop.order pedidos;

```
---

### Ejercicio 8 - EXCEPT
Lista los productos que nunca han sido comprados. Muestra: id del producto, nombre y categoría.


---

### Ejercicio 9 - UNION con Agregación
Crea un reporte que muestre las 5 tallas más vendidas y las 5 tallas menos vendidas en una sola consulta. Incluye: talla, categoría, total vendido, y un campo "ranking" que indique "Top 5" o "Bottom 5".

---

### Ejercicio 10 - Operaciones Combinadas
Genera un análisis de colores que incluya:
- Colores que se usan en artículos activos pero no tienen stock disponible (EXCEPT)
- Colores que se usan tanto en productos para hombre como para mujer (INTERSECT)

Presenta ambos resultados en una sola consulta con un campo que identifique cada grupo.

---

## Parte 3: CTEs y Window Functions

### Ejercicio 11 - CTE con Window Function (ROW_NUMBER)
Para cada cliente, obtén únicamente su pedido más reciente. Muestra: nombre completo del cliente, email, fecha del pedido, total del pedido y costo de envío. Utiliza un CTE con `ROW_NUMBER()` para asignar un número de fila por cliente ordenado por fecha descendente y luego filtra solo la fila 1.

```sql

```

---

### Ejercicio 12 - Ranking de productos por categoría (RANK / DENSE_RANK)
Calcula el ranking de productos por ingreso total generado dentro de cada categoría. Muestra: categoría del producto, nombre del producto, ingreso total (suma de `amount * price` en order_positions), y su posición en el ranking dentro de su categoría usando `DENSE_RANK()`. Usa un CTE para calcular primero el ingreso por producto y luego aplica la window function. Muestra solo los 3 primeros de cada categoría.

```sql

```

---

### Ejercicio 13 - Acumulado de ventas mensual (SUM ventana)
Genera un reporte de ventas mensuales con su acumulado progresivo a lo largo del año. Muestra: año, mes, total vendido en ese mes, y el total acumulado desde enero hasta ese mes usando `SUM() OVER(... ORDER BY ...)`. Utiliza un CTE para agrupar las ventas por año y mes antes de aplicar la window function.

```sql

```

---

### Ejercicio 14 - Comparación con pedido anterior (LAG)
Para cada pedido, muestra cuánto cambió el monto total respecto al pedido anterior del mismo cliente. Muestra: nombre del cliente, fecha del pedido, total del pedido, total del pedido anterior (usando `LAG()`), y la diferencia entre ambos. Usa un CTE para unir la información del cliente con sus pedidos y luego aplica la window function particionando por cliente y ordenando por fecha.

```sql

```

---

### Ejercicio 15 - Análisis de marcas con múltiples CTEs
Usando múltiples CTEs encadenados, genera un reporte de las marcas (labels) que incluya:
1. **Primer CTE**: Calcula el ingreso total y la cantidad de unidades vendidas por marca.
2. **Segundo CTE**: Con base en el primer CTE, asigna un ranking por ingreso total (`RANK()`) y calcula el porcentaje que representa cada marca sobre el ingreso global (`SUM() OVER()`).
3. **Consulta final**: Muestra el nombre de la marca, ingreso total, unidades vendidas, ranking y porcentaje del total. Ordena por ranking ascendente.

```sql

```
