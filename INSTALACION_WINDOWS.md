# Instalación en Windows — Sistema de Tickets en Laravel

Guía paso a paso, en orden. No te saltes el paso 1: sin PHP y Composer, nada de lo demás funciona.

## Paso 0. Qué vas a instalar y para qué

| Herramienta | Versión | Para qué sirve |
|---|---|---|
| PHP | **8.3 o 8.4** | El lenguaje de Laravel. Laravel 12 pide mínimo 8.2, Laravel 13 pide 8.3. PHP 8.2 deja de recibir seguridad el 31 de diciembre de 2026, así que usa 8.3 o 8.4. |
| Composer | Última (2.x) | Descarga Laravel y todas sus librerías. Obligatorio. |
| Git | Última | Lo usa Composer por dentro y te sirve para versionar tu proyecto. |
| VS Code | Última | Tu editor. Ya lo tienes. |
| Node.js | 20+ (opcional) | Solo si quieres compilar CSS/JS con Vite. Este proyecto usa Tailwind por CDN, así que **no es obligatorio** para arrancarlo. |
| Base de datos | SQLite | Ya viene con PHP. Es un solo archivo (`database/database.sqlite`), sin instalar servidor. Para empezar, es lo más fácil. Si luego quieres MySQL, ya viene con XAMPP/Laragon. |

> **Recomendación:** instala **Laragon** (laragon.org). En un solo instalador trae PHP 8.3/8.4, Composer, MySQL, Apache/Nginx y Git, y te ahorra configurar el PATH a mano. Si prefieres XAMPP, también vale: trae PHP + Apache + MySQL, y luego instalas Composer aparte.

## Paso 1. Instalar PHP (con Laragon o XAMPP)

### Opción A — Laragon (recomendada)
1. Descarga Laragon Full desde laragon.org/download.
2. Instálalo en `C:\laragon` (la ruta por defecto).
3. Ábrelo y dale a **Start All**. Si te pregunta por versión de PHP, elige 8.3 o 8.4.
4. Laragon ya incluye Composer. Salta al Paso 3 para verificar.

### Opción B — XAMPP
1. Descarga XAMPP desde apachefriends.org. Fíjate que la versión incluya **PHP 8.3 o 8.4** (mira la descripción de la descarga, no solo el número de XAMPP).
2. Instálalo en `C:\xampp`.
3. Abre el Panel de Control de XAMPP. No necesitas arrancar Apache ni MySQL para este proyecto (usa `php artisan serve` y SQLite), pero déjalos instalados.

### Opción C — PHP manual (solo si sabes lo que haces)
1. Descarga el ZIP de PHP 8.3 o 8.4 (Thread Safe) desde php.net/downloads, descomprímelo en `C:\php`.
2. Copia `php.ini-development` a `php.ini` y descomenta (quita el `;`) estas líneas:
   ```
   extension=fileinfo
   extension=mbstring
   extension=openssl
   extension=pdo_sqlite
   extension=sqlite3
   ```
3. Agrega `C:\php` al PATH de Windows.

## Paso 2. Instalar Composer (si usaste XAMPP o PHP manual)

1. Descarga `Composer-Setup.exe` desde getcomposer.org/download.
2. Ejecútalo. Cuando te pregunte por `php.exe`, elige:
   - Con XAMPP: `C:\xampp\php\php.exe`
   - Con PHP manual: `C:\php\php.exe`
3. Termina el asistente. Cierra y vuelve a abrir la terminal para que tome el PATH.

## Paso 3. Verificar que todo quedó bien

Abre una terminal nueva (PowerShell o CMD) y corre:

```powershell
php -v
composer -V
git --version
```

Debes ver algo como `PHP 8.3.x` o `PHP 8.4.x`, `Composer version 2.x` y la versión de Git. Si `php` no se reconoce, cierra la terminal y ábrela de nuevo; si sigue sin reconocerlo, revisa que la carpeta de PHP esté en el PATH (con Laragon, reinicia Laragon).

## Paso 4. Crear el proyecto base de Laravel

En la carpeta donde guardas tus proyectos (por ejemplo `D:\proyectos` o `C:\proyectos`):

```powershell
cd D:\proyectos
composer create-project laravel/laravel sistema-tickets
cd sistema-tickets
```

Esto descarga Laravel (la versión más reciente compatible con tu PHP) y crea la carpeta `sistema-tickets` con todo el esqueleto. Tarda unos minutos la primera vez.

## Paso 5. Copiar el Sistema de Tickets sobre el proyecto

1. Descomprime `sistema-tickets-laravel.zip` en cualquier lugar.
2. Copia **todo su contenido** dentro de `D:\proyectos\sistema-tickets\`, sobrescribiendo cuando Windows te lo pregunte.

Archivos que se sobrescriben: `app/Models/User.php`, `database/seeders/DatabaseSeeder.php`, `routes/web.php`, `.env.example`.
El resto se añade: modelos, controladores, migraciones, vistas.

## Paso 6. Configurar el entorno

```powershell
copy .env.example .env
php artisan key:generate
New-Item -ItemType File -Path database\database.sqlite -Force
```

El `.env` incluido ya viene para **SQLite**. No toques nada más si vas a usar SQLite.

Si prefieres MySQL (con XAMPP/Laragon): en `.env` cambia `DB_CONNECTION=mysql` y pon `DB_DATABASE=sistema_tickets`, `DB_USERNAME=root`, `DB_PASSWORD=` (vacía en XAMPP por defecto), y crea la base vacía en phpMyAdmin.

## Paso 7. Crear las tablas y cargar datos de ejemplo

```powershell
php artisan migrate --seed
```

Debe crear `users`, `tickets` y `ticket_comments`, y cargar 3 usuarios demo + 6 tickets de ejemplo. Si te sale un error de SQLite, revisa que el archivo `database/database.sqlite` exista y que en `php.ini` estén activas `pdo_sqlite` y `sqlite3`.

## Paso 8. Arrancar el sistema

```powershell
php artisan serve
```

Abre en el navegador: **http://localhost:8000**

## Cuentas demo

Todas con contraseña: **`password`**

| Rol | Nombre | Correo |
|---|---|---|
| Administrador | Admin | admin@sistema.test |
| Agente | Carlos Agente | agente@sistema.test |
| Cliente | María Cliente | cliente@sistema.test |

También puedes registrarte en `/register` (siempre entras como Cliente).

## Qué puedes hacer en el sistema

- **Dashboard:** totales, abiertos, en proceso, resueltos, cerrados, últimos tickets.
- **Tickets:** crear con título, descripción, categoría, prioridad. Lista con filtros por estado / prioridad / categoría y buscador.
- **Detalle:** ver ticket, cambiar estado, asignarlo a un agente/admin, y comentar. El cliente solo ve sus propios tickets.
- **Estados:** Abierto, En proceso, En espera, Resuelto, Cerrado.
- **Prioridades:** Baja, Media, Alta, Urgente.
- **Categorías:** Soporte, Técnico, Ventas, Facturación, Otro.

## Errores comunes

| Error | Qué hacer |
|---|---|
| `php no se reconoce como comando` | Cierra y reabre la terminal. Si sigue, agrega `C:\xampp\php` (o `C:\laragon\bin\php\php-8.3.x`) al PATH. |
| `Composer detected issues in your platform: your PHP version...` | Tu PHP es menor que lo que pide Laravel. Instala PHP 8.3 o 8.4. |
| `could not find driver (sqlite)` | Activa `extension=pdo_sqlite` y `extension=sqlite3` en `php.ini` y reinicia la terminal. |
| `No application encryption key has been specified` | Corre `php artisan key:generate` (Paso 6). |
| Puerto 8000 ocupado | Arranca con otro puerto: `php artisan serve --port=8001` y abre http://localhost:8001 |

## Estructura del proyecto (lo que copiaste)

```
app/Models/Ticket.php, TicketComment.php, User.php
app/Http/Controllers/DashboardController.php, TicketController.php,
  TicketCommentController.php, AuthController.php
database/migrations/2026_11_24_00000*_create_tickets_table.php,
  create_ticket_comments_table.php, add_role_to_users_table.php
database/seeders/DatabaseSeeder.php
routes/web.php
resources/views/layouts/app.blade.php, dashboard.blade.php,
  auth/login.blade.php, auth/register.blade.php,
  tickets/index.blade.php, create.blade.php, show.blade.php, edit.blade.php
.env.example
README_TICKETS.md
```
