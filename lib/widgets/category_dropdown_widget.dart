import 'package:flutter/material.dart';
import 'package:flutter_financial_dashboard/utilities/category_provider.dart';
import 'package:provider/provider.dart';

class CategoryDropdownWidget extends StatefulWidget {
  final String? selected;
  final ValueChanged<String?> onChanged;
  const CategoryDropdownWidget({
    super.key,
    required this.selected,
    required this.onChanged,
  });

  @override
  State<CategoryDropdownWidget> createState() => _CategoryDropdownWidgetState();
}

class _CategoryDropdownWidgetState extends State<CategoryDropdownWidget> {
  @override
  Widget build(BuildContext context) {
    final provider = context.watch<CategoryProvider>();
    final categories = provider.categories;
    if (widget.selected != null && !categories.contains(widget.selected)) {
      WidgetsBinding.instance.addPostFrameCallback((_) {
        widget.onChanged(null);
      });
    }
    return DropdownButtonFormField<String>(
      initialValue: provider.categories.contains(widget.selected)
          ? widget.selected
          : null,
      decoration: const InputDecoration(
        labelText: "Категория",
        border: OutlineInputBorder(),
      ),
      items: [
        ...provider.categories.map(
          (c) => DropdownMenuItem(
            value: c,
            child: Row(
              children: [
                Container(child: Text(c)),
                IconButton(
                  onPressed: () => _editCategory(context, provider, c),
                  icon: const Icon(Icons.edit, size: 18),
                ),
                IconButton(
                  onPressed: () => provider.removeCategory(c),
                  icon: const Icon(Icons.delete, size: 18),
                ),
              ],
            ),
          ),
        ),
        DropdownMenuItem(
          value: '___add_new___',
          child: Row(
            children: [
              Icon(Icons.add, color: Colors.blue),
              SizedBox(width: 8),
              Text("Добавить категорию"),
            ],
          ),
        ),
      ],
      onChanged: (value) {
        if (value == "___add_new___") {
          _addCategory(context, provider);
        } else {
          widget.onChanged(value);
        }
      },
    );
  }

  void _editCategory(
    BuildContext context,
    CategoryProvider provider,
    String oldName,
  ) {
    final controller = TextEditingController(text: oldName);
    showDialog(
      context: context,
      builder: (_) => AlertDialog(
        title: const Text('Переименовать категорию'),
        content: TextField(
          controller: controller,
          decoration: const InputDecoration(labelText: "Новое название"),
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(context),
            child: const Text("Отмена"),
          ),
          TextButton(
            onPressed: () {
              provider.renameCategory(oldName, controller.text.trim());
              Navigator.pop(context);
            },
            child: Text('Сохранить'),
          ),
        ],
      ),
    );
  }

  void _addCategory(BuildContext context, CategoryProvider provider) {
    final controller = TextEditingController();

    showDialog(
      context: context,
      builder: (_) => AlertDialog(
        title: const Text("Новая категория"),
        content: TextField(
          controller: controller,
          decoration: const InputDecoration(labelText: "Название категории"),
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(context),
            child: Text('Отмена'),
          ),
          TextButton(
            onPressed: () {
              provider.addCategoty(controller.text.trim());
              Navigator.pop(context);
            },
            child: Text("Добавить"),
          ),
        ],
      ),
    );
  }
}
