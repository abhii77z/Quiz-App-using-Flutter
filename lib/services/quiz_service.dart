import '../models/question_model.dart';
import '../data/sample_questions.dart';

class QuizService {
  // In a real app, this might fetch data from an API or database.
  List<QuestionModel> getQuestions() {
    return sampleQuestions;
  }
}