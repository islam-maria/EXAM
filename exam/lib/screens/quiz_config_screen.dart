import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:quizzical/screens/category_screen.dart';
import '../providers/quiz_provider.dart';
import 'result_screen.dart';
// import 'category_screen.dart';
import 'welcome_screen.dart';


class QuizConfigScreen extends StatefulWidget {
  final int categoryId;
  final String categoryName;
  const QuizConfigScreen({
    super.key,
    required this.categoryId,
    required this.categoryName,
  });

  @override
  State<QuizConfigScreen> createState() => _QuizConfigScreenState();
}

class _QuizConfigScreenState extends State<QuizConfigScreen> {
  int amount = 10;
  String difficulty = 'any';
  String type = 'multiple';

  // State to hold the selected answer for the current question
  String? selectedAnswer;

  @override
  void didChangeDependencies() {
    super.didChangeDependencies();
    // Reset selectedAnswer when a new question is loaded
    final quizProvider = Provider.of<QuizProvider>(context);
    if (quizProvider.questions.isNotEmpty) {
      selectedAnswer = null;
    }
  }

  // Helper method to navigate to the next question or result screen
  void handleNext(QuizProvider quizProvider) {
    if (selectedAnswer != null) {
      quizProvider.submitAnswer(selectedAnswer!);
      setState(() {
        selectedAnswer = null; // Reset selection for the next question
      });
      // Navigate to results if it was the last question
      if (quizProvider.currentQuestionIndex >= quizProvider.questions.length) {
        Navigator.pushReplacement(
          context,
          MaterialPageRoute(
            builder: (_) => ResultScreen(
              score: quizProvider.score,
              total: quizProvider.questions.length,
            ),
          ),
        );
      }
    } else {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text('Please select an answer.')),
      );
    }
  }

  @override
  Widget build(BuildContext context) {
    final quizProvider = Provider.of<QuizProvider>(context);

    return Scaffold(
      // Keep the app bar simple or remove it for the quiz section
      appBar: AppBar(
        automaticallyImplyLeading: false, // Remove back button
        // title: Text(quizProvider.questions.isNotEmpty
        //     ? 'Q: ${quizProvider.currentQuestionIndex + 1} / ${quizProvider.questions.length}'
        //     : widget.categoryName),
        actions: [
          TextButton(
            onPressed: () => Navigator.popUntil(context, (route) => route.isFirst),
            child: const Text('EXIT', style: TextStyle(color: Colors.white)),
          ),
        ],
      ),
      body: Padding(
        padding: const EdgeInsets.all(16.0),
        child: quizProvider.isLoading
            ? const Center(child: CircularProgressIndicator())
            : quizProvider.questions.isNotEmpty &&
                    quizProvider.currentQuestionIndex < quizProvider.questions.length
                ? buildQuizUI(context, quizProvider)
                : buildConfigUI(context, quizProvider),
      ),
    );
  }

  Widget buildConfigUI(BuildContext context, QuizProvider quizProvider) {
    // Styling the config screen to be more visually appealing (Frame 2)
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Center(
          child: Column(
            children: [
              // Placeholder for the illustration/image
              SizedBox(
                // height: 120,
                child: Center(
                  child: Image.asset(
                  'asset/image/image2.png',
                  height: 200,
                  fit: BoxFit.contain,
                  ),
                ),
              ),
              Text(
                'Quizzical',
                style: Theme.of(context).textTheme.headlineMedium?.copyWith(
                  color: Colors.black,
                  fontSize: 40,
                  fontWeight: FontWeight.bold,
                ),
              ),
              const SizedBox(height: 20),

              Text(
                'Configuration',
                style: Theme.of(context).textTheme.headlineMedium?.copyWith(fontSize: 18),
              ),
              const SizedBox(height: 15),

                Text(
                widget.categoryName,
                style: Theme.of(context).textTheme.titleLarge?.copyWith(fontSize: 18),
              ),
            ],
          ),
        ),
        // const Divider(height: 30),
       // Number of Questions Slider
const Text(
  'Number of Questions:',
  style: TextStyle(fontSize: 15, fontWeight: FontWeight.bold),
),
const Text('Select 1-50', style: TextStyle(fontSize: 10, fontWeight: FontWeight.bold)),

Row(
  children: [
    Expanded(
      child: Slider(
        activeColor: Colors.blue,
        value: amount.toDouble(),
        min: 1,
        max: 50,
        // divisions: 49,
        onChanged: (value) => setState(() => amount = value.toInt()),
      ),
    ),
    const SizedBox(width: 8),
    Text(
      '$amount',
      style: const TextStyle(
        fontSize: 16,
        fontWeight: FontWeight.bold,
        color: Colors.blue,
      ),
    ),
  ],
),

        // Difficulty Dropdown
         const Text(
          'Difficulty level',
          style: TextStyle(fontSize: 15, fontWeight: FontWeight.bold),
        ),
        DropdownButtonFormField<String>(
          decoration: const InputDecoration(
            border: OutlineInputBorder(),
            contentPadding: EdgeInsets.symmetric(horizontal: 10, vertical: 5),
          ),
          value: difficulty,
          items: const [
            DropdownMenuItem(value: 'any', child: Text('Any Difficulty')),
            DropdownMenuItem(value: 'easy', child: Text('Easy')),
            DropdownMenuItem(value: 'medium', child: Text('Medium')),
            DropdownMenuItem(value: 'hard', child: Text('Hard')),
          ],
          onChanged: (val) => setState(() => difficulty = val!),
        ),
        const SizedBox(height: 10),
        // Question Type Dropdown
         const Text(
          'Question Type: ',
          style: TextStyle(fontSize: 15, fontWeight: FontWeight.bold),
        ),
        DropdownButtonFormField<String>(
          decoration: const InputDecoration(
            border: OutlineInputBorder(),
            contentPadding: EdgeInsets.symmetric(horizontal: 10, vertical: 5),
          ),
          value: type,
          items: const [
            DropdownMenuItem(value: 'multiple', child: Text('Multiple Choice')),
            DropdownMenuItem(value: 'boolean', child: Text('True / False')),
          ],
          onChanged: (val) => setState(() => type = val!),
        ),
        const Spacer(),
        SizedBox(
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
              quizProvider.startQuiz(
                categoryId: widget.categoryId,
                amount: amount,
                difficulty: difficulty,
                type: type,
              );
            },
            
            child: const Text('START',
                style: TextStyle(fontSize: 18,color: Colors.black, fontWeight: FontWeight.bold)),

          ),
        ),
      ],
    );
  }

Widget buildQuizUI(BuildContext context, QuizProvider quizProvider) {
    final question = quizProvider.currentQuestion;
    final options = question.answers;

    final totalQuestions = quizProvider.questions.length;
    final currentIndex = quizProvider.currentQuestionIndex; // 0-based

    // State to track if user has answered current question
    bool answered = selectedAnswer != null; // already selected
    bool isCorrect = answered && selectedAnswer == question.correctAnswer;

    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        // Top row with progress number and exit button
        Padding(
          padding: const EdgeInsets.symmetric(vertical: 12.0, horizontal: 16.0),
          child: Row(
            children: [
              // Progress number centered
              Expanded(
                child: Center(
                  child: Text(
                    '${currentIndex + 1} / $totalQuestions',
                    style: const TextStyle(
                      fontSize: 18,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                ),
              ),
              // Exit button
              ElevatedButton(
                onPressed: () {
                  Navigator.pushReplacement(
                    context,
                    MaterialPageRoute(builder: (_) => const CategoryScreen()),
                  );
                },
                style: ElevatedButton.styleFrom(
                  backgroundColor: Colors.red,
                  padding:
                      const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
                ),
                child: const Text(
                  'EXIT',
                  style: TextStyle(
                    fontSize: 14,
                    fontWeight: FontWeight.bold,
                    color: Colors.white,
                  ),
                ),
              ),
            ],
          ),
        ),

        // Progress bar
        Padding(
          padding: const EdgeInsets.symmetric(horizontal: 16.0),
          child: LinearProgressIndicator(
            value: (currentIndex + 1) / totalQuestions,
            backgroundColor: Colors.grey.shade300,
            color: Theme.of(context).primaryColor,
            minHeight: 6,
          ),
        ),

        const SizedBox(height: 20),

        // Question
        Padding(
          padding: const EdgeInsets.symmetric(horizontal: 16.0, vertical: 8.0),
          child: Text(
            question.question,
            style: Theme.of(context)
                .textTheme
                .headlineSmall
                ?.copyWith(fontWeight: FontWeight.bold),
          ),
        ),

        // Answer Options
        ...options.map((ans) {
          final optionSelected = selectedAnswer == ans;
          final showFeedback = selectedAnswer != null;
          Color borderColor = Colors.grey.shade300;
          Color backgroundColor = Colors.grey.shade100;

          if (showFeedback) {
            if (ans == question.correctAnswer) {
              borderColor = Colors.green;
              backgroundColor = Colors.green.withOpacity(0.3);
            } else if (optionSelected && ans != question.correctAnswer) {
              borderColor = Colors.red;
              backgroundColor = Colors.red.withOpacity(0.3);
            }
          } else if (optionSelected) {
            borderColor = Theme.of(context).primaryColor;
          }

          return Padding(
            padding:
                const EdgeInsets.symmetric(horizontal: 16.0, vertical: 8.0),
            child: InkWell(
              onTap: () {
                if (!answered) {
                  setState(() {
                    selectedAnswer = ans;
                  });
                }
              },
              borderRadius: BorderRadius.circular(10),
              child: Container(
                padding: const EdgeInsets.all(12.0),
                decoration: BoxDecoration(
                  color: backgroundColor,
                  borderRadius: BorderRadius.circular(10),
                  border: Border.all(color: borderColor, width: 2),
                ),
                child: Row(
                  children: [
                    Container(
                      width: 24,
                      height: 24,
                      decoration: BoxDecoration(
                        shape: BoxShape.circle,
                        border: Border.all(
                          color: showFeedback
                              ? (ans == question.correctAnswer
                                  ? Colors.green
                                  : optionSelected
                                      ? Colors.red
                                      : Colors.grey.shade400)
                              : Colors.grey.shade400,
                          width: 2,
                        ),
                        color: showFeedback
                            ? (ans == question.correctAnswer
                                ? Colors.green
                                : optionSelected &&
                                        ans != question.correctAnswer
                                    ? Colors.red
                                    : Colors.transparent)
                            : optionSelected
                                ? Theme.of(context).primaryColor
                                : Colors.transparent,
                      ),
                      child: showFeedback
                          ? (ans == question.correctAnswer
                              ? const Icon(Icons.check,
                                  size: 16, color: Colors.white)
                              : optionSelected && ans != question.correctAnswer
                                  ? const Icon(Icons.close,
                                      size: 16, color: Colors.white)
                                  : null)
                          : optionSelected
                              ? const Icon(Icons.check,
                                  size: 16, color: Colors.white)
                              : null,
                    ),
                    const SizedBox(width: 12),
                    Expanded(
                        child: Text(ans, style: const TextStyle(fontSize: 16))),
                  ],
                ),
              ),
            ),
          );
        }).toList(),

        const Spacer(),

        // NEXT Button
        Padding(
          padding: const EdgeInsets.all(16.0),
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
              onPressed: selectedAnswer != null
                  ? () {
                      handleNext(quizProvider);
                      setState(() {
                        selectedAnswer = null;
                      });
                    }
                  : null,
              
              child:
                  Text(quizProvider.isLastQuestion ? 'VIEW RESULTS' : 'NEXT',style: TextStyle(color: Colors.white ),),
            ),
          ),
        ),
      ],
    );
  }


}