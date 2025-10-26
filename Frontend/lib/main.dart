// ignore_for_file: unused_import

import 'package:flutter/material.dart';
import 'package:flutter_application_mcc/page/DetailPage.dart';
import 'package:flutter_application_mcc/page/HomeScreen.dart';
import 'package:flutter_application_mcc/page/KeranjangScreen.dart';

import 'package:flutter_application_mcc/page/ProfileScreen.dart';
import 'package:flutter_application_mcc/page/login.dart';
// import 'package:flutter_application_mcc/page/cartcoba.dart';
import 'package:flutter_application_mcc/widgets/NavBAr.dart';
import 'package:flutter_application_mcc/page/Cart.dart';


void main() {
  runApp(MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      theme: ThemeData(
        scaffoldBackgroundColor: const Color(0xFF111111),
        textTheme: const TextTheme(
          bodyLarge: TextStyle(color: Colors.white),
          bodyMedium: TextStyle(color: Colors.white),
        ),
      ),
      home: ProfileScreen() // Mengubah home menjadi MainPage
    );
  }
}

class MainPage extends StatefulWidget {
  const MainPage({super.key});

  @override
  _MainPageState createState() => _MainPageState();
}

class _MainPageState extends State<MainPage> {
  int _selectedIndex = 0;

  static const List<Widget> _widgetOptions = <Widget>[
    HomeScreen(),
    Keranjangscreen(),
    ProfileScreen(),
  ];

  void _onItemTapped(int index) {
    setState(() {
      _selectedIndex = index;
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Center(
        child: _widgetOptions.elementAt(_selectedIndex),
      ),
      bottomNavigationBar: Navbar(
        selectedIndex: _selectedIndex,
        onItemTapped: _onItemTapped,
      ),
    );
  }

  static Login() {}
}
