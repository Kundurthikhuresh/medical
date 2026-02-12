# Flutter App - Backend API Setup Guide

## ✅ What's Been Updated

Your Flutter app now connects to the backend API! When you click the signup button, the data will be saved to MongoDB Atlas.

## 📦 New Dependencies

Added `http` package to `pubspec.yaml` for making API calls.

## 🔧 Setup Steps

### Step 1: Install Dependencies

```bash
flutter pub get
```

### Step 2: Configure API URL

Open `lib/services/api_service.dart` and update the `baseUrl` based on your setup:

**For Android Emulator (Default):**
```dart
static const String baseUrl = 'http://10.0.2.2:5000/api';
```

**For iOS Simulator:**
```dart
static const String baseUrl = 'http://localhost:5000/api';
```

**For Physical Device:**
1. Find your computer's IP address:
   - Windows: Open CMD and run `ipconfig` (look for IPv4 Address)
   - Mac/Linux: Run `ifconfig` or `ip addr`
2. Update the URL:
   ```dart
   static const String baseUrl = 'http://YOUR_IP_ADDRESS:5000/api';
   // Example: static const String baseUrl = 'http://192.168.1.100:5000/api';
   ```

### Step 3: Start Backend Server

Make sure your backend server is running:

```bash
cd backend
node server.js
```

You should see:
```
✅ Connected to MongoDB
📊 Database: medical_app
🚀 Server running on port 5000
```

### Step 4: Test Signup

1. Run your Flutter app
2. Navigate to Signup screen
3. Fill in all fields
4. Click "Create Account"
5. Data will be saved to MongoDB Atlas! ✅

## 🔍 How It Works

1. **User fills signup form** → Clicks "Create Account"
2. **Flutter app calls API** → `POST /api/auth/register`
3. **Backend validates data** → Checks all fields
4. **Password is hashed** → Stored securely
5. **Data saved to MongoDB** → `medical_app.users` collection
6. **Success response** → User navigated to dashboard

## 📱 Features Added

- ✅ Loading indicator while signing up
- ✅ Error handling with user-friendly messages
- ✅ Success confirmation
- ✅ Automatic navigation to dashboard
- ✅ Data validation before API call

## 🐛 Troubleshooting

### "Network error" or Connection Failed

1. **Check backend is running:**
   ```bash
   # In backend folder
   node server.js
   ```

2. **Verify API URL:**
   - Android Emulator: `http://10.0.2.2:5000/api`
   - Physical Device: Use your computer's IP address
   - Make sure port 5000 is not blocked by firewall

3. **Test backend directly:**
   - Open browser: `http://localhost:5000/api/health`
   - Should return: `{"status":"OK","message":"Medical App API is running"}`

### "User already exists"

- The email is already registered
- Try a different email address

### Data Not Saving

1. Check backend console for errors
2. Verify MongoDB connection in backend
3. Check MongoDB Atlas Network Access settings

## ✅ Success Indicators

You'll know it's working when:

1. ✅ Signup button shows loading spinner
2. ✅ Green success message appears
3. ✅ Navigates to dashboard
4. ✅ User appears in MongoDB Atlas `medical_app.users` collection
5. ✅ Backend console shows: `✅ User saved successfully: email@example.com`

## 📝 Next Steps

After signup works, you can also:
- Update login to use API (already done!)
- Connect other screens (doctors, appointments, pharmacy) to backend
- Add token storage for persistent login








