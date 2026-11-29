# Ícono del Sistema de Tickets

Ícono generado: un boleto azul con una palomita blanca, sobre fondo azul pizarra (`#1e293b`), los mismos colores del menú del sistema. Es cuadrado, sin texto, para que se lea bien aunque sea chiquito.

## Archivos del ícono (ya incluidos en este zip, en `public/`)

| Archivo | Para qué |
|---|---|
| `public/favicon.png` | Ícono principal, 512x512. Se usa en el menú y como favicon PNG. |
| `public/favicon.ico` | Favicon clásico para el navegador (16, 32, 48 y 64 px en un solo archivo). |
| `public/icon-192.png` | 192x192, para "Añadir a pantalla de inicio" en Android. |
| `public/icon-512.png` | 512x512, para "Añadir a pantalla de inicio" en Android. |
| `public/apple-touch-icon.png` | 180x180, para "Añadir a inicio" en iPhone. |

## Cómo colocarlo en el proyecto (ya viene hecho en este zip)

El layout `resources/views/layouts/app.blade.php` ya trae estas líneas, no tienes que agregarlas a mano si copias todo el zip:

```blade
<link rel="icon" type="image/x-icon" href="{{ asset('favicon.ico') }}">
<link rel="icon" type="image/png" sizes="512x512" href="{{ asset('favicon.png') }}">
<link rel="apple-touch-icon" href="{{ asset('apple-touch-icon.png') }}">
<meta name="theme-color" content="#1e293b">
```

Y en el menú, el emoji 🎫 se cambió por la imagen del ícono:

```blade
<img src="{{ asset('favicon.png') }}" alt="Sistema de Tickets" class="h-8 w-8 rounded-lg shrink-0">
```

## Pasos para aplicarlo en tu proyecto `eta-tickets`

1. Copia el contenido de este zip sobre `D:\eta-system\eta-tickets\`, sobrescribiendo. En concreto se copian los 5 archivos de `public/` y el `layouts/app.blade.php` ya modificado.
2. Si ya tenías el servidor corriendo, deténlo con `Ctrl + C` y vuelve a arrancarlo:
   ```
   php artisan serve --host=0.0.0.0 --port=8000
   ```
3. Abre http://localhost:8000 (o http://TU-IP:8000 desde el celular) y recarga con `Ctrl + F5` para que el navegador no use el favicon viejo guardado en caché. El ícono debe verse en la pestaña del navegador y a la izquierda de "Sistema de Tickets" en el menú.
4. En el celular, si ya lo habías añadido a la pantalla de inicio, borra ese acceso directo y vuelve a crearlo (Chrome ⋮ > Añadir a pantalla de inicio / Safari Compartir > Añadir a inicio) para que tome el ícono nuevo.

## Si solo quieres poner el ícono a mano (sin copiar todo el zip)

1. Copia estos 5 archivos a la carpeta `public/` de tu proyecto `eta-tickets`: `favicon.png`, `favicon.ico`, `icon-192.png`, `icon-512.png`, `apple-touch-icon.png`.
2. En `resources/views/layouts/app.blade.php`, dentro de `<head>`, después de `<title>Sistema de Tickets</title>`, pega las 4 líneas de `<link>` y `<meta>` de arriba.
3. En ese mismo archivo, cambia el enlace del menú por la versión con `<img>` de arriba.
4. Reinicia el servidor y recarga con `Ctrl + F5`.

## Si no se ve el ícono

| Problema | Qué hacer |
|---|---|
| Sigue saliendo el emoji o no sale nada en el menú | Revisa que `public/favicon.png` sí se haya copiado y que copiaste el `app.blade.php` nuevo. |
| En la pestaña sigue el ícono viejo o ninguno | Recarga con `Ctrl + F5`. El favicon se guarda en caché y a veces tarda. Prueba en una ventana de incógnito. |
| En el celular no cambia el acceso directo | Borra el acceso directo viejo y crea uno nuevo, el ícono se guarda al crearlo. |
