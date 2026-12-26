@echo off
setlocal
cd /d "%~dp0"
where node >nul 2>nul
if not errorlevel 1 (
  start "" powershell -NoProfile -WindowStyle Hidden -Command "Start-Sleep -Seconds 1; Start-Process 'http://127.0.0.1:4173'"
  node server.js
  goto :end
)
where py >nul 2>nul
if not errorlevel 1 (
  start "" powershell -NoProfile -WindowStyle Hidden -Command "Start-Sleep -Seconds 1; Start-Process 'http://127.0.0.1:4173'"
  py -m http.server 4173 --bind 127.0.0.1
  goto :end
)
where python >nul 2>nul
if not errorlevel 1 (
  start "" powershell -NoProfile -WindowStyle Hidden -Command "Start-Sleep -Seconds 1; Start-Process 'http://127.0.0.1:4173'"
  python -m http.server 4173 --bind 127.0.0.1
  goto :end
)
echo Neither Node.js nor Python was found.
echo Install Node.js 20+ or Python 3, then run this file again.
pause
:end
