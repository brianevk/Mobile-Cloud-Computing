import 'dart:async';

import 'package:flutter/material.dart';
import 'package:flutter_application_mcc/dataPort/video_tape_service.dart';
import 'package:flutter_application_mcc/model/VideoTape.dart';
// ignore: unused_import
import '../widgets/Product_Box.dart';


class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

  @override
  _HomeScreenState createState() => _HomeScreenState();  
}

class _HomeScreenState extends State<HomeScreen> {
  late ScrollController _trendingScrollController;
  late ScrollController _productScrollController;
  late Timer _trendingTimer;
  int _trendingIndex = 0;


  late bool _doneFetchData = false;

  void changeFetchStatus(){
    setState(() {
      _doneFetchData = true;
    });
  }

  void fetchDataFromBackend(){
    final response = fetchVideoTapes();
    response.then((List<VideoTape> result) {
      // Lakukan sesuatu dengan hasilnya
      print(result);
      List<Map<String,dynamic>> res = result.map((VideoTape tape){
        return tape.toMap();
      }).toList();
      _trendingProducts = res;
      // Misalnya, memperbarui UI atau melakukan logika lainnya
    }).catchError((e) {
      print("Error: $e");
      // Menangani error jika fetchVideoTapes() gagal
    });
  }
 
  
  // Data untuk Trending
   late  List<Map<String, dynamic>> _trendingProducts = [
    {
      "image": "assets/image/download.png",
      "title": "Trending Product 1",
      "price": "\$100",
      "rating": 4.5,
    },
    {
      "image": "assets/image/Jumanji.png",
      "title": "Trending Product 2",
      "price": "\$200",
      "rating": 4.0,
    },
    {
      "image": "assets/image/Tha.png",
      "title": "Trending Product 3",
      "price": "\$150",
      "rating": 4.8,
    },
  ];

  // Data untuk Produk
  final List<Map<String, dynamic>> _productItems = [
    {
      "image": "assets/image/Item1.png",
      "title": "Product A",
      "price": "\$120",
      "rating": 4.3,
    },
    {
      "image": "assets/image/Item2.png",
      "title": "Product B",
      "price": "\$250",
      "rating": 4.7,
    },
    {
      "image": "assets/image/Item3.png",
      "title": "Product C",
      "price": "\$180",
      "rating": 4.6,
    },
  ];

  @override
  void initState() {
    super.initState();
    _trendingScrollController = ScrollController(initialScrollOffset: 215.0);
    _productScrollController = ScrollController(initialScrollOffset: 215.0);
    _startTrendingAutoSlide();
    fetchDataFromBackend();
  }

  void _startTrendingAutoSlide() {
    _trendingTimer = Timer.periodic(const Duration(seconds: 3), (timer) {
      setState(() {
        _trendingIndex++;
      });

      _trendingScrollController
          .animateTo(
        _trendingIndex * 215.0,
        duration: const Duration(milliseconds: 500),
        curve: Curves.easeInOut,
      )
          .then((_) {
        if (_trendingIndex == _trendingProducts.length + 1) {
          setState(() {
            _trendingIndex = 1;
          });
          _trendingScrollController.jumpTo(215.0);
        }
      });
    });
  }

  @override
  void dispose() {
    _trendingTimer.cancel();
    _trendingScrollController.dispose();
    _productScrollController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        backgroundColor: const Color(0xFF111111),
        title: const Text(
          'Home',
          style: TextStyle(
            color: Colors.white,
            fontSize: 20,
            fontWeight: FontWeight.normal,
          ),
        ),
      ),
      body: SingleChildScrollView(
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // Trending Section
            const Padding(
              padding: EdgeInsets.all(8.0),
              child: Text(
                'Trending',
                style: TextStyle(
                  fontSize: 18,
                  fontWeight: FontWeight.bold,
                  color: Colors.black,
                ),
              ),
            ),
            SingleChildScrollView(
              controller: _trendingScrollController,
              scrollDirection: Axis.horizontal,
              child: Padding(
                padding: const EdgeInsets.symmetric(horizontal: 16.0),
                child: Row(
                  children: [
                    ProductBox(
                        product:
                            _trendingProducts[_trendingProducts.length - 1]),
                    for (int i = 0; i < _trendingProducts.length; i++)
                      ProductBox(product: _trendingProducts[i]),
                    ProductBox(product: _trendingProducts[0]),
                  ],
                ),
              ),
            ),
            // Produk Section
            const Padding(
              padding: EdgeInsets.all(8.0),
              child: Text(
                'Produk',
                style: TextStyle(
                  fontSize: 18,
                  fontWeight: FontWeight.bold,
                  color: Colors.black,
                ),
              ),
            ),
            SingleChildScrollView(
              controller: _productScrollController,
              scrollDirection: Axis.horizontal,
              child: Padding(
                padding: const EdgeInsets.symmetric(horizontal: 16.0),
                child: Row(
                  children: [
                    ProductBox(
                        product: _productItems[_productItems.length - 1]),
                    for (int i = 0; i < _productItems.length; i++)
                      ProductBox(product: _productItems[i]),
                    ProductBox(product: _productItems[0]),
                  ],
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
