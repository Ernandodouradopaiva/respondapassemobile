import '../../domain/entities/question.dart';

class QuestionModel extends Question {
  const QuestionModel({
    required super.id,
    required super.text,
    required super.options,
    required super.correctAnswer,
    required super.category,
    super.audioUrl,
    super.audioFileName,
    super.createdAt,
    super.updatedAt,
  });

  factory QuestionModel.fromJson(Map<String, dynamic> json) {
    return QuestionModel(
      id: json['id']?.toString() ?? '',
      text: json['text'] ?? '',
      options: List<String>.from(json['options'] ?? []),
      correctAnswer: json['correct_answer'] ?? '',
      category: json['category'] ?? '',
      audioUrl: json['audio_url'],
      audioFileName: json['audio_file_name'],
      createdAt: json['created_at'] != null 
          ? DateTime.parse(json['created_at']) 
          : null,
      updatedAt: json['updated_at'] != null 
          ? DateTime.parse(json['updated_at']) 
          : null,
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'text': text,
      'options': options,
      'correct_answer': correctAnswer,
      'category': category,
      'audio_url': audioUrl,
      'audio_file_name': audioFileName,
      'created_at': createdAt?.toIso8601String(),
      'updated_at': updatedAt?.toIso8601String(),
    };
  }

  factory QuestionModel.fromEntity(Question question) {
    return QuestionModel(
      id: question.id,
      text: question.text,
      options: question.options,
      correctAnswer: question.correctAnswer,
      category: question.category,
      audioUrl: question.audioUrl,
      audioFileName: question.audioFileName,
      createdAt: question.createdAt,
      updatedAt: question.updatedAt,
    );
  }

  Question toEntity() {
    return Question(
      id: id,
      text: text,
      options: options,
      correctAnswer: correctAnswer,
      category: category,
      audioUrl: audioUrl,
      audioFileName: audioFileName,
      createdAt: createdAt,
      updatedAt: updatedAt,
    );
  }
}

