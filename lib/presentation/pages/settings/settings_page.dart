import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../../providers/settings_provider.dart';
import '../../../domain/entities/settings.dart';

class SettingsPage extends StatefulWidget {
  const SettingsPage({super.key});

  @override
  State<SettingsPage> createState() => _SettingsPageState();
}

class _SettingsPageState extends State<SettingsPage> with TickerProviderStateMixin {
  late TabController _tabController;
  
  // Controllers para os campos de texto
  final _timePerQuestionController = TextEditingController();
  final _pointsCorrectController = TextEditingController();
  final _pointsIncorrectController = TextEditingController();
  final _targetScoreController = TextEditingController();
  final _answerTimeLimitController = TextEditingController();
  final _teamANameController = TextEditingController();
  final _teamBNameController = TextEditingController();
  
  // Valores para sliders
  double _sfxVolume = 0.7;
  double _bgmVolume = 0.5;

  @override
  void initState() {
    super.initState();
    _tabController = TabController(length: 3, vsync: this);
    _loadCurrentSettings();
  }

  @override
  void dispose() {
    _tabController.dispose();
    _timePerQuestionController.dispose();
    _pointsCorrectController.dispose();
    _pointsIncorrectController.dispose();
    _targetScoreController.dispose();
    _answerTimeLimitController.dispose();
    _teamANameController.dispose();
    _teamBNameController.dispose();
    super.dispose();
  }

  void _loadCurrentSettings() {
    final settingsProvider = context.read<SettingsProvider>();
    final settings = settingsProvider.settings;
    
    _timePerQuestionController.text = settings.gameSettings.timePerQuestion.toString();
    _pointsCorrectController.text = settings.gameSettings.pointsPerCorrectAnswer.toString();
    _pointsIncorrectController.text = settings.gameSettings.pointsPerIncorrectAnswer.toString();
    _targetScoreController.text = settings.gameSettings.targetScore.toString();
    _answerTimeLimitController.text = settings.gameSettings.answerTimeLimit.toString();
    _teamANameController.text = settings.teamSettings.teamAName;
    _teamBNameController.text = settings.teamSettings.teamBName;
    _sfxVolume = settings.gameSettings.sfxVolume;
    _bgmVolume = settings.gameSettings.bgmVolume;
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Configurações'),
        bottom: TabBar(
          controller: _tabController,
          tabs: const [
            Tab(icon: Icon(Icons.gamepad), text: 'Jogo'),
            Tab(icon: Icon(Icons.group), text: 'Equipes'),
            Tab(icon: Icon(Icons.volume_up), text: 'Áudio'),
          ],
        ),
      ),
      body: Consumer<SettingsProvider>(
        builder: (context, settingsProvider, child) {
          if (settingsProvider.error != null) {
            WidgetsBinding.instance.addPostFrameCallback((_) {
              ScaffoldMessenger.of(context).showSnackBar(
                SnackBar(
                  content: Text(settingsProvider.error!),
                  backgroundColor: Colors.red,
                ),
              );
            });
          }

          return Column(
            children: [
              Expanded(
                child: TabBarView(
                  controller: _tabController,
                  children: [
                    _buildGameTab(),
                    _buildTeamsTab(),
                    _buildAudioTab(),
                  ],
                ),
              ),
              _buildActionButtons(settingsProvider),
            ],
          );
        },
      ),
    );
  }

  Widget _buildGameTab() {
    return SingleChildScrollView(
      padding: const EdgeInsets.all(16),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          Card(
            child: Padding(
              padding: const EdgeInsets.all(16),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    'Regras do Jogo',
                    style: Theme.of(context).textTheme.titleLarge?.copyWith(
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                  const SizedBox(height: 16),
                  
                  TextFormField(
                    controller: _timePerQuestionController,
                    decoration: const InputDecoration(
                      labelText: 'Tempo por Pergunta (segundos)',
                      border: OutlineInputBorder(),
                      helperText: 'Tempo limite para responder cada pergunta',
                    ),
                    keyboardType: TextInputType.number,
                  ),
                  
                  const SizedBox(height: 16),
                  
                  TextFormField(
                    controller: _pointsCorrectController,
                    decoration: const InputDecoration(
                      labelText: 'Pontos por Acerto',
                      border: OutlineInputBorder(),
                      helperText: 'Pontos ganhos ao responder corretamente',
                    ),
                    keyboardType: TextInputType.number,
                  ),
                  
                  const SizedBox(height: 16),
                  
                  TextFormField(
                    controller: _pointsIncorrectController,
                    decoration: const InputDecoration(
                      labelText: 'Pontos Perdidos por Erro',
                      border: OutlineInputBorder(),
                      helperText: 'Pontos perdidos ao responder incorretamente',
                    ),
                    keyboardType: TextInputType.number,
                  ),
                  
                  const SizedBox(height: 16),
                  
                  TextFormField(
                    controller: _targetScoreController,
                    decoration: const InputDecoration(
                      labelText: 'Pontuação Alvo',
                      border: OutlineInputBorder(),
                      helperText: 'Pontuação necessária para vencer',
                    ),
                    keyboardType: TextInputType.number,
                  ),
                  
                  const SizedBox(height: 16),
                  
                  TextFormField(
                    controller: _answerTimeLimitController,
                    decoration: const InputDecoration(
                      labelText: 'Tempo Limite para Resposta (segundos)',
                      border: OutlineInputBorder(),
                      helperText: 'Tempo para responder após selecionar equipe',
                    ),
                    keyboardType: TextInputType.number,
                  ),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildTeamsTab() {
    return SingleChildScrollView(
      padding: const EdgeInsets.all(16),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          Card(
            child: Padding(
              padding: const EdgeInsets.all(16),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    'Nomes das Equipes',
                    style: Theme.of(context).textTheme.titleLarge?.copyWith(
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                  const SizedBox(height: 16),
                  
                  TextFormField(
                    controller: _teamANameController,
                    decoration: const InputDecoration(
                      labelText: 'Nome da Equipe A',
                      border: OutlineInputBorder(),
                      prefixIcon: Icon(Icons.group, color: Colors.blue),
                    ),
                  ),
                  
                  const SizedBox(height: 16),
                  
                  TextFormField(
                    controller: _teamBNameController,
                    decoration: const InputDecoration(
                      labelText: 'Nome da Equipe B',
                      border: OutlineInputBorder(),
                      prefixIcon: Icon(Icons.group, color: Colors.red),
                    ),
                  ),
                ],
              ),
            ),
          ),
          
          const SizedBox(height: 16),
          
          Card(
            child: Padding(
              padding: const EdgeInsets.all(16),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    'Cores das Equipes',
                    style: Theme.of(context).textTheme.titleLarge?.copyWith(
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                  const SizedBox(height: 16),
                  
                  ListTile(
                    leading: Container(
                      width: 40,
                      height: 40,
                      decoration: const BoxDecoration(
                        color: Colors.blue,
                        shape: BoxShape.circle,
                      ),
                    ),
                    title: const Text('Cor da Equipe A'),
                    subtitle: const Text('Azul (padrão)'),
                    trailing: const Icon(Icons.arrow_forward_ios),
                    onTap: () {
                      // TODO: Implementar seletor de cor
                      ScaffoldMessenger.of(context).showSnackBar(
                        const SnackBar(
                          content: Text('Seletor de cor será implementado em breve'),
                        ),
                      );
                    },
                  ),
                  
                  const Divider(),
                  
                  ListTile(
                    leading: Container(
                      width: 40,
                      height: 40,
                      decoration: const BoxDecoration(
                        color: Colors.red,
                        shape: BoxShape.circle,
                      ),
                    ),
                    title: const Text('Cor da Equipe B'),
                    subtitle: const Text('Vermelho (padrão)'),
                    trailing: const Icon(Icons.arrow_forward_ios),
                    onTap: () {
                      // TODO: Implementar seletor de cor
                      ScaffoldMessenger.of(context).showSnackBar(
                        const SnackBar(
                          content: Text('Seletor de cor será implementado em breve'),
                        ),
                      );
                    },
                  ),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildAudioTab() {
    return SingleChildScrollView(
      padding: const EdgeInsets.all(16),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          Card(
            child: Padding(
              padding: const EdgeInsets.all(16),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    'Volumes',
                    style: Theme.of(context).textTheme.titleLarge?.copyWith(
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                  const SizedBox(height: 16),
                  
                  Text(
                    'Efeitos Sonoros: ${(_sfxVolume * 100).round()}%',
                    style: Theme.of(context).textTheme.bodyLarge,
                  ),
                  Slider(
                    value: _sfxVolume,
                    onChanged: (value) {
                      setState(() {
                        _sfxVolume = value;
                      });
                    },
                    min: 0.0,
                    max: 1.0,
                    divisions: 10,
                  ),
                  
                  const SizedBox(height: 16),
                  
                  Text(
                    'Música de Fundo: ${(_bgmVolume * 100).round()}%',
                    style: Theme.of(context).textTheme.bodyLarge,
                  ),
                  Slider(
                    value: _bgmVolume,
                    onChanged: (value) {
                      setState(() {
                        _bgmVolume = value;
                      });
                    },
                    min: 0.0,
                    max: 1.0,
                    divisions: 10,
                  ),
                ],
              ),
            ),
          ),
          
          const SizedBox(height: 16),
          
          Card(
            child: Padding(
              padding: const EdgeInsets.all(16),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    'Arquivos de Áudio',
                    style: Theme.of(context).textTheme.titleLarge?.copyWith(
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                  const SizedBox(height: 16),
                  
                  const ListTile(
                    leading: Icon(Icons.check_circle, color: Colors.green),
                    title: Text('Som de Acerto'),
                    subtitle: Text('correct_answer.mp3'),
                  ),
                  
                  const ListTile(
                    leading: Icon(Icons.cancel, color: Colors.red),
                    title: Text('Som de Erro'),
                    subtitle: Text('incorrect_answer.mp3'),
                  ),
                  
                  const ListTile(
                    leading: Icon(Icons.touch_app, color: Colors.blue),
                    title: Text('Som de Seleção'),
                    subtitle: Text('select_team.mp3'),
                  ),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildActionButtons(SettingsProvider settingsProvider) {
    return Container(
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: Theme.of(context).cardColor,
        border: Border(
          top: BorderSide(color: Theme.of(context).dividerColor),
        ),
      ),
      child: Row(
        children: [
          Expanded(
            child: OutlinedButton.icon(
              onPressed: settingsProvider.isLoading ? null : _resetToDefaults,
              icon: const Icon(Icons.refresh),
              label: const Text('Restaurar Padrões'),
              style: OutlinedButton.styleFrom(
                foregroundColor: Colors.red,
                side: const BorderSide(color: Colors.red),
              ),
            ),
          ),
          const SizedBox(width: 16),
          Expanded(
            child: ElevatedButton.icon(
              onPressed: settingsProvider.isLoading ? null : _saveSettings,
              icon: settingsProvider.isLoading
                  ? const SizedBox(
                      width: 16,
                      height: 16,
                      child: CircularProgressIndicator(strokeWidth: 2),
                    )
                  : const Icon(Icons.save),
              label: const Text('Salvar'),
            ),
          ),
        ],
      ),
    );
  }

  void _saveSettings() {
    final settingsProvider = context.read<SettingsProvider>();
    
    final gameSettings = GameSettings(
      timePerQuestion: int.tryParse(_timePerQuestionController.text) ?? 30,
      pointsPerCorrectAnswer: int.tryParse(_pointsCorrectController.text) ?? 10,
      pointsPerIncorrectAnswer: int.tryParse(_pointsIncorrectController.text) ?? 5,
      targetScore: int.tryParse(_targetScoreController.text) ?? 100,
      answerTimeLimit: int.tryParse(_answerTimeLimitController.text) ?? 15,
      sfxVolume: _sfxVolume,
      bgmVolume: _bgmVolume,
    );
    
    final teamSettings = TeamSettings(
      teamAName: _teamANameController.text.trim().isEmpty 
          ? 'Equipe A' 
          : _teamANameController.text.trim(),
      teamBName: _teamBNameController.text.trim().isEmpty 
          ? 'Equipe B' 
          : _teamBNameController.text.trim(),
      teamAColor: '#2563eb',
      teamBColor: '#dc2626',
    );
    
    final appSettings = AppSettings(
      gameSettings: gameSettings,
      teamSettings: teamSettings,
    );
    
    settingsProvider.updateSettings(appSettings).then((_) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(
          content: Text('Configurações salvas com sucesso!'),
          backgroundColor: Colors.green,
        ),
      );
    });
  }

  void _resetToDefaults() {
    showDialog(
      context: context,
      builder: (context) => AlertDialog(
        title: const Text('Restaurar Padrões'),
        content: const Text('Tem certeza que deseja restaurar todas as configurações para os valores padrão?'),
        actions: [
          TextButton(
            onPressed: () => Navigator.of(context).pop(),
            child: const Text('Cancelar'),
          ),
          ElevatedButton(
            onPressed: () {
              Navigator.of(context).pop();
              final settingsProvider = context.read<SettingsProvider>();
              settingsProvider.resetToDefaults().then((_) {
                _loadCurrentSettings();
                setState(() {});
                ScaffoldMessenger.of(context).showSnackBar(
                  const SnackBar(
                    content: Text('Configurações restauradas para os padrões!'),
                    backgroundColor: Colors.green,
                  ),
                );
              });
            },
            style: ElevatedButton.styleFrom(
              backgroundColor: Colors.red,
              foregroundColor: Colors.white,
            ),
            child: const Text('Restaurar'),
          ),
        ],
      ),
    );
  }
}

