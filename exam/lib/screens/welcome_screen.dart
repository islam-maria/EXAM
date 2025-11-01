import 'package:flutter/material.dart';
import 'category_screen.dart';

class WelcomeScreen extends StatelessWidget {
  const WelcomeScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      body: SafeArea(
        child: Center(
          child: Padding(
            padding: const EdgeInsets.symmetric(horizontal: 24.0),
            child: Column(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
              const SizedBox(), // This helps with spacing
              // Illustration image and text in the middle
              Column(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                Image.asset(
                  'asset/image/image.png',
                  height: 500,
                ),
                // const SizedBox(height: 40),

                // App title
                const Text(
                  'Quizzical',
                  style: TextStyle(
                  fontSize: 45,
                  fontWeight: FontWeight.bold,
                  color: Color(0xFF3F414E),
                  ),
                ),

                const SizedBox(height: 8),

                // Your name (subtitle)
                const Text(
                  'Maria Islam',
                  style: TextStyle(
                  fontSize: 18,
                  color: Color(0xFF3F414E),
                  fontWeight: FontWeight.bold,
                  ),
                ),
                ],
              ),

                const Spacer(), // This will push the button to the bottom

                // Start button
                Padding(
                  padding: const EdgeInsets.only(bottom: 32.0),
                  child: SizedBox(
                  width: double.infinity,
                  child: ElevatedButton(
                    style: ElevatedButton.styleFrom(
                    backgroundColor: const Color(0xFF007F5F),
                    padding: const EdgeInsets.symmetric(vertical: 16),
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(12),
                    ),
                    ),
                    onPressed: () {
                    Navigator.push(
                      context,
                      MaterialPageRoute(
                        builder: (_) => const CategoryScreen()),
                    );
                    },
                    child: const Text(
                    'GET STARTED',
                    style: TextStyle(
                      fontSize: 18,
                      letterSpacing: 1.2,
                      fontWeight: FontWeight.bold,
                      color: Colors.white,
                    ),
                    ),
                  ),
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
