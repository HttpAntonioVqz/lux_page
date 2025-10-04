@echo off
SET ROOT=%~dp0
echo Starting ms-logistica...
start "ms-logistica" cmd /c "%ROOT%start_ms_logistica.bat"
timeout /t 1 >nul
echo Starting gateway...
start "gateway" cmd /c "%ROOT%start_gateway.bat"
timeout /t 1 >nul
echo Starting frontend...
start "frontend" cmd /c "%ROOT%start_frontend.bat"
echo Done. Check the three windows.
