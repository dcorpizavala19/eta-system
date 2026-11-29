# Reporte de Servicio — ETA-System

Cuando un agente hace el soporte en campo o remoto, deja constancia firmada por el encargado o cliente y por él mismo, y genera un PDF para compartir o imprimir.

## Qué se añadió

- **Tabla `service_reports`:** ticket, agente que hizo el reporte, tipo (campo/remoto), notas, nombre y firma del encargado o cliente, nombre y firma del agente. Migración `2026_11_24_000005_create_service_reports_table.php`.
- **Modelo `ServiceReport`** con relaciones a `Ticket` y al agente (`User`), y `tipoLabel()`.
- **Controlador `ServiceReportController`:** crear, guardar, ver y descargar el PDF. Solo administrador o agente; el cliente no puede crear ni ver reportes.
- **Formulario** en `resources/views/service_reports/create.blade.php`: tipo En campo / Remoto, notas, y dos cuadros de firma (dedo o mouse) con botón para limpiar cada firma. No deja guardar si falta alguna firma.
- **Detalle** en `resources/views/service_reports/show.blade.php`: ticket, tipo, fecha, notas, **datos completos del cliente** (nombre completo, empresa, correo, RFC, teléfono, WhatsApp, dirección, link de Google Maps y coordenadas), comentarios del ticket, las dos firmas, y botones **Descargar PDF** e **Imprimir**.
- **PDF** en `resources/views/service_reports/pdf.blade.php`: solo CSS inline, sin Tailwind ni JavaScript, para que DomPDF lo genere bien. Lleva el logo arriba a la derecha y las secciones: datos del ticket, **datos completos del cliente**, notas, comentarios del ticket y firmas.
- **Sección en el detalle del ticket** (`resources/views/tickets/show.blade.php`): lista de reportes del ticket con botón **Nuevo reporte de servicio** y acciones Ver / PDF por cada reporte.
- **Rutas** en `routes/web.php`: `tickets.reportes.create`, `tickets.reportes.store`, `tickets.reportes.show` y `tickets.reportes.pdf`.

## Paso a paso para activarlo en tu proyecto `eta-tickets`

### 1. Copiar los archivos

Copia el contenido de este zip sobre `D:\eta-system\eta-tickets\`, sobrescribiendo cuando te lo pregunte. Se añaden los archivos nuevos y se sobrescriben `app/Models/Ticket.php`, `app/Http/Controllers/TicketController.php`, `routes/web.php`, `resources/views/tickets/show.blade.php` y `README_TICKETS.md`.

### 2. Instalar el paquete para el PDF

En la terminal, dentro de `D:\eta-system\eta-tickets`, corre:

```powershell
composer require barryvdh/laravel-dompdf
```

Sin este paquete, el formulario y el detalle funcionan, pero el botón **Descargar PDF** dará error.

### 3. Crear la tabla nueva

```powershell
php artisan migrate
```

Esto crea solo la tabla `service_reports`; no borra tickets, usuarios ni comentarios.

### 4. Hacer un reporte

1. Entra como agente o administrador.
2. Abre un ticket.
3. En la sección **Reportes de servicio**, pulsa **Nuevo reporte de servicio**.
4. Elige **En campo** o **Remoto**.
5. Escribe las notas o el trabajo realizado.
6. Escribe el nombre del encargado o cliente y pídele que firme con el dedo (en el celular) o con el mouse (en la PC) dentro del primer cuadro.
7. Escribe tu nombre como agente y firma en el segundo cuadro.
8. Pulsa **Guardar reporte**.

### 5. Descargar o imprimir el PDF

En el detalle del reporte (o en la lista de reportes del ticket) pulsa **Descargar PDF**. El archivo se descarga como `reporte-servicio-{ticket}-{reporte}.pdf` y ya lo puedes compartir por WhatsApp o correo, o imprimirlo con el botón **Imprimir**.

## Notas

- Las firmas se guardan como imagen (data URL PNG) en la base de datos, junto con el reporte. El PDF no necesita internet para mostrarlas.
- Si el PDF sale sin firmas, es porque el reporte se guardó sin firmar. El formulario actual no deja guardar sin las dos firmas; si ves un reporte viejo sin firmas, es de antes de este módulo o se guardó de otra forma.
- El PDF usa solo CSS inline y la fuente DejaVu Sans, que es la que DomPDF trae por defecto, para que los acentos se vean bien.
- El cliente no ve la sección de reportes ni puede entrar a las rutas de reportes: si lo intenta, le sale error 403.
- Los datos del cliente salen de su ficha del módulo de Clientes (la que registra el administrador). Si el ticket es de un cliente sin ficha completa (por ejemplo, una cuenta demo creada en el registro), en el reporte solo aparecen su nombre y correo, y los demás campos salen con "—".
