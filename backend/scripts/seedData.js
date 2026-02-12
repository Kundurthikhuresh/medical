const mongoose = require('mongoose');
const Doctor = require('../models/Doctor');
const Medicine = require('../models/Medicine');
require('dotenv').config();

const MONGODB_URI = process.env.MONGODB_URI || 'mongodb://localhost:27017/medical_app';

const doctors = [
  {
    name: 'Dr. Smith',
    specialty: 'Cardiologist',
    rating: 4.9,
    experience: '15 years',
    description: 'Dr. Smith is a senior cardiologist specializing in heart diseases and preventive care.',
    education: 'MD, MBBS',
    location: 'City Medical Center',
    availability: 'Mon-Fri, 9am-5pm',
    color: '#F44336'
  },
  {
    name: 'Dr. Lisa',
    specialty: 'Dermatologist',
    rating: 4.7,
    experience: '12 years',
    description: 'Dr. Lisa treats skin, hair, and nail disorders using advanced dermatology techniques.',
    education: 'MD, MBBS',
    location: 'City Medical Center',
    availability: 'Mon-Fri, 9am-5pm',
    color: '#4CAF50'
  },
  {
    name: 'Dr. Kumar',
    specialty: 'Neurologist',
    rating: 4.8,
    experience: '18 years',
    description: 'Dr. Kumar is an expert in neurological disorders related to brain and nerves.',
    education: 'MD, MBBS',
    location: 'City Medical Center',
    availability: 'Mon-Fri, 9am-5pm',
    color: '#9C27B0'
  },
  {
    name: 'Dr. John',
    specialty: 'Orthopedic',
    rating: 4.6,
    experience: '10 years',
    description: 'Dr. John specializes in bone, joint, and sports injury treatments.',
    education: 'MD, MBBS',
    location: 'City Medical Center',
    availability: 'Mon-Fri, 9am-5pm',
    color: '#FF9800'
  }
];

const medicines = [
  {
    name: 'Paracetamol',
    price: 100,
    category: 'Pain Relief',
    description: 'Effective pain reliever and fever reducer',
    stock: 100,
    color: '#2196F3'
  },
  {
    name: 'Amoxicillin',
    price: 250,
    category: 'Antibiotics',
    description: 'Broad-spectrum antibiotic',
    stock: 50,
    color: '#F44336'
  },
  {
    name: 'Vitamin C',
    price: 150,
    category: 'Vitamins',
    description: 'Essential vitamin for immune system',
    stock: 200,
    color: '#FF9800'
  },
  {
    name: 'Cough Syrup',
    price: 120,
    category: 'Cold & Cough',
    description: 'Relieves cough and cold symptoms',
    stock: 75,
    color: '#9C27B0'
  },
  {
    name: 'Ibuprofen',
    price: 180,
    category: 'Pain Relief',
    description: 'Anti-inflammatory pain reliever',
    stock: 80,
    color: '#FF5722'
  }
];

async function seedData() {
  try {
    await mongoose.connect(MONGODB_URI);
    console.log('✅ Connected to MongoDB');

    // Clear existing data
    await Doctor.deleteMany({});
    await Medicine.deleteMany({});
    console.log('🗑️  Cleared existing data');

    // Insert doctors
    await Doctor.insertMany(doctors);
    console.log(`✅ Inserted ${doctors.length} doctors`);

    // Insert medicines
    await Medicine.insertMany(medicines);
    console.log(`✅ Inserted ${medicines.length} medicines`);

    console.log('🎉 Database seeded successfully!');
    process.exit(0);
  } catch (error) {
    console.error('❌ Error seeding database:', error);
    process.exit(1);
  }
}

seedData();








