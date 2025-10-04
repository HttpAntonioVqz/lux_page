@echo off
REM Start ms-logistica using venv python if available
SET ROOT=%~dp0
IF EXIST "%ROOT%\.venv\Scripts\python.exe" (
  SET PY=%ROOT%\.venv\Scripts\python.exe
) ELSE (
  SET PY=python
)
echo Using python: %PY%
cd /d "%ROOT%ms-logistica"
start "ms-logistica" cmd /c "%PY% -m uvicorn app.main:app --host 127.0.0.1 --port 18001 > ..\logs\ms-logistica.log 2>&1"
echo logs\ms-logistica.log
