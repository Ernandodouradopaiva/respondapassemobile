import 'package:flutter/material.dart';
import '../../providers/game_provider.dart';

class CategorySelectionDialog extends StatefulWidget {
  final List<String> categories;
  final GameMode gameMode;
  final Function(List<String>) onCategoriesSelected;

  const CategorySelectionDialog({
    super.key,
    required this.categories,
    required this.gameMode,
    required this.onCategoriesSelected,
  });

  @override
  State<CategorySelectionDialog> createState() => _CategorySelectionDialogState();
}

class _CategorySelectionDialogState extends State<CategorySelectionDialog> {
  final Set<String> _selectedCategories = {};
  bool _selectAll = false;

  @override
  void initState() {
    super.initState();
    // Por padrão, selecionar todas as categorias
    _selectAll = true;
    _selectedCategories.addAll(widget.categories);
  }

  @override
  Widget build(BuildContext context) {
    return AlertDialog(
      title: Text(
        'Selecionar Categorias',
        style: Theme.of(context).textTheme.titleLarge?.copyWith(
          fontWeight: FontWeight.bold,
        ),
      ),
      content: SizedBox(
        width: double.maxFinite,
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            Text(
              'Modo: ${widget.gameMode == GameMode.multiplayer ? 'Multiplayer' : 'Singleplayer'}',
              style: Theme.of(context).textTheme.bodyMedium?.copyWith(
                color: widget.gameMode == GameMode.multiplayer ? Colors.blue : Colors.green,
                fontWeight: FontWeight.w500,
              ),
            ),
            const SizedBox(height: 16),
            
            // Opção "Selecionar Todas"
            CheckboxListTile(
              title: const Text(
                'Todas as Categorias',
                style: TextStyle(fontWeight: FontWeight.bold),
              ),
              value: _selectAll,
              onChanged: (value) {
                setState(() {
                  _selectAll = value ?? false;
                  if (_selectAll) {
                    _selectedCategories.clear();
                    _selectedCategories.addAll(widget.categories);
                  } else {
                    _selectedCategories.clear();
                  }
                });
              },
              controlAffinity: ListTileControlAffinity.leading,
            ),
            
            const Divider(),
            
            // Lista de categorias
            if (widget.categories.isNotEmpty)
              Flexible(
                child: ListView.builder(
                  shrinkWrap: true,
                  itemCount: widget.categories.length,
                  itemBuilder: (context, index) {
                    final category = widget.categories[index];
                    return CheckboxListTile(
                      title: Text(category),
                      value: _selectedCategories.contains(category),
                      onChanged: (value) {
                        setState(() {
                          if (value == true) {
                            _selectedCategories.add(category);
                          } else {
                            _selectedCategories.remove(category);
                          }
                          
                          // Atualizar o estado do "Selecionar Todas"
                          _selectAll = _selectedCategories.length == widget.categories.length;
                        });
                      },
                      controlAffinity: ListTileControlAffinity.leading,
                    );
                  },
                ),
              )
            else
              const Padding(
                padding: EdgeInsets.all(16),
                child: Text(
                  'Nenhuma categoria encontrada.',
                  style: TextStyle(
                    fontStyle: FontStyle.italic,
                    color: Colors.grey,
                  ),
                ),
              ),
          ],
        ),
      ),
      actions: [
        TextButton(
          onPressed: () => Navigator.of(context).pop(),
          child: const Text('Cancelar'),
        ),
        ElevatedButton(
          onPressed: _selectedCategories.isEmpty
              ? null
              : () {
                  Navigator.of(context).pop();
                  widget.onCategoriesSelected(_selectedCategories.toList());
                },
          child: const Text('Iniciar Jogo'),
        ),
      ],
    );
  }
}

