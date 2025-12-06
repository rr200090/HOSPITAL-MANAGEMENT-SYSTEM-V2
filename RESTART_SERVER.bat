@echo off
REM =====================================================
REM   Hospital Management System - Server Restart
REM   Kills all Python processes and starts fresh
REM =====================================================

echo.
echo ========================================
echo    RESTARTING HMS SERVER
echo ========================================
echo.

echo [1/3] Stopping all Python processes...
taskkill /F /IM python.exe >nul 2>&1
taskkill /F /IM pythonw.exe >nul 2>&1
timeout /t 2 /nobreak >nul
echo [OK] All processes stopped
echo.

echo [2/3] Starting Flask server...
call venv\Scripts\activate.bat
cd backend
start "HMS Flask Server" cmd /k "python app.py"
timeout /t 3 /nobreak >nul
echo [OK] Flask server starting on http://localhost:5000
echo.

echo [3/3] Server ready!
echo.
echo ========================================
echo    SERVER RESTARTED SUCCESSFULLY
echo ========================================
echo.
echo Open: http://localhost:5000
echo.
echo Press Ctrl+C in the Flask window to stop
echo.
pause