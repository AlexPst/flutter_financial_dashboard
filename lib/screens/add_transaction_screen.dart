import 'package:flutter/material.dart';
import 'package:flutter_financial_dashboard/models/transaction.dart';
import 'package:flutter_financial_dashboard/widgets/category_dropdown_widget.dart';

class AddTransactionScreen extends StatefulWidget {
  final void Function(TransactionModel tx) onSubmit;
  const AddTransactionScreen({super.key, required this.onSubmit});

  @override
  State<AddTransactionScreen> createState() => _AddTransactionScreenState();
}

class _AddTransactionScreenState extends State<AddTransactionScreen> {
  final _titleController = TextEditingController();
  final _amountController = TextEditingController();
  String _category = "Разное";
  bool _isIncome = false;
  DateTime _selectedDate = DateTime.now();

  final categories = [
    'Разное',
    'Еда/Напитки',
    'Продукты',
    'Транспорт',
    'Зарплата',
    'Подписки',
    'Покупки',
  ];

  void _submit() {
    final title = _titleController.text.trim();
    final amount = double.tryParse(_amountController.text) ?? 0;

    if (title.isEmpty || amount <= 0) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text('Введите корректные данные')),
      );
      return;
    }

    final tx = TransactionModel(
      id: DateTime.now().microsecondsSinceEpoch.toString(),
      title: title,
      category: _category,
      amount: amount,
      date: _selectedDate,
      isIncome: _isIncome,
    );

    widget.onSubmit(tx);
    Navigator.of(context).pop();
  }

  void _pickDate() async {
    final picked = await showDatePicker(
      context: context,
      initialDate: _selectedDate,
      firstDate: DateTime(2020),
      lastDate: DateTime.now(),
    );
    if (picked != null) {
      setState(() => _selectedDate = picked);
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Добавить транзакцию')),
      body: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          children: [
            TextField(
              controller: _titleController,
              decoration: const InputDecoration(labelText: 'Название'),
            ),
            TextField(
              controller: _amountController,
              keyboardType: TextInputType.number,
              decoration: const InputDecoration(labelText: 'Сумма'),
            ),
            const SizedBox(height: 16),
            SizedBox(
              width: 500,
              child: CategoryDropdownWidget(
                selected: _category,
                onChanged: (value) {
                  setState(() => _category = value ?? "0");
                },
              ),
            ),

            SizedBox(height: 16),
            SwitchListTile(
              title: const Text('Это доход'),
              value: _isIncome,
              onChanged: (v) => setState(() => _isIncome = v),
            ),
            SizedBox(height: 16),
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Text(
                  'Дата: ${_selectedDate.day}.${_selectedDate.month}.${_selectedDate.year}',
                ),
                TextButton(
                  onPressed: _pickDate,
                  child: const Text('Выбрать дату'),
                ),
              ],
            ),
            //const Spacer(),
            Padding(
              padding: const EdgeInsets.only(top: 24),
              child: ElevatedButton(
                onPressed: _submit,
                style: ElevatedButton.styleFrom(
                  minimumSize: const Size(double.infinity, 50),
                ),
                child: const Text('Сохранить'),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
