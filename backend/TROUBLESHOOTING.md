# Troubleshooting Guide

## Issue: Data Not Storing After Signup

### Step 1: Check Your .env File

Make sure your `.env` file in the `backend` folder has the **complete** connection string with database name:

```env
MONGODB_URI=mongodb+srv://abcd:abcd@cluster0.n8o6t9x.mongodb.net/medical_app?appName=Cluster0
```

**Important:** Notice `/medical_app` before the `?` - this is the database name!

### Step 2: Check Server Console Output

When you start the server with `npm start` or `npm run dev`, you should see:

```
🔗 Connecting to MongoDB: mongodb+srv://***:***@cluster0.n8o6t9x.mongodb.net/medical_app?appName=Cluster0
✅ Connected to MongoDB
📊 Database: medical_app
🚀 Server running on port 5000
```

If you see a different database name or connection errors, check your `.env` file.

### Step 3: Check MongoDB Atlas - Look at the RIGHT Database

**❌ Wrong:** Looking at `local` database or `oplog.rs` collection
**✅ Correct:** Look at `medical_app` database

**How to find your data in MongoDB Atlas:**

1. Go to MongoDB Atlas Data Explorer
2. In the left sidebar, expand `Cluster0`
3. Look for `medical_app` database (NOT `local` or `admin`)
4. Expand `medical_app` database
5. You should see collections:
   - `users` - Your registered users
   - `doctors` - Doctor data (if seeded)
   - `appointments` - Appointment bookings
   - `medicines` - Medicine data (if seeded)

### Step 4: Test the Signup API

**Using Postman or curl:**

```bash
curl -X POST http://localhost:5000/api/auth/register \
  -H "Content-Type: application/json" \
  -d '{
    "firstName": "Test",
    "lastName": "User",
    "email": "test@example.com",
    "password": "password123",
    "phone": "1234567890",
    "age": "25"
  }'
```

**Expected Response:**
```json
{
  "message": "User registered successfully",
  "token": "jwt_token_here",
  "user": {
    "id": "user_id",
    "firstName": "Test",
    "lastName": "User",
    "email": "test@example.com",
    "phone": "1234567890",
    "age": "25"
  }
}
```

**Check Server Console:**
You should see:
```
✅ User saved successfully: test@example.com
```

### Step 5: Verify Data in MongoDB Atlas

1. After successful signup, go to MongoDB Atlas
2. Navigate to: `Cluster0` → `medical_app` → `users` collection
3. Click on `users` collection
4. You should see your registered user document

### Common Issues

#### Issue 1: Connection String Missing Database Name
**Symptom:** Data saves but you can't find it
**Solution:** Add `/medical_app` to your connection string

#### Issue 2: Network Access Not Configured
**Symptom:** Connection error in console
**Solution:** 
- Go to MongoDB Atlas → Network Access
- Add your IP address or `0.0.0.0/0` for all IPs

#### Issue 3: Wrong Database in Atlas
**Symptom:** Looking at `local` or `admin` database
**Solution:** Look for `medical_app` database in the left sidebar

#### Issue 4: Server Not Running
**Symptom:** API requests fail
**Solution:** 
```bash
cd backend
npm start
```

### Step 6: Check Server Logs

When you signup, check your server console for:
- ✅ `User saved successfully: email@example.com` - Data saved!
- ❌ Any error messages - Check the error details

### Still Not Working?

1. **Restart your server** after updating `.env`:
   ```bash
   # Stop server (Ctrl+C)
   # Then restart
   npm start
   ```

2. **Check MongoDB Atlas Connection:**
   - Go to MongoDB Atlas → Clusters
   - Click "Connect" on your cluster
   - Test the connection string

3. **Verify .env file location:**
   - Make sure `.env` is in the `backend` folder
   - Not in the root `medical` folder

4. **Check for typos in connection string:**
   - Username: `abcd`
   - Password: `abcd`
   - Cluster: `cluster0.n8o6t9x.mongodb.net`
   - Database: `/medical_app` (before the `?`)








