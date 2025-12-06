# Hospital Management System V2

A comprehensive web-based Hospital Management System built with Flask and Vue.js.

## Features

### Admin Features
- Dashboard with statistics (doctors, patients, appointments)
- Add, update, and delete doctor profiles
- Manage patient information
- View and manage all appointments
- Search functionality for doctors and patients
- Department management

### Doctor Features
- View assigned appointments (daily/weekly)
- Mark appointments as completed with diagnosis and prescriptions
- View patient history and treatment records
- Set availability for next 7 days
- Manage patient list

### Patient Features
- Register and login
- Browse departments and specializations
- Search and view doctor profiles with availability
- Book, reschedule, and cancel appointments
- View appointment history
- Access treatment history with prescriptions
- Export treatment history as CSV
- Update profile information

### Background Jobs
- **Daily Reminders**: Automated email/SMS reminders for appointments
- **Monthly Reports**: Activity reports sent to doctors via email
- **CSV Export**: Async job to export patient treatment history

## Technology Stack

- **Backend**: Flask, SQLAlchemy
- **Frontend**: Vue.js 3 (CDN), Bootstrap 5
- **Database**: SQLite
- **Caching**: Redis
- **Task Queue**: Celery
- **Authentication**: JWT

## Installation

### Prerequisites
- Python 3.8+
- Redis Server
- pip

### Setup Instructions

1. **Clone or extract the project**
```bash
cd HMS_2XfXXXXXX
```

2. **Install Python dependencies**
```bash
cd backend
pip install -r requirements.txt
```

3. **Configure environment variables**
```bash
cp .env.example .env
# Edit .env file with your configuration
```

4. **Start Redis Server**
```bash
# Windows
redis-server

# Linux/Mac
sudo service redis-server start
```

5. **Initialize Database**
```bash
python app.py
# This will create the database and default admin user
```

6. **Run the Flask application**
```bash
python app.py
```

7. **Start Celery Worker** (In a new terminal)
```bash
cd backend
celery -A tasks.celery_app worker --loglevel=info -P solo
```

8. **Start Celery Beat** (In another terminal for scheduled tasks)
```bash
cd backend
celery -A tasks.celery_app beat --loglevel=info
```

9. **Access the application**
```
http://localhost:5000
```

## Default Credentials

### Admin
- Username: `admin`
- Password: `admin123`

**Note**: Change admin password after first login!

## Project Structure

```
HMS_2XfXXXXXX/
├── backend/
│   ├── models/          # Database models
│   ├── routes/          # API routes
│   ├── tasks/           # Celery tasks
│   ├── templates/       # HTML template (entry point)
│   ├── app.py          # Main Flask application
│   ├── config.py       # Configuration
│   └── requirements.txt
├── frontend/
│   └── static/
│       ├── css/        # Stylesheets
│       └── js/         # Vue.js components and API
└── README.md
```

## API Endpoints

### Authentication
- POST `/api/auth/login` - User login
- POST `/api/auth/register` - Patient registration
- GET `/api/auth/me` - Get current user

### Admin
- GET `/api/admin/dashboard/stats` - Dashboard statistics
- GET `/api/admin/doctors` - List all doctors
- POST `/api/admin/doctors` - Add doctor
- PUT `/api/admin/doctors/<id>` - Update doctor
- DELETE `/api/admin/doctors/<id>` - Deactivate doctor
- GET `/api/admin/patients` - List all patients
- GET `/api/admin/appointments` - List all appointments
- GET `/api/admin/search` - Search doctors/patients

### Doctor
- GET `/api/doctor/dashboard/stats` - Dashboard statistics
- GET `/api/doctor/appointments` - List appointments
- POST `/api/doctor/appointments/<id>/complete` - Complete appointment
- GET `/api/doctor/patients` - List patients
- GET `/api/doctor/patients/<id>/history` - Patient history
- GET/POST `/api/doctor/availability` - Manage availability

### Patient
- GET `/api/patient/dashboard/stats` - Dashboard statistics
- GET `/api/patient/departments` - List departments
- GET `/api/patient/doctors` - Search doctors
- POST `/api/patient/appointments` - Book appointment
- PUT `/api/patient/appointments/<id>` - Reschedule
- DELETE `/api/patient/appointments/<id>` - Cancel
- GET `/api/patient/treatment-history` - Treatment history
- POST `/api/patient/export-treatments` - Export CSV

### Departments
- GET `/api/departments` - List all departments
- POST `/api/departments` - Create department (admin)
- PUT `/api/departments/<id>` - Update department (admin)

## Database Schema

### Tables
- **users** - All system users (admin, doctors, patients)
- **patients** - Patient profile information
- **doctors** - Doctor profile information
- **departments** - Medical specializations
- **appointments** - Appointment bookings
- **treatments** - Treatment records and prescriptions
- **doctor_availability** - Doctor availability slots

## Features Implemented

✅ Role-based authentication (Admin, Doctor, Patient)
✅ Admin dashboard with full management capabilities
✅ Doctor appointment and patient management
✅ Patient appointment booking system
✅ Treatment history tracking
✅ Search functionality
✅ Redis caching for performance
✅ Celery background jobs
✅ Email notifications
✅ CSV export functionality
✅ Responsive Bootstrap UI
✅ Vue.js reactive components
✅ RESTful API design

## Additional Features

- Beautiful and responsive UI design
- Real-time statistics on dashboards
- Comprehensive search functionality
- Doctor availability management
- Appointment conflict prevention
- Treatment history with full details
- Profile management for all users
- Status-based appointment filtering
- Department-wise doctor categorization

## Notes

- Admin is created automatically on first run
- Only patients can self-register; doctors are added by admin
- All appointments prevent double booking
- Email configuration is optional but recommended
- Redis must be running for caching and Celery tasks
- Treatment history can be exported as CSV

## Troubleshooting

1. **Database errors**: Delete `hms.db` and restart the application
2. **Redis connection errors**: Ensure Redis server is running
3. **Email not sending**: Check MAIL_USERNAME and MAIL_PASSWORD in .env
4. **Celery tasks not running**: Ensure Celery worker and beat are running

## Security Notes

- Change default admin password immediately
- Use strong SECRET_KEY and JWT_SECRET_KEY in production
- Configure CORS properly for production
- Use HTTPS in production environment
- Regularly backup the database

## License

This project is developed for educational purposes.

## Support

For issues and questions, please refer to the project documentation or contact the development team.
