import 'package:flutter/material.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});


  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Movie Details',
      theme: ThemeData(
        primarySwatch: Colors.blue,
      ),
      home: const MovieDetailsPage(),
    );
  }
}

class MovieDetailsPage extends StatelessWidget {
  const MovieDetailsPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text(
          'Movie Details',
          style: TextStyle(
            fontSize: 20,
            fontWeight: FontWeight.bold,
            color: Colors.white,
          ),
        ),
        backgroundColor: const Color(0xFF111111),
        toolbarHeight: 35,
        centerTitle: true,
      ),
      body: Padding(
        padding: const EdgeInsets.all(15),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // Movie Poster or Banner
            Container(
              height: 200,
              decoration: BoxDecoration(
                borderRadius: BorderRadius.circular(8.0),
                image: const DecorationImage(
                  image: AssetImage(
                    "assets/images/Jumanji.png", // Path file lokal
                  ),
                  fit: BoxFit.cover,
                ),
              ),
            ),
            const SizedBox(height: 16.0),

            // Title and Price
            const Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Text(
                  'Lightyear',
                  style: TextStyle(
                    fontSize: 24.0,
                    fontWeight: FontWeight.bold,
                  ),
                ),
                Text(
                  'Rp100.000,00',
                  style: TextStyle(
                    fontSize: 20.0,
                    color: Colors.green,
                    fontWeight: FontWeight.w600,
                  ),
                ),
              ],
            ),
            const SizedBox(height: 8.0),

            // Genre and Level
            const Text(
              'Genre: Animation, Science Fiction\nLevel: General Audience',
              style: TextStyle(
                fontSize: 16.0,
                color: Colors.grey,
              ),
            ),
            const SizedBox(height: 16.0),

            // Description
            const Text(
              'In 1995, a boy got a Buzz Lightyear toy based on his favorite movie. This is that movie. A human spacecraft searches for habitable planets 4.3M light years from Earth. When it detects a possible planet, the craft wakes up its commander from cryogenic sleep. Buzz Lightyear (Chris Evans), a Space Ranger in Star Command, alongside his commanding officer and best friend, Alisha Hawthorne (Uzo Aduba), explore the habitable planet, T\'kani Prime, with their new recruit, Featheringhamstan (Bill Hader).',
              style: TextStyle(
                fontSize: 16.0,
                height: 1.5,
              ),
            ),
            const Spacer(),

            // Buy Button
            SizedBox(
              width: double.infinity,
              child: ElevatedButton(
                onPressed: () {
                  // Handle purchase action here
                },
                style: ElevatedButton.styleFrom(
                    padding: const EdgeInsets.symmetric(vertical: 16.0),
                    backgroundColor: const Color(0xFF7560EE)),
                child: const Text(
                  'Buy',
                  style: TextStyle(
                    fontSize: 18,
                    color: Colors.black,
                    fontWeight: FontWeight.bold,
                  ),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
