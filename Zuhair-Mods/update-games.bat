@echo off
setlocal EnableDelayedExpansion
cd /d "%~dp0"

> "games\manifest.json" echo []
powershell -NoProfile -ExecutionPolicy Bypass -Command "$files = @(Get-ChildItem -LiteralPath 'games' -File | Where-Object { $_.Name -ne 'manifest.json' } | ForEach-Object { [PSCustomObject]@{ name=$_.Name; size=if ($_.Length -ge 1GB) { '{0:N2} GB' -f ($_.Length / 1GB) } elseif ($_.Length -ge 1MB) { '{0:N2} MB' -f ($_.Length / 1MB) } elseif ($_.Length -ge 1KB) { '{0:N1} KB' -f ($_.Length / 1KB) } else { '{0} bytes' -f $_.Length } } }); $files | ConvertTo-Json | Set-Content -LiteralPath 'games\manifest.json' -Encoding UTF8"

echo.
echo Your download list has been updated.
pause
