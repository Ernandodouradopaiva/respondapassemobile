import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../../providers/question_provider.dart';
import '../../../domain/entities/question.dart';

class CreateQuestionsPage extends StatefulWidget {
  const CreateQuestionsPage({super.key});

  @override
  State<CreateQuestionsPage> createState() => _CreateQuestionsPageState();
}

class _CreateQuestionsPageState extends State<CreateQuestionsPage> {
  final _formKey = GlobalKey<FormState>();
  final _textController = TextEditingController();
  final _categoryController = TextEditingController();
  final List<TextEditingController> _optionControllers = List.generate(4, (_) => TextEditingController());
  
  String _correctAnswer = 'A';
  Question? _editingQuestion;

  @override
  void dispose() {
    _textController.dispose();
    _categoryController.dispose();
    for (final controller in _optionControllers) {
      controller.dispose();
    }
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text(_editingQuestion == null ? 'Criar Pergunta' : 'Editar Pergunta'),
        actions: [
          if (_editingQuestion != null)
            IconButton(
              icon: const Icon(Icons.clear),
              onPressed: _clearForm,
            ),
        ],
      ),
      body: Consumer<QuestionProvider>(
        builder: (context, questionProvider, child) {
          if (questionProvider.error != null) {
            WidgetsBinding.instance.addPostFrameCallback((_) {
              ScaffoldMessenger.of(context).showSnackBar(
                SnackBar(
                  content: Text(questionProvider.error!),
                  backgroundColor: Colors.red,
                ),
              );
              questionProvider.clearError();
            });
          }

          return Column(
            children: [
              // Formulário
              Expanded(
                child: SingleChildScrollView(
                  padding: const EdgeInsets.all(16),
                  child: Form(
                    key: _formKey,
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.stretch,
                      children: [
                        // Texto da pergunta
                        TextFormField(
                          controller: _textController,
                          decoration: const InputDecoration(
                            labelText: 'Texto da Pergunta',
                            border: OutlineInputBorder(),
                          ),
                          maxLines: 3,
                          validator: (value) {
                            if (value == null || value.trim().isEmpty) {
                              return 'Por favor, insira o texto da pergunta';
                            }
                            return null;
                          },
                        ),
                        
                        const SizedBox(height: 16),
                        
                        // Opções
                        Text(
                          'Opções de Resposta',
                          style: Theme.of(context).textTheme.titleMedium?.copyWith(
                            fontWeight: FontWeight.bold,
                          ),
                        ),
                        const SizedBox(height: 8),
                        
                        ...List.generate(4, (index) {
                          final letter = String.fromCharCode(65 + index);
                          return Padding(
                            padding: const EdgeInsets.only(bottom: 8),
                            child: Row(
                              children: [
                                Radio<String>(
                                  value: letter,
                                  groupValue: _correctAnswer,
                                  onChanged: (value) {
                                    setState(() {
                                      _correctAnswer = value!;
                                    });
                                  },
                                ),
                                Text(
                                  '$letter)',
                                  style: const TextStyle(fontWeight: FontWeight.bold),
                                ),
                                const SizedBox(width: 8),
                                Expanded(
                                  child: TextFormField(
                                    controller: _optionControllers[index],
                                    decoration: InputDecoration(
                                      hintText: 'Opção $letter',
                                      border: const OutlineInputBorder(),
                                      contentPadding: const EdgeInsets.symmetric(
                                        horizontal: 12,
                                        vertical: 8,
                                      ),
                                    ),
                                    validator: (value) {
                                      if (value == null || value.trim().isEmpty) {
                                        return 'Opção obrigatória';
                                      }
                                      return null;
                                    },
                                  ),
                                ),
                              ],
                            ),
                          );
                        }),
                        
                        const SizedBox(height: 16),
                        
                        // Categoria
                        TextFormField(
                          controller: _categoryController,
                          decoration: const InputDecoration(
                            labelText: 'Categoria',
                            border: OutlineInputBorder(),
                          ),
                          validator: (value) {
                            if (value == null || value.trim().isEmpty) {
                              return 'Por favor, insira a categoria';
                            }
                            return null;
                          },
                        ),
                        
                        const SizedBox(height: 24),
                        
                        // Botões
                        Row(
                          children: [
                            if (_editingQuestion != null) ...[
                              Expanded(
                                child: OutlinedButton(
                                  onPressed: _clearForm,
                                  child: const Text('Cancelar'),
                                ),
                              ),
                              const SizedBox(width: 16),
                            ],
                            Expanded(
                              child: ElevatedButton(
                                onPressed: questionProvider.isLoading ? null : _saveQuestion,
                                child: questionProvider.isLoading
                                    ? const SizedBox(
                                        height: 20,
                                        width: 20,
                                        child: CircularProgressIndicator(strokeWidth: 2),
                                      )
                                    : Text(_editingQuestion == null ? 'Criar Pergunta' : 'Salvar Alterações'),
                              ),
                            ),
                          ],
                        ),
                      ],
                    ),
                  ),
                ),
              ),
              
              // Lista de perguntas
              Container(
                height: 300,
                decoration: BoxDecoration(
                  color: Theme.of(context).cardColor,
                  border: Border(
                    top: BorderSide(color: Theme.of(context).dividerColor),
                  ),
                ),
                child: Column(
                  children: [
                    Padding(
                      padding: const EdgeInsets.all(16),
                      child: Row(
                        mainAxisAlignment: MainAxisAlignment.spaceBetween,
                        children: [
                          Text(
                            'Perguntas Cadastradas (${questionProvider.questions.length})',
                            style: Theme.of(context).textTheme.titleMedium?.copyWith(
                              fontWeight: FontWeight.bold,
                            ),
                          ),
                          if (questionProvider.questions.isNotEmpty)
                            PopupMenuButton<String>(
                              onSelected: (value) {
                                if (value == 'export') {
                                  _exportQuestions();
                                } else if (value == 'import') {
                                  _importQuestions();
                                }
                              },
                              itemBuilder: (context) => [
                                const PopupMenuItem(
                                  value: 'export',
                                  child: Row(
                                    children: [
                                      Icon(Icons.download),
                                      SizedBox(width: 8),
                                      Text('Exportar CSV'),
                                    ],
                                  ),
                                ),
                                const PopupMenuItem(
                                  value: 'import',
                                  child: Row(
                                    children: [
                                      Icon(Icons.upload),
                                      SizedBox(width: 8),
                                      Text('Importar CSV'),
                                    ],
                                  ),
                                ),
                              ],
                            ),
                        ],
                      ),
                    ),
                    Expanded(
                      child: questionProvider.isLoading
                          ? const Center(child: CircularProgressIndicator())
                          : questionProvider.questions.isEmpty
                              ? const Center(
                                  child: Text(
                                    'Nenhuma pergunta cadastrada.\nCrie sua primeira pergunta!',
                                    textAlign: TextAlign.center,
                                    style: TextStyle(
                                      fontSize: 16,
                                      color: Colors.grey,
                                    ),
                                  ),
                                )
                              : ListView.builder(
                                  itemCount: questionProvider.questions.length,
                                  itemBuilder: (context, index) {
                                    final question = questionProvider.questions[index];
                                    return Card(
                                      margin: const EdgeInsets.symmetric(horizontal: 16, vertical: 4),
                                      child: ListTile(
                                        title: Text(
                                          question.text,
                                          maxLines: 2,
                                          overflow: TextOverflow.ellipsis,
                                        ),
                                        subtitle: Text(
                                          'Categoria: ${question.category} | Resposta: ${question.correctAnswer}',
                                        ),
                                        trailing: Row(
                                          mainAxisSize: MainAxisSize.min,
                                          children: [
                                            IconButton(
                                              icon: const Icon(Icons.edit),
                                              onPressed: () => _editQuestion(question),
                                            ),
                                            IconButton(
                                              icon: const Icon(Icons.delete, color: Colors.red),
                                              onPressed: () => _deleteQuestion(question),
                                            ),
                                          ],
                                        ),
                                      ),
                                    );
                                  },
                                ),
                    ),
                  ],
                ),
              ),
            ],
          );
        },
      ),
    );
  }

  void _saveQuestion() {
    if (!_formKey.currentState!.validate()) {
      return;
    }

    final question = Question(
      id: _editingQuestion?.id ?? '',
      text: _textController.text.trim(),
      options: _optionControllers.map((controller) => controller.text.trim()).toList(),
      correctAnswer: _correctAnswer,
      category: _categoryController.text.trim(),
    );

    final questionProvider = context.read<QuestionProvider>();

    if (_editingQuestion == null) {
      questionProvider.addQuestion(question);
    } else {
      questionProvider.updateQuestion(question);
    }

    _clearForm();
  }

  void _clearForm() {
    setState(() {
      _editingQuestion = null;
      _textController.clear();
      _categoryController.clear();
      for (final controller in _optionControllers) {
        controller.clear();
      }
      _correctAnswer = 'A';
    });
  }

  void _editQuestion(Question question) {
    setState(() {
      _editingQuestion = question;
      _textController.text = question.text;
      _categoryController.text = question.category;
      for (int i = 0; i < question.options.length && i < _optionControllers.length; i++) {
        _optionControllers[i].text = question.options[i];
      }
      _correctAnswer = question.correctAnswer;
    });
  }

  void _deleteQuestion(Question question) {
    showDialog(
      context: context,
      builder: (context) => AlertDialog(
        title: const Text('Excluir Pergunta'),
        content: const Text('Tem certeza que deseja excluir esta pergunta?'),
        actions: [
          TextButton(
            onPressed: () => Navigator.of(context).pop(),
            child: const Text('Cancelar'),
          ),
          ElevatedButton(
            onPressed: () {
              Navigator.of(context).pop();
              context.read<QuestionProvider>().deleteQuestion(question.id);
            },
            style: ElevatedButton.styleFrom(
              backgroundColor: Colors.red,
              foregroundColor: Colors.white,
            ),
            child: const Text('Excluir'),
          ),
        ],
      ),
    );
  }

  void _exportQuestions() {
    // TODO: Implementar exportação CSV
    ScaffoldMessenger.of(context).showSnackBar(
      const SnackBar(
        content: Text('Funcionalidade de exportação será implementada em breve'),
      ),
    );
  }

  void _importQuestions() {
    // TODO: Implementar importação CSV
    ScaffoldMessenger.of(context).showSnackBar(
      const SnackBar(
        content: Text('Funcionalidade de importação será implementada em breve'),
      ),
    );
  }
}

