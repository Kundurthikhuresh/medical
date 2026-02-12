const express = require('express');
const { body, validationResult } = require('express-validator');
const mongoose = require('mongoose');
const Doctor = require('../models/Doctor');
const Appointment = require('../models/Appointment');
const auth = require('../middleware/auth');

const router = express.Router();

// @route   GET /api/doctors
// @desc    Get all doctors
// @access  Public
router.get('/', async (req, res) => {
  try {
    const { specialty, search } = req.query;
    let query = {};

    if (specialty) {
      query.specialty = new RegExp(specialty, 'i');
    }

    if (search) {
      query.$or = [
        { name: new RegExp(search, 'i') },
        { specialty: new RegExp(search, 'i') }
      ];
    }

    const doctors = await Doctor.find(query).sort({ rating: -1 });
    res.json(doctors);
  } catch (error) {
    console.error('Get doctors error:', error);
    res.status(500).json({ message: 'Server error', error: error.message });
  }
});

// @route   GET /api/doctors/:id
// @desc    Get doctor by ID
// @access  Public
router.get('/:id', async (req, res) => {
  try {
    const doctor = await Doctor.findById(req.params.id);
    if (!doctor) {
      return res.status(404).json({ message: 'Doctor not found' });
    }
    res.json(doctor);
  } catch (error) {
    console.error('Get doctor error:', error);
    res.status(500).json({ message: 'Server error', error: error.message });
  }
});

// @route   GET /api/doctors/:id/availability
// @desc    Get doctor availability for a specific date
// @access  Public
router.get('/:id/availability', async (req, res) => {
  try {
    const { date } = req.query;
    if (!date) {
      return res.status(400).json({ message: 'Date is required' });
    }

    // Try to find doctor by ID first, then by name
    let doctor;
    if (mongoose.Types.ObjectId.isValid(req.params.id)) {
      doctor = await Doctor.findById(req.params.id);
    } else {
      doctor = await Doctor.findOne({ name: req.params.id });
    }
    
    if (!doctor) {
      return res.status(404).json({ message: 'Doctor not found' });
    }

    // Use the doctor's _id for appointment lookup
    const actualDoctorId = doctor._id.toString();

    // Generate time slots (9 AM to 5 PM, 30-minute intervals)
    const timeSlots = [];
    for (let hour = 9; hour < 17; hour++) {
      for (let minute = 0; minute < 60; minute += 30) {
        const timeString = `${hour.toString().padStart(2, '0')}:${minute.toString().padStart(2, '0')}`;
        timeSlots.push(timeString);
      }
    }

    // Get booked appointments for this doctor on this date
    const selectedDate = new Date(date);
    selectedDate.setHours(0, 0, 0, 0);
    const nextDay = new Date(selectedDate);
    nextDay.setDate(nextDay.getDate() + 1);

    const bookedAppointments = await Appointment.find({
      doctorId: actualDoctorId,
      date: {
        $gte: selectedDate,
        $lt: nextDay
      },
      status: { $in: ['pending', 'confirmed'] }
    });

    const bookedTimes = bookedAppointments.map(apt => apt.time);

    // Mark slots as available or booked
    const availability = timeSlots.map(time => ({
      time,
      available: !bookedTimes.includes(time)
    }));

    res.json({
      doctorId: actualDoctorId,
      date: date,
      availability
    });
  } catch (error) {
    console.error('Get availability error:', error);
    res.status(500).json({ message: 'Server error', error: error.message });
  }
});

// @route   POST /api/doctors
// @desc    Create a new doctor
// @access  Private (Admin only - you can add admin check later)
router.post('/', [
  auth,
  body('name').trim().notEmpty().withMessage('Name is required'),
  body('specialty').trim().notEmpty().withMessage('Specialty is required'),
  body('experience').trim().notEmpty().withMessage('Experience is required'),
  body('description').trim().notEmpty().withMessage('Description is required')
], async (req, res) => {
  try {
    const errors = validationResult(req);
    if (!errors.isEmpty()) {
      return res.status(400).json({ errors: errors.array() });
    }

    const doctor = new Doctor(req.body);
    await doctor.save();
    res.status(201).json({ message: 'Doctor created successfully', doctor });
  } catch (error) {
    console.error('Create doctor error:', error);
    res.status(500).json({ message: 'Server error', error: error.message });
  }
});

module.exports = router;




