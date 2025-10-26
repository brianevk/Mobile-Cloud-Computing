import 'dart:convert'; // Untuk json.decode
import 'package:flutter_application_mcc/model/VideoTape.dart';
import 'package:http/http.dart' as http; // Untuk http.get

Future<List<VideoTape>> fetchVideoTapes() async {
  const String baseUrl = "http://localhost:3000/datatape";

  try {
    // Tambahkan await untuk memastikan http.get selesai sebelum melanjutkan
    final response = await http.get(Uri.parse(baseUrl));

    if (response.statusCode == 200) {
      // Parsing respons body
      List<dynamic> data = json.decode(response.body) as List;
      return data.map((json) => VideoTape.fromMap(json)).toList();
    } else {
      // Menangani kasus error HTTP
      throw Exception('Failed to fetch data. Status code: ${response.statusCode}');
    }
  } catch (e) {
    // Menangani kasus kesalahan lain (misalnya, koneksi gagal)
    throw Exception('Failed to fetch data: $e');
  }
}
