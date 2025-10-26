import 'package:flutter/material.dart';

void main() {
  runApp(MyApp());
}

class MyApp extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      home: Admin(),
    );
  }
}

class Admin extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text("Home Page with GIF"),
      ),
      body: Container(
        color: Colors.black, // Ganti dengan warna yang Anda inginkan
        child: Center(
          child: Image.asset('assets/aceng.gif'),
        ),
      ),
    );
  }
}
