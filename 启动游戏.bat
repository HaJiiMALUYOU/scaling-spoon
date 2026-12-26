@echo off
setlocal
cd /d "%~dp0"
echo.
echo ==========================================
echo   ASHEN RELIQUARY - LOCAL GAME SERVER
echo ==========================================
echo.
echo The server will run in THIS window.
echo Keep this window open while playing.
echo.

where node >nul 2>nul
if not errorlevel 1 goto use_node

where py >nul 2>nul
if not errorlevel 1 goto use_py

where python >nul 2>nul
if not errorlevel 1 goto use_python

echo ERROR: Node.js or Python 3 was not found.
echo Install Node.js 20+ or Python 3, then run this file again.
pause
exit /b 1

:use_node
echo Starting Node.js server...
start "" powershell -NoProfile -WindowStyle Hidden -Command "Start-Sleep -Seconds 2; Start-Process 'http://127.0.0.1:4173'"
node server.js
goto server_stopped

:use_py
echo Starting Python web server...
start "" powershell -NoProfile -WindowStyle Hidden -Command "Start-Sleep -Seconds 2; Start-Process 'http://127.0.0.1:4173'"
py -m http.server 4173 --bind 127.0.0.1
goto server_stopped

:use_python
echo Starting Python web server...
start "" powershell -NoProfile -WindowStyle Hidden -Command "Start-Sleep -Seconds 2; Start-Process 'http://127.0.0.1:4173'"
python -m http.server 4173 --bind 127.0.0.1
goto server_stopped

:server_stopped
echo.
echo The server has stopped or failed to start.
echo Read the error message above. Do not close this window until you have copied it.
pause
