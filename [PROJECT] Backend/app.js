var createError = require("http-errors");
var express = require("express");
var path = require("path");
var cookieParser = require("cookie-parser");
var logger = require("morgan");
var productRoutes = require('./routes/product');
var userRoutes = require('./routes/users')
// var indexRouter = require("./routes/index");
var usersRouter = require("./routes/users");
// var testRouter = require("./routes/testaja");

var app = express();

app.use(logger('dev'));
app.use(express.json());
app.use(express.urlencoded({ extended: false }));
app.use(cookieParser());
app.use(express.static(path.join(__dirname, 'public')));

app.use('/products', productRoutes); // Route untuk produk
app.use('/users', userRoutes); // Route untuk pengguna (jika ada)
// app.use("/testaja", testRouter);

app.set("views", path.join(__dirname, "views"));    
app.set("view engine", "jade");

// app.use("/", indexRouter);
app.use("/users", usersRouter);
// app.use("/testaja", testRouter);
// app.use("/testaja", testRouter);
console.log("test")

module.exports = app;


