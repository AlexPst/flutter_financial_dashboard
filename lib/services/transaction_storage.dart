import 'dart:convert';
import 'dart:io';
import 'package:path_provider/path_provider.dart';
import '../models/transaction.dart';

class TransactionStorage {
  static const _filename = 'transaction.json';

  static Future<File> _getFile() async {
    final dir = await getApplicationDocumentsDirectory();
    return File('${dir.path}/$_filename');
  }

  static Future<List<TransactionModel>> load() async {
    try {
      final file = await _getFile();
      if (!await file.exists()) {
        return [];
      }

      final content = await file.readAsString();
      if (content.trim().isEmpty) return [];

      final data = jsonDecode(content) as List;
      return data.map((e) => TransactionModel.fromJson(e)).toList();
    } catch (e) {
      return [];
    }
  }

  static Future<void> save(List<TransactionModel> transactions) async {
    final file = await _getFile();
    final jsonList = transactions.map((t) => t.toJson()).toList();
    final jsonString = jsonEncode(jsonList);
    await file.writeAsString(jsonString);
  }

  static Future<void> addTransaction(
    List<TransactionModel> transactions,
  ) async {
    final list = await TransactionStorage.load();
    //transactions.addAll(list);
    list.addAll(transactions);

    list.sort((a, b) => a.date.compareTo(b.date));
    await TransactionStorage.save(list);
  }
}
