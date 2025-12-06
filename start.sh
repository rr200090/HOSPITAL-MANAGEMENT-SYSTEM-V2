#!/bin/bash

echo "Starting Hospital Management System..."
echo ""

# Check if Redis is running
if ! pgrep -x "redis-server" > /dev/null
then
    echo "Redis is not running. Please start Redis first:"
    echo "sudo service redis-server start"
    exit 1
fi

# Start Flask in background
echo "[1/3] Starting Flask Application..."
cd backend
python app.py &
FLASK_PID=$!
sleep 5

# Start Celery worker
echo "[2/3] Starting Celery Worker..."
celery -A tasks.celery_app worker --loglevel=info &
CELERY_WORKER_PID=$!
sleep 3

# Start Celery beat
echo "[3/3] Starting Celery Beat..."
celery -A tasks.celery_app beat --loglevel=info &
CELERY_BEAT_PID=$!

echo ""
echo "========================================"
echo "Hospital Management System is running!"
echo "========================================"
echo ""
echo "Flask Server: http://localhost:5000"
echo ""
echo "To stop all services, run: ./stop.sh"
echo ""

# Save PIDs to file
echo $FLASK_PID > /tmp/hms_flask.pid
echo $CELERY_WORKER_PID > /tmp/hms_celery_worker.pid
echo $CELERY_BEAT_PID > /tmp/hms_celery_beat.pid

wait
