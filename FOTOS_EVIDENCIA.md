# Fotos de evidencia del servicio

## Cómo funciona

En el formulario del reporte de servicio, entre las notas y las firmas, hay una sección **Fotos de evidencia del servicio** con dos botones:

- **📷 Tomar foto:** abre la cámara del celular (la trasera) para tomar la foto directo y agregarla al reporte. En la computadora abre la cámara web si tiene una.
- **🖼️ Elegir de la galería:** abre la galería del celular o el explorador de archivos de la computadora para elegir una o varias fotos ya guardadas.

Se pueden mezclar las dos formas en el mismo reporte: toma una foto con la cámara y luego elige otras de la galería. Las fotos elegidas se ven en miniatura antes de guardar, y cada una tiene una ✕ para quitarla si te equivocaste.

Límites: máximo **10 fotos** por reporte, **5 MB** cada una, en formato JPG, PNG o WebP.

## Dónde se ven las fotos

- **En el detalle del reporte:** una sección **Fotos de evidencia** con las fotos en miniatura. Pulsa una para verla completa.
- **En el PDF:** las fotos salen en la sección **Fotos de evidencia**, dos por fila, listas para compartir o imprimir.

## Qué se añadió

- **Tabla `service_report_photos`:** guarda la ruta de cada foto y su nombre original. Al borrar un reporte, sus fotos se borran de la base de datos. Migración `2026_11_24_000010_create_service_report_photos_table.php`.
- **Modelo `ServiceReportPhoto`** y relación `ServiceReport::fotos()`.
- **Formulario** (`service_reports/create.blade.php`): con `enctype="multipart/form-data"`, un solo campo `fotos[]` que se llena con lo que elijas de la cámara o de la galería, vista previa y botón para quitar cada foto.
- **Controlador `ServiceReportController`:** valida las fotos, las guarda en `storage/app/public/reportes` y las incrusta en base64 en el PDF.

## Cómo aplicarlo

1. Copia el contenido del zip sobre `D:\eta-system\eta-tickets\`, sobrescribiendo.
2. En la terminal, dentro de `eta-tickets`, corre las migraciones nuevas y crea el enlace para que las fotos se vean en el navegador (solo se hace una vez):
   ```
   php artisan migrate
   php artisan storage:link
   ```
   El `storage:link` crea un acceso en `public/storage` hacia las fotos guardadas. Sin ese enlace, las fotos se guardan bien y salen en el PDF, pero en el detalle del reporte no se verían.
3. Reinicia el servidor (`php artisan serve --host=0.0.0.0 --port=8000`).

## Cómo se usa

1. Entra como agente o administrador y abre un ticket.
2. Crea el reporte de servicio como siempre: tipo, notas y firmas.
3. Antes de guardar, pulsa **📷 Tomar foto** para tomar fotos del servicio en ese momento, o **🖼️ Elegir de la galería** para subir fotos que ya tengas.
4. Revisa las miniaturas y quita con la ✕ la que no quieras.
5. Guarda el reporte. Las fotos quedan en el reporte, en pantalla y en el PDF.
