const express = require('express');
const { body, validationResult } = require('express-validator');
const mongoose = require('mongoose');
const Appointment = require('../models/Appointment');
const Doctor = require('../models/Doctor');
const auth = require('../middleware/auth');

const router = express.Router();

// @route   GET /api/appointments
// @desc    Get user's appointments
// @access  Private
router.get('/', auth, async (req, res) => {
  try {
    const appointments = await Appointment.find({ userId: req.userId })
      .populate('doctorId', 'name specialty')
      .sort({ date: -1 });
    res.json(appointments);
  } catch (error) {
    console.error('Get appointments error:', error);
    res.status(500).json({ message: 'Server error', error: error.message });
  }
});

// @route   POST /api/appointments
// @desc    Book a new appointment
// @access  Private
router.post('/', [
  auth,
  body('doctorId').notEmpty().withMessage('Doctor ID is required'),
  body('date').notEmpty().withMessage('Date is required'),
  body('time').trim().notEmpty().withMessage('Time is required')
], async (req, res) => {
  try {
    const errors = validationResult(req);
    if (!errors.isEmpty()) {
      return res.status(400).json({ errors: errors.array() });
    }

    const { doctorId, date, time, notes, reminderEnabled } = req.body;

    // Check if doctor exists - try by ID first, then by name
    let doctor;
    if (mongoose.Types.ObjectId.isValid(doctorId)) {
      doctor = await Doctor.findById(doctorId);
    } else {
      // If not a valid ObjectId, try to find by name
      doctor = await Doctor.findOne({ name: doctorId });
    }
    
    if (!doctor) {
      return res.status(404).json({ message: 'Doctor not found' });
    }

    // Use the doctor's _id for conflict check and appointment creation
    const actualDoctorId = doctor._id.toString();

    // Check for conflicting appointments
    const conflictingAppointment = await Appointment.findOne({
      doctorId: actualDoctorId,
      date: new Date(date),
      time,
      status: { $in: ['pending', 'confirmed'] }
    });

    if (conflictingAppointment) {
      return res.status(400).json({ message: 'This time slot is already booked' });
    }

    const appointment = new Appointment({
      userId: req.userId,
      doctorId: actualDoctorId,
      doctorName: doctor.name,
      date: new Date(date),
      time,
      notes: notes || '',
      reminderEnabled: reminderEnabled !== undefined ? reminderEnabled : true,
      status: 'pending'
    });

    await appointment.save();
    await appointment.populate('doctorId', 'name specialty');

    res.status(201).json({
      message: 'Appointment booked successfully',
      appointment
    });
  } catch (error) {
    console.error('Book appointment error:', error);
    res.status(500).json({ message: 'Server error', error: error.message });
  }
});

// @route   PUT /api/appointments/:id
// @desc    Update appointment
// @access  Private
router.put('/:id', auth, async (req, res) => {
  try {
    const { date, time, notes, reminderEnabled, status } = req.body;
    const updateData = {};

    if (date) updateData.date = new Date(date);
    if (time) updateData.time = time;
    if (notes !== undefined) updateData.notes = notes;
    if (reminderEnabled !== undefined) updateData.reminderEnabled = reminderEnabled;
    if (status) updateData.status = status;

    const appointment = await Appointment.findOneAndUpdate(
      { _id: req.params.id, userId: req.userId },
      { $set: updateData },
      { new: true, runValidators: true }
    ).populate('doctorId', 'name specialty');

    if (!appointment) {
      return res.status(404).json({ message: 'Appointment not found' });
    }

    res.json({
      message: 'Appointment updated successfully',
      appointment
    });
  } catch (error) {
    console.error('Update appointment error:', error);
    res.status(500).json({ message: 'Server error', error: error.message });
  }
});

// @route   DELETE /api/appointments/:id
// @desc    Cancel appointment
// @access  Private
router.delete('/:id', auth, async (req, res) => {
  try {
    const appointment = await Appointment.findOneAndUpdate(
      { _id: req.params.id, userId: req.userId },
      { $set: { status: 'cancelled' } },
      { new: true }
    );

    if (!appointment) {
      return res.status(404).json({ message: 'Appointment not found' });
    }

    res.json({ message: 'Appointment cancelled successfully' });
  } catch (error) {
    console.error('Cancel appointment error:', error);
    res.status(500).json({ message: 'Server error', error: error.message });
  }
});

module.exports = router;





