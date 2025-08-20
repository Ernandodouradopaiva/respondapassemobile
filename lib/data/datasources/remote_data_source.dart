import '../models/question_model.dart';
import '../../services/supabase_service.dart';
import '../../core/errors/exceptions.dart';

abstract class RemoteDataSource {
  Future<List<QuestionModel>> getAllQuestions();
  Future<List<QuestionModel>> getQuestionsByCategory(String category);
  Future<QuestionModel> addQuestion(QuestionModel question);
  Future<QuestionModel> updateQuestion(QuestionModel question);
  Future<void> deleteQuestion(String id);
  Future<void> deleteQuestionsByCategory(String category);
  Future<List<String>> getCategories();
}

class RemoteDataSourceImpl implements RemoteDataSource {
  final SupabaseService supabaseService;

  RemoteDataSourceImpl({required this.supabaseService});

  @override
  Future<List<QuestionModel>> getAllQuestions() async {
    try {
      final response = await supabaseService.getAllQuestions();
      return response.map((json) => QuestionModel.fromJson(json)).toList();
    } catch (e) {
      throw ServerException('Erro ao buscar perguntas: $e');
    }
  }

  @override
  Future<List<QuestionModel>> getQuestionsByCategory(String category) async {
    try {
      final response = await supabaseService.getQuestionsByCategory(category);
      return response.map((json) => QuestionModel.fromJson(json)).toList();
    } catch (e) {
      throw ServerException('Erro ao buscar perguntas da categoria $category: $e');
    }
  }

  @override
  Future<QuestionModel> addQuestion(QuestionModel question) async {
    try {
      final response = await supabaseService.addQuestion(question.toJson());
      return QuestionModel.fromJson(response);
    } catch (e) {
      throw ServerException('Erro ao adicionar pergunta: $e');
    }
  }

  @override
  Future<QuestionModel> updateQuestion(QuestionModel question) async {
    try {
      final response = await supabaseService.updateQuestion(question.toJson());
      return QuestionModel.fromJson(response);
    } catch (e) {
      throw ServerException('Erro ao atualizar pergunta: $e');
    }
  }

  @override
  Future<void> deleteQuestion(String id) async {
    try {
      await supabaseService.deleteQuestion(id);
    } catch (e) {
      throw ServerException('Erro ao excluir pergunta: $e');
    }
  }

  @override
  Future<void> deleteQuestionsByCategory(String category) async {
    try {
      await supabaseService.deleteQuestionsByCategory(category);
    } catch (e) {
      throw ServerException('Erro ao excluir perguntas da categoria $category: $e');
    }
  }

  @override
  Future<List<String>> getCategories() async {
    try {
      return await supabaseService.getCategories();
    } catch (e) {
      throw ServerException('Erro ao buscar categorias: $e');
    }
  }
}

