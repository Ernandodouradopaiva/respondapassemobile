import 'package:flutter/foundation.dart';
import '../../domain/entities/settings.dart';
import '../../domain/repositories/settings_repository.dart';
import '../../data/models/settings_model.dart';

class SettingsProvider extends ChangeNotifier {
  final SettingsRepository settingsRepository;
  
  AppSettings _settings = AppSettingsModel.defaults();
  bool _isLoading = false;
  String? _error;

  SettingsProvider({required this.settingsRepository}) {
    loadSettings();
  }

  AppSettings get settings => _settings;
  bool get isLoading => _isLoading;
  String? get error => _error;

  Future<void> loadSettings() async {
    _isLoading = true;
    _error = null;
    notifyListeners();

    try {
      _settings = await settingsRepository.getSettings();
    } catch (e) {
      _error = e.toString();
      _settings = AppSettingsModel.defaults();
    } finally {
      _isLoading = false;
      notifyListeners();
    }
  }

  Future<void> updateSettings(AppSettings newSettings) async {
    _isLoading = true;
    _error = null;
    notifyListeners();

    try {
      await settingsRepository.saveSettings(newSettings);
      _settings = newSettings;
    } catch (e) {
      _error = e.toString();
    } finally {
      _isLoading = false;
      notifyListeners();
    }
  }

  Future<void> resetToDefaults() async {
    _isLoading = true;
    _error = null;
    notifyListeners();

    try {
      await settingsRepository.resetToDefaults();
      _settings = AppSettingsModel.defaults();
    } catch (e) {
      _error = e.toString();
    } finally {
      _isLoading = false;
      notifyListeners();
    }
  }

  void updateGameSettings(GameSettings gameSettings) {
    final newSettings = _settings.copyWith(gameSettings: gameSettings);
    updateSettings(newSettings);
  }

  void updateTeamSettings(TeamSettings teamSettings) {
    final newSettings = _settings.copyWith(teamSettings: teamSettings);
    updateSettings(newSettings);
  }
}

