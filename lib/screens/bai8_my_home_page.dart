import 'package:flutter/material.dart';

class Bai8MyHomePage extends StatelessWidget {
  const Bai8MyHomePage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        backgroundColor: Colors.deepPurple.shade200,
        title: const Text(
          'Bài tập 8',
          style: TextStyle(fontWeight: FontWeight.bold),
        ),
        centerTitle: true,
      ),
      body: Container(
        width: double.infinity,
        color: const Color(0xFFFFF7FB),
        child: Column(
          children: [
            const SizedBox(height: 30),

            // Title
            const Text(
              'My Home Page',
              style: TextStyle(
                fontSize: 22,
                fontWeight: FontWeight.bold,
              ),
            ),

            const SizedBox(height: 10),

            // Subtitle
            const Text(
              'Hello, this is MyHomePage!',
              style: TextStyle(
                fontSize: 16,
                color: Colors.red,
              ),
            ),

            const Spacer(),

            // Heart icon
            Icon(
              Icons.favorite,
              size: 120,
              color: Colors.yellow.shade600,
            ),

            const Spacer(),

            // Bottom text
            const Text(
              'Hello, this is MyHomePage!',
              style: TextStyle(
                fontSize: 16,
                color: Colors.red,
              ),
            ),

            const SizedBox(height: 20),
          ],
        ),
      ),
    );
  }
}
