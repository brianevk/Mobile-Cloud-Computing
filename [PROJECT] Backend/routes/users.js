var express = require("express");
var router = express.Router();
const mysql2 = require("mysql2");
var jwt = require("jsonwebtoken");
const JWT_SECRET = "your-secret-key";

var db = mysql2.createConnection({
  host: "localhost",
  port: 3306,
  database: "user_registration",
  user: "root",
  password: "",
});

// Register Route
router.post("/register", function (req, res, next) {
  console.log(req.body); // Log the request body to debug

  var { username, email, password, role } = req.body;

  // Check if any of the required fields are missing
  if (!username || !email || !password || !role) {
    return res.status(400).json({
      message: "All fields are required: username, email, password, role",
    });
  }

  db.query(
    "INSERT INTO users (username, email, password, role) VALUES (?, ?, ?, ?)",
    [username, email, password, role],
    function (err, results) {
      if (err) {
        return res
          .status(500)
          .json({ message: "Error inserting user", error: err });
      }

      return res.status(200).json({
        message: "User registered successfully",
        user: {
          id: results.insertId,
          username: username,
          email: email,
          role: role,
        },
      });
    }
  );
});

// Login Route
router.post("/login", function (req, res, next) {
  const { username, password } = req.body;

  db.query(
    "SELECT * FROM users WHERE username = ?",
    [username],
    function (err, results) {
      if (err) {
        return res
          .status(500)
          .json({ message: "Error fetching user", error: err });
      }

      if (results.length === 0) {
        return res.status(404).json({ message: "User not found" });
      }

      const user = results[0];

      // Compare the password (assuming you store the password as plain text)
      // In a real-world scenario, you should hash and compare the password securely
      if (user.password !== password) {
        return res.status(401).json({ message: "Invalid credentials" });
      }

      // Generate a token if login is successful
      const token = jwt.sign(
        {
          id: user.id,
          username: user.username,
          role: user.role,
        },
        JWT_SECRET,
        { expiresIn: "1h" }
      );

      return res.status(200).json({
        message: "Login successful",
        token: token,
      });
    }
  );
});

module.exports = router;