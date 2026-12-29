@echo off
setlocal
set "PATH=%USERPROFILE%\.bun\bin;%PATH%"
cd /d "%~dp0"

echo Starting WaveShield v3 locally...
echo - Server API : http://localhost:3000
echo - Web Panel  : http://localhost:3001
echo - Ingress API: http://localhost:3002
echo.

start "WaveShield Ingress API (3002)" cmd /k "set PATH=%USERPROFILE%\.bun\bin;%PATH% && cd /d ""%~dp0apps\ingress-api"" && bun run dev"
start "WaveShield Server API (3000)"  cmd /k "set PATH=%USERPROFILE%\.bun\bin;%PATH% && cd /d ""%~dp0apps\server"" && bun run dev"
start "WaveShield Web Panel (3001)"   cmd /k "set PATH=%USERPROFILE%\.bun\bin;%PATH% && cd /d ""%~dp0apps\web"" && bun run dev"

echo All 3 services launched in separate windows.
pause
