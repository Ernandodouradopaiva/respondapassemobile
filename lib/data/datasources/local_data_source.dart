import 'dart:convert';
import 'package:shared_preferences/shared_preferences.dart';
import '../models/settings_model.dart';
import '../../core/constants/app_constants.dart';
import '../../core/errors/exceptions.dart';

abstract class LocalDataSource {
  Future<AppSettingsModel> getSettings();
  Future<void> saveSettings(AppSettingsModel settings);
  Future<void> clearSettings();
}

class LocalDataSourceImpl implements LocalDataSource {
  final SharedPreferences sharedPreferences;

  LocalDataSourceImpl({required this.sharedPreferences});

  @override
  Future<AppSettingsModel> getSettings() async {
    try {
      final settingsString = sharedPreferences.getString(AppConstants.settingsKey);
      
      if (settingsString != null) {
        final settingsJson = json.decode(settingsString);
        return AppSettingsModel.fromJson(settingsJson);
      } else {
        return AppSettingsModel.defaults();
      }
    } catch (e) {
      throw CacheException('Erro ao carregar configurações: $e');
    }
  }

  @override
  Future<void> saveSettings(AppSettingsModel settings) async {
    try {
      final settingsString = json.encode(settings.toJson());
      await sharedPreferences.setString(AppConstants.settingsKey, settingsString);
    } catch (e) {
      throw CacheException('Erro ao salvar configurações: $e');
    }
  }

  @override
  Future<void> clearSettings() async {
    try {
      await sharedPreferences.remove(AppConstants.settingsKey);
    } catch (e) {
      throw CacheException('Erro ao limpar configurações: $e');
    }
  }
}

