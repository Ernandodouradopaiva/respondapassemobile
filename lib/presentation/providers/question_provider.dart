import 'package:flutter/foundation.dart';
import '../../domain/entities/question.dart';
import '../../domain/repositories/question_repository.dart';

class QuestionProvider extends ChangeNotifier {
  final QuestionRepository questionRepository;
  
  List<Question> _questions = [];
  List<String> _categories = [];
  bool _isLoading = false;
  String? _error;

  QuestionProvider({required this.questionRepository}) {
    loadQuestions();
  }

  List<Question> get questions => _questions;
  List<String> get categories => _categories;
  bool get isLoading => _isLoading;
  String? get error => _error;

  Future<void> loadQuestions() async {
    _isLoading = true;
    _error = null;
    notifyListeners();

    try {
      _questions = await questionRepository.getAllQuestions();
      await _loadCategories();
    } catch (e) {
      _error = e.toString();
    } finally {
      _isLoading = false;
      notifyListeners();
    }
  }

  Future<void> _loadCategories() async {
    try {
      _categories = await questionRepository.getCategories();
    } catch (e) {
      // Se falhar ao carregar categorias, extrair das perguntas carregadas
      final categorySet = <String>{};
      for (final question in _questions) {
        categorySet.add(question.category);
      }
      _categories = categorySet.toList()..sort();
    }
  }

  Future<void> addQuestion(Question question) async {
    _isLoading = true;
    _error = null;
    notifyListeners();

    try {
      final newQuestion = await questionRepository.addQuestion(question);
      _questions.insert(0, newQuestion);
      
      // Atualizar categorias se necessário
      if (!_categories.contains(newQuestion.category)) {
        _categories.add(newQuestion.category);
        _categories.sort();
      }
    } catch (e) {
      _error = e.toString();
    } finally {
      _isLoading = false;
      notifyListeners();
    }
  }

  Future<void> updateQuestion(Question question) async {
    _isLoading = true;
    _error = null;
    notifyListeners();

    try {
      final updatedQuestion = await questionRepository.updateQuestion(question);
      final index = _questions.indexWhere((q) => q.id == question.id);
      
      if (index != -1) {
        _questions[index] = updatedQuestion;
        
        // Atualizar categorias se necessário
        if (!_categories.contains(updatedQuestion.category)) {
          _categories.add(updatedQuestion.category);
          _categories.sort();
        }
      }
    } catch (e) {
      _error = e.toString();
    } finally {
      _isLoading = false;
      notifyListeners();
    }
  }

  Future<void> deleteQuestion(String id) async {
    _isLoading = true;
    _error = null;
    notifyListeners();

    try {
      await questionRepository.deleteQuestion(id);
      _questions.removeWhere((q) => q.id == id);
      await _loadCategories(); // Recarregar categorias
    } catch (e) {
      _error = e.toString();
    } finally {
      _isLoading = false;
      notifyListeners();
    }
  }

  Future<void> deleteQuestionsByCategory(String category) async {
    _isLoading = true;
    _error = null;
    notifyListeners();

    try {
      await questionRepository.deleteQuestionsByCategory(category);
      _questions.removeWhere((q) => q.category == category);
      _categories.remove(category);
    } catch (e) {
      _error = e.toString();
    } finally {
      _isLoading = false;
      notifyListeners();
    }
  }

  Future<void> importQuestionsFromCsv(String csvContent) async {
    _isLoading = true;
    _error = null;
    notifyListeners();

    try {
      final importedQuestions = await questionRepository.importQuestionsFromCsv(csvContent);
      
      // Adicionar as novas perguntas no início da lista
      _questions.insertAll(0, importedQuestions);
      
      // Atualizar categorias
      await _loadCategories();
    } catch (e) {
      _error = e.toString();
    } finally {
      _isLoading = false;
      notifyListeners();
    }
  }

  Future<String> exportQuestionsToCsv() async {
    try {
      return await questionRepository.exportQuestionsToCsv(_questions);
    } catch (e) {
      _error = e.toString();
      notifyListeners();
      rethrow;
    }
  }

  List<Question> getQuestionsByCategory(String category) {
    return _questions.where((q) => q.category == category).toList();
  }

  void clearError() {
    _error = null;
    notifyListeners();
  }
}

