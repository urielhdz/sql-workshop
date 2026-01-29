# Ejercicios SQL - Dataset Webshop

## Parte 1: JOINs

### Ejercicio 1 - JOIN Simple
Obtén una lista de todos los clientes junto con su dirección actual. Muestra: nombre completo del cliente, email, ciudad y código postal.


---

### Ejercicio 2 - JOIN con Filtro
Lista todos los pedidos realizados en el último año. Muestra: nombre del cliente, fecha del pedido, total y costo de envío. Ordena por fecha de forma descendente.


---

### Ejercicio 3 - Múltiples JOINs
Obtén el detalle de cada pedido mostrando: nombre del cliente, fecha del pedido, nombre del producto, color, talla, cantidad y precio unitario.


---

### Ejercicio 4 - JOIN con Agregación
Para cada cliente, calcula el total gastado en todas sus compras y la cantidad de pedidos realizados. Muestra solo los clientes que hayan realizado más de 3 pedidos. Ordena por total gastado de mayor a menor.


---

### Ejercicio 5 - JOIN Complejo con Subconsulta
Encuentra los 10 productos más vendidos (por cantidad de artículos) junto con: nombre del producto, etiqueta (label), total de unidades vendidas, ingreso total generado, y el nombre del cliente que más unidades compró de cada producto.


---

## Parte 2: Operaciones de Conjuntos

### Ejercicio 6 - UNION
Genera un listado unificado de contactos que incluya tanto clientes como direcciones de envío. El listado debe contener: nombre completo, ciudad, y un campo "tipo" que indique si es "Cliente" o "Dirección de envío".

---

### Ejercicio 7 - INTERSECT
Encuentra los clientes cuya dirección actual coincide con al menos una dirección de envío utilizada en sus pedidos. Muestra el id y nombre completo del cliente.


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
