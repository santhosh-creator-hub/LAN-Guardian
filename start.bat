@echo off
echo ========================================
echo   LAN Security System - Quick Start
echo ========================================
echo.

echo Starting Backend API...
start "Backend API" cmd /k "python web_api.py"
timeout /t 3 /nobreak >nul

echo Starting Frontend...
start "Frontend" cmd /k "cd frontend && npm run dev"

echo.
echo ========================================
echo   System Starting...
echo ========================================
echo.
echo Backend API: http://localhost:8000
echo Frontend UI: http://localhost:5173
echo.
echo Login Credentials:
echo   Username: admin
echo   Password: admin123
echo.
echo Press any key to open the browser...
pause >nul

start http://localhost:5173

echo.
echo System is running!
echo Close this window to keep services running.
echo.