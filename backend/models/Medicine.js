const mongoose = require('mongoose');

const medicineSchema = new mongoose.Schema({
  name: {
    type: String,
    required: true,
    trim: true
  },
  price: {
    type: Number,
    required: true,
    min: 0
  },
  category: {
    type: String,
    required: true,
    enum: ['Pain Relief', 'Antibiotics', 'Vitamins', 'Cold & Cough', 'Other']
  },
  description: {
    type: String,
    default: ''
  },
  stock: {
    type: Number,
    default: 0,
    min: 0
  },
  imageUrl: {
    type: String,
    default: ''
  },
  color: {
    type: String,
    default: '#2196F3'
  }
}, {
  timestamps: true
});

module.exports = mongoose.model('Medicine', medicineSchema);








