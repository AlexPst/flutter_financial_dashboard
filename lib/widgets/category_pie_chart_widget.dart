import 'package:fl_chart/fl_chart.dart';
import 'package:flutter/material.dart';
import 'package:flutter_financial_dashboard/models/transaction.dart';
import 'package:flutter_financial_dashboard/services/transaction_storage.dart';

class CategoryPieChartWidget extends StatelessWidget {
  const CategoryPieChartWidget({super.key});

  Map<String, double> _groupByCategory(List<TransactionModel> txs) {
    final map = <String, double>{};
    for (var tx in txs) {
      if (tx.isIncome) continue;
      map[tx.category] = (map[tx.category] ?? 0) + tx.amount;
    }
    return map;
  }

  List<PieChartSectionData> _buildSections(Map<String, double> data) {
    final colors = [
      Colors.blue,
      Colors.red,
      Colors.green,
      Colors.orange,
      Colors.purple,
      Colors.teal,
      Colors.brown,
    ];

    int i = 0;
    return data.entries.map((entry) {
      final color = colors[i % colors.length];
      i++;
      return PieChartSectionData(
        value: entry.value,
        color: color,
        radius: 60,
        title: '${entry.key}\n${entry.value.toStringAsFixed(0)} руб',
        titleStyle: const TextStyle(
          fontSize: 13,
          fontWeight: FontWeight.bold,
          color: Colors.white,
        ),
      );
    }).toList();
  }

  @override
  Widget build(BuildContext context) {
    //final transactionStorage = TransactionStorage.load();
    return SizedBox(
      height: 260,
      child: Column(
        children: [
          FutureBuilder<List<TransactionModel>>(
            future: TransactionStorage.load(),
            builder: (context, snapshot) {
              if (!snapshot.hasData) {
                return const SizedBox(
                  height: 200,
                  child: Center(child: CircularProgressIndicator()),
                );
              }
              final txs = snapshot.data!;
              final categoryMap = _groupByCategory(txs);
              final sections = _buildSections(categoryMap);

              if (sections.isEmpty) {
                return const Center(
                  child: Text(
                    'Нет данных для отображения',
                    style: TextStyle(fontSize: 16),
                  ),
                );
              }
              return SizedBox(
                height: 260,
                child: PieChart(
                  PieChartData(
                    sections: sections,
                    centerSpaceRadius: 40,
                    sectionsSpace: 2,
                  ),
                ),
              );
            },
          ),
        ],
      ),
    );
  }
}
