# Verify User Signup is Saving to MongoDB

## ✅ How Signup Works

When a user signs up, the following happens:

1. **User data is validated** (firstName, lastName, email, password, phone, age)
2. **Password is hashed** (using bcrypt) before saving
3. **User is saved to MongoDB** in the `medical_app` database, `users` collection
4. **JWT token is generated** for authentication
5. **Success response is returned** with user data (password excluded)

## 🔍 Step-by-Step Verification

### Step 1: Start the Server

```bash
cd backend
node server.js
```

**Expected Output:**
```
🔗 Connecting to MongoDB: mongodb+srv://***:***@cluster0.n8o6t9x.mongodb.net/medical_app?appName=Cluster0
✅ Connected to MongoDB
📊 Database: medical_app
🚀 Server running on port 5000
🌐 API Base URL: http://localhost:5000/api
```

### Step 2: Test Signup API

**Using Postman or curl:**

```bash
POST http://localhost:5000/api/auth/register
Content-Type: application/json

{
  "firstName": "John",
  "lastName": "Doe",
  "email": "john@example.com",
  "password": "password123",
  "phone": "9876543210",
  "age": "25"
}
```

**Expected Response:**
```json
{
  "message": "User registered successfully",
  "token": "eyJhbGciOiJIUzI1NiIsInR5cCI6IkpXVCJ9...",
  "user": {
    "id": "65a1b2c3d4e5f6g7h8i9j0k1",
    "firstName": "John",
    "lastName": "Doe",
    "email": "john@example.com",
    "phone": "9876543210",
    "age": "25"
  }
}
```

### Step 3: Check Server Console

After successful signup, you should see in your server console:

```
✅ User saved successfully: john@example.com
```

This confirms the data was saved to MongoDB!

### Step 4: Verify in MongoDB Atlas

1. **Go to MongoDB Atlas Dashboard**
   - Visit: https://cloud.mongodb.com/
   - Login to your account

2. **Navigate to Data Explorer**
   - Click on "Browse Collections" or "Data Explorer"
   - In the left sidebar, expand `Cluster0`
   - **Look for `medical_app` database** (NOT `local` or `admin`)
   - Expand `medical_app`
   - Click on `users` collection

3. **View Your Data**
   - You should see your registered user document
   - The document will look like:
   ```json
   {
     "_id": ObjectId("65a1b2c3d4e5f6g7h8i9j0k1"),
     "firstName": "John",
     "lastName": "Doe",
     "email": "john@example.com",
     "phone": "9876543210",
     "age": "25",
     "password": "$2a$10$hashedpassword...",
     "createdAt": ISODate("2024-01-15T10:30:00.000Z"),
     "updatedAt": ISODate("2024-01-15T10:30:00.000Z")
   }
   ```

## 📋 What Gets Saved

The following fields are saved to MongoDB:

- ✅ `firstName` - User's first name
- ✅ `lastName` - User's last name
- ✅ `email` - User's email (unique, indexed)
- ✅ `phone` - User's phone number
- ✅ `age` - User's age
- ✅ `password` - Hashed password (never stored in plain text)
- ✅ `_id` - MongoDB generated unique ID
- ✅ `createdAt` - Timestamp when user was created
- ✅ `updatedAt` - Timestamp when user was last updated

## 🔒 Security Features

1. **Password Hashing**: Passwords are automatically hashed using bcrypt before saving
2. **Email Uniqueness**: Email must be unique (duplicate emails will be rejected)
3. **Input Validation**: All fields are validated before saving
4. **Password Not Returned**: Password is never included in API responses

## ❌ Troubleshooting

### Data Not Appearing in MongoDB Atlas?

1. **Check Database Name**: Make sure you're looking at `medical_app` database, not `local`
2. **Check Server Console**: Look for error messages
3. **Verify Connection String**: Ensure `.env` has correct MongoDB URI with `/medical_app`
4. **Check Network Access**: MongoDB Atlas must allow your IP address

### Server Console Shows Errors?

- **Connection Error**: Check MongoDB Atlas Network Access settings
- **Validation Error**: Check that all required fields are provided
- **Duplicate Email**: User with that email already exists

### Still Not Working?

1. Restart the server after fixing `.env` file
2. Check MongoDB Atlas cluster is not paused
3. Verify database user credentials are correct

## ✅ Success Indicators

You'll know signup is working when:

1. ✅ Server console shows: `✅ User saved successfully: email@example.com`
2. ✅ API returns 201 status with user data
3. ✅ User appears in MongoDB Atlas `medical_app.users` collection
4. ✅ No errors in server console








