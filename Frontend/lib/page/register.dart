import 'dart:convert';
import 'package:flutter/material.dart';
import 'package:flutter_application_mcc/page/login.dart';
import 'package:http/http.dart' as http;

void main() {
  runApp(Signinpage());
}

class Signinpage extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      home: RegisterPage(),
      theme: ThemeData.dark().copyWith(
        primaryColor: Color(0xFF9B59B6),
        scaffoldBackgroundColor: Color(0xFF181818),
      ),
    );
  }
}

class RegisterPage extends StatefulWidget {
  @override
  _RegisterPageState createState() => _RegisterPageState();
}

class _RegisterPageState extends State<RegisterPage> {
  final TextEditingController _usernameController = TextEditingController();
  final TextEditingController _emailController = TextEditingController();
  final TextEditingController _passwordController = TextEditingController();
  // final TextEditingController _confirmPasswordController =
  //     TextEditingController();

  // Fungsi untuk mengirimkan data ke server
  Future<void> _registerUser() async {
    // Validasi bahwa password dan konfirmasi password cocok
    // if (_passwordController.text != _confirmPasswordController.text) {
    //   ScaffoldMessenger.of(context).showSnackBar(SnackBar(
    //     content: Text("Password dan konfirmasi password tidak cocok"),
    //   ));
    //   return;
    // }

    // Kirim data ke server menggunakan HTTP POST
    final response = await http.post(
      Uri.parse('http://10.0.2.2:3000/users/register'),
      headers: {'Content-Type': 'application/json'},
      body: json.encode({
        'fullname': _usernameController
            .text, // Fullname sebagai username (jika diperlukan)
        'username': _usernameController.text,
        'email': _emailController.text,
        'password': _passwordController.text,
        'role': 'user', // Ganti sesuai kebutuhan
      }),
    );

    // Tangani respon dari server
    if (response.statusCode == 200) {
      // Jika berhasil, tampilkan pesan sukses
      ScaffoldMessenger.of(context).showSnackBar(SnackBar(
        content: Text("Registrasi berhasil!"),
      ));
      // Lakukan navigasi ke halaman login
      Navigator.pushReplacement(
        context,
        MaterialPageRoute(
            builder: (context) => Login()), // Navigasi ke halaman login
      );
    } else {
      // Jika gagal, tampilkan pesan error
      ScaffoldMessenger.of(context).showSnackBar(SnackBar(
        content: Text("Terjadi kesalahan, coba lagi!"),
      ));
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        leading: IconButton(
          icon: Icon(Icons.arrow_back, color: Colors.white),
          onPressed: () {
            // Navigasi kembali ke halaman login
            Navigator.pushReplacement(
                context, MaterialPageRoute(builder: (context) => Login()));
          },
        ),
      ),
      body: GestureDetector(
        onTap: () {
          // Prevent keyboard from closing when tapping anywhere on the screen
          FocusScope.of(context).requestFocus(FocusNode());
        },
        child: Center(
          child: Padding(
            padding: const EdgeInsets.all(16.0),
            child: Container(
              width: double.infinity,
              padding: const EdgeInsets.all(24.0),
              decoration: BoxDecoration(
                color: Color(0xFF222222),
                borderRadius: BorderRadius.circular(16),
                boxShadow: [
                  BoxShadow(
                    color: Colors.black26,
                    offset: Offset(0, 4),
                    blurRadius: 6,
                  ),
                ],
              ),
              child: Column(
                mainAxisSize: MainAxisSize.min,
                children: [
                  Text(
                    'FILM.in',
                    style: TextStyle(
                      fontSize: 32,
                      color: Color(0xFF9B59B6),
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                  SizedBox(height: 30),
                  TextField(
                    controller: _usernameController,
                    style: TextStyle(color: Colors.white),
                    decoration: InputDecoration(
                      hintText: 'Username',
                      hintStyle: TextStyle(color: Colors.white60),
                      filled: true,
                      fillColor: Color(0xFF333333),
                      border: OutlineInputBorder(
                        borderRadius: BorderRadius.circular(8),
                        borderSide: BorderSide.none,
                      ),
                    ),
                  ),
                  SizedBox(height: 16),
                  TextField(
                    controller: _emailController,
                    style: TextStyle(color: Colors.white),
                    decoration: InputDecoration(
                      hintText: 'Email',
                      hintStyle: TextStyle(color: Colors.white60),
                      filled: true,
                      fillColor: Color(0xFF333333),
                      border: OutlineInputBorder(
                        borderRadius: BorderRadius.circular(8),
                        borderSide: BorderSide.none,
                      ),
                    ),
                  ),
                  SizedBox(height: 16),
                  TextField(
                    controller: _passwordController,
                    obscureText: true,
                    style: TextStyle(color: Colors.white),
                    decoration: InputDecoration(
                      hintText: 'Password',
                      hintStyle: TextStyle(color: Colors.white60),
                      filled: true,
                      fillColor: Color(0xFF333333),
                      border: OutlineInputBorder(
                        borderRadius: BorderRadius.circular(8),
                        borderSide: BorderSide.none,
                      ),
                    ),
                  ),
                  SizedBox(height: 16),
                  ElevatedButton(
                    onPressed: _registerUser, // Panggil fungsi untuk register
                    style: ElevatedButton.styleFrom(
                      backgroundColor: Color(0xFF9B59B6),
                      padding: EdgeInsets.symmetric(vertical: 16),
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(8),
                      ),
                      minimumSize: Size(double.infinity, 50),
                    ),
                    child: Text(
                      'Register',
                      style: TextStyle(fontSize: 18, color: Colors.white),
                    ),
                  ),
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }
}

//12