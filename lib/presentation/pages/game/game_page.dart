import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:provider/provider.dart';
import '../../providers/game_provider.dart';
import '../../providers/question_provider.dart';
import '../../providers/settings_provider.dart';
import '../../../domain/entities/question.dart';

class GamePage extends StatefulWidget {
  const GamePage({super.key});

  @override
  State<GamePage> createState() => _GamePageState();
}

class _GamePageState extends State<GamePage> {
  @override
  void initState() {
    super.initState();
    WidgetsBinding.instance.addPostFrameCallback((_) {
      _initializeGame();
    });
  }

  void _initializeGame() {
    final gameProvider = context.read<GameProvider>();
    final questionProvider = context.read<QuestionProvider>();
    final settingsProvider = context.read<SettingsProvider>();
    
    if (gameProvider.selectedCategories.isEmpty) {
      // Se não há categorias selecionadas, voltar para home
      context.go('/');
      return;
    }
    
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
  }

  @override
  Widget build(BuildContext context) {
    return Consumer3<GameProvider, SettingsProvider, QuestionProvider>(
      builder: (context, gameProvider, settingsProvider, questionProvider, child) {
        // Verificar se o jogo terminou
        if (gameProvider.gameState == GameState.ended) {
          WidgetsBinding.instance.addPostFrameCallback((_) {
            context.go('/end-screen');
          });
        }

        return Scaffold(
          appBar: AppBar(
            title: Text(
              gameProvider.gameMode == GameMode.multiplayer ? 'Multiplayer' : 'Singleplayer',
            ),
            leading: IconButton(
              icon: const Icon(Icons.arrow_back),
              onPressed: () {
                _showExitConfirmation(context, gameProvider);
              },
            ),
            actions: [
              if (gameProvider.gameState == GameState.playing)
                IconButton(
                  icon: const Icon(Icons.pause),
                  onPressed: () => gameProvider.pauseGame(),
                ),
              if (gameProvider.gameState == GameState.paused)
                IconButton(
                  icon: const Icon(Icons.play_arrow),
                  onPressed: () => gameProvider.resumeGame(),
                ),
            ],
          ),
          body: Column(
            children: [
              // Header com pontuação e tempo
              _buildGameHeader(gameProvider, settingsProvider),
              
              // Conteúdo principal
              Expanded(
                child: _buildGameContent(gameProvider, settingsProvider),
              ),
              
              // Controles do jogo
              if (gameProvider.gameState != GameState.ended)
                _buildGameControls(gameProvider, settingsProvider),
            ],
          ),
        );
      },
    );
  }

  Widget _buildGameHeader(GameProvider gameProvider, SettingsProvider settingsProvider) {
    return Container(
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: Theme.of(context).primaryColor.withOpacity(0.1),
        border: Border(
          bottom: BorderSide(
            color: Theme.of(context).dividerColor,
          ),
        ),
      ),
      child: Column(
        children: [
          // Pontuação
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceEvenly,
            children: [
              _buildScoreCard(
                settingsProvider.settings.teamSettings.teamAName,
                gameProvider.teamAScore,
                Colors.blue,
              ),
              if (gameProvider.gameMode == GameMode.multiplayer)
                _buildScoreCard(
                  settingsProvider.settings.teamSettings.teamBName,
                  gameProvider.teamBScore,
                  Colors.red,
                ),
            ],
          ),
          
          const SizedBox(height: 16),
          
          // Tempo e progresso
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Text(
                'Pergunta ${gameProvider.currentQuestionIndex + 1} de ${gameProvider.totalQuestions}',
                style: Theme.of(context).textTheme.bodyMedium,
              ),
              Container(
                padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
                decoration: BoxDecoration(
                  color: gameProvider.timeLeft <= 10 ? Colors.red : Colors.green,
                  borderRadius: BorderRadius.circular(20),
                ),
                child: Text(
                  '${gameProvider.timeLeft}s',
                  style: const TextStyle(
                    color: Colors.white,
                    fontWeight: FontWeight.bold,
                  ),
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }

  Widget _buildScoreCard(String teamName, int score, Color color) {
    return Column(
      children: [
        Text(
          teamName,
          style: TextStyle(
            fontSize: 16,
            fontWeight: FontWeight.bold,
            color: color,
          ),
        ),
        const SizedBox(height: 4),
        Text(
          score.toString(),
          style: TextStyle(
            fontSize: 24,
            fontWeight: FontWeight.bold,
            color: color,
          ),
        ),
      ],
    );
  }

  Widget _buildGameContent(GameProvider gameProvider, SettingsProvider settingsProvider) {
    if (gameProvider.gameState == GameState.waiting) {
      return const Center(
        child: CircularProgressIndicator(),
      );
    }

    if (gameProvider.currentQuestion == null) {
      return const Center(
        child: Text('Nenhuma pergunta disponível'),
      );
    }

    return SingleChildScrollView(
      padding: const EdgeInsets.all(16),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          // Estado do jogo
          if (gameProvider.gameState == GameState.paused)
            Container(
              padding: const EdgeInsets.all(16),
              margin: const EdgeInsets.only(bottom: 16),
              decoration: BoxDecoration(
                color: Colors.orange.withOpacity(0.1),
                borderRadius: BorderRadius.circular(8),
                border: Border.all(color: Colors.orange),
              ),
              child: const Row(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  Icon(Icons.pause, color: Colors.orange),
                  SizedBox(width: 8),
                  Text(
                    'Jogo Pausado',
                    style: TextStyle(
                      fontWeight: FontWeight.bold,
                      color: Colors.orange,
                    ),
                  ),
                ],
              ),
            ),

          // Indicador de equipe atual (multiplayer)
          if (gameProvider.gameMode == GameMode.multiplayer && 
              gameProvider.currentTeam != null &&
              !gameProvider.showAnswer)
            Container(
              padding: const EdgeInsets.all(12),
              margin: const EdgeInsets.only(bottom: 16),
              decoration: BoxDecoration(
                color: gameProvider.currentTeam == Team.A ? Colors.blue.withOpacity(0.1) : Colors.red.withOpacity(0.1),
                borderRadius: BorderRadius.circular(8),
                border: Border.all(
                  color: gameProvider.currentTeam == Team.A ? Colors.blue : Colors.red,
                ),
              ),
              child: Text(
                'Vez de: ${gameProvider.currentTeam == Team.A ? settingsProvider.settings.teamSettings.teamAName : settingsProvider.settings.teamSettings.teamBName}',
                style: TextStyle(
                  fontWeight: FontWeight.bold,
                  color: gameProvider.currentTeam == Team.A ? Colors.blue : Colors.red,
                ),
                textAlign: TextAlign.center,
              ),
            ),

          // Pergunta
          Card(
            child: Padding(
              padding: const EdgeInsets.all(16),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    'Categoria: ${gameProvider.currentQuestion!.category}',
                    style: Theme.of(context).textTheme.bodySmall?.copyWith(
                      color: Colors.grey[600],
                    ),
                  ),
                  const SizedBox(height: 8),
                  Text(
                    gameProvider.currentQuestion!.text,
                    style: Theme.of(context).textTheme.titleLarge?.copyWith(
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                ],
              ),
            ),
          ),

          const SizedBox(height: 16),

          // Opções de resposta
          ...gameProvider.currentQuestion!.options.asMap().entries.map((entry) {
            final index = entry.key;
            final option = entry.value;
            final letter = String.fromCharCode(65 + index); // A, B, C, D
            final isSelected = gameProvider.selectedAnswer == letter;
            final isCorrect = gameProvider.currentQuestion!.correctAnswer == letter;
            final showResult = gameProvider.showAnswer;

            Color? backgroundColor;
            Color? textColor;
            
            if (showResult) {
              if (isCorrect) {
                backgroundColor = Colors.green;
                textColor = Colors.white;
              } else if (isSelected && !isCorrect) {
                backgroundColor = Colors.red;
                textColor = Colors.white;
              }
            }

            return Container(
              margin: const EdgeInsets.only(bottom: 8),
              child: ElevatedButton(
                onPressed: (gameProvider.showAnswer || 
                           gameProvider.gameState == GameState.paused ||
                           (gameProvider.gameMode == GameMode.multiplayer && 
                            gameProvider.currentTeam == null))
                    ? null
                    : () => _selectAnswer(letter, gameProvider, settingsProvider),
                style: ElevatedButton.styleFrom(
                  backgroundColor: backgroundColor,
                  foregroundColor: textColor,
                  padding: const EdgeInsets.all(16),
                  alignment: Alignment.centerLeft,
                ),
                child: Row(
                  children: [
                    Container(
                      width: 32,
                      height: 32,
                      decoration: BoxDecoration(
                        shape: BoxShape.circle,
                        color: backgroundColor != null 
                            ? Colors.white.withOpacity(0.3)
                            : Theme.of(context).primaryColor,
                      ),
                      child: Center(
                        child: Text(
                          letter,
                          style: TextStyle(
                            fontWeight: FontWeight.bold,
                            color: backgroundColor != null ? Colors.white : Colors.white,
                          ),
                        ),
                      ),
                    ),
                    const SizedBox(width: 16),
                    Expanded(
                      child: Text(
                        option,
                        style: const TextStyle(fontSize: 16),
                      ),
                    ),
                    if (showResult && isCorrect)
                      const Icon(Icons.check, color: Colors.white),
                    if (showResult && isSelected && !isCorrect)
                      const Icon(Icons.close, color: Colors.white),
                  ],
                ),
              ),
            );
          }).toList(),

          // Resposta correta (quando mostrar resposta)
          if (gameProvider.showAnswer)
            Container(
              margin: const EdgeInsets.only(top: 16),
              padding: const EdgeInsets.all(16),
              decoration: BoxDecoration(
                color: Colors.green.withOpacity(0.1),
                borderRadius: BorderRadius.circular(8),
                border: Border.all(color: Colors.green),
              ),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  const Text(
                    'Resposta Correta:',
                    style: TextStyle(
                      fontWeight: FontWeight.bold,
                      color: Colors.green,
                    ),
                  ),
                  const SizedBox(height: 4),
                  Text(
                    '${gameProvider.currentQuestion!.correctAnswer}) ${gameProvider.currentQuestion!.correctAnswerText}',
                    style: const TextStyle(fontSize: 16),
                  ),
                ],
              ),
            ),
        ],
      ),
    );
  }

  Widget _buildGameControls(GameProvider gameProvider, SettingsProvider settingsProvider) {
    return Container(
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: Theme.of(context).cardColor,
        border: Border(
          top: BorderSide(
            color: Theme.of(context).dividerColor,
          ),
        ),
      ),
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          // Botões de seleção de equipe (multiplayer)
          if (gameProvider.gameMode == GameMode.multiplayer && 
              !gameProvider.showAnswer &&
              gameProvider.gameState == GameState.playing)
            Row(
              children: [
                Expanded(
                  child: ElevatedButton(
                    onPressed: gameProvider.currentTeam == Team.A 
                        ? null 
                        : () => gameProvider.selectTeam(Team.A),
                    style: ElevatedButton.styleFrom(
                      backgroundColor: Colors.blue,
                      foregroundColor: Colors.white,
                      padding: const EdgeInsets.symmetric(vertical: 12),
                    ),
                    child: Text(settingsProvider.settings.teamSettings.teamAName),
                  ),
                ),
                const SizedBox(width: 16),
                Expanded(
                  child: ElevatedButton(
                    onPressed: gameProvider.currentTeam == Team.B 
                        ? null 
                        : () => gameProvider.selectTeam(Team.B),
                    style: ElevatedButton.styleFrom(
                      backgroundColor: Colors.red,
                      foregroundColor: Colors.white,
                      padding: const EdgeInsets.symmetric(vertical: 12),
                    ),
                    child: Text(settingsProvider.settings.teamSettings.teamBName),
                  ),
                ),
              ],
            ),

          if (gameProvider.gameMode == GameMode.multiplayer && 
              !gameProvider.showAnswer &&
              gameProvider.gameState == GameState.playing)
            const SizedBox(height: 16),

          // Controles gerais
          Row(
            children: [
              Expanded(
                child: OutlinedButton.icon(
                  onPressed: () => gameProvider.skipQuestion(
                    settingsProvider.settings.gameSettings.timePerQuestion,
                  ),
                  icon: const Icon(Icons.skip_next),
                  label: const Text('Pular'),
                ),
              ),
              const SizedBox(width: 16),
              Expanded(
                child: ElevatedButton.icon(
                  onPressed: gameProvider.gameState == GameState.paused
                      ? () => gameProvider.resumeGame()
                      : () => gameProvider.pauseGame(),
                  icon: Icon(
                    gameProvider.gameState == GameState.paused 
                        ? Icons.play_arrow 
                        : Icons.pause,
                  ),
                  label: Text(
                    gameProvider.gameState == GameState.paused 
                        ? 'Continuar' 
                        : 'Pausar',
                  ),
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }

  void _selectAnswer(String answer, GameProvider gameProvider, SettingsProvider settingsProvider) {
    gameProvider.selectAnswer(
      answer,
      settingsProvider.settings.gameSettings.timePerQuestion,
      settingsProvider.settings.gameSettings.pointsPerCorrectAnswer,
      settingsProvider.settings.gameSettings.pointsPerIncorrectAnswer,
    );
  }

  void _showExitConfirmation(BuildContext context, GameProvider gameProvider) {
    showDialog(
      context: context,
      builder: (context) => AlertDialog(
        title: const Text('Sair do Jogo'),
        content: const Text('Tem certeza que deseja sair? O progresso será perdido.'),
        actions: [
          TextButton(
            onPressed: () => Navigator.of(context).pop(),
            child: const Text('Cancelar'),
          ),
          ElevatedButton(
            onPressed: () {
              Navigator.of(context).pop();
              gameProvider.resetGame();
              context.go('/');
            },
            style: ElevatedButton.styleFrom(
              backgroundColor: Colors.red,
              foregroundColor: Colors.white,
            ),
            child: const Text('Sair'),
          ),
        ],
      ),
    );
  }
}

