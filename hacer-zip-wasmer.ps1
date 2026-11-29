# hacer-zip-wasmer.ps1
# Crea el zip del proyecto COMPLETO para subir a Wasmer.
#
# Uso: en una terminal PowerShell (por ejemplo, la de VS Code) escribe:
#   powershell -ExecutionPolicy Bypass -File D:\eta-system\eta-tickets\hacer-zip-wasmer.ps1
#
# El zip queda en D:\eta-system\eta-system-wasmer.zip, con composer.json,
# artisan, app/, config/ y routes/ en el nivel de arriba, que es como
# Wasmer lo necesita.
#
# No incluye: vendor, .env, node_modules, .git, la base local
# (database\database.sqlite), las fotos locales (storage\app\public) ni el
# enlace public\storage, que se vuelve a crear al arrancar en Wasmer.

$proyecto = "D:\eta-system\eta-tickets"
$temporal = Join-Path $env:TEMP "eta-wasmer"
$zip = "D:\eta-system\eta-system-wasmer.zip"

if (-not (Test-Path (Join-Path $proyecto "artisan"))) {
    Write-Host "No encontré el proyecto en $proyecto. Revisa que la carpeta sea D:\eta-system\eta-tickets y que tenga el archivo artisan." -ForegroundColor Red
    Read-Host "Pulsa Enter para salir"
    exit 1
}

if (Test-Path $temporal) { Remove-Item $temporal -Recurse -Force }
if (Test-Path $zip) { Remove-Item $zip -Force }

# Copia el proyecto a una carpeta temporal, sin lo que no se sube.
# robocopy devuelve 0-7 cuando todo sale bien; su código de salida se ignora.
robocopy $proyecto $temporal /E /XD vendor node_modules .git "$proyecto\public\storage" "$proyecto\storage\app\public" /XF .env database.sqlite *.log /NJH /NJS /NP | Out-Null

Compress-Archive -Path "$temporal\*" -DestinationPath $zip
Remove-Item $temporal -Recurse -Force

Write-Host ""
Write-Host "Listo. El zip para Wasmer quedó en:" -ForegroundColor Green
Write-Host "  $zip"
Write-Host "Súbelo en Wasmer en el paso de subir el proyecto."
Read-Host "Pulsa Enter para salir"
