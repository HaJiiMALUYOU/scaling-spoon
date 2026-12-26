@echo off
setlocal
cd /d "%~dp0"
echo Starting Ashen Reliquary local server...
where node >nul 2>nul
if not errorlevel 1 (
  start "Ashen Reliquary Server" cmd /k "node server.js"
  goto wait_server
)
where py >nul 2>nul
if not errorlevel 1 (
  start "Ashen Reliquary Server" cmd /k "py -m http.server 4173 --bind 127.0.0.1"
  goto wait_server
)
where python >nul 2>nul
if not errorlevel 1 (
  start "Ashen Reliquary Server" cmd /k "python -m http.server 4173 --bind 127.0.0.1"
  goto wait_server
)
echo.
echo ERROR: Node.js or Python 3 was not found.
echo Install Node.js 20+ or Python 3, then double-click this file again.
pause
exit /b 1

:wait_server
echo Waiting for the local server to respond...
powershell -NoProfile -ExecutionPolicy Bypass -Command "$url='http://127.0.0.1:4173/'; $deadline=(Get-Date).AddSeconds(20); while((Get-Date) -lt $deadline){ try { $r=Invoke-WebRequest -UseBasicParsing -Uri $url -TimeoutSec 2; if($r.StatusCode -eq 200){ Start-Process $url; Write-Host 'Game opened in your browser.'; exit 0 } } catch {}; Start-Sleep -Milliseconds 500 }; Write-Host 'ERROR: Server did not respond. Check the Ashen Reliquary Server window for the error message.' -ForegroundColor Red; Read-Host 'Press Enter to close'; exit 1"
