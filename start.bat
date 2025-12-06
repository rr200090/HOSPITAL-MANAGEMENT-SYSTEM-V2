@echo off
echo Starting Hospital Management System...
echo.

echo [1/3] Starting Flask Application...
start "Flask Server" cmd /k "call venv\Scripts\activate.bat && cd backend && python run.py"
timeout /t 5

echo [2/3] Starting Celery Worker...
start "Celery Worker" cmd /k "call venv\Scripts\activate.bat && cd backend && celery -A celery_worker.celery_app worker --loglevel=info -P solo"
timeout /t 3

echo [3/3] Starting Celery Beat...
start "Celery Beat" cmd /k "call venv\Scripts\activate.bat && cd backend && celery -A celery_worker.celery_app beat --loglevel=info"

echo.
echo ========================================
echo Hospital Management System is starting!
echo ========================================
echo.
echo Flask Server: http://localhost:5000
echo.
echo Make sure Redis is running!
echo.
echo Press any key to exit...
pause > nul
