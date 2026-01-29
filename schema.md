# Esquema de Base de Datos - Webshop

## Tablas

### customer
Almacena la información de los clientes registrados.

| Columna | Descripción |
|---------|-------------|
| id | Identificador único (PK) |
| firstname | Nombre |
| lastname | Apellido |
| gender | Género |
| email | Correo electrónico |
| dateofbirth | Fecha de nacimiento |
| currentaddressid | Dirección actual (FK → address) |
| created | Fecha de creación |
| updated | Fecha de actualización |

**Registros:** 1,000

---

### address
Direcciones asociadas a los clientes.

| Columna | Descripción |
|---------|-------------|
| id | Identificador único (PK) |
| customerid | Cliente propietario (FK → customer) |
| firstname | Nombre del destinatario |
| lastname | Apellido del destinatario |
| address1 | Línea de dirección 1 |
| address2 | Línea de dirección 2 |
| city | Ciudad |
| zip | Código postal |
| created | Fecha de creación |
| updated | Fecha de actualización |

**Registros:** 1,000

---

### order
Pedidos realizados por los clientes.

| Columna | Descripción |
|---------|-------------|
| id | Identificador único (PK) |
| customer | Cliente que realizó el pedido (FK → customer) |
| ordertimestamp | Fecha y hora del pedido |
| shippingaddressid | Dirección de envío (FK → address) |
| total | Monto total del pedido |
| shippingcost | Costo de envío |
| created | Fecha de creación |
| updated | Fecha de actualización |

**Registros:** 2,000

---

### order_positions
Líneas de detalle de cada pedido (artículos comprados).

| Columna | Descripción |
|---------|-------------|
| id | Identificador único (PK) |
| orderid | Pedido al que pertenece (FK → order) |
| articleid | Artículo comprado (FK → articles) |
| amount | Cantidad |
| price | Precio unitario |
| created | Fecha de creación |
| updated | Fecha de actualización |

**Registros:** 5,985

---

### products
Catálogo de productos base.

| Columna | Descripción |
|---------|-------------|
| id | Identificador único (PK) |
| name | Nombre del producto |
| labelid | Marca/etiqueta (FK → labels) |
| category | Categoría |
| gender | Género objetivo |
| currentlyactive | Indica si está activo |
| created | Fecha de creación |
| updated | Fecha de actualización |

**Registros:** 1,000

---

### articles
Variantes específicas de cada producto (combinación de color y talla).

| Columna | Descripción |
|---------|-------------|
| id | Identificador único (PK) |
| productid | Producto base (FK → products) |
| ean | Código EAN |
| colorid | Color del artículo (FK → colors) |
| size | Talla del artículo (FK → sizes) |
| description | Descripción |
| originalprice | Precio original |
| reducedprice | Precio con descuento |
| taxrate | Tasa de impuesto |
| discountinpercent | Porcentaje de descuento |
| currentlyactive | Indica si está activo |
| created | Fecha de creación |
| updated | Fecha de actualización |

**Registros:** 17,730

---

### labels
Marcas o etiquetas de los productos.

| Columna | Descripción |
|---------|-------------|
| id | Identificador único (PK) |
| name | Nombre de la marca |
| slugname | Nombre para URL |
| icon | Icono de la marca |

**Registros:** 1,170

---

### colors
Catálogo de colores disponibles.

| Columna | Descripción |
|---------|-------------|
| id | Identificador único (PK) |
| name | Nombre del color |
| rgb | Valor RGB |

**Registros:** 143

---

### sizes
Catálogo de tallas disponibles.

| Columna | Descripción |
|---------|-------------|
| id | Identificador único (PK) |
| gender | Género |
| category | Categoría de prenda |
| size | Talla genérica |
| size_us | Talla US |
| size_uk | Talla UK |
| size_eu | Talla EU |

**Registros:** 15

---

### stock
Inventario de artículos.

| Columna | Descripción |
|---------|-------------|
| id | Identificador único (PK) |
| articleid | Artículo (FK → articles) |
| count | Cantidad en stock |
| created | Fecha de creación |
| updated | Fecha de actualización |

**Registros:** 17,730

---

## Relaciones

```
customer (1) ←→ (N) address
customer (1) ←→ (N) order
order (1) ←→ (N) order_positions
order_positions (N) → (1) articles
products (1) ←→ (N) articles
labels (1) ←→ (N) products
articles (N) → (1) colors
articles (N) → (1) sizes
articles (1) ←→ (1) stock
```
