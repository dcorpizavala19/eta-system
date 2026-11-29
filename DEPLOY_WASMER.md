# Desplegar ETA-System en Wasmer (eta-system.wasmer.app)

## Lo primero: lo que subiste (o vas a subir) tiene que ser el proyecto COMPLETO

El zip `sistema-tickets-laravel.zip` que te he ido pasando **no es el proyecto completo**: solo trae los archivos que yo creé o modifiqué (vistas, controladores, migraciones, guías). No trae `composer.json`, ni `artisan`, ni `config/`, ni `bootstrap/`, ni `vendor/`. Si subiste ese zip a Wasmer, la instalación va a fallar porque no hay nada que instalar.

Lo que tienes que subir es la carpeta completa del proyecto en tu PC: `D:\eta-system\eta-tickets`.

### Cómo hacer el zip correcto

**Opción fácil (recomendada):** con el script `hacer-zip-wasmer.ps1`, que ya viene en el proyecto. Después de pegar el zip sobre `D:\eta-system\eta-tickets`, en una terminal PowerShell (por ejemplo, la de VS Code) escribe:

```
powershell -ExecutionPolicy Bypass -File D:\eta-system\eta-tickets\hacer-zip-wasmer.ps1
```

El script crea `D:\eta-system\eta-system-wasmer.zip` con todo lo necesario y sin lo que no se sube (`vendor`, `.env`, `node_modules`, `.git`, la base local, las fotos locales y el enlace `public\storage`).

**Opción manual:** en el Explorador de Windows, abre `D:\eta-system\eta-tickets`, selecciona todo con `Ctrl + A`, quita de la selección (con `Ctrl + clic`) `vendor`, `.env`, `node_modules`, `database\database.sqlite`, `public\storage` y `.git`, y luego clic derecho → **Enviar a → Carpeta comprimida (en zip)**. El zip debe tener `composer.json`, `artisan`, `app/`, `config/` y `routes/` en el nivel de arriba, no dentro de otra carpeta.

Si ya subiste un archivo a Wasmer, vuelve al paso de subir el proyecto y reemplázalo por este zip.

## 1. Activa la base de datos MySQL

En la pantalla de **Habilitar Base de Datos**, enciende el interruptor. Wasmer crea una base MySQL 8.4 y te da estas variables: `DB_HOST`, `DB_NAME`, `DB_USERNAME`, `DB_PORT`, `DB_PASSWORD`.

No uses SQLite en Wasmer: según la propia documentación de Wasmer, en Edge el disco es temporal y los cambios en SQLite no se guardan. La base MySQL sí se guarda.

## 2. Comandos de construcción (en el formulario de Wasmer)

- **Comando de Instalación:**
  ```
  composer install --optimize-autoloader --ignore-platform-reqs --no-dev
  ```
  Sin `--no-scripts`, para que Laravel registre los paquetes (DomPDF, el de los PDF) al instalar.
- **Comando de Construcción:** déjalo apagado / vacío. No hay nada que compilar: el diseño usa Tailwind desde internet (CDN) y no se usa Vite.
- **Comando de Inicio (primer despliegue):**
  ```
  php artisan migrate --force --seed && php artisan storage:link || true && php artisan serve --host=0.0.0.0 --port=8080
  ```
  Esto hace, en orden: crea las tablas en MySQL y carga los usuarios demo, crea el enlace de las fotos, y arranca el servidor en el puerto 8080.
- **Comando de Inicio (despliegues siguientes):** quita el `--seed`, porque el seed solo se puede correr una vez (los correos demo ya existirían y fallaría):
  ```
  php artisan migrate --force && php artisan storage:link || true && php artisan serve --host=0.0.0.0 --port=8080
  ```

## 3. Variables de entorno (en el formulario de Wasmer)

Agrega estas (en "Key" el nombre, en "Value" el valor):

| Key | Value |
|---|---|
| `APP_NAME` | `ETA-System` |
| `APP_ENV` | `production` |
| `APP_DEBUG` | `false` |
| `APP_KEY` | `base64:P27+TwsnREidQwAxKCyOBSKryEozMbWXUf5/edPUT3I=` |
| `APP_URL` | `https://eta-system.wasmer.app` |
| `DB_CONNECTION` | `mysql` |
| `DB_HOST` | `${DB_HOST}` |
| `DB_PORT` | `${DB_PORT}` |
| `DB_DATABASE` | `${DB_NAME}` |
| `DB_USERNAME` | `${DB_USERNAME}` |
| `DB_PASSWORD` | `${DB_PASSWORD}` |
| `LOG_LEVEL` | `error` |
| `SESSION_DRIVER` | `database` |
| `CACHE_STORE` | `database` |
| `QUEUE_CONNECTION` | `database` |

- La `APP_KEY` es una clave nueva generada para este despliegue. Si prefieres generar la tuya, en tu PC corre `php artisan key:generate --show` y pega el resultado en `APP_KEY`.
- Las de WhatsApp (`WHATSAPP_TOKEN` y demás) se dejan vacías: los botones de WhatsApp funcionan con `wa.me` sin configurar nada.
- No agregues las variables `DB_HOST`, `DB_NAME`, etc. con valores escritos a mano: esas las pone Wasmer al activar la base de datos y se usan con la forma `${...}` como en la tabla.

## 4. Pulsa Desplegar y entra

1. Pulsa **Desplegar** y espera a que termine (dice que tarda menos de 30 segundos, pero la primera vez puede tardar más por el `composer install`).
2. Abre `https://eta-system.wasmer.app` y entra con un usuario demo (contraseña de todos: `password`):
   - Administrador: `admin@sistema.test`
   - Agente: `agente@sistema.test`
   - Cliente: `cliente@sistema.test`
3. **Cambia esas contraseñas de inmediato** (o borra los usuarios demo y crea los reales): todo el mundo conoce esas claves porque son las de prueba del proyecto.

## Qué sí y qué no se guarda en Wasmer

- **Sí se guarda:** todo lo de la base MySQL (tickets, usuarios, clientes, refacciones, reportes, notificaciones, sesiones). Esa base es de Wasmer y no se borra al redesplegar.
- **No se guarda (disco temporal):** las fotos de evidencia que se suben a los reportes. Viven en el disco del servidor y se pueden perder al redesplegar o reiniciar. Si una foto importa, descárgala del reporte y guárdala aparte.
- **Tu PC sigue igual:** el servidor local `http://192.168.0.126:8000` sigue funcionando como antes. Wasmer es una copia en internet, aparte.

## Tus datos locales no se mudan solos

La base de Wasmer empieza vacía (solo los usuarios demo del seed). Tus tickets, clientes y usuarios que ya tienes en la PC **no** aparecen allá automáticamente: habría que pasar los datos de tu SQLite local a la MySQL de Wasmer. Si quieres, lo vemos como siguiente paso.

## Si algo falla

- **"could not find driver" o error de conexión a la base:** revisa que el interruptor de la base de datos esté encendido y que las variables `DB_*` estén como en la tabla. El PHP de Wasmer trae soporte de MySQL y GD según su propio anuncio, así que primero sospecha de las variables.
- **"The PHP GD extension is required" al descargar un PDF:** es la extensión GD. En tu PC se arregló activándola en `php.ini`; en Wasmer viene incluida en su PHP según su documentación.
- **La página abre pero dice error 500:** entra al panel de Wasmer y revisa los registros (logs) del despliegue: ahí dice si falló el `composer install`, el `migrate` o el arranque.
- **"No application encryption key has been specified":** falta la `APP_KEY` en las variables de entorno.
- **Las fotos no se ven en el detalle del reporte:** el `storage:link` del comando de inicio no se creó. El PDF sí lleva las fotos aunque esto falle, porque van incrustadas en el PDF.
