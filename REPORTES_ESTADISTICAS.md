# Reportes y estadísticas

Nueva página **/reportes** en ETA-System (solo administrador y agente).
En el menú superior aparece como **Reportes** (en la computadora y en el
celular). El cliente no la ve en el menú y si intenta entrar directo a
`/reportes` recibe un error 403: no ve estadísticas de otros.

## Qué muestra

### Filtros
Arriba de la página, con el botón **Filtrar** y **Limpiar**:
- **Desde / Hasta:** fecha de creación del ticket. Por defecto, el mes en curso.
- **Agente:** solo los tickets asignados a ese agente.
- **Categoría:** soporte, técnico, ventas, facturación u otro.
- **Estado:** abierto, en proceso, en espera, resuelto o cerrado.

Todos los números de la página (KPIs, desgloses, top 5 e ingresos) usan
esos filtros, excepto "Tickets por mes", que siempre muestra los últimos
6 meses con los filtros de agente, categoría y estado, pero sin el rango
de fechas.

### Tarjetas (KPIs del periodo)
- Total de tickets, abiertos, en proceso, resueltos, cerrados.
- **% resueltos:** resueltos entre el total del periodo.
- **Tiempo promedio de resolución:** de la creación del ticket a su última
  actualización, solo para tickets resueltos o cerrados. Si no hay ninguno
  en el periodo, muestra "—".
- **Tiempo promedio de servicio:** lo que midió el temporizador en los
  tickets del periodo. Si ningún ticket tiene tiempo registrado, muestra "—".
- **Ingresos (tickets resueltos/cerrados con costo registrado):** suma del
  campo **costo** solo de los tickets resueltos o cerrados del periodo que
  tienen costo registrado. La página dice cuántos tickets se sumaron.
  **No es el ingreso total del taller**: los tickets sin costo (vacíos) no
  están contados, y los tickets abiertos o en proceso tampoco.

### Desgloses
Con tablas y barras (solo CSS, sin librerías externas, funciona sin
internet):
- **Tickets por agente:** cuántos tickets, cuántos resueltos/cerrados y
  tiempo promedio de servicio de cada agente, más una fila "Sin asignar".
- **Tickets por categoría, por prioridad y por estado:** cantidad y
  porcentaje de cada uno.
- **Top 5 clientes con más tickets:** por el usuario que creó el ticket,
  con su total y cuántos tiene resueltos/cerrados.
- **Tickets por mes (últimos 6 meses):** cantidad por mes, por ejemplo
  "jun 2026".

## Campo "Costo del servicio (MXN)"

- Al crear o editar un ticket hay un campo opcional **Costo del servicio
  (MXN)**. Puede dejarse vacío.
- En el detalle del ticket se muestra como, por ejemplo, `$1,250.00`, o
  "Sin registrar" si está vacío.
- Los tickets que ya existían antes de este módulo quedan con costo vacío;
  no se les inventa ningún monto. Para que un ticket viejo sume en
  Reportes, ábrelo, ponle el costo y guárdalo.
- Solo se suma en Reportes cuando el ticket está **resuelto o cerrado** y
  tiene costo registrado.

## Exportar CSV

- El botón **⬇ Exportar CSV** descarga la lista de tickets del periodo
  con los mismos filtros de la página.
- Columnas: Folio, Título, Cliente / Creador, Agente asignado, Categoría,
  Prioridad, Estado, Costo (MXN), Fecha de creación, Fecha de
  actualización.
- El archivo es UTF-8 con BOM y usa **punto y coma (;)** como separador,
  para que Excel en español (es-MX) lo abra con las columnas separadas
  y los acentos bien: en Excel en español la coma es el separador decimal,
  así que con coma las columnas se mezclarían. Para abrirlo, solo haz
  doble clic en el archivo descargado.
- La ruta es `/reportes/exportar` y tiene el mismo permiso que la página
  (solo admin/agente).

## Archivos de este módulo

- `app/Http/Controllers/ReportesController.php` — página (`index`) y
  exportación CSV (`export`).
- `resources/views/reportes/index.blade.php` — la página de reportes.
- `database/migrations/2026_11_25_000013_add_costo_to_tickets_table.php`
  — agrega la columna `costo` (decimal 10,2, opcional) a `tickets`.
- `app/Models/Ticket.php` — `costo` agregado a `$fillable` y a `$casts`.
- `app/Http/Controllers/TicketController.php` — validación del costo al
  crear y al editar un ticket.
- `resources/views/tickets/create.blade.php` y `edit.blade.php` — campo
  del costo. `resources/views/tickets/show.blade.php` — muestra el costo.
- `routes/web.php` — rutas `reportes.index` (`/reportes`) y
  `reportes.export` (`/reportes/exportar`).
- `resources/views/layouts/app.blade.php` — enlace "Reportes" en el menú
  de computadora y en el menú móvil, solo para admin/agente.

## Pasos en tu PC (D:\eta-system\eta-tickets)

1. Copia el contenido del zip sobre `D:\eta-system\eta-tickets\`,
   sobrescribiendo los archivos. No borres tu archivo `.env` ni tu base
   de datos `database\database.sqlite`.
2. En la terminal, dentro de `D:\eta-system\eta-tickets`, corre:
   ```
   php artisan migrate
   ```
   Esto solo agrega la columna `costo` a la tabla de tickets. Los tickets
   que ya tienes no se borran ni se modifican.
3. Reinicia el servidor (cierra con `Ctrl + C` el `php artisan serve` y
   vuelve a arrancarlo, por ejemplo):
   ```
   php artisan serve --host=0.0.0.0 --port=8000
   ```
4. Abre ETA-System y recarga con `Ctrl + F5`. En el menú debe aparecer
   **Reportes**.
5. Prueba: entra a Reportes, cambia el filtro de fechas, y descarga el
   CSV con **Exportar CSV**. Para ver el ingreso, edita un ticket
   resuelto, ponle un costo y guárdalo: al volver a Reportes, ese monto
   ya aparece en la tarjeta de ingresos.
