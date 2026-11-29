# Sistema de Tickets — Laravel 12

Sistema web de gestión de tickets de soporte: los clientes crean tickets, los agentes los atienden y el administrador lo controla todo. Incluye login/registro con roles, comentarios, asignación, cambio de estado, filtros, buscador y dashboard con estadísticas.

## Qué incluye

- **Roles:** Administrador, Agente y Cliente (campo `role` en la tabla `users`).
- **Tickets:** título, descripción, categoría (soporte, técnico, ventas, facturación, otro), prioridad (baja, media, alta, urgente) y estado (abierto, en proceso, en espera, resuelto, cerrado).
- **Comentarios** por ticket, con control de tickets cerrados.
- **Asignación** de tickets a agentes/admins y **cambio de estado** (solo admin/agente).
- **Filtros** por estado, prioridad, categoría y búsqueda por título/descripción. Paginación de 10 por página.
- **Dashboard** con conteos (total, abiertos, en proceso, resueltos, cerrados), últimos 5 tickets y gráfico de barras por estado.
- **Permisos:** el cliente solo ve y comenta sus propios tickets; solo el admin o el creador pueden eliminar un ticket.
- **Diseño:** Tailwind CSS por CDN, sin paquetes extra (sin Breeze/Jetstream, sin Livewire).

## Qué necesitas instalar (en tu PC con Windows)

Antes de crear el proyecto, instala esto:

| Herramienta | Para qué | Dónde conseguirla |
|---|---|---|
| **PHP 8.3 o 8.4** | El lenguaje de Laravel 12 | [php.net/downloads](https://www.php.net/downloads) o con **Laragon** / **XAMPP** (recomendado: Laragon, ya trae PHP + Composer) |
| **Composer** | Instala Laravel y sus dependencias | [getcomposer.org](https://getcomposer.org/download/) (Laragon ya lo incluye) |
| **Node.js 20+** (opcional) | Solo si quieres compilar CSS/JS con Vite; este proyecto usa Tailwind por CDN, así que **no es obligatorio** | [nodejs.org](https://nodejs.org/) |
| **Git** (opcional) | Clonar el proyecto y control de versiones | [git-scm.com](https://git-scm.com/download/win) |
| **Editor** | Escribir código | VS Code (recomendado) |
| **SQLite** | Base de datos por defecto (un archivo, sin instalar nada más) | Ya viene con PHP si activas la extensión `sqlite3` y `pdo_sqlite` en `php.ini` |

> **Recomendación rápida:** instala **Laragon** (laragon.org) en Windows: trae PHP 8.3/8.4, Composer, MySQL y Apache/Nginx en un solo instalador, y evita configurar PHP a mano.

Verifica la instalación en una terminal (PowerShell o CMD):

```bash
php -v        # debe mostrar PHP 8.3 o 8.4
composer -V   # debe mostrar la versión de Composer
```

## Instalación sobre un proyecto nuevo

### 1. Crear el proyecto base con Laravel 12

```bash
composer create-project laravel/laravel sistema-tickets
cd sistema-tickets
```

### 2. Copiar estos archivos sobre el proyecto

Copia **todo el contenido** de esta carpeta (`sistema-tickets-laravel/`) dentro de la carpeta del proyecto `sistema-tickets/`, sobrescribiendo cuando te lo pregunte. En concreto se sobrescriben:

- `app/Models/User.php`
- `database/seeders/DatabaseSeeder.php`
- `routes/web.php`
- `.env.example`

Y se añaden el resto de archivos (modelos, controladores, migraciones, vistas).

### 3. Configurar el entorno

```bash
copy .env.example .env
php artisan key:generate
```

El `.env.example` incluido ya viene configurado para **SQLite**. Si prefieres MySQL, cambia `DB_CONNECTION` a `mysql` y pon tus credenciales.

Crea el archivo vacío de la base de datos (en Windows, con PowerShell):

```powershell
New-Item -ItemType File -Path database\database.sqlite -Force
```

### 4. Migrar y cargar datos de ejemplo

```bash
php artisan migrate --seed
```

Esto crea las tablas (`users`, `tickets`, `ticket_comments`) y los usuarios y tickets demo.

### 5. Arrancar el servidor

```bash
php artisan serve
```

Abre en el navegador: **http://localhost:8000**

## Entrar desde el celular

Las vistas ya son responsive: en el celular el menú es un botón hamburguesa ☰, las tablas se ven como tarjetas y los botones e inputs son grandes para tocar. Para entrar desde tu Redmi o iPhone en la misma Wi-Fi, sigue la guía completa en **ACCESO_CELULAR.md**. El resumen es: en la PC ve tu IP con `ipconfig` (por ejemplo `192.168.0.126`), arranca con `php artisan serve --host=0.0.0.0 --port=8000` (el `--host=0.0.0.0` es lo que lo abre a la red local; solo `serve` escucha únicamente en la PC), permite el puerto 8000 en el Firewall de Windows cuando te lo pregunte, y en el celular abre `http://TU-IP:8000`. Opcional: cambia `APP_URL` en `.env` por esa IP y reinicia el servidor. También puedes crear un acceso directo con Chrome (⋮ > Añadir a pantalla de inicio) o Safari (Compartir > Añadir a inicio). Solo es para tu red de casa: no abras el puerto en el router ni lo publiques en internet.

## Módulo de Usuarios (solo Administrador)

El administrador puede registrar nuevos usuarios y ver los usuarios registrados desde **Usuarios** en el menú (`/users`).

- **Registro (`/users/create`):** nombre completo, correo electrónico, contraseña y una lista desplegable para elegir el rol (Administrador, Agente o Cliente).
- **Para Administrador y Agente** se piden además: NSS (11 dígitos), RFC (13 caracteres), CURP (18 caracteres), puesto, área y **jefe directo**, que solo se puede elegir entre administradores.
- **Para Cliente** solo se piden nombre, correo, contraseña y rol.
- **Lista (`/users`):** tarjetas en el celular y tabla en la PC, con filtros por rol, por área y buscador por nombre o correo.
- **Detalle, editar y eliminar:** en el detalle se ven los datos de empleado y sus subordinados. No se puede eliminar al propio usuario ni al único administrador.
- Para activar este módulo en un proyecto que ya existe, hay que correr `php artisan migrate` (nueva migración `2026_11_24_000004_add_datos_empleado_to_users_table.php`). Guía completa en **MODULO_USUARIOS.md**.

## Reporte de Servicio (campo / remoto)

Cuando un agente está haciendo el soporte en campo o remoto, puede dejar constancia firmada desde el detalle del ticket, con el botón **Nuevo reporte de servicio** (solo admin/agente).

- **Formulario (`/tickets/{ticket}/reportes/create`):** tipo de servicio (En campo o Remoto), notas o trabajo realizado, nombre del encargado o cliente y su firma, nombre del agente y su firma. Las firmas se dibujan con el dedo o el mouse en un cuadro; el formulario no deja guardar si falta alguna firma.
- **Detalle (`/tickets/{ticket}/reportes/{reporte}`):** muestra el ticket, el tipo, la fecha, las notas y las dos firmas, con botones **Descargar PDF** e **Imprimir**.
- **PDF (`/tickets/{ticket}/reportes/{reporte}/pdf`):** genera y descarga un PDF con el encabezado ETA-System, los datos del ticket, las notas y las dos firmas, listo para compartir o imprimir.
- Requiere instalar el paquete de PDF: `composer require barryvdh/laravel-dompdf`
- Para activar este módulo en un proyecto que ya existe, hay que correr `php artisan migrate` (nueva migración `2026_11_24_000005_create_service_reports_table.php`). Guía completa en **REPORTE_SERVICIO.md**.

## Cuentas demo

Todas con contraseña: **`password`**

| Rol | Nombre | Correo |
|---|---|---|
| Admin | Admin | admin@sistema.test |
| Admin | Laura Admin | laura@sistema.test |
| Agente | Carlos Agente | agente@sistema.test |
| Cliente | María Cliente | cliente@sistema.test |

También puedes registrarte desde `/register` (siempre entras como cliente).

## Rutas principales

| Ruta | Descripción | Acceso |
|---|---|---|
| `GET /` | Redirige a `/dashboard` o a `/login` | Todos |
| `GET /login` · `POST /login` | Iniciar sesión | Invitados |
| `GET /register` · `POST /register` | Registrarse | Invitados |
| `POST /logout` | Cerrar sesión | Autenticado |
| `GET /dashboard` | Panel con conteos y últimos tickets | Autenticado |
| `GET /tickets` | Lista con filtros y buscador | Autenticado |
| `GET /tickets/create` · `POST /tickets` | Crear ticket | Autenticado |
| `GET /tickets/{ticket}` | Ver detalle y comentarios | Autenticado (cliente: solo los suyos) |
| `GET /tickets/{ticket}/edit` · `PUT /tickets/{ticket}` | Editar ticket | Autenticado (cliente: solo los suyos) |
| `DELETE /tickets/{ticket}` | Eliminar ticket | Admin o creador |
| `POST /tickets/{ticket}/estado` | Cambiar estado | Admin o agente |
| `POST /tickets/{ticket}/asignar` | Asignar a un agente/admin | Admin o agente |
| `POST /tickets/{ticket}/comentarios` | Agregar comentario | Autenticado (no en tickets cerrados, salvo admin) |
| `GET /users` | Lista de usuarios registrados | Solo Administrador |
| `GET /users/create` · `POST /users` | Registrar usuario (rol en lista desplegable) | Solo Administrador |
| `GET /users/{usuario}` | Ver detalle de usuario | Solo Administrador |
| `GET /users/{usuario}/edit` · `PUT /users/{usuario}` | Editar usuario | Solo Administrador |
| `DELETE /users/{usuario}` | Eliminar usuario (no a sí mismo ni al único admin) | Solo Administrador |
| `GET /tickets/{ticket}/reportes/create` · `POST /tickets/{ticket}/reportes` | Nuevo reporte de servicio (notas y firmas) | Admin o agente |
| `GET /tickets/{ticket}/reportes/{reporte}` | Ver reporte de servicio | Admin o agente |
| `GET /tickets/{ticket}/reportes/{reporte}/pdf` | Descargar PDF del reporte | Admin o agente |

## Estructura de archivos

```
app/
  Models/
    Ticket.php            # Modelo + constantes ESTADOS, PRIORIDADES, CATEGORIAS + scopes
    TicketComment.php     # Modelo de comentarios
    User.php              # Modelo base con role, ROLES, isAdmin(), isAgente()
  Http/Controllers/
    DashboardController.php
    TicketController.php
    TicketCommentController.php
    AuthController.php
database/
  migrations/
    2026_11_24_000001_create_tickets_table.php
    2026_11_24_000002_create_ticket_comments_table.php
    2026_11_24_000003_add_role_to_users_table.php
  seeders/
    DatabaseSeeder.php    # 3 usuarios demo + 6 tickets con comentarios
routes/
  web.php                 # Todas las rutas
resources/views/
  layouts/app.blade.php   # Layout con Tailwind CDN y navbar
  auth/login.blade.php
  auth/register.blade.php
  dashboard.blade.php
  tickets/index.blade.php
  tickets/create.blade.php
  tickets/show.blade.php
  tickets/edit.blade.php
.env.example              # Ejemplo para SQLite
```

## Notas

- El `.env.example` es solo un ejemplo: cópialo como `.env` en el proyecto base y genera la clave con `php artisan key:generate`.
- Los mensajes de validación están en español.
- Para cambiar a MySQL en el futuro, solo cambia `DB_CONNECTION` y las credenciales en `.env`; el código no cambia.
