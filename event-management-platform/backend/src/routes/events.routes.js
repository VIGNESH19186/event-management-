const express = require('express');
const router = express.Router();

router.get('/', (req, res) => {
  res.json({ message: 'Get all events' });
});

router.get('/:id', (req, res) => {
  res.json({ message: 'Get event by ID' });
});

router.post('/', (req, res) => {
  res.json({ message: 'Create event' });
});

router.put('/:id', (req, res) => {
  res.json({ message: 'Update event' });
});

router.delete('/:id', (req, res) => {
  res.json({ message: 'Delete event' });
});

module.exports = router;
