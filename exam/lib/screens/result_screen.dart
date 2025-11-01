import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../providers/quiz_provider.dart';
import 'category_screen.dart'; // Change to CategoryScreen to allow selecting a different category

class ResultScreen extends StatelessWidget {
  final int score;
  final int total;

  const ResultScreen({super.key, required this.score, required this.total});

  @override
  Widget build(BuildContext context) {
    final accuracyPercentage = (score / total) * 100;
    final accuracy = accuracyPercentage.toStringAsFixed(0);
    final isSuccess = accuracyPercentage >= 70; // Set a threshold for "success"

    // Clear the quiz state so a new quiz can be started from config screen
    Provider.of<QuizProvider>(context, listen: false).resetQuizState();

    return Scaffold(
      appBar: AppBar(
        automaticallyImplyLeading: false, // No back button on results
        // title: const Text('Results'),
      ),
      body: Center(
        child: Padding(
          padding: const EdgeInsets.all(24.0),
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              // Illustration/Image based on result
              isSuccess
                  ? Image.asset(
                      'asset/image/win.png', // make sure path is correct
                      width: 500,
                      height: 150,
                    )
                  : Image.asset(
                      'asset/image/image2.png', // make sure path is correct
                      width: 500,
                      height: 150,
                    ),

              const SizedBox(height: 8),
              // Title
              Text(
                isSuccess ? 'Congratulation' : 'Keep Trying!',
                style: Theme.of(context).textTheme.headlineLarge?.copyWith(fontWeight: FontWeight.bold),
              ),
              const SizedBox(height: 10),
              // Score Indicator
              Container(
                padding: const EdgeInsets.symmetric(horizontal: 40, vertical: 15),
                decoration: BoxDecoration(
                  color: isSuccess ? Colors.green : Colors.red,
                  borderRadius: BorderRadius.circular(10),
                ),
                child: Text(
                  '$accuracy%',
                  style: const TextStyle(
                    fontSize: 36,
                    fontWeight: FontWeight.bold,
                    color: Colors.white,
                  ),
                ),
              ),
              const SizedBox(height: 10),
              // Message
              Text(
                isSuccess
                    ? "You've got a great foundation. Ready to try a different category?"
                    : "Don't give up! Practice makes perfect. Try again to improve your score.",
                textAlign: TextAlign.center,
                style: Theme.of(context).textTheme.titleMedium,
              ),
              const SizedBox(height: 18),
              // Play Again Button (Navigates back to category selection)
              SizedBox(
                width: double.infinity,
                child: ElevatedButton(
                  onPressed: () {
                    // Navigate to CategoryScreen, clearing all previous routes
                    Navigator.pushAndRemoveUntil(
                      context,
                      MaterialPageRoute(builder: (_) => const CategoryScreen()),
                      (route) => false,
                    );
                  },
                  style: ElevatedButton.styleFrom(
                    backgroundColor: isSuccess ? Colors.green : Colors.red,
                    foregroundColor: Colors.white,
                    padding: const EdgeInsets.symmetric(vertical: 15),
                    shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(10)),
                  ),
                  child: const Text('PLAY AGAIN'),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}