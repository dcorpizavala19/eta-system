# Temporizador del servicio

## Cómo funciona

En el detalle de cada ticket, el administrador o el agente ven una tarjeta **Temporizador del servicio** con un contador en vivo (horas:minutos:segundos) y tres botones:

- **▶ Iniciar:** empieza a contar el tiempo del servicio. Si ya había un tiempo pausado, lo reanuda donde se quedó.
- **❚❚ Pausar:** detiene el conteo y guarda el tiempo acumulado. Se puede reanudar después con **▶ Reanudar**.
- **■ Finalizar:** cierra el temporizador y deja el tiempo total cerrado.

El cliente no ve los botones, pero sí ve el tiempo total en su ticket.

## Dónde se ve el tiempo total

- **En el ticket:** en el detalle, en la fila **Tiempo total del servicio**, y en la tarjeta del temporizador.
- **En el reporte de servicio:** al crear el reporte aparece un aviso con el tiempo total registrado en el ticket. Al guardar el reporte, el temporizador activo se finaliza solo y ese tiempo total queda guardado en el reporte.
- **En el detalle del reporte y en el PDF:** en la fila **Tiempo total del servicio**, por ejemplo "1 h 25 min". Si el reporte es de antes de este módulo y no se midió tiempo, dice "No registrado".
- **Datos del temporizador en el reporte:** el detalle del reporte y el PDF llevan una sección **Temporizador del servicio** con todas las sesiones del ticket: agente, fecha y hora de inicio, fecha y hora de fin, duración de cada sesión y estado (En curso / Pausado / Finalizado), además del tiempo total guardado en el reporte.

El tiempo se muestra así: "1 h 25 min" cuando dura más de una hora, "45 min 30 s" cuando dura menos de una hora, y "30 s" cuando dura menos de un minuto.

## Qué se añadió

- **Tabla `ticket_timers`:** una sesión por cada vez que el agente inicia el temporizador de un ticket. Guarda el agente, el estado (en_curso / pausado / finalizado), los segundos acumulados, cuándo empezó el tramo en curso y cuándo se finalizó. Migración `2026_11_24_000008_create_ticket_timers_table.php`.
- **Columna `duracion_segundos` en `service_reports`:** el tiempo total del servicio en segundos, guardado al crear el reporte. Migración `2026_11_24_000009_add_duracion_to_service_reports_table.php`.
- **Modelo `TicketTimer`** con los métodos para pausar y finalizar, y el tiempo actual contando el tramo en curso.
- **`Ticket::tiempoTotalSegundos()` y `Ticket::formatearDuracion()`:** el total es la suma de todas las sesiones del ticket.
- **Controlador `TicketTimerController`:** iniciar, pausar y finalizar. Solo administrador o agente.
- **Rutas** en `routes/web.php`: `tickets.temporizador.iniciar`, `tickets.temporizador.pausar` y `tickets.temporizador.finalizar`.

## Cómo aplicarlo

1. Copia el contenido del zip sobre `D:\eta-system\eta-tickets\`, sobrescribiendo.
2. En la terminal, dentro de `eta-tickets`, corre las migraciones nuevas:
   ```
   php artisan migrate
   ```
   Esto crea la tabla `ticket_timers` y agrega la columna `duracion_segundos` a `service_reports`. No borra nada de lo que ya existe.
3. Reinicia el servidor (`php artisan serve --host=0.0.0.0 --port=8000`).

## Cómo se usa

1. Entra como agente o administrador y abre un ticket.
2. Pulsa **▶ Iniciar** cuando empieces el servicio. El contador empieza a correr en vivo.
3. Pulsa **❚❚ Pausar** cuando te detengas (por ejemplo, mientras esperas una refacción) y **▶ Reanudar** cuando sigas.
4. Pulsa **■ Finalizar** cuando termines, o simplemente crea el reporte de servicio: al guardarlo, el temporizador se finaliza solo.
5. El tiempo total queda en el ticket y en el reporte de servicio, en pantalla y en el PDF.
