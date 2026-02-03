import 'package:fl_chart/fl_chart.dart';
import 'package:flutter_financial_dashboard/models/transaction.dart';

class PreparedData {
  double calculateBalance(List<TransactionModel> txs) {
    double balance = 0;
    for (var thx in txs) {
      balance += thx.isIncome ? thx.amount : -thx.amount;
    }
    return balance;
  }

  double calculateTotalIncome(List<TransactionModel> txs) {
    double amount = 0.0;
    for (var ths in txs) {
      amount += ths.isIncome ? ths.amount : 0;
    }

    return amount;
  }

  double calculateExpence(List<TransactionModel> txs) {
    double expence = 0.0;
    for (var ths in txs) {
      expence += !ths.isIncome ? ths.amount : 0;
    }

    return expence;
  }

  double calculateDailyExpence(List<TransactionModel> txs, DateTime day) {
    return txs
        .where(
          (t) =>
              !t.isIncome &&
              t.date.year == day.year &&
              t.date.month == day.month &&
              t.date.day == day.day,
        )
        .fold(0.0, (sum, t) => sum + t.amount);
  }

  Map<String, double> buildCategoryMap(List<TransactionModel> txs) {
    final map = <String, double>{};
    for (var tx in txs) {
      if (tx.isIncome) continue;

      map[tx.category] = (map[tx.category] ?? 0) + tx.amount;
    }

    return map;
  }

  List<FlSpot> buildSpots(List<TransactionModel> tsx) {
    final spots = <FlSpot>[];
    for (int i = 0; i < 7; i++) {
      final day = DateTime.now().subtract(Duration(days: 6 - i));
      final value = calculateDailyExpence(tsx, day);
      spots.add(FlSpot(i.toDouble(), value));
    }

    return spots;
  }
}
