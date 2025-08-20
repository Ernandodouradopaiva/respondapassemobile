import '../../domain/entities/settings.dart';
import '../../domain/repositories/settings_repository.dart';
import '../datasources/local_data_source.dart';
import '../models/settings_model.dart';
import '../../core/errors/exceptions.dart';

class SettingsRepositoryImpl implements SettingsRepository {
  final LocalDataSource localDataSource;

  SettingsRepositoryImpl({required this.localDataSource});

  @override
  Future<AppSettings> getSettings() async {
    try {
      final settingsModel = await localDataSource.getSettings();
      return AppSettings(
        gameSettings: settingsModel.gameSettings,
        teamSettings: settingsModel.teamSettings,
      );
    } on CacheException {
      rethrow;
    } catch (e) {
      throw CacheException('Erro inesperado ao carregar configurações: $e');
    }
  }

  @override
  Future<void> saveSettings(AppSettings settings) async {
    try {
      final settingsModel = AppSettingsModel(
        gameSettings: GameSettingsModel(
          timePerQuestion: settings.gameSettings.timePerQuestion,
          pointsPerCorrectAnswer: settings.gameSettings.pointsPerCorrectAnswer,
          pointsPerIncorrectAnswer: settings.gameSettings.pointsPerIncorrectAnswer,
          targetScore: settings.gameSettings.targetScore,
          answerTimeLimit: settings.gameSettings.answerTimeLimit,
          sfxVolume: settings.gameSettings.sfxVolume,
          bgmVolume: settings.gameSettings.bgmVolume,
        ),
        teamSettings: TeamSettingsModel(
          teamAName: settings.teamSettings.teamAName,
          teamBName: settings.teamSettings.teamBName,
          teamAColor: settings.teamSettings.teamAColor,
          teamBColor: settings.teamSettings.teamBColor,
        ),
      );
      
      await localDataSource.saveSettings(settingsModel);
    } on CacheException {
      rethrow;
    } catch (e) {
      throw CacheException('Erro inesperado ao salvar configurações: $e');
    }
  }

  @override
  Future<void> resetToDefaults() async {
    try {
      await localDataSource.clearSettings();
    } on CacheException {
      rethrow;
    } catch (e) {
      throw CacheException('Erro inesperado ao restaurar configurações padrão: $e');
    }
  }
}

