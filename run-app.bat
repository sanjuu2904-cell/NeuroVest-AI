@echo off
setlocal

cd /d "%~dp0"

echo Starting Neural Core backend on the configured PORT...
start "Neural Core Backend" /D "%~dp0backend" cmd /k npm run dev

echo Starting Neural Core frontend...
start "Neural Core Frontend" /D "%~dp0frontend" cmd /k npm run dev

echo.
echo Backend and frontend are starting in separate windows.
echo Open http://localhost:5173 after Vite says it is ready.
echo If registration still fails, make sure MongoDB credentials in backend\.env are valid.

endlocal
