# Vista del cliente (Mis tickets) y folios GCTMX-#####

## Vista del cliente

El cliente entra con su correo y contraseña (la que le puso el administrador al registrarlo) y en el menú le aparece **Mis tickets** en lugar de "Tickets".

En **Mis tickets** (`/mis-tickets`) el cliente puede:

- **Ver solo sus tickets creados.** No ve los tickets de otros clientes. Si intenta abrir un ticket de otro cliente por su URL, le marca error 403.
- **Ver contadores:** total, abiertos, en proceso y resueltos.
- **Filtrar** por estado y prioridad, y **buscar por folio**, título o descripción.
- **Crear un nuevo ticket** con el botón "+ Nuevo Ticket". El formulario es el mismo de siempre (título, descripción, categoría y prioridad) y al guardarlo se le asigna su folio solo.
- **Ver el detalle** de cada ticket, con su folio, estado, prioridad, comentarios y reportes de servicio.

El administrador y el agente no usan esta vista: a ellos les sigue apareciendo "Tickets" con todos los tickets, y el cliente no ve esa lista general.

## El folio: GCTMX-#####

Cada ticket, lo cree un cliente, un agente o un administrador, lleva un folio con formato:

```
GCTMX-48392
```

- **GCTMX-** es fijo.
- **Los 5 últimos dígitos se generan al azar** (de 00000 a 99999) con `random_int()`.
- El folio es **único**: la base de datos no permite dos tickets con el mismo folio, y si el número generado al azar ya existe, se genera otro hasta encontrar uno libre.
- El folio se asigna **solo al crear el ticket**, en el modelo (`Ticket::generarFolio()`). Nadie lo escribe a mano y no se puede repetir.

## Dónde se ve el folio

- En **Mis tickets** y en **Tickets**: primera columna de la tabla y arriba de cada tarjeta en el celular.
- En el **detalle del ticket**: debajo del título y en la tabla de datos.
- En el **Dashboard**: en la lista de últimos tickets.
- En el **PDF del reporte de servicio**: en la tabla de datos del ticket.
- En la **ficha del cliente** (módulo de Clientes): en su lista de tickets.
- Al crear un ticket, el mensaje de confirmación dice el folio: "Ticket GCTMX-48392 creado correctamente."
- Se puede **buscar por folio** en Mis tickets y en Tickets.

## Cómo aplicarlo

1. Copia el contenido del zip sobre `D:\eta-system\eta-tickets\`, sobrescribiendo.
2. En la terminal, dentro de `eta-tickets`, corre la migración nueva:
   ```
   php artisan migrate
   ```
   Esto agrega la columna `folio` a la tabla `tickets` y **les asigna folio a los tickets que ya existen**, para que ninguno quede sin folio. No borra nada.
3. Reinicia el servidor (`php artisan serve --host=0.0.0.0 --port=8000`).

Para probarlo, entra como cliente (por ejemplo `cliente@sistema.test` / `password`) y abre **Mis tickets**: solo verás tus tickets, con su folio, y el botón para crear uno nuevo.
