var jwt = require("jsonwebtoken");
const { token } = require("morgan");

auth = (req, res, next) => {
  token = req.headers["autorization"];
  console.log(token);
};

module.exports = auth;