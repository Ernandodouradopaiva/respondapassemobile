class Question {
  final String id;
  final String text;
  final List<String> options;
  final String correctAnswer;
  final String category;
  final String? audioUrl;
  final String? audioFileName;
  final DateTime? createdAt;
  final DateTime? updatedAt;

  const Question({
    required this.id,
    required this.text,
    required this.options,
    required this.correctAnswer,
    required this.category,
    this.audioUrl,
    this.audioFileName,
    this.createdAt,
    this.updatedAt,
  });

  String get correctAnswerText {
    final index = ['A', 'B', 'C', 'D'].indexOf(correctAnswer.toUpperCase());
    if (index >= 0 && index < options.length) {
      return options[index];
    }
    return '';
  }

  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      other is Question &&
          runtimeType == other.runtimeType &&
          id == other.id;

  @override
  int get hashCode => id.hashCode;

  @override
  String toString() {
    return 'Question{id: $id, text: $text, category: $category}';
  }
}

