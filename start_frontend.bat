@echo off
SET ROOT=%~dp0
cd /d "%ROOT%web"
echo Starting frontend (npm run dev) and redirecting logs
SET NPMCMD=
IF EXIST "%ProgramFiles%\nodejs\npm.cmd" (
	SET NPMCMD=%ProgramFiles%\nodejs\npm.cmd
)
IF EXIST "%AppData%\npm\npm.cmd" (
	SET NPMCMD=%AppData%\npm\npm.cmd
)
IF DEFINED NPMCMD (
	start "frontend" cmd /c "%NPMCMD% run dev > ..\logs\frontend.log 2> ..\logs\frontend.err.log"
) ELSE (
	REM fallback to npm (rely on PATH)
	start "frontend" cmd /c "npm run dev > ..\logs\frontend.log 2> ..\logs\frontend.err.log"
)
echo logs\frontend.log and logs\frontend.err.log
