import 'package:flutter/material.dart';
import 'dart:async';

class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

  @override
  _HomeScreenState createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  late ScrollController _scrollController;
  late Timer _timer;
  int _currentIndex = 0;
  double _imageWidth = 250; // Lebar gambar bisa diatur di sini
  double _imageHeight = 180; // Tinggi gambar bisa diatur di sini

  final List<Map<String, dynamic>> _products = [
    {
      "image": "assets/image/download.png",
      "title": "Product 1",
      "price": "\$100",
      "rating": 4.5,
    },
    {
      "image": "assets/image/Jumanji.png",
      "title": "Product 2",
      "price": "\$200",
      "rating": 4.0,
    },
    {
      "image": "assets/image/Tha.png",
      "title": "Product 3",
      "price": "\$150",
      "rating": 4.8,
    },
  ];

  @override
  void initState() {
    super.initState();
    _scrollController = ScrollController(initialScrollOffset: 215.0);
    _startAutoSlide();
  }

  void _startAutoSlide() {
    _timer = Timer.periodic(const Duration(seconds: 3), (timer) {
      setState(() {
        _currentIndex++;
      });

      _scrollController
          .animateTo(
        _currentIndex * 215.0, // Lebar kontainer + jarak
        duration: const Duration(milliseconds: 500),
        curve: Curves.easeInOut,
      )
          .then((_) {
        if (_currentIndex == _products.length + 1) {
          setState(() {
            _currentIndex = 1;
          });
          _scrollController.jumpTo(215.0);
        }
      });
    });
  }

  @override
  void dispose() {
    _timer.cancel();
    _scrollController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        backgroundColor: const Color(0xFF111111),
        title: const Text(
          'Trending',
          style: TextStyle(
            color: Colors.white,
            fontSize: 20,
            fontWeight: FontWeight.normal,
          ),
        ),
      ),
      body: SingleChildScrollView(
        controller: _scrollController,
        scrollDirection: Axis.horizontal,
        child: Padding(
          padding: const EdgeInsets.symmetric(horizontal: 16.0),
          child: Row(
            children: [
              _buildBox(_products[_products.length - 1]), // Duplikasi terakhir
              for (int i = 0; i < _products.length; i++)
                _buildBox(_products[i]),
              _buildBox(_products[0]), // Duplikasi pertama
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildBox(Map<String, dynamic> product) {
    return Padding(
      padding: const EdgeInsets.only(right: 15.0),
      child: GestureDetector(
        onTap: () {
          // Tindakan ketika box diklik
          showDialog(
            context: context,
            builder: (context) {
              return AlertDialog(
                title: Text("Product Selected"),
                content: Text("You selected ${product['title']}"),
                actions: [
                  TextButton(
                    onPressed: () {
                      Navigator.of(context).pop();
                    },
                    child: const Text("OK"),
                  ),
                ],
              );
            },
          );
        },
        child: Container(
          width: 200,
          height: 295,
          decoration: BoxDecoration(
            color: Colors.pink,
            borderRadius: BorderRadius.circular(16),
            boxShadow: [
              BoxShadow(
                color: Colors.black.withOpacity(0.1),
                blurRadius: 6,
                offset: const Offset(0, 3),
              ),
            ],
          ),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              // Gambar produk dengan ukuran dinamis
              ClipRRect(
                borderRadius:
                    const BorderRadius.vertical(top: Radius.circular(16)),
                child: Image.asset(
                  product['image'],
                  width: _imageWidth, // Menggunakan variabel lebar
                  height: _imageHeight, // Menggunakan variabel tinggi
                  fit: BoxFit.cover,
                ),
              ),
              Padding(
                padding: const EdgeInsets.all(12.0),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      product['title'],
                      style: const TextStyle(
                        fontSize: 16,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                    const SizedBox(height: 6),
                    Text(
                      product['price'],
                      style: const TextStyle(
                        fontSize: 14,
                        color: Colors.green,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                    const SizedBox(height: 6),
                    Row(
                      children: List.generate(
                        5,
                        (index) => Icon(
                          index < product['rating']
                              ? Icons.star
                              : Icons.star_border,
                          color: Colors.amber,
                          size: 16,
                        ),
                      ),
                    ),
                  ],
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
