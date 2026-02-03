import 'package:flutter/material.dart';
import 'package:shared_preferences/shared_preferences.dart';

class CategoryProvider extends ChangeNotifier {
  List<String> _categories = [];
  List<String> get categories => _categories;

  Future<void> load() async {
    final prefs = await SharedPreferences.getInstance();
    _categories =
        prefs.getStringList('categories') ??
        [
          'Разное',
          'Еда/Напитки',
          'Продукты',
          'Транспорт',
          'Зарплата',
          'Подписки',
          'Покупки',
        ];
    notifyListeners();
  }

  Future<void> addCategoty(String name) async {
    _categories.add(name);
    await _save();
  }

  Future<void> removeCategory(String name) async {
    _categories.remove(name);
    await _save();
  }

  Future<void> renameCategory(String oldName, String newName) async {
    final index = _categories.indexOf(oldName);
    if (index != -1) {
      _categories[index] = newName;
      await _save();
    }
  }

  Future<void> _save() async {
    final prefs = await SharedPreferences.getInstance();
    await prefs.setStringList('categories', _categories);
    notifyListeners();
  }
}
