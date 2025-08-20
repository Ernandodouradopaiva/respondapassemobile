import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:shared_preferences/shared_preferences.dart';

import 'app.dart';
import 'services/supabase_service.dart';
import 'data/datasources/local_data_source.dart';
import 'data/datasources/remote_data_source.dart';
import 'data/repositories/question_repository_impl.dart';
import 'data/repositories/settings_repository_impl.dart';
import 'presentation/providers/question_provider.dart';
import 'presentation/providers/settings_provider.dart';
import 'presentation/providers/game_provider.dart';

void main() async {
  WidgetsFlutterBinding.ensureInitialized();
  
  // Inicializar Supabase
  await SupabaseService.initialize();
  
  // Inicializar SharedPreferences
  final sharedPreferences = await SharedPreferences.getInstance();
  
  // Configurar dependências
  final supabaseService = SupabaseService.instance;
  final localDataSource = LocalDataSourceImpl(sharedPreferences: sharedPreferences);
  final remoteDataSource = RemoteDataSourceImpl(supabaseService: supabaseService);
  
  final questionRepository = QuestionRepositoryImpl(remoteDataSource: remoteDataSource);
  final settingsRepository = SettingsRepositoryImpl(localDataSource: localDataSource);
  
  runApp(
    MultiProvider(
      providers: [
        ChangeNotifierProvider(
          create: (_) => SettingsProvider(settingsRepository: settingsRepository),
        ),
        ChangeNotifierProvider(
          create: (_) => QuestionProvider(questionRepository: questionRepository),
        ),
        ChangeNotifierProvider(
          create: (_) => GameProvider(),
        ),
      ],
      child: const RespondaOuPasseApp(),
    ),
  );
}

