# Módulo de Clientes

## Quién puede entrar

Solo el **administrador**. Agentes y clientes ven un error 403 si intentan entrar a `/clientes`, y el enlace "Clientes" del menú solo le aparece al administrador.

## Qué se registra

Al registrar un cliente se piden:

| Campo | Obligatorio | Notas |
|---|---|---|
| Nombres | Sí | |
| Apellido paterno | Sí | |
| Apellido materno | Sí | |
| Empresa | No | Se deja en blanco si es persona física sin empresa |
| Correo electrónico | Sí | Único. Es el usuario con el que el cliente entra al sistema |
| Número de teléfono | Sí | 10 a 15 dígitos |
| WhatsApp | Sí | 10 a 15 dígitos. En el detalle hay enlace directo a WhatsApp |
| RFC | Sí | 12 o 13 caracteres, formato válido |
| Contraseña | Sí | Mínimo 8 caracteres, con confirmación |
| Dirección | Sí | |
| Link de Google Maps | Sí | Debe ser un enlace de Google Maps |
| Coordenadas | No | Formato `latitud, longitud`, ej. `22.1565, -100.9855` |

## El RFC genérico

El RFC genérico es **XAXX010101000** (público en general; también se acepta **XEXX010101000** para extranjeros).

- **Si el RFC es genérico, se puede repetir** en varios clientes sin que el sistema muestre error.
- **Si el RFC es real, no se puede repetir**: al intentar registrar el mismo RFC en otro cliente, el sistema muestra "Ese RFC ya está registrado en otro cliente."

En la lista y en el detalle, los clientes con RFC genérico llevan una etiqueta amarilla que dice **"RFC genérico"**.

## La contraseña del cliente

Al guardar el cliente se crea también su **cuenta de acceso** (un usuario con rol Cliente, con ese correo y esa contraseña). Con ella el cliente entra al sistema con el login normal y ve sus tickets en el apartado de clientes.

La contraseña **nunca se guarda en texto plano**: se guarda cifrada (bcrypt), igual que las contraseñas de los usuarios. Al editar un cliente, si se deja la contraseña en blanco, no cambia.

## Cómo se saca el link de Google Maps y las coordenadas

- **Link:** en Google Maps busca la dirección, toca **Compartir** y copia el enlace (empieza con `https://maps.app.goo.gl/...` o `https://www.google.com/maps/...`).
- **Coordenadas:** en Google Maps haz clic derecho sobre el punto y copia las coordenadas que aparecen arriba, en formato `latitud, longitud`.

## Qué se puede hacer en el módulo

- **Ver clientes:** lista con búsqueda por nombre, empresa, correo, RFC o teléfono. En el celular se ven como tarjetas y en la computadora como tabla.
- **Registrar:** botón "+ Nuevo Cliente" (solo admin).
- **Ver detalle:** nombre completo, empresa, correo, teléfono (con enlace para llamar), WhatsApp (con enlace directo), RFC, dirección, link de Google Maps, coordenadas, y sus tickets.
- **Editar:** cambia los datos y, si se escribe una contraseña nueva, también cambia la contraseña de acceso del cliente.
- **Eliminar:** con confirmación. Si el cliente ya tiene tickets, **no se puede eliminar** y el sistema lo avisa, para no borrar sus tickets.

## Cómo aplicarlo

1. Copia el contenido del zip sobre `D:\eta-system\eta-tickets\`, sobrescribiendo.
2. En la terminal, dentro de `eta-tickets`, corre la migración nueva:
   ```
   php artisan migrate
   ```
   Esto crea la tabla `clientes`. No borra nada de lo que ya existe.
3. Reinicia el servidor (`php artisan serve --host=0.0.0.0 --port=8000`) y entra como administrador. En el menú aparece **Clientes**.
