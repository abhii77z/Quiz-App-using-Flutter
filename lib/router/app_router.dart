import 'package:flutter/material.dart';
import '../screens/start_screen.dart';
import '../screens/quiz_screen.dart';
import '../screens/result_screen.dart';
import '../data/sample_questions.dart';  // ⭐ add this

class AppRouter {
  static Route<dynamic> generateRoute(RouteSettings settings) {
    switch (settings.name) {
      case '/':
        return MaterialPageRoute(builder: (_) => const StartScreen());

      case '/quiz':
        return MaterialPageRoute(builder: (_) => const QuizScreen());

      case '/result':
        final score = settings.arguments as int? ?? 0;
        final total = sampleQuestions.length;

        return MaterialPageRoute(
          builder: (_) => ResultScreen(
            score: score,
            totalQuestions: total,
          ),
        );

      default:
        return MaterialPageRoute(builder: (_) => const StartScreen());
    }
  }
}