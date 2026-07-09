import 'dart:async';
import 'package:flutter/material.dart';
import '../models/question_model.dart';
import '../services/quiz_service.dart';
import '../widgets/question_card.dart';
import '../widgets/answer_button.dart';
import '../widgets/timer_widget.dart';
import '../widgets/progress_bar.dart';

class QuizScreen extends StatefulWidget {
  const QuizScreen({super.key});

  @override
  State<QuizScreen> createState() => _QuizScreenState();
}

class _QuizScreenState extends State<QuizScreen> {
  final QuizService _quizService = QuizService();
  late List<QuestionModel> _questions;
  
  int _currentIndex = 0;
  int _score = 0;
  
  static const int _questionDuration = 15;
  int _timeLeft = _questionDuration;
  Timer? _timer;

  @override
  void initState() {
    super.initState();
    _questions = _quizService.getQuestions();
    _startTimer();
  }

  void _startTimer() {
    _timer?.cancel();
    _timeLeft = _questionDuration;
    _timer = Timer.periodic(const Duration(seconds: 1), (timer) {
      setState(() {
        if (_timeLeft > 0) {
          _timeLeft--;
        } else {
          _timer?.cancel();
          _nextQuestion(false); // Time up, count as wrong
        }
      });
    });
  }

  void _handleAnswer(int selectedIndex) {
    _timer?.cancel();
    bool isCorrect = _questions[_currentIndex].correctOptionIndex == selectedIndex;
    if (isCorrect) _score++;
    _nextQuestion(isCorrect);
  }

  void _nextQuestion(bool wasCorrect) {
    if (_currentIndex < _questions.length - 1) {
      setState(() {
        _currentIndex++;
      });
      _startTimer();
    } else {
      _finishQuiz();
    }
  }

  void _finishQuiz() {
    Navigator.pushReplacementNamed(context, '/result', arguments: _score);
  }

  @override
  void dispose() {
    _timer?.cancel();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    if (_questions.isEmpty) return const Scaffold(body: Center(child: CircularProgressIndicator()));

    final currentQuestion = _questions[_currentIndex];

    return Scaffold(
      appBar: AppBar(
        title: const Text('Quiz in Progress'),
        automaticallyImplyLeading: false, 
      ),
      body: SafeArea(
        child: Padding(
          padding: const EdgeInsets.all(20.0),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              ProgressBar(current: _currentIndex + 1, total: _questions.length),
              const SizedBox(height: 20),
              Center(child: TimerWidget(timeLeft: _timeLeft)),
              const SizedBox(height: 30),
              QuestionCard(question: currentQuestion.questionText),
              const Spacer(),
              ...List.generate(
                currentQuestion.options.length,
                (index) => AnswerButton(
                  text: currentQuestion.options[index],
                  onPressed: () => _handleAnswer(index),
                ),
              ),
              const Spacer(),
            ],
          ),
        ),
      ),
    );
  }
}