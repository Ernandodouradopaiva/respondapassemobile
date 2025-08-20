import 'package:csv/csv.dart';
import 'package:uuid/uuid.dart';
import '../../domain/entities/question.dart';
import '../../domain/repositories/question_repository.dart';
import '../datasources/remote_data_source.dart';
import '../models/question_model.dart';
import '../../core/errors/exceptions.dart';

class QuestionRepositoryImpl implements QuestionRepository {
  final RemoteDataSource remoteDataSource;
  final Uuid uuid = const Uuid();

  QuestionRepositoryImpl({required this.remoteDataSource});

  @override
  Future<List<Question>> getAllQuestions() async {
    try {
      final questionModels = await remoteDataSource.getAllQuestions();
      return questionModels.map((model) => model.toEntity()).toList();
    } on ServerException {
      rethrow;
    } catch (e) {
      throw ServerException('Erro inesperado ao buscar perguntas: $e');
    }
  }

  @override
  Future<List<Question>> getQuestionsByCategory(String category) async {
    try {
      final questionModels = await remoteDataSource.getQuestionsByCategory(category);
      return questionModels.map((model) => model.toEntity()).toList();
    } on ServerException {
      rethrow;
    } catch (e) {
      throw ServerException('Erro inesperado ao buscar perguntas da categoria: $e');
    }
  }

  @override
  Future<Question> addQuestion(Question question) async {
    try {
      final questionModel = QuestionModel.fromEntity(question);
      final newQuestionModel = questionModel.copyWith(
        id: uuid.v4(),
        createdAt: DateTime.now(),
        updatedAt: DateTime.now(),
      );
      
      final result = await remoteDataSource.addQuestion(newQuestionModel);
      return result.toEntity();
    } on ServerException {
      rethrow;
    } catch (e) {
      throw ServerException('Erro inesperado ao adicionar pergunta: $e');
    }
  }

  @override
  Future<Question> updateQuestion(Question question) async {
    try {
      final questionModel = QuestionModel.fromEntity(question);
      final updatedQuestionModel = questionModel.copyWith(
        updatedAt: DateTime.now(),
      );
      
      final result = await remoteDataSource.updateQuestion(updatedQuestionModel);
      return result.toEntity();
    } on ServerException {
      rethrow;
    } catch (e) {
      throw ServerException('Erro inesperado ao atualizar pergunta: $e');
    }
  }

  @override
  Future<void> deleteQuestion(String id) async {
    try {
      await remoteDataSource.deleteQuestion(id);
    } on ServerException {
      rethrow;
    } catch (e) {
      throw ServerException('Erro inesperado ao excluir pergunta: $e');
    }
  }

  @override
  Future<void> deleteQuestionsByCategory(String category) async {
    try {
      await remoteDataSource.deleteQuestionsByCategory(category);
    } on ServerException {
      rethrow;
    } catch (e) {
      throw ServerException('Erro inesperado ao excluir perguntas da categoria: $e');
    }
  }

  @override
  Future<List<String>> getCategories() async {
    try {
      return await remoteDataSource.getCategories();
    } on ServerException {
      rethrow;
    } catch (e) {
      throw ServerException('Erro inesperado ao buscar categorias: $e');
    }
  }

  @override
  Future<List<Question>> importQuestionsFromCsv(String csvContent) async {
    try {
      final List<List<dynamic>> csvData = const CsvToListConverter().convert(csvContent);
      
      if (csvData.isEmpty) {
        throw ValidationException('Arquivo CSV vazio');
      }

      // Pular o cabeçalho se existir
      final dataRows = csvData.length > 1 && csvData[0].contains('text') ? csvData.skip(1) : csvData;
      
      final List<Question> questions = [];
      
      for (final row in dataRows) {
        if (row.length < 7) {
          throw ValidationException('Formato CSV inválido. Esperado: text,optionA,optionB,optionC,optionD,correctAnswer,category');
        }
        
        final question = Question(
          id: uuid.v4(),
          text: row[0].toString().trim(),
          options: [
            row[1].toString().trim(),
            row[2].toString().trim(),
            row[3].toString().trim(),
            row[4].toString().trim(),
          ],
          correctAnswer: row[5].toString().trim().toUpperCase(),
          category: row[6].toString().trim(),
          createdAt: DateTime.now(),
          updatedAt: DateTime.now(),
        );
        
        // Validar pergunta
        if (question.text.isEmpty || 
            question.options.any((option) => option.isEmpty) ||
            !['A', 'B', 'C', 'D'].contains(question.correctAnswer) ||
            question.category.isEmpty) {
          throw ValidationException('Dados inválidos na linha: ${row.join(',')}');
        }
        
        questions.add(question);
      }
      
      // Adicionar todas as perguntas
      final List<Question> addedQuestions = [];
      for (final question in questions) {
        final addedQuestion = await addQuestion(question);
        addedQuestions.add(addedQuestion);
      }
      
      return addedQuestions;
    } on ValidationException {
      rethrow;
    } on ServerException {
      rethrow;
    } catch (e) {
      throw ValidationException('Erro ao processar arquivo CSV: $e');
    }
  }

  @override
  Future<String> exportQuestionsToCsv(List<Question> questions) async {
    try {
      final List<List<dynamic>> csvData = [
        ['text', 'optionA', 'optionB', 'optionC', 'optionD', 'correctAnswer', 'category']
      ];
      
      for (final question in questions) {
        csvData.add([
          question.text,
          question.options.isNotEmpty ? question.options[0] : '',
          question.options.length > 1 ? question.options[1] : '',
          question.options.length > 2 ? question.options[2] : '',
          question.options.length > 3 ? question.options[3] : '',
          question.correctAnswer,
          question.category,
        ]);
      }
      
      return const ListToCsvConverter().convert(csvData);
    } catch (e) {
      throw ValidationException('Erro ao exportar perguntas para CSV: $e');
    }
  }
}

extension on QuestionModel {
  QuestionModel copyWith({
    String? id,
    String? text,
    List<String>? options,
    String? correctAnswer,
    String? category,
    String? audioUrl,
    String? audioFileName,
    DateTime? createdAt,
    DateTime? updatedAt,
  }) {
    return QuestionModel(
      id: id ?? this.id,
      text: text ?? this.text,
      options: options ?? this.options,
      correctAnswer: correctAnswer ?? this.correctAnswer,
      category: category ?? this.category,
      audioUrl: audioUrl ?? this.audioUrl,
      audioFileName: audioFileName ?? this.audioFileName,
      createdAt: createdAt ?? this.createdAt,
      updatedAt: updatedAt ?? this.updatedAt,
    );
  }
}

