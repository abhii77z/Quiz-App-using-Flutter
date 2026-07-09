import '../models/question_model.dart';

final List<QuestionModel> sampleQuestions = [
  QuestionModel(
    questionText: 'What is the capital of France?',
    options: ['Berlin', 'Madrid', 'Paris', 'Rome'],
    correctOptionIndex: 2,
  ),
  QuestionModel(
    questionText: 'Which planet is known as the Red Planet?',
    options: ['Earth', 'Mars', 'Jupiter', 'Saturn'],
    correctOptionIndex: 1,
  ),
  QuestionModel(
    questionText: 'What is the largest ocean on Earth?',
    options: ['Atlantic Ocean', 'Indian Ocean', 'Arctic Ocean', 'Pacific Ocean'],
    correctOptionIndex: 3,
  ),
];