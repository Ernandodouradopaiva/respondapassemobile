class AppConstants {
  // Supabase
  static const String supabaseUrl = 'https://wmplawdserpuafpfhqdn.supabase.co';
  static const String supabaseAnonKey = 'eyJhbGciOiJIUzI1NiIsInR5cCI6IkpXVCJ9.eyJpc3MiOiJzdXBhYmFzZSIsInJlZiI6IndtcGxhd2RzZXJwdWFmcGZocWRuIiwicm9sZSI6ImFub24iLCJpYXQiOjE3NDg3ODI4MzYsImV4cCI6MjA2NDM1ODgzNn0.SD2LpZ441dkvMXValqOq7OwU9DFMMyseCdsI5ZJ8PP0';
  
  // Configurações padrão do jogo
  static const int defaultTimePerQuestion = 30;
  static const int defaultPointsPerCorrectAnswer = 10;
  static const int defaultPointsPerIncorrectAnswer = 5;
  static const int defaultTargetScore = 100;
  static const int defaultAnswerTimeLimit = 15;
  static const double defaultSfxVolume = 0.7;
  static const double defaultBgmVolume = 0.5;
  
  // Nomes padrão das equipes
  static const String defaultTeamAName = 'Equipe A';
  static const String defaultTeamBName = 'Equipe B';
  
  // Cores padrão das equipes
  static const String defaultTeamAColor = '#2563eb';
  static const String defaultTeamBColor = '#dc2626';
  
  // Arquivos de áudio
  static const String soundCorrectAnswer = 'assets/sounds/correct_answer.mp3';
  static const String soundIncorrectAnswer = 'assets/sounds/incorrect_answer.mp3';
  static const String soundTeamSelected = 'assets/sounds/select_team.mp3';
  
  // Chaves do SharedPreferences
  static const String settingsKey = 'game_settings';
  
  // Senha para operações administrativas
  static const String adminPassword = '#@GameEE@#';
  
  // Textos da aplicação
  static const String appTitle = 'Responda ou Passe';
  static const String appDescription = 'O clássico jogo de perguntas e respostas, agora na sua tela!';
  
  // PIX para doações
  static const String pixKey = 'ernandodourado7@gmail.com';
  static const String pixQrCodeUrl = 'https://storage.googleapis.com/hostinger-horizons-assets-prod/47977367-7942-41da-b46c-bcb41ac70edd/45cb175ab12e9f62e2515a737cf82e91.png';
}

