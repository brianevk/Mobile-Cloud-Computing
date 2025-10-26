const express = require('express');
const router = express.Router();
const UserRepository = require('../repository/userRepository');

// Get all users
router.get('/', (req, res) => {
  UserRepository.getAllUsers((err, results) => {
    if (err) return res.status(500).send(err.message);
    res.json(results);
  });
});

// Get user by ID
router.get('/:id', (req, res) => {
  UserRepository.getUserById(req.params.id, (err, results) => {
    if (err) return res.status(500).send(err.message);
    res.json(results[0]);
  });
});

// Create a new user
router.post('/', (req, res) => {
  const { username, password } = req.body;
  UserRepository.createUser(username, password, (err, results) => {
    if (err) return res.status(500).send(err.message);
    res.json({ id: results.insertId });
  });
});

// Update a user
router.put('/:id', (req, res) => {
  const { username, password } = req.body;
  UserRepository.updateUser(req.params.id, username, password, (err, results) => {
    if (err) return res.status(500).send(err.message);
    res.json(results);
  });
});

// Delete a user
router.delete('/:id', (req, res) => {
  UserRepository.deleteUser(req.params.id, (err, results) => {
    if (err) return res.status(500).send(err.message);
    res.json(results);
  });
});

module.exports = router;

