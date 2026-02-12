const express = require('express');
const mongoose = require('mongoose');
const cors = require('cors');
require('dotenv').config();

const app = express();

// Middleware
app.use(cors());
app.use(express.json());
app.use(express.urlencoded({ extended: true }));

// Routes
app.use('/api/auth', require('./routes/auth'));
app.use('/api/users', require('./routes/users'));
app.use('/api/doctors', require('./routes/doctors'));
app.use('/api/appointments', require('./routes/appointments'));
app.use('/api/pharmacy', require('./routes/pharmacy'));

// Health check
app.get('/api/health', (req, res) => {
  res.json({ status: 'OK', message: 'Medical App API is running' });
});

// Database connection
const PORT = process.env.PORT || 5000;
const MONGODB_URI = process.env.MONGODB_URI || 'mongodb://localhost:27017/medical_app';

// Log connection details (without password)
const uriForLog = MONGODB_URI.replace(/\/\/[^:]+:[^@]+@/, '//***:***@');
console.log('🔗 Connecting to MongoDB:', uriForLog);

mongoose.connect(MONGODB_URI)
  .then(() => {
    const dbName = mongoose.connection.db.databaseName;
    console.log('✅ Connected to MongoDB');
    console.log(`📊 Database: ${dbName}`);
    app.listen(PORT, () => {
      console.log(`🚀 Server running on port ${PORT}`);
      console.log(`🌐 API Base URL: http://localhost:${PORT}/api`);
    });
  })
  .catch((error) => {
    console.error('❌ MongoDB connection error:', error.message);
    console.error('💡 Make sure:');
    console.error('   1. Your .env file has MONGODB_URI with database name: /medical_app');
    console.error('   2. MongoDB Atlas Network Access allows your IP');
    console.error('   3. Database user credentials are correct');
    process.exit(1);
  });

// Log database operations
mongoose.connection.on('error', (err) => {
  console.error('❌ MongoDB connection error:', err);
});

mongoose.connection.on('disconnected', () => {
  console.warn('⚠️  MongoDB disconnected');
});

