import 'package:flutter/material.dart';

class MirrorScreenPage extends StatelessWidget {
  const MirrorScreenPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Como Usar'),
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            // Header
            Card(
              child: Padding(
                padding: const EdgeInsets.all(24),
                child: Column(
                  children: [
                    const Icon(
                      Icons.help_outline,
                      size: 80,
                      color: Colors.blue,
                    ),
                    const SizedBox(height: 16),
                    Text(
                      'Como Jogar',
                      style: Theme.of(context).textTheme.headlineSmall?.copyWith(
                        fontWeight: FontWeight.bold,
                        color: Colors.blue,
                      ),
                      textAlign: TextAlign.center,
                    ),
                    const SizedBox(height: 8),
                    Text(
                      'Aprenda a usar todas as funcionalidades do Responda ou Passe!',
                      style: Theme.of(context).textTheme.bodyLarge,
                      textAlign: TextAlign.center,
                    ),
                  ],
                ),
              ),
            ),
            
            const SizedBox(height: 24),
            
            // Instruções do jogo
            _buildInstructionCard(
              context,
              Icons.play_arrow,
              'Iniciando um Jogo',
              [
                '1. Na tela inicial, escolha entre Singleplayer ou Multiplayer',
                '2. Selecione as categorias de perguntas que deseja jogar',
                '3. Clique em "Iniciar Jogo" para começar',
              ],
              Colors.green,
            ),
            
            const SizedBox(height: 16),
            
            _buildInstructionCard(
              context,
              Icons.group,
              'Modo Multiplayer',
              [
                '1. Duas equipes se alternam para responder',
                '2. Quando uma pergunta aparecer, a equipe deve tocar em seu botão',
                '3. Após selecionar a equipe, escolha a resposta',
                '4. Pontos são dados por respostas corretas',
                '5. A primeira equipe a atingir a meta vence!',
              ],
              Colors.blue,
            ),
            
            const SizedBox(height: 16),
            
            _buildInstructionCard(
              context,
              Icons.person,
              'Modo Singleplayer',
              [
                '1. Jogue sozinho contra o tempo',
                '2. Responda o máximo de perguntas corretamente',
                '3. Acumule pontos e tente bater seu recorde',
                '4. Perguntas erradas reduzem sua pontuação',
              ],
              Colors.orange,
            ),
            
            const SizedBox(height: 16),
            
            _buildInstructionCard(
              context,
              Icons.add,
              'Criando Perguntas',
              [
                '1. Acesse "Criar Perguntas" na tela inicial',
                '2. Preencha o texto da pergunta',
                '3. Adicione 4 opções de resposta (A, B, C, D)',
                '4. Marque a resposta correta',
                '5. Defina uma categoria para organizar',
                '6. Clique em "Criar Pergunta" para salvar',
              ],
              Colors.purple,
            ),
            
            const SizedBox(height: 16),
            
            _buildInstructionCard(
              context,
              Icons.settings,
              'Configurações',
              [
                '1. Acesse as configurações pelo ícone de engrenagem',
                '2. Ajuste tempo por pergunta e pontuação',
                '3. Personalize nomes e cores das equipes',
                '4. Configure volumes de áudio',
                '5. Salve as alterações',
              ],
              Colors.teal,
            ),
            
            const SizedBox(height: 16),
            
            _buildInstructionCard(
              context,
              Icons.file_upload,
              'Importar/Exportar',
              [
                '1. Na tela de criar perguntas, use o menu (⋮)',
                '2. Exporte suas perguntas em formato CSV',
                '3. Importe perguntas de arquivos CSV',
                '4. Formato: texto,opçãoA,opçãoB,opçãoC,opçãoD,resposta,categoria',
              ],
              Colors.indigo,
            ),
            
            const SizedBox(height: 24),
            
            // Dicas
            Card(
              color: Colors.amber[50],
              child: Padding(
                padding: const EdgeInsets.all(16),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Row(
                      children: [
                        const Icon(Icons.lightbulb, color: Colors.amber, size: 32),
                        const SizedBox(width: 12),
                        Text(
                          'Dicas Importantes',
                          style: Theme.of(context).textTheme.titleLarge?.copyWith(
                            fontWeight: FontWeight.bold,
                            color: Colors.amber[800],
                          ),
                        ),
                      ],
                    ),
                    const SizedBox(height: 16),
                    
                    const Text('💡 Crie categorias variadas para tornar o jogo mais interessante'),
                    const SizedBox(height: 8),
                    const Text('💡 Ajuste o tempo por pergunta conforme a dificuldade'),
                    const SizedBox(height: 8),
                    const Text('💡 Use perguntas de diferentes níveis de dificuldade'),
                    const SizedBox(height: 8),
                    const Text('💡 No modo multiplayer, seja rápido para selecionar sua equipe'),
                    const SizedBox(height: 8),
                    const Text('💡 Exporte suas perguntas para fazer backup'),
                  ],
                ),
              ),
            ),
            
            const SizedBox(height: 24),
            
            // Suporte
            Card(
              child: Padding(
                padding: const EdgeInsets.all(16),
                child: Column(
                  children: [
                    const Icon(
                      Icons.support_agent,
                      size: 48,
                      color: Colors.blue,
                    ),
                    const SizedBox(height: 12),
                    Text(
                      'Precisa de Ajuda?',
                      style: Theme.of(context).textTheme.titleLarge?.copyWith(
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                    const SizedBox(height: 8),
                    const Text(
                      'Se você encontrou algum problema ou tem sugestões, entre em contato conosco através da página de suporte.',
                      textAlign: TextAlign.center,
                    ),
                    const SizedBox(height: 16),
                    ElevatedButton.icon(
                      onPressed: () => Navigator.of(context).pushNamed('/support'),
                      icon: const Icon(Icons.contact_support),
                      label: const Text('Ir para Suporte'),
                    ),
                  ],
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildInstructionCard(
    BuildContext context,
    IconData icon,
    String title,
    List<String> instructions,
    Color color,
  ) {
    return Card(
      child: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              children: [
                Icon(icon, color: color, size: 32),
                const SizedBox(width: 12),
                Expanded(
                  child: Text(
                    title,
                    style: Theme.of(context).textTheme.titleLarge?.copyWith(
                      fontWeight: FontWeight.bold,
                      color: color,
                    ),
                  ),
                ),
              ],
            ),
            const SizedBox(height: 16),
            
            ...instructions.map((instruction) => Padding(
              padding: const EdgeInsets.only(bottom: 8),
              child: Text(
                instruction,
                style: const TextStyle(fontSize: 16),
              ),
            )).toList(),
          ],
        ),
      ),
    );
  }
}

