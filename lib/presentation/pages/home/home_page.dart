import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:provider/provider.dart';
import '../../providers/game_provider.dart';
import '../../providers/question_provider.dart';
import '../../widgets/common/category_selection_dialog.dart';

class HomePage extends StatelessWidget {
  const HomePage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text(
          'Responda ou Passe',
          style: TextStyle(
            fontWeight: FontWeight.bold,
            fontSize: 24,
          ),
        ),
        actions: [
          IconButton(
            icon: const Icon(Icons.help_outline),
            onPressed: () => context.push('/mirror-screen'),
          ),
          IconButton(
            icon: const Icon(Icons.favorite),
            onPressed: () => context.push('/support'),
          ),
          IconButton(
            icon: const Icon(Icons.settings),
            onPressed: () => context.push('/settings'),
          ),
        ],
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            // Hero Section
            Card(
              child: Padding(
                padding: const EdgeInsets.all(24),
                child: Column(
                  children: [
                    const Icon(
                      Icons.quiz,
                      size: 80,
                      color: Colors.blue,
                    ),
                    const SizedBox(height: 16),
                    Text(
                      'Responda ou Passe',
                      style: Theme.of(context).textTheme.headlineMedium?.copyWith(
                        fontWeight: FontWeight.bold,
                        color: Colors.blue,
                      ),
                      textAlign: TextAlign.center,
                    ),
                    const SizedBox(height: 8),
                    Text(
                      'O clássico jogo de perguntas e respostas, agora na sua tela! Desafie seus amigos ou jogue sozinho.',
                      style: Theme.of(context).textTheme.bodyLarge,
                      textAlign: TextAlign.center,
                    ),
                    const SizedBox(height: 24),
                    Row(
                      children: [
                        Expanded(
                          child: ElevatedButton.icon(
                            onPressed: () => _showCategorySelection(context, GameMode.multiplayer),
                            icon: const Icon(Icons.group),
                            label: const Text('Multiplayer'),
                            style: ElevatedButton.styleFrom(
                              backgroundColor: Colors.blue,
                              foregroundColor: Colors.white,
                              padding: const EdgeInsets.symmetric(vertical: 16),
                            ),
                          ),
                        ),
                        const SizedBox(width: 16),
                        Expanded(
                          child: ElevatedButton.icon(
                            onPressed: () => _showCategorySelection(context, GameMode.singleplayer),
                            icon: const Icon(Icons.person),
                            label: const Text('Singleplayer'),
                            style: ElevatedButton.styleFrom(
                              backgroundColor: Colors.green,
                              foregroundColor: Colors.white,
                              padding: const EdgeInsets.symmetric(vertical: 16),
                            ),
                          ),
                        ),
                      ],
                    ),
                    const SizedBox(height: 16),
                    OutlinedButton.icon(
                      onPressed: () => context.push('/create-questions'),
                      icon: const Icon(Icons.add),
                      label: const Text('Criar Perguntas'),
                      style: OutlinedButton.styleFrom(
                        padding: const EdgeInsets.symmetric(vertical: 16),
                      ),
                    ),
                  ],
                ),
              ),
            ),
            
            const SizedBox(height: 24),
            
            // Features Grid
            Text(
              'Funcionalidades',
              style: Theme.of(context).textTheme.headlineSmall?.copyWith(
                fontWeight: FontWeight.bold,
              ),
            ),
            const SizedBox(height: 16),
            
            GridView.count(
              shrinkWrap: true,
              physics: const NeverScrollableScrollPhysics(),
              crossAxisCount: 2,
              crossAxisSpacing: 16,
              mainAxisSpacing: 16,
              childAspectRatio: 1.2,
              children: [
                _buildFeatureCard(
                  context,
                  Icons.flash_on,
                  'Jogo Dinâmico',
                  'Responda rápido e acumule pontos. A agilidade é crucial!',
                  Colors.orange,
                ),
                _buildFeatureCard(
                  context,
                  Icons.psychology,
                  'Perguntas Personalizadas',
                  'Crie seus próprios questionários com temas variados.',
                  Colors.purple,
                ),
                _buildFeatureCard(
                  context,
                  Icons.settings,
                  'Configurável',
                  'Ajuste tempo, pontuação e regras para uma experiência única.',
                  Colors.teal,
                ),
                _buildFeatureCard(
                  context,
                  Icons.file_download,
                  'Import/Export CSV',
                  'Gerencie questionários facilmente com arquivos CSV.',
                  Colors.indigo,
                ),
              ],
            ),
            
            const SizedBox(height: 24),
            
            // How to Play
            Card(
              child: Padding(
                padding: const EdgeInsets.all(16),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      'Como Jogar?',
                      style: Theme.of(context).textTheme.titleLarge?.copyWith(
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                    const SizedBox(height: 12),
                    const Text('• Selecione uma categoria de perguntas'),
                    const Text('• No modo multiplayer, as equipes se alternam'),
                    const Text('• Responda dentro do tempo limite'),
                    const Text('• Acumule pontos com respostas corretas'),
                    const Text('• O primeiro a atingir a meta vence!'),
                  ],
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildFeatureCard(BuildContext context, IconData icon, String title, String description, Color color) {
    return Card(
      child: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Icon(
              icon,
              size: 40,
              color: color,
            ),
            const SizedBox(height: 8),
            Text(
              title,
              style: Theme.of(context).textTheme.titleMedium?.copyWith(
                fontWeight: FontWeight.bold,
              ),
              textAlign: TextAlign.center,
            ),
            const SizedBox(height: 4),
            Text(
              description,
              style: Theme.of(context).textTheme.bodySmall,
              textAlign: TextAlign.center,
              maxLines: 3,
              overflow: TextOverflow.ellipsis,
            ),
          ],
        ),
      ),
    );
  }

  void _showCategorySelection(BuildContext context, GameMode gameMode) {
    final questionProvider = context.read<QuestionProvider>();
    
    if (questionProvider.questions.isEmpty) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(
          content: Text('Nenhuma pergunta encontrada. Crie algumas perguntas primeiro!'),
          backgroundColor: Colors.red,
        ),
      );
      return;
    }

    showDialog(
      context: context,
      builder: (context) => CategorySelectionDialog(
        categories: questionProvider.categories,
        gameMode: gameMode,
        onCategoriesSelected: (selectedCategories) {
          final gameProvider = context.read<GameProvider>();
          gameProvider.setGameMode(gameMode);
          gameProvider.setSelectedCategories(selectedCategories);
          context.push('/game');
        },
      ),
    );
  }
}

