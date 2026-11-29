# Módulo de Usuarios — Sistema de Tickets

Módulo para que el administrador registre nuevos usuarios y vea los usuarios registrados, con rol elegido en una lista desplegable.

## Qué se añadió

- **Registro de usuarios (`/users/create`):** nombre completo, correo electrónico, contraseña y confirmación, y una **lista desplegable de Rol** (Administrador / Agente / Cliente).
- **Lista de usuarios (`/users`):** tarjetas en el celular y tabla en la PC, con filtros por rol, por área y buscador por nombre o correo. Paginación de 10.
- **Detalle (`/users/{id}`):** datos completos, jefe directo y lista de subordinados si los tiene.
- **Editar (`/users/{id}/edit`) y eliminar:** solo el administrador. No puede eliminarse a sí mismo, ni al único administrador que quede.
- **Solo el administrador** ve el enlace "Usuarios" en el menú y puede entrar a este módulo. Agente y cliente reciben error 403 si intentan entrar directo por la URL.

## Campos extra solo para Administrador y Agente

Al elegir **Administrador** o **Agente** en el rol, el formulario muestra automáticamente los campos de empleado (con JavaScript, sin recargar):

- **NSS** — 11 dígitos
- **RFC** — 13 caracteres (formato válido, se guarda en mayúsculas)
- **CURP** — 18 caracteres (formato válido, se guarda en mayúsculas)
- **Puesto**
- **Área**
- **Jefe directo** — lista desplegable que **solo muestra administradores** para elegir. El jefe elegido debe ser administrador (se valida también en el servidor).

Para **Cliente** esos campos no aparecen y no se piden: solo nombre completo, correo, contraseña y rol.

Al editar, si un usuario cambia de Administrador/Agente a Cliente, sus datos de empleado se limpian (quedan en null). La contraseña en edición es opcional: déjala en blanco para no cambiarla.

## Archivos añadidos / modificados

```
app/Http/Controllers/UserController.php        # NUEVO: index, create, store, show, edit, update, destroy (solo admin)
app/Models/User.php                            # + fillable nss/rfc/curp/puesto/area/jefe_directo_id, jefeDirecto(), subordinados(), isCliente(), esEmpleado()
database/migrations/2026_11_24_000004_add_datos_empleado_to_users_table.php  # NUEVA
routes/web.php                                 # + Route::resource('users', UserController::class) en el grupo auth
resources/views/layouts/app.blade.php          # + enlace "Usuarios" solo si es admin (escritorio y móvil)
resources/views/users/index.blade.php          # NUEVO
resources/views/users/create.blade.php         # NUEVO
resources/views/users/edit.blade.php           # NUEVO
resources/views/users/show.blade.php           # NUEVO
database/seeders/DatabaseSeeder.php            # + datos de empleado en Admin y Carlos, + Laura Admin
README_TICKETS.md                              # + sección Módulo de Usuarios y cuenta Laura Admin
```

## Cómo probarlo en tu proyecto eta-tickets

1. Copia de nuevo todo el contenido de `sistema-tickets-laravel/` sobre `D:\eta-system\eta-tickets\`, sobrescribiendo.
2. En la terminal, dentro de `eta-tickets`, corre solo la migración nueva (las anteriores ya están aplicadas, no se repiten):
   ```powershell
   php artisan migrate
   ```
   Esto añade las columnas `nss`, `rfc`, `curp`, `puesto`, `area` y `jefe_directo_id` a la tabla `users`.
3. Si quieres los datos demo nuevos (Laura Admin y los datos de empleado de Admin y Carlos), vuelve a cargar el seeder. OJO: esto borra los datos que ya tengas, así que solo hazlo si es un proyecto de práctica:
   ```powershell
   php artisan migrate:fresh --seed
   ```
   Si no quieres borrar nada, salta este paso: los usuarios que ya tienes siguen funcionando, solo que sus campos de empleado quedan vacíos hasta que los edites.
4. Arranca el servidor (para entrar también desde el celular, ver `ACCESO_CELULAR.md`):
   ```powershell
   php artisan serve --host=0.0.0.0 --port=8000
   ```
5. Entra como administrador: **admin@sistema.test** / **password** (también puedes entrar con **laura@sistema.test** / **password**).
6. En el menú pulsa **Usuarios** y luego **+ Nuevo Usuario**.
7. Prueba 1 — Cliente: elige rol **Cliente**, llena solo nombre, correo y contraseña. Los campos de NSS/RFC/CURP no deben aparecer.
8. Prueba 2 — Agente: elige rol **Agente**. Deben aparecer NSS, RFC, CURP, puesto, área y jefe directo. Prueba dejar el NSS en blanco: debe darte error en español. Llena todo (ej. NSS `12345678904`, RFC `MNOP123456XYZ`, CURP `MNOP123456HDFXXX04`, puesto `Agente`, área `Soporte`, jefe directo `Admin`) y guarda: debe aparecer en la lista.
9. Prueba 3 — Jefe directo: en el desplegable de jefe directo solo deben salir Admin y Laura Admin, nunca Carlos Agente ni María Cliente.
10. Prueba 4 — Ver y editar: abre un usuario, revisa su detalle, edítalo y cambia su rol a Cliente: sus datos de empleado deben limpiarse.
11. Prueba 5 — Permisos: entra como agente (`agente@sistema.test` / `password`) y abre `http://TU-IP:8000/users`: debe darte error 403 y no debes ver el enlace "Usuarios" en el menú.
