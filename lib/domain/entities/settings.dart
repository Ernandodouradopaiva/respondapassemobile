class GameSettings {
  final int timePerQuestion;
  final int pointsPerCorrectAnswer;
  final int pointsPerIncorrectAnswer;
  final int targetScore;
  final int answerTimeLimit;
  final double sfxVolume;
  final double bgmVolume;

  const GameSettings({
    required this.timePerQuestion,
    required this.pointsPerCorrectAnswer,
    required this.pointsPerIncorrectAnswer,
    required this.targetScore,
    required this.answerTimeLimit,
    required this.sfxVolume,
    required this.bgmVolume,
  });

  GameSettings copyWith({
    int? timePerQuestion,
    int? pointsPerCorrectAnswer,
    int? pointsPerIncorrectAnswer,
    int? targetScore,
    int? answerTimeLimit,
    double? sfxVolume,
    double? bgmVolume,
  }) {
    return GameSettings(
      timePerQuestion: timePerQuestion ?? this.timePerQuestion,
      pointsPerCorrectAnswer: pointsPerCorrectAnswer ?? this.pointsPerCorrectAnswer,
      pointsPerIncorrectAnswer: pointsPerIncorrectAnswer ?? this.pointsPerIncorrectAnswer,
      targetScore: targetScore ?? this.targetScore,
      answerTimeLimit: answerTimeLimit ?? this.answerTimeLimit,
      sfxVolume: sfxVolume ?? this.sfxVolume,
      bgmVolume: bgmVolume ?? this.bgmVolume,
    );
  }
}

class TeamSettings {
  final String teamAName;
  final String teamBName;
  final String teamAColor;
  final String teamBColor;

  const TeamSettings({
    required this.teamAName,
    required this.teamBName,
    required this.teamAColor,
    required this.teamBColor,
  });

  TeamSettings copyWith({
    String? teamAName,
    String? teamBName,
    String? teamAColor,
    String? teamBColor,
  }) {
    return TeamSettings(
      teamAName: teamAName ?? this.teamAName,
      teamBName: teamBName ?? this.teamBName,
      teamAColor: teamAColor ?? this.teamAColor,
      teamBColor: teamBColor ?? this.teamBColor,
    );
  }
}

class AppSettings {
  final GameSettings gameSettings;
  final TeamSettings teamSettings;

  const AppSettings({
    required this.gameSettings,
    required this.teamSettings,
  });

  AppSettings copyWith({
    GameSettings? gameSettings,
    TeamSettings? teamSettings,
  }) {
    return AppSettings(
      gameSettings: gameSettings ?? this.gameSettings,
      teamSettings: teamSettings ?? this.teamSettings,
    );
  }
}

