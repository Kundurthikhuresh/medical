const mongoose = require('mongoose');

const doctorSchema = new mongoose.Schema({
  name: {
    type: String,
    required: true,
    trim: true
  },
  specialty: {
    type: String,
    required: true,
    trim: true
  },
  rating: {
    type: Number,
    default: 0,
    min: 0,
    max: 5
  },
  experience: {
    type: String,
    required: true
  },
  description: {
    type: String,
    required: true
  },
  education: {
    type: String,
    default: 'MD, MBBS'
  },
  location: {
    type: String,
    default: 'City Medical Center'
  },
  availability: {
    type: String,
    default: 'Mon-Fri, 9am-5pm'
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

module.exports = mongoose.model('Doctor', doctorSchema);








