import '../entities/question.dart';

abstract class QuestionRepository {
  Future<List<Question>> getAllQuestions();
  Future<List<Question>> getQuestionsByCategory(String category);
  Future<Question> addQuestion(Question question);
  Future<Question> updateQuestion(Question question);
  Future<void> deleteQuestion(String id);
  Future<void> deleteQuestionsByCategory(String category);
  Future<List<Question>> importQuestionsFromCsv(String csvContent);
  Future<String> exportQuestionsToCsv(List<Question> questions);
  Future<List<String>> getCategories();
}

