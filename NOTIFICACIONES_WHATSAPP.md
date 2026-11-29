# Notificaciones por WhatsApp

Avisar al cliente por WhatsApp cuando su ticket avanza, sin pagar nada
y sin registrarse en ningún servicio.

## Cómo funciona (sin configuración, así viene activado)

En el detalle de un ticket aparece una tarjeta **"Notificaciones por
WhatsApp"** (solo la ven el administrador y los agentes; el cliente no
la ve ni puede avisar a otros).

Cada botón hace dos cosas:

1. **Registra la notificación** en el historial del ticket (fecha, tipo,
   destinatario y quién la envió).
2. **Abre WhatsApp** (Web en la computadora, o la app en el celular) con
   el mensaje ya escrito, dirigido al número del cliente. Tú pulsas
   **Enviar** desde tu celular.

Es un envío **manual**: el sistema no manda el mensaje solo. Por eso
en el historial el estado dice **"Abierto en WhatsApp (envío manual)"**:
el mensaje se abrió en WhatsApp, pero el sistema no puede saber si
después pulsaste Enviar. Si el navegador bloquea la pestaña nueva,
permite las ventanas emergentes para tu sistema.

### Los botones y lo que dice cada mensaje

Todos los mensajes empiezan con "ETA-System" e incluyen el folio
(`GCTMX-#####`), el título del ticket y el estado. Ninguno incluye un
enlace a tu sistema: un enlace `192.168.x.x` no le abriría al cliente
fuera de tu Wi-Fi.

| Botón | Mensaje (resumen) |
|---|---|
| Ticket creado | Su ticket fue creado y está en estado Abierto. Le avisaremos cuando haya avances. |
| En proceso | Su ticket ya está En proceso. Estamos trabajando en su servicio. |
| Listo para entrega | Su ticket está listo para entrega. Puede pasar a recogerlo o responder para coordinar. |
| Resuelto | Su ticket quedó Resuelto. Si algo no quedó bien, que responda el mensaje. |
| Reporte listo | El reporte de servicio de su ticket ya está listo. Puede pedirlo en el taller o responder el mensaje. |

El texto exacto está en `app/Models/Notificacion.php`, en el método
`mensajePara()`. Si quieres cambiar la redacción, edítalo ahí.

### Botón de WhatsApp en clientes

En la ficha de un cliente (`Clientes > Ver`) hay un botón verde
**"WhatsApp"** que abre un chat con ese cliente con un saludo ya
escrito: *"Hola [nombre], le escribe ETA-System. ¿En qué podemos
ayudarle?"*. No queda registrado en el historial (no es de un ticket).

En la lista de clientes no se agregó botón: cada tarjeta ya es un
enlace a la ficha y no se puede poner un botón dentro de otro enlace.

## Si el cliente no tiene WhatsApp registrado

En el ticket aparece, en lugar de los botones:

> **Sin WhatsApp registrado para este ticket.**

- Si el ticket tiene ficha de cliente, hay un enlace para **editar la
  ficha del cliente** y agregar su número.
- Si el ticket no tiene ficha de cliente vinculada (por ejemplo, lo
  creó un usuario sin ficha), el aviso lo dice y no se puede enviar
  nada: hay que registrar al cliente primero (`Clientes > Nuevo
  Cliente`) para que su usuario quede vinculado.

El sistema nunca inventa un número ni se cae por falta de WhatsApp:
simplemente no muestra los botones.

## Historial de notificaciones

Debajo de los botones, en el mismo ticket, se ve el historial, del
más reciente al más viejo: fecha, tipo, destinatario, quién lo envió
y estado. La tabla `notificaciones` guarda también el texto del
mensaje enviado.

Estados posibles:

- **Abierto en WhatsApp (envío manual):** se abrió WhatsApp con el
  mensaje (el modo normal, sin API).
- **Enviado por la API de WhatsApp:** se envió solo con la API de
  WhatsApp Cloud (solo si la activaste, ver abajo).
- **Falló la API (se usó wa.me):** la API falló y se abrió WhatsApp
  como siempre, para que el aviso no se pierda.

## Envío automático (opcional, API de WhatsApp Cloud)

**No es necesario.** Los botones wa.me ya funcionan sin esto, sin
costo y sin registro. Actívalo solo si quieres que los mensajes se
envíen solos, sin abrir WhatsApp.

Lo que hace falta:

1. **Cuenta de Meta for Developers** (developers.facebook.com) y
   crear una app.
2. En la app, agregar el producto **WhatsApp** y crear o vincular un
   número de **WhatsApp Business** (puede ser el número de prueba que
   da Meta, o tu número de negocio).
3. **Crear y aprobar una plantilla** de mensaje (template) llamada
   `eta_ticket_update`, en español (`es_MX`), con un solo parámetro
   en el cuerpo (`{{1}}`). El sistema mete ahí el mensaje completo.
   Sin la plantilla aprobada, la API rechaza el envío y se usa wa.me.
4. Copiar el **token de acceso** (temporal o permanente) y el **ID del
   número de teléfono** (`phone_number_id`) de la app de Meta.
5. En el archivo `.env` de tu proyecto poner:
   ```env
   WHATSAPP_TOKEN=tu_token_aqui
   WHATSAPP_PHONE_NUMBER_ID=tu_phone_number_id
   WHATSAPP_TEMPLATE_NAME=eta_ticket_update
   ```
   Las tres claves ya vienen vacías en `.env.example`.
6. Reiniciar el servidor (`php artisan serve`).

Con eso, al pulsar un botón de notificación el mensaje se envía solo
por la API y el historial marca **"Enviado por la API"**. Si la API
falla (token vencido, plantilla no aprobada, sin internet), se abre
wa.me como siempre y el ticket no se rompe.

> **Aviso de privacidad y costo:** el token es una contraseña de tu
> cuenta de Meta. No lo compartas ni lo subas a ningún lado. WhatsApp
> Cloud cobra por mensaje enviado fuera de la ventana de 24 horas en
> algunos casos; revisa los precios de Meta antes de activarlo. Los
> botones wa.me no tienen costo.

Nota técnica: el servicio lee las variables con `env()` directamente
(`app/Services/WhatsAppService.php`) porque este proyecto se entrega
sin carpeta `config/`. Si en tu PC ejecutas `php artisan config:cache`,
`env()` deja de funcionar fuera de los archivos de configuración: en
ese caso agrega a `config/services.php` de tu proyecto:
```php
'whatsapp' => [
    'token' => env('WHATSAPP_TOKEN'),
    'phone_number_id' => env('WHATSAPP_PHONE_NUMBER_ID'),
    'template_name' => env('WHATSAPP_TEMPLATE_NAME', 'eta_ticket_update'),
],
```
y cambia el servicio para leer `config('services.whatsapp.*')`.

## Archivos de este módulo

- `app/Models/Notificacion.php` — modelo e historial, textos de los mensajes.
- `database/migrations/2026_11_25_000014_create_notificaciones_table.php` — tabla `notificaciones`.
- `app/Http/Controllers/WhatsAppController.php` — valida el tipo, registra la notificación y abre wa.me (o usa la API si está configurada).
- `app/Services/WhatsAppService.php` — envío opcional por la API de WhatsApp Cloud, apagado por defecto.
- `app/Models/Ticket.php` — relación `notificaciones()` y `whatsappDestino()` (busca el WhatsApp del cliente del ticket).
- `app/Http/Controllers/TicketController.php` — el detalle del ticket pasa `$notificaciones` y `$whatsappDestino` a la vista.
- `resources/views/tickets/show.blade.php` — tarjeta de notificaciones y su historial.
- `resources/views/clientes/show.blade.php` — botón de WhatsApp en la ficha del cliente.
- `routes/web.php` — `GET /tickets/{ticket}/whatsapp/{tipo}` (`tickets.whatsapp.enviar`). Es GET a propósito: en el iPhone, un formulario POST con `target="_blank"` hacía que Safari volviera a pedir la URL con GET al regresar o recargar la pestaña nueva y daba error 405.
- `.env.example` — las tres claves de WhatsApp, vacías.

## Pasos para instalarlo en tu PC

1. Copia el zip sobre `D:\eta-system\eta-tickets\`, sobrescribiendo.
   No borres tu `.env` ni tu base de datos (`database\database.sqlite`).
2. Corre la migración (solo crea la tabla `notificaciones`):
   ```powershell
   php artisan migrate
   ```
3. Reinicia el servidor:
   ```powershell
   php artisan serve --host=0.0.0.0 --port=8000
   ```
4. Recarga con `Ctrl + F5` y abre un ticket que tenga cliente con
   WhatsApp: debe salir la tarjeta de notificaciones.
