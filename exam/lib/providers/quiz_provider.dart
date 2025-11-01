import 'package:flutter/material.dart';
import '../models/question_model.dart';
import '../services/api_service.dart';

class QuizProvider extends ChangeNotifier {
  List<Question> questions = [];
  int currentQuestionIndex = 0;
  int score = 0;
  bool isLoading = false;

  Question get currentQuestion => questions[currentQuestionIndex];
  // Check if we are at the last question *before* advancing to the next.
  bool get isLastQuestion => currentQuestionIndex == questions.length - 1; 

  Future<void> startQuiz({
    required int categoryId,
    required int amount,
    required String difficulty,
    required String type,
  }) async {
    isLoading = true;
    notifyListeners();

    questions = await ApiService.fetchQuestions(
      categoryId: categoryId,
      amount: amount,
      difficulty: difficulty,
      type: type,
    );

    currentQuestionIndex = 0;
    score = 0;
    isLoading = false;
    notifyListeners();
  }

  void submitAnswer(String answer) {
    if (answer == currentQuestion.correctAnswer) score++;
    
    // Only advance the index if it's not the very last question
    if (currentQuestionIndex < questions.length) {
        currentQuestionIndex++;
    }
    notifyListeners();
  }

  // New method to reset state
  void resetQuizState() {
    questions = [];
    currentQuestionIndex = 0;
    score = 0;
    isLoading = false;
    notifyListeners();
  }
}