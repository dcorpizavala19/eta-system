# Modo oscuro

## Cómo funciona

En la barra superior de todo el sistema, junto al logo de ETA-System, hay un botón que dice **🌙 Oscuro** o **☀️ Claro**:

- Pulsa **🌙 Oscuro** para activar el modo oscuro (fondo oscuro, letras claras).
- Pulsa **☀️ Claro** para volver al modo claro.

El botón está siempre visible: en la computadora, en el celular y también en la pantalla de inicio de sesión, antes de entrar.

## Tu elección se guarda

El sistema recuerda el modo que elegiste en ese navegador y en ese aparato, aunque cierres la página y vuelvas después. Si nunca has elegido, la primera vez se usa el tema de tu sistema o navegador (por ejemplo, si tu Windows o tu celular ya están en oscuro, el sistema arranca en oscuro).

Cada persona que entra al sistema puede elegir su propio modo: lo que elijas tú no cambia lo que ve el agente ni el cliente en su propio aparato.

## Qué cubre

El modo oscuro aplica a todo el sistema: Dashboard, Tickets, Mis tickets, Usuarios, Clientes, reportes de servicio, formularios, tablas, botones y mensajes. Los lienzos donde se firman los reportes y las firmas ya guardadas se quedan con fondo blanco para que la tinta negra se vea bien, y el PDF del reporte de servicio también sale siempre en blanco, porque es un documento para imprimir o compartir.

## Cómo se hizo (técnico)

- En `resources/views/layouts/app.blade.php` se configuró Tailwind con `darkMode: 'class'` y un pequeño script que aplica el tema guardado antes de pintar la página (para que no parpadee en claro al entrar).
- El botón `.btn-tema` cambia la clase `dark` del `<html>` y guarda la elección en `localStorage` con la llave `eta-tema` (`oscuro` o `claro`).
- Todas las vistas llevan variantes `dark:` en fondos, textos, bordes e inputs (por ejemplo `bg-white dark:bg-slate-800`, `text-gray-700 dark:text-gray-200`).
- No requiere migración ni cambios en la base de datos. Solo copia los archivos del zip.
