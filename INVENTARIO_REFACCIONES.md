# Inventario de refacciones

Llevar el control de las piezas del taller: cuántas hay, cuáles están
por acabarse, cuánto valen y qué piezas se usaron en cada ticket.

## Qué se agregó

- **Inventario** en el menú (solo lo ven el administrador y los agentes;
  el cliente no lo ve y si intenta entrar le sale error 403).
- **Refacciones**: nombre, código/SKU, marca, categoría, stock, stock
  mínimo, precio de compra, precio de venta, proveedor, ubicación y notas.
- **Movimientos**: cada cambio de stock queda registrado (entrada,
  salida o ajuste) con fecha, cantidad, motivo, ticket si aplica y quién
  lo registró.
- **Refacciones usadas en un ticket**: en el detalle del ticket se pueden
  agregar piezas, se descuentan del stock y se ven con su subtotal.

## Los campos de una refacción

| Campo | Obligatorio | Notas |
|---|---|---|
| Nombre | Sí | Ej. Pantalla iPhone 12, Batería Redmi Note 12S |
| Código / SKU | No | Si se escribe, no se puede repetir en otra refacción |
| Marca | No | Ej. Samsung, Apple, genérica |
| Categoría | No | Lista fija: Pantallas, Baterías, Cargadores, Cables, Carcasas, Teclados, Discos y memorias, Otros |
| Stock inicial | Sí | Piezas que tienes al registrarla (0 si no tienes todavía). Queda registrado como una entrada, para que el historial empiece desde el inicio |
| Stock mínimo | Sí | Cuando el stock llegue a este número o menos, la refacción se marca como stock bajo |
| Precio de compra (MXN) | No | Lo que te costó. Se usa para el valor estimado del inventario |
| Precio de venta (MXN) | No | A cuánto la cobras. Es el precio que se sugiere al usarla en un ticket |
| Proveedor | No | De quién la compras |
| Ubicación | No | Ej. Estante 2, caja A |
| Notas | No | Compatibilidad, observaciones |

El stock **no se edita** en el formulario de edición: solo se mueve con
entradas, salidas y ajustes desde el detalle de la refacción. Así ningún
cambio de stock queda sin historial.

## Stock bajo

Una refacción está en stock bajo cuando su **stock es igual o menor que
su stock mínimo**. Se ve con una etiqueta roja **⚠ Stock bajo** en la
lista y en el detalle, y en la lista hay un filtro **"Solo stock bajo"**
para ver de un vistazo qué hay que comprar.

En la parte de arriba de la lista hay 4 datos:

- **Refacciones**: cuántas refacciones distintas hay registradas.
- **Piezas en stock**: suma de todas las piezas.
- **En stock bajo**: cuántas refacciones están en stock bajo.
- **Valor estimado del inventario**: suma de stock x precio de compra.
  Es estimado porque solo cuenta las refacciones con precio de compra
  registrado; las que no tienen precio no suman nada.

## Movimientos: entradas, salidas y ajustes

Desde el detalle de una refacción (`Inventario > Ver`) hay un formulario
**"Registrar movimiento"**:

- **Entrada**: entran piezas, por ejemplo una compra al proveedor. Suma
  al stock. Motivo sugerido: "Compra a proveedor".
- **Salida**: salen piezas sin ticket, por ejemplo una pieza dañada o una
  venta directa. Resta del stock. **No se puede sacar más piezas de las
  que hay**: si intentas sacar más, el sistema lo bloquea con el mensaje
  *"No hay suficiente stock de [nombre]: quedan X piezas y quieres sacar
  Y"* y no cambia nada.
- **Ajuste**: corrige el stock a un número exacto, por ejemplo después de
  contar las piezas físicamente. Se escribe el **stock nuevo** (no la
  cantidad a mover) y el motivo queda guardado como "Ajuste (de X a Y
  piezas)".

El historial de movimientos muestra, del más reciente al más viejo:
fecha, tipo, cantidad, de cuánto stock a cuánto stock, motivo, folio del
ticket si el movimiento fue por un ticket y quién lo registró.

## Usar una refacción en un ticket

En el detalle de un ticket (solo admin/agente) hay una tarjeta
**"Refacciones usadas"**:

1. Elige la refacción (solo aparecen las que tienen stock mayor que 0).
2. Escribe la cantidad.
3. El precio unitario es opcional: si lo dejas vacío se usa el **precio
   de venta** de la refacción; si escribes otro, queda ese. El precio
   queda congelado en el ticket aunque luego cambies el precio de venta.
4. Dale a **Agregar**.

Al agregar se hacen dos cosas juntas: se descuenta el stock (una salida
ligada al ticket, visible en el historial de la refacción) y se anota el
renglón en el ticket con cantidad, precio unitario y subtotal. Si no hay
suficiente stock, se bloquea con el mensaje de stock insuficiente y no
se agrega nada.

**El costo del ticket no se toca.** Las refacciones son informativas
sobre el costo: el campo "Costo del servicio (MXN)" del ticket se sigue
llenando a mano como siempre y no se sobrescribe con las piezas. El
total de refacciones del ticket se muestra aparte, al final de la lista.

### Quitar una refacción del ticket

Cada renglón tiene un botón **Quitar**. Al quitarlo se devuelve el
stock: se crea una entrada **"Devolución por quitar del ticket
GCTMX-#####"** con las mismas piezas. La devolución y el borrado del
renglón ocurren en la misma petición, así que recargar la página no
devuelve el stock dos veces (el renglón ya no existe).

## Eliminar una refacción

Solo el administrador puede eliminar (el agente no ve el botón).

- Si la refacción **ya se usó en tickets**, no se puede eliminar: el
  sistema lo bloquea con el mensaje *"No se puede eliminar: esta
  refacción ya se usó en tickets y su historial no se puede borrar"*.
- Si solo tiene movimientos manuales (entradas, salidas o ajustes sin
  ticket), sí se puede eliminar, y esos movimientos quedan en el
  historial con la refacción en blanco. El historial nunca se borra en
  cascada.

## Permisos

| Acción | Administrador | Agente | Cliente |
|---|---|---|---|
| Ver el inventario | Sí | Sí | No (403, sin enlace en el menú) |
| Registrar y editar refacciones | Sí | Sí | No |
| Registrar movimientos | Sí | Sí | No |
| Usar/quitar refacciones en tickets | Sí | Sí | No (no ve la tarjeta) |
| Eliminar refacciones | Sí | No | No |

## Archivos

- `app/Models/Refaccion.php` — modelo, categorías, `esStockBajo()`,
  `scopeStockBajo()` y `registrarMovimiento()` (toda la lógica de
  stock, en transacción y con bloqueo de fila).
- `app/Models/MovimientoInventario.php` — modelo del historial.
- `app/Models/TicketRefaccion.php` — renglón de refacción usada en un ticket.
- `app/Models/Ticket.php` — relaciones `refaccionesUsadas()`,
  `refacciones()` y `totalRefacciones()`.
- `app/Http/Controllers/RefaccionesController.php` — lista, crear,
  editar, eliminar y movimientos.
- `app/Http/Controllers/TicketRefaccionController.php` — agregar y
  quitar refacciones en un ticket.
- `app/Http/Controllers/TicketController.php` — `show()` ahora pasa las
  refacciones usadas, el total y las disponibles con stock.
- `database/migrations/2026_11_25_000015_create_refacciones_table.php`
- `database/migrations/2026_11_25_000016_create_movimientos_inventario_table.php`
- `database/migrations/2026_11_25_000017_create_ticket_refaccion_table.php`
- `resources/views/refacciones/index.blade.php` — lista, KPIs, búsqueda,
  filtro por categoría y por stock bajo.
- `resources/views/refacciones/create.blade.php`,
  `resources/views/refacciones/edit.blade.php`,
  `resources/views/refacciones/_form.blade.php` — formulario.
- `resources/views/refacciones/show.blade.php` — detalle, formulario de
  movimiento e historial.
- `resources/views/tickets/show.blade.php` — tarjeta "Refacciones usadas".
- `resources/views/layouts/app.blade.php` — enlace "Inventario" en el
  menú de escritorio y móvil (admin/agente).
- `routes/web.php` — `refacciones` (resource), `POST
  /refacciones/{refaccion}/movimientos`, `POST
  /tickets/{ticket}/refacciones` y `DELETE
  /tickets/{ticket}/refacciones/{ticketRefaccion}`.

## Para aplicarlo en tu PC

1. Copia el zip sobre `D:\eta-system\eta-tickets\`, sobrescribiendo.
   No borres tu `.env` ni tu base de datos (`database\database.sqlite`).
2. En la terminal, en `D:\eta-system\eta-tickets`, corre:
   `php artisan migrate` — crea las tablas `refacciones`,
   `movimientos_inventario` y `ticket_refaccion`. No toca tus datos.
3. Reinicia el servidor (`Ctrl + C` y luego
   `php artisan serve --host=0.0.0.0 --port=8000`).
4. Recarga con `Ctrl + F5`. En el menú debe aparecer **Inventario**.

Para probarlo: registra una refacción con stock inicial 5 y stock
mínimo 2, registra una entrada de 3 piezas, luego agrégala en un ticket
con cantidad 2 y revisa que el stock baje a 6 y que en el historial
aparezcan la entrada y la salida con el folio del ticket.
