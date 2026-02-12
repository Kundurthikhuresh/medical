# MongoDB Atlas Connection Setup

## Your MongoDB Atlas Connection String

**Base Connection String:**
```
mongodb+srv://abcd:abcd@cluster0.n8o6t9x.mongodb.net/?appName=Cluster0
```

**Complete Connection String (with database name):**
```
mongodb+srv://abcd:abcd@cluster0.n8o6t9x.mongodb.net/medical_app?appName=Cluster0
```

## Setup Steps

### 1. Create `.env` file in the `backend` folder:

**⚠️ Important:** Add the database name `medical_app` to your connection string!

```env
PORT=5000
MONGODB_URI=mongodb+srv://abcd:abcd@cluster0.n8o6t9x.mongodb.net/medical_app?appName=Cluster0
JWT_SECRET=your_super_secret_jwt_key_change_this_in_production
NODE_ENV=development
```

**Note:** The difference is adding `/medical_app` before the `?` in the connection string:
- Your current: `mongodb+srv://abcd:abcd@cluster0.n8o6t9x.mongodb.net/?appName=Cluster0`
- Should be: `mongodb+srv://abcd:abcd@cluster0.n8o6t9x.mongodb.net/medical_app?appName=Cluster0`

### 2. Configure Network Access in MongoDB Atlas

1. Go to [MongoDB Atlas Dashboard](https://cloud.mongodb.com/)
2. Select your cluster
3. Click on **"Network Access"** in the left sidebar
4. Click **"Add IP Address"**
5. For development, you can:
   - Add your current IP address
   - Or use `0.0.0.0/0` to allow all IPs (⚠️ Only for development)
6. Click **"Confirm"**

### 3. Verify Database User

Make sure the database user `abcd` with password `abcd` exists:
1. Go to **"Database Access"** in MongoDB Atlas
2. Verify user `abcd` exists
3. Ensure it has read/write permissions

### 4. Test Connection

After setting up `.env` and network access, run:

```bash
npm start
```

You should see:
```
✅ Connected to MongoDB
🚀 Server running on port 5000
```

## Troubleshooting

### Connection Error?
- Check Network Access settings in MongoDB Atlas
- Verify username and password are correct
- Make sure the cluster is running (not paused)

### Authentication Failed?
- Verify the database user credentials
- Check if the user has proper permissions

### Timeout Error?
- Check your internet connection
- Verify the cluster is not paused
- Check firewall settings

