import '../../core/constants/app_constants.dart';
import '../../domain/entities/settings.dart';

class GameSettingsModel extends GameSettings {
  const GameSettingsModel({
    required super.timePerQuestion,
    required super.pointsPerCorrectAnswer,
    required super.pointsPerIncorrectAnswer,
    required super.targetScore,
    required super.answerTimeLimit,
    required super.sfxVolume,
    required super.bgmVolume,
  });

  factory GameSettingsModel.fromJson(Map<String, dynamic> json) {
    return GameSettingsModel(
      timePerQuestion: json['timePerQuestion'] ?? AppConstants.defaultTimePerQuestion,
      pointsPerCorrectAnswer: json['pointsPerCorrectAnswer'] ?? AppConstants.defaultPointsPerCorrectAnswer,
      pointsPerIncorrectAnswer: json['pointsPerIncorrectAnswer'] ?? AppConstants.defaultPointsPerIncorrectAnswer,
      targetScore: json['targetScore'] ?? AppConstants.defaultTargetScore,
      answerTimeLimit: json['answerTimeLimit'] ?? AppConstants.defaultAnswerTimeLimit,
      sfxVolume: (json['sfxVolume'] ?? AppConstants.defaultSfxVolume).toDouble(),
      bgmVolume: (json['bgmVolume'] ?? AppConstants.defaultBgmVolume).toDouble(),
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'timePerQuestion': timePerQuestion,
      'pointsPerCorrectAnswer': pointsPerCorrectAnswer,
      'pointsPerIncorrectAnswer': pointsPerIncorrectAnswer,
      'targetScore': targetScore,
      'answerTimeLimit': answerTimeLimit,
      'sfxVolume': sfxVolume,
      'bgmVolume': bgmVolume,
    };
  }

  factory GameSettingsModel.defaults() {
    return const GameSettingsModel(
      timePerQuestion: AppConstants.defaultTimePerQuestion,
      pointsPerCorrectAnswer: AppConstants.defaultPointsPerCorrectAnswer,
      pointsPerIncorrectAnswer: AppConstants.defaultPointsPerIncorrectAnswer,
      targetScore: AppConstants.defaultTargetScore,
      answerTimeLimit: AppConstants.defaultAnswerTimeLimit,
      sfxVolume: AppConstants.defaultSfxVolume,
      bgmVolume: AppConstants.defaultBgmVolume,
    );
  }
}

class TeamSettingsModel extends TeamSettings {
  const TeamSettingsModel({
    required super.teamAName,
    required super.teamBName,
    required super.teamAColor,
    required super.teamBColor,
  });

  factory TeamSettingsModel.fromJson(Map<String, dynamic> json) {
    return TeamSettingsModel(
      teamAName: json['teamAName'] ?? AppConstants.defaultTeamAName,
      teamBName: json['teamBName'] ?? AppConstants.defaultTeamBName,
      teamAColor: json['teamAColor'] ?? AppConstants.defaultTeamAColor,
      teamBColor: json['teamBColor'] ?? AppConstants.defaultTeamBColor,
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'teamAName': teamAName,
      'teamBName': teamBName,
      'teamAColor': teamAColor,
      'teamBColor': teamBColor,
    };
  }

  factory TeamSettingsModel.defaults() {
    return const TeamSettingsModel(
      teamAName: AppConstants.defaultTeamAName,
      teamBName: AppConstants.defaultTeamBName,
      teamAColor: AppConstants.defaultTeamAColor,
      teamBColor: AppConstants.defaultTeamBColor,
    );
  }
}

class AppSettingsModel extends AppSettings {
  const AppSettingsModel({
    required super.gameSettings,
    required super.teamSettings,
  });

  factory AppSettingsModel.fromJson(Map<String, dynamic> json) {
    return AppSettingsModel(
      gameSettings: GameSettingsModel.fromJson(json['gameSettings'] ?? {}),
      teamSettings: TeamSettingsModel.fromJson(json['teamSettings'] ?? {}),
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'gameSettings': (gameSettings as GameSettingsModel).toJson(),
      'teamSettings': (teamSettings as TeamSettingsModel).toJson(),
    };
  }

  factory AppSettingsModel.defaults() {
    return AppSettingsModel(
      gameSettings: GameSettingsModel.defaults(),
      teamSettings: TeamSettingsModel.defaults(),
    );
  }
}

