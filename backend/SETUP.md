# Quick Setup Guide

## Step 1: Install Dependencies
```bash
cd backend
npm install
```

## Step 2: Create .env File
Create a file named `.env` in the `backend` folder with the following content:

```
PORT=5000
MONGODB_URI=mongodb+srv://abcd:abcd@cluster0.n8o6t9x.mongodb.net/medical_app?appName=Cluster0
JWT_SECRET=your_super_secret_jwt_key_change_this_in_production
NODE_ENV=development
```

**Important:** Make sure to add the database name `medical_app` in your connection string:
- ✅ Correct: `mongodb+srv://abcd:abcd@cluster0.n8o6t9x.mongodb.net/medical_app?appName=Cluster0`
- ❌ Wrong: `mongodb+srv://abcd:abcd@cluster0.n8o6t9x.mongodb.net/?appName=Cluster0`

**Note:** Make sure your MongoDB Atlas cluster allows connections from your IP address (or 0.0.0.0/0 for all IPs in Network Access settings).

## Step 3: Start MongoDB
- **Local MongoDB:** Make sure MongoDB service is running
- **MongoDB Atlas:** No setup needed, just use your connection string

## Step 4: Seed Initial Data (Optional)
```bash
node scripts/seedData.js
```

This will add sample doctors and medicines to your database.

## Step 5: Start the Server
```bash
# Development mode (auto-reload)
npm run dev

# Production mode
npm start
```

Server will be running at: `http://localhost:5000`

## Test the API
Visit: `http://localhost:5000/api/health`

You should see:
```json
{
  "status": "OK",
  "message": "Medical App API is running"
}
```

## API Base URL
All API endpoints start with: `http://localhost:5000/api`

