import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:provider/provider.dart';
import '../../providers/game_provider.dart';
import '../../providers/question_provider.dart';
import '../../providers/settings_provider.dart';
import '../../../domain/entities/question.dart';

class EndScreenPage extends StatelessWidget {
  const EndScreenPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Consumer2<GameProvider, SettingsProvider>(
      builder: (context, gameProvider, settingsProvider, child) {
        final winner = gameProvider.getWinner(
          settingsProvider.settings.teamSettings.teamAName,
          settingsProvider.settings.teamSettings.teamBName,
        );
        
        final isWin = winner != 'Empate';
        final isSinglePlayer = gameProvider.gameMode == GameMode.singleplayer;

        return Scaffold(
          body: Container(
            decoration: BoxDecoration(
              gradient: LinearGradient(
                begin: Alignment.topCenter,
                end: Alignment.bottomCenter,
                colors: [
                  Theme.of(context).primaryColor.withOpacity(0.1),
                  Theme.of(context).scaffoldBackgroundColor,
                ],
              ),
            ),
            child: SafeArea(
              child: Padding(
                padding: const EdgeInsets.all(24),
                child: Column(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    // Ícone de troféu ou resultado
                    Container(
                      width: 120,
                      height: 120,
                      decoration: BoxDecoration(
                        shape: BoxShape.circle,
                        color: isWin ? Colors.amber : Colors.grey,
                        boxShadow: [
                          BoxShadow(
                            color: (isWin ? Colors.amber : Colors.grey).withOpacity(0.3),
                            blurRadius: 20,
                            spreadRadius: 5,
                          ),
                        ],
                      ),
                      child: Icon(
                        isWin ? Icons.emoji_events : Icons.handshake,
                        size: 60,
                        color: Colors.white,
                      ),
                    ),
                    
                    const SizedBox(height: 32),
                    
                    // Título
                    Text(
                      isWin ? 'Parabéns!' : 'Empate!',
                      style: Theme.of(context).textTheme.headlineLarge?.copyWith(
                        fontWeight: FontWeight.bold,
                        color: isWin ? Colors.amber : Colors.grey[700],
                      ),
                      textAlign: TextAlign.center,
                    ),
                    
                    const SizedBox(height: 16),
                    
                    // Resultado
                    if (isWin && !isSinglePlayer)
                      Text(
                        '$winner venceu!',
                        style: Theme.of(context).textTheme.headlineSmall?.copyWith(
                          fontWeight: FontWeight.w600,
                          color: winner == settingsProvider.settings.teamSettings.teamAName 
                              ? Colors.blue 
                              : Colors.red,
                        ),
                        textAlign: TextAlign.center,
                      )
                    else if (isWin && isSinglePlayer)
                      Text(
                        'Você fez ${gameProvider.teamAScore} pontos!',
                        style: Theme.of(context).textTheme.headlineSmall?.copyWith(
                          fontWeight: FontWeight.w600,
                          color: Colors.blue,
                        ),
                        textAlign: TextAlign.center,
                      )
                    else
                      Text(
                        'Foi um empate emocionante!',
                        style: Theme.of(context).textTheme.headlineSmall?.copyWith(
                          fontWeight: FontWeight.w600,
                          color: Colors.grey[700],
                        ),
                        textAlign: TextAlign.center,
                      ),
                    
                    const SizedBox(height: 32),
                    
                    // Placar final
                    Card(
                      elevation: 8,
                      child: Padding(
                        padding: const EdgeInsets.all(24),
                        child: Column(
                          children: [
                            Text(
                              'Placar Final',
                              style: Theme.of(context).textTheme.titleLarge?.copyWith(
                                fontWeight: FontWeight.bold,
                              ),
                            ),
                            const SizedBox(height: 16),
                            
                            if (isSinglePlayer)
                              _buildScoreRow(
                                context,
                                'Sua Pontuação',
                                gameProvider.teamAScore,
                                Colors.blue,
                              )
                            else ...[
                              _buildScoreRow(
                                context,
                                settingsProvider.settings.teamSettings.teamAName,
                                gameProvider.teamAScore,
                                Colors.blue,
                              ),
                              const SizedBox(height: 8),
                              _buildScoreRow(
                                context,
                                settingsProvider.settings.teamSettings.teamBName,
                                gameProvider.teamBScore,
                                Colors.red,
                              ),
                            ],
                          ],
                        ),
                      ),
                    ),
                    
                    const SizedBox(height: 48),
                    
                    // Botões de ação
                    Column(
                      crossAxisAlignment: CrossAxisAlignment.stretch,
                      children: [
                        ElevatedButton.icon(
                          onPressed: () => _playAgain(context, gameProvider),
                          icon: const Icon(Icons.refresh),
                          label: const Text('Jogar Novamente'),
                          style: ElevatedButton.styleFrom(
                            backgroundColor: Colors.green,
                            foregroundColor: Colors.white,
                            padding: const EdgeInsets.symmetric(vertical: 16),
                            textStyle: const TextStyle(
                              fontSize: 18,
                              fontWeight: FontWeight.bold,
                            ),
                          ),
                        ),
                        
                        const SizedBox(height: 16),
                        
                        OutlinedButton.icon(
                          onPressed: () => _goHome(context, gameProvider),
                          icon: const Icon(Icons.home),
                          label: const Text('Voltar ao Início'),
                          style: OutlinedButton.styleFrom(
                            padding: const EdgeInsets.symmetric(vertical: 16),
                            textStyle: const TextStyle(
                              fontSize: 16,
                              fontWeight: FontWeight.w600,
                            ),
                          ),
                        ),
                      ],
                    ),
                  ],
                ),
              ),
            ),
          ),
        );
      },
    );
  }

  Widget _buildScoreRow(BuildContext context, String teamName, int score, Color color) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: [
        Text(
          teamName,
          style: Theme.of(context).textTheme.titleMedium?.copyWith(
            fontWeight: FontWeight.w600,
            color: color,
          ),
        ),
        Container(
          padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
          decoration: BoxDecoration(
            color: color.withOpacity(0.1),
            borderRadius: BorderRadius.circular(20),
            border: Border.all(color: color),
          ),
          child: Text(
            score.toString(),
            style: TextStyle(
              fontSize: 20,
              fontWeight: FontWeight.bold,
              color: color,
            ),
          ),
        ),
      ],
    );
  }

  void _playAgain(BuildContext context, GameProvider gameProvider) {
    // Manter as mesmas configurações e categorias, apenas resetar o jogo
    final questionProvider = context.read<QuestionProvider>();
    final settingsProvider = context.read<SettingsProvider>();
    
    // Filtrar perguntas pelas categorias selecionadas
    List<Question> filteredQuestions;
    if (gameProvider.selectedCategories.contains('all') || 
        gameProvider.selectedCategories.length == questionProvider.categories.length) {
      filteredQuestions = questionProvider.questions;
    } else {
      filteredQuestions = questionProvider.questions
          .where((q) => gameProvider.selectedCategories.contains(q.category))
          .toList();
    }
    
    if (filteredQuestions.isEmpty) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(
          content: Text('Nenhuma pergunta encontrada para as categorias selecionadas!'),
          backgroundColor: Colors.red,
        ),
      );
      context.go('/');
      return;
    }
    
    gameProvider.initializeGame(
      filteredQuestions,
      settingsProvider.settings.gameSettings.timePerQuestion,
    );
    
    context.go('/game');
  }

  void _goHome(BuildContext context, GameProvider gameProvider) {
    gameProvider.resetGame();
    context.go('/');
  }
}

