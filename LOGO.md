# Logo e ícono de ETA-System

## Base del diseño: la letra griega eta en minúscula (η)

El símbolo del sistema es la **eta minúscula griega (η)**, la primera letra de **ETA-System**, en blanco sobre azul. Es la η en estilo griego clásico: la patita derecha baja por debajo de la línea y termina en curva, para que no se confunda con una "n" latina. En el logo va dentro de un cuadro azul redondeado, y en el ícono va en blanco sobre fondo azul pizarra (`#1e293b`).

## Logo (horizontal, con texto)

Archivo: `public/logo.png` (1129x327 px, fondo blanco)

Es el logo completo: a la izquierda el cuadro azul con la **η** blanca, a la derecha el texto **ETA-System** en azul pizarra y debajo **Sistema de Tickets** en gris.

### Dónde se usa (ya viene agregado)

- **Inicio de sesión y registro:** arriba del formulario, centrado (`resources/views/auth/login.blade.php` y `register.blade.php`):
  ```blade
  <img src="{{ asset('logo.png') }}" alt="ETA-System" class="w-56 mx-auto mb-4">
  ```
- **PDF del reporte de servicio:** arriba a la **derecha**, junto al título. El controlador (`ServiceReportController@pdf`) lo pasa en base64 y la vista `service_reports/pdf.blade.php` lo muestra con:
  ```blade
  <img src="data:image/png;base64,{{ $logo }}" alt="ETA-System" style="width: 220px;">
  ```
- **Detalle del reporte de servicio en pantalla:** arriba a la **derecha**, sobre el tipo de servicio (En campo / Remoto), en `service_reports/show.blade.php`:
  ```blade
  <img src="{{ asset('logo.png') }}" alt="ETA-System" class="h-12 w-auto">
  ```

El logo tiene fondo blanco, por eso va en tarjetas y páginas blancas, no en la barra superior oscura.

## Ícono (cuadrado, sin texto)

Archivos en `public/`:
- `favicon.png` (512x512) — ícono principal
- `favicon.ico` — para la pestaña del navegador
- `icon-192.png` (192x192) — Android, añadir a pantalla de inicio
- `icon-512.png` (512x512) — Android, añadir a pantalla de inicio
- `apple-touch-icon.png` (180x180) — iPhone, añadir a inicio

Es la **η** blanca sobre fondo azul pizarra (`#1e293b`), a juego con el logo.

### Dónde se usa (ya viene agregado)

- **Barra superior:** a la izquierda de **ETA-System**, en `resources/views/layouts/app.blade.php`:
  ```blade
  <img src="{{ asset('favicon.png') }}" alt="ETA-System" class="h-8 w-8 rounded-lg shrink-0"> ETA-System
  ```
- **Pestaña del navegador / favicon:** en el `<head>` del mismo layout:
  ```blade
  <link rel="icon" type="image/x-icon" href="{{ asset('favicon.ico') }}">
  <link rel="icon" type="image/png" sizes="512x512" href="{{ asset('favicon.png') }}">
  <link rel="apple-touch-icon" href="{{ asset('apple-touch-icon.png') }}">
  ```

## Cómo aplicarlo

1. Copia el contenido del zip sobre `D:\eta-system\eta-tickets\`, sobrescribiendo. Se copian `public/logo.png`, los 5 archivos del ícono, y las vistas ya modificadas (`layouts/app.blade.php`, `auth/login.blade.php`, `auth/register.blade.php`, `service_reports/pdf.blade.php` y `ServiceReportController.php`).
2. Reinicia el servidor (`php artisan serve --host=0.0.0.0 --port=8000`).
3. Recarga con `Ctrl + F5`. El logo debe verse en la pantalla de login, el ícono en la barra superior y en la pestaña, y el logo arriba del PDF al descargar un reporte de servicio.

## Si quieres cambiar el logo o el ícono después

Solo reemplaza el archivo en `public/` por otro con el mismo nombre y las mismas proporciones (logo horizontal, ícono cuadrado) y recarga con `Ctrl + F5`. No hay que tocar código.
