const db = require('./db');

const UserRepository = {
  getAllUsers: (callback) => {
    const query = 'SELECT * FROM user';
    db.query(query, callback);
  },

  getUserById: (id, callback) => {
    const query = 'SELECT * FROM user WHERE id = ?';
    db.query(query, [id], callback);
  },

  createUser: (username, password, callback) => {
    const query = 'INSERT INTO user (username, password) VALUES (?, ?)';
    db.query(query, [username, password], callback);
  },

  updateUser: (id, username, password, callback) => {
    const query = 'UPDATE user SET username = ?, password = ? WHERE id = ?';
    db.query(query, [username, password, id], callback);
  },

  deleteUser: (id, callback) => {
    const query = 'DELETE FROM user WHERE id = ?';
    db.query(query, [id], callback);
  }
};

module.exports = UserRepository;
