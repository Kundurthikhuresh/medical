# Medical App Backend API

Backend API for the Medical App built with Node.js, Express, and MongoDB.

## Features

- ✅ User Authentication (Register/Login with JWT)
- ✅ User Profile Management
- ✅ Doctors Management (CRUD operations)
- ✅ Appointments Booking System
- ✅ Pharmacy/Medicines Management
- ✅ RESTful API Architecture

## Setup Instructions

### Prerequisites

- Node.js (v14 or higher)
- MongoDB (local or MongoDB Atlas)
- npm or yarn

### Installation

1. **Install dependencies:**
   ```bash
   cd backend
   npm install
   ```

2. **Create `.env` file:**
   ```bash
   cp .env.example .env
   ```

3. **Create `.env` file with your MongoDB Atlas connection:**
   ```env
   PORT=5000
   MONGODB_URI=mongodb+srv://abcd:abcd@cluster0.n8o6t9x.mongodb.net/medical_app?appName=Cluster0
   JWT_SECRET=your_super_secret_jwt_key_change_this_in_production
   NODE_ENV=development
   ```
   
   **⚠️ Important:** Add the database name `medical_app` to your connection string!
   - Your base connection: `mongodb+srv://abcd:abcd@cluster0.n8o6t9x.mongodb.net/?appName=Cluster0`
   - Add database name: `mongodb+srv://abcd:abcd@cluster0.n8o6t9x.mongodb.net/medical_app?appName=Cluster0`
   
   **Also configure MongoDB Atlas Network Access:**
   - Go to MongoDB Atlas → Network Access
   - Add your IP address or use `0.0.0.0/0` for all IPs (development only)

4. **Configure MongoDB Atlas Network Access:**
   - Go to MongoDB Atlas Dashboard
   - Navigate to Network Access
   - Click "Add IP Address"
   - Add your current IP or use `0.0.0.0/0` for all IPs (for development)
   - The connection string is already configured in the setup

5. **Seed initial data (optional):**
   ```bash
   node scripts/seedData.js
   ```

6. **Start the server:**
   ```bash
   # Development mode (with auto-reload)
   npm run dev

   # Production mode
   npm start
   ```

The server will run on `http://localhost:5000`

## API Endpoints

### Authentication

- `POST /api/auth/register` - Register a new user
- `POST /api/auth/login` - Login user

### Users

- `GET /api/users/profile` - Get user profile (Protected)
- `PUT /api/users/profile` - Update user profile (Protected)

### Doctors

- `GET /api/doctors` - Get all doctors (with optional query: `?specialty=Cardiologist&search=smith`)
- `GET /api/doctors/:id` - Get doctor by ID
- `POST /api/doctors` - Create a new doctor (Protected)

### Appointments

- `GET /api/appointments` - Get user's appointments (Protected)
- `POST /api/appointments` - Book a new appointment (Protected)
- `PUT /api/appointments/:id` - Update appointment (Protected)
- `DELETE /api/appointments/:id` - Cancel appointment (Protected)

### Pharmacy

- `GET /api/pharmacy` - Get all medicines (with optional query: `?category=Pain Relief&search=paracetamol`)
- `GET /api/pharmacy/:id` - Get medicine by ID
- `GET /api/pharmacy/categories/list` - Get all categories
- `POST /api/pharmacy` - Create a new medicine (Protected)

### Health Check

- `GET /api/health` - Check API status

## Request/Response Examples

### Register User

**Request:**
```json
POST /api/auth/register
{
  "firstName": "John",
  "lastName": "Doe",
  "email": "john@example.com",
  "password": "password123",
  "phone": "9876543210",
  "age": "25"
}
```

**Response:**
```json
{
  "message": "User registered successfully",
  "token": "jwt_token_here",
  "user": {
    "id": "user_id",
    "firstName": "John",
    "lastName": "Doe",
    "email": "john@example.com",
    "phone": "9876543210",
    "age": "25"
  }
}
```

### Login

**Request:**
```json
POST /api/auth/login
{
  "email": "john@example.com",
  "password": "password123"
}
```

**Response:**
```json
{
  "message": "Login successful",
  "token": "jwt_token_here",
  "user": {
    "id": "user_id",
    "firstName": "John",
    "lastName": "Doe",
    "email": "john@example.com",
    "phone": "9876543210",
    "age": "25"
  }
}
```

### Book Appointment

**Request:**
```json
POST /api/appointments
Headers: Authorization: Bearer jwt_token_here
{
  "doctorId": "doctor_id",
  "date": "2024-12-25",
  "time": "10:00 AM",
  "notes": "Regular checkup",
  "reminderEnabled": true
}
```

## Authentication

Protected routes require a JWT token in the Authorization header:
```
Authorization: Bearer <your_jwt_token>
```

## Error Handling

All errors follow this format:
```json
{
  "message": "Error message",
  "errors": [] // For validation errors
}
```

## Technologies Used

- **Express.js** - Web framework
- **MongoDB** - Database
- **Mongoose** - ODM for MongoDB
- **JWT** - Authentication
- **bcryptjs** - Password hashing
- **express-validator** - Input validation
- **CORS** - Cross-origin resource sharing

## Project Structure

```
backend/
├── models/          # MongoDB models
│   ├── User.js
│   ├── Doctor.js
│   ├── Appointment.js
│   └── Medicine.js
├── routes/          # API routes
│   ├── auth.js
│   ├── users.js
│   ├── doctors.js
│   ├── appointments.js
│   └── pharmacy.js
├── middleware/      # Custom middleware
│   └── auth.js
├── scripts/         # Utility scripts
│   └── seedData.js
├── server.js        # Main server file
├── package.json
└── README.md
```

## License

ISC

