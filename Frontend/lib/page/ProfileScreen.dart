import 'package:flutter/material.dart';

class ProfileScreen extends StatelessWidget {
  const ProfileScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        backgroundColor: const Color(0xFF111111),
        title: const Text(
          'Profil',
          style: TextStyle(
            color: Colors.white,
            fontSize: 20,
            fontWeight: FontWeight.bold,
          ),
        ),
        centerTitle: true,
      ),
      body: Column(
        mainAxisAlignment: MainAxisAlignment.start,
        crossAxisAlignment: CrossAxisAlignment.center,
        children: [
          const SizedBox(height: 20),
          const CircleAvatar(
            radius: 50,
            backgroundImage: AssetImage('assets/image/Vespa.jpg'),
          ),
          const SizedBox(height: 15),
          const Text(
            'Simon Kunyuk',
            style: TextStyle(
              fontSize: 18,
              fontWeight: FontWeight.bold,
              color: Colors.white, // Menambahkan warna putih
            ),
          ),
          const SizedBox(height: 5),
          const Text(
            'Goreng2341@gmail.com',
            style: TextStyle(
              fontSize: 16,
              color: Colors.white, // Menambahkan warna putih
            ),
          ),
          const SizedBox(height: 30),
          ListTile(
            leading: const Icon(Icons.edit, color: Colors.purple),
            title: const Text(
              'Edit Profile',
              style: TextStyle(color: Colors.white), // Menambahkan warna putih
            ),
            onTap: () {
              // Tambahkan aksi untuk Edit Profile
              ScaffoldMessenger.of(context).showSnackBar(const SnackBar(
                content: Text('Edit Profile Clicked!'),
                duration: Duration(seconds: 1),
                backgroundColor: Colors.blue,
              ));
            },
          ),
          ListTile(
            leading: const Icon(Icons.store, color: Colors.purple),
            title: const Text(
              'Mulai Jualan',
              style: TextStyle(color: Colors.white), // Menambahkan warna putih
            ),
            onTap: () {
              // Tambahkan aksi untuk Mulai Jualan
              ScaffoldMessenger.of(context).showSnackBar(
                const SnackBar(
                  content: Text('Mulai Jualan Clicked!'),
                  duration: Duration(seconds: 1),
                ),
              );
            },
          ),
          ListTile(
            leading: const Icon(Icons.info, color: Colors.purple),
            title: const Text(
              'Information',
              style: TextStyle(color: Colors.white), // Menambahkan warna putih
            ),
            onTap: () {
              // Tambahkan aksi untuk Information
              ScaffoldMessenger.of(context).showSnackBar(
                const SnackBar(
                  content: Text('Information Clicked!'),
                  duration: Duration(seconds: 1),
                ),
              );
            },
          ),
          ListTile(
            leading: const Icon(Icons.logout, color: Colors.purple),
            title: const Text(
              'Logout',
              style: TextStyle(color: Colors.white), // Menambahkan warna putih
            ),
            onTap: () {
              // Tambahkan aksi untuk Logout
              ScaffoldMessenger.of(context).showSnackBar(
                const SnackBar(
                  content: Text('Logout Clicked!'),
                  duration: Duration(seconds: 1),
                ),
              );
            },
          ),
        ],
      ),
    );
  }
}
