@echo off
SET ROOT=%~dp0
IF EXIST "%ROOT%\.venv\Scripts\python.exe" (
  SET PY=%ROOT%\.venv\Scripts\python.exe
) ELSE (
  SET PY=python
)
echo Using python: %PY%
cd /d "%ROOT%gateway"
start "gateway" cmd /c "%PY% -m uvicorn app.main:app --host 127.0.0.1 --port 18000 > ..\logs\gateway.log 2>&1"
echo logs\gateway.log
