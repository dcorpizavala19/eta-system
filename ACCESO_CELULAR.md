# Entrar al Sistema de Tickets desde el celular

El sistema corre en tu PC, pero puedes entrar desde tu Redmi o tu iPhone si están en la **misma Wi-Fi** de tu casa. No necesitas publicarlo en internet.

## Paso 1. PC y celular en la misma Wi-Fi

Conecta el celular a la misma red Wi-Fi que la PC (la de tu casa). Si el celular está con datos móviles, no va a funcionar.

## Paso 2. Ver la IP de tu PC

En la PC, abre una terminal (PowerShell o CMD) y corre:

```powershell
ipconfig
```

Busca tu adaptador Wi-Fi y anota la **Dirección IPv4**, por ejemplo:

```
Dirección IPv4 . . . . . . . . . . . : 192.168.0.126
```

Esa es la IP de tu PC en tu casa. Anótala, la vas a usar en el celular.

## Paso 3. Arrancar el servidor abierto a la red local

En la carpeta del proyecto (`eta-tickets` o `sistema-tickets`), corre:

```powershell
php artisan serve --host=0.0.0.0 --port=8000
```

> ¿Por qué `--host=0.0.0.0`? Porque `php artisan serve` solo, escucha solo en `localhost`, es decir, solo en la misma PC. Con `--host=0.0.0.0` se abre a toda tu red local, y así el celular puede entrar. No cambies el puerto: sigue siendo `8000`.

Deja esa terminal abierta mientras uses el sistema. Si la cierras, el celular ya no entra.

## Paso 4. Permitir en el Firewall de Windows

La primera vez que arranques con `--host=0.0.0.0`, Windows puede mostrar un aviso de Firewall preguntando si permites el acceso. Dale a **Permitir acceso** y marca **Redes privadas**.

Si no sale el aviso o el celular no conecta, crea la regla a mano:

1. Abre **Firewall de Windows Defender con seguridad avanzada**.
2. **Reglas de entrada > Nueva regla > Puerto > TCP > Puerto local específico: 8000 > Permitir la conexión**.
3. Márcala solo para **Privado** (red de casa), ponle nombre `Laravel Tickets 8000` y guarda.

## Paso 5. Entrar desde el celular

En el navegador del celular (Chrome en Android, Safari en iPhone), escribe:

```
http://192.168.0.126:8000
```

Cambia `192.168.0.126` por **tu** IP del Paso 2. Entra con las cuentas demo (contraseña: `password`):

- Admin: `admin@sistema.test`
- Agente: `agente@sistema.test`
- Cliente: `cliente@sistema.test`

## Paso 6 (opcional). Cambiar APP_URL en .env

Para que los enlaces y redirecciones usen la IP del celular y no `localhost`, en el archivo `.env` del proyecto cambia:

```
APP_URL=http://192.168.0.126:8000
```

Usa tu IP del Paso 2. Después reinicia el servidor (`Ctrl + C` y vuelve a correr el `serve` del Paso 3). Si solo entras desde la PC, deja `APP_URL=http://localhost:8000`.

## Cómo crear un acceso directo en el celular

- **Android (Chrome):** abre la página, toca ⋮ (arriba a la derecha) > **Añadir a pantalla de inicio**.
- **iPhone (Safari):** abre la página, toca el botón Compartir > **Añadir a inicio**.

Así queda como si fuera una app, con su icono en la pantalla principal.

## Si no carga en el celular

Revisa en este orden:

1. **Misma Wi-Fi:** PC y celular en la misma red, sin datos móviles.
2. **PC encendida y `serve` corriendo:** la terminal del Paso 3 debe seguir abierta, sin errores.
3. **La IP cambió:** al reiniciar el router o la PC, la IP puede cambiar. Vuelve a correr `ipconfig` y usa la IP nueva, también en `APP_URL` si la cambiaste.
4. **Prueba en la PC:** abre `http://192.168.0.126:8000` (tu IP) en el navegador de la PC. Si ahí tampoco carga, el problema es el servidor o el Firewall, no el celular.
5. **VPN en el celular:** si tienes una VPN activa en el celular, apágala: te saca de la red local.
6. **Firewall:** revisa el Paso 4, que la regla del puerto 8000 esté permitida en red privada.
7. **Escribe bien la dirección:** es `http://`, no `https://`, con `:8000` al final y sin `/` extra.

## Aviso de seguridad

Esto es solo para tu red local de casa. **No abras el puerto 8000 en el router ni lo publiques en internet**: cualquiera podría entrar a tu sistema. Si algún día lo quieres en internet, hay que ponerlo en un servidor con dominio, HTTPS y contraseñas fuertes, no con `php artisan serve`.
