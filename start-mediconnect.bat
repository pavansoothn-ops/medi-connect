@echo off
title Medi-Connect Launcher
color 0B
cls

echo.
echo  =============================================
echo    MEDI-CONNECT - Hospital Management System
echo  =============================================
echo.
echo  Starting services, please wait...
echo.

cd /d "%~dp0"

:: Kill any existing Node processes on ports 3001 and 5173
for /f "tokens=5" %%a in ('netstat -ano ^| findstr :3001 2^>nul') do taskkill /PID %%a /F >nul 2>&1
for /f "tokens=5" %%a in ('netstat -ano ^| findstr :5173 2^>nul') do taskkill /PID %%a /F >nul 2>&1

echo  [1/2] Starting Backend Server (port 3001)...
start "Medi-Connect Backend" cmd /k "cd /d "%~dp0" && npm run server"

:: Wait for backend to initialize
timeout /t 4 /nobreak >nul

echo  [2/2] Starting Frontend Dev Server (port 5173)...
start "Medi-Connect Frontend" cmd /k "cd /d "%~dp0" && npm run dev"

:: Wait for frontend to initialize
timeout /t 5 /nobreak >nul

echo.
echo  Opening Medi-Connect in your browser...
start "" "http://localhost:5173"

echo.
echo  =============================================
echo   Medi-Connect is now running!
echo   URL: http://localhost:5173
echo  =============================================
echo.
echo  TIP: Close the Backend and Frontend windows
echo       to shut down the application.
echo.
timeout /t 5 /nobreak >nul
exit
