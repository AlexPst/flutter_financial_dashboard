import 'package:fl_chart/fl_chart.dart';
import 'package:flutter/material.dart';
import 'package:flutter_financial_dashboard/models/transaction.dart';
import 'package:flutter_financial_dashboard/services/transaction_storage.dart';
import 'package:flutter_financial_dashboard/utilities/prepared_data.dart';

class ExpenceLineChartWidget extends StatelessWidget {
  const ExpenceLineChartWidget({super.key});

  @override
  Widget build(BuildContext context) {
    final preparedDatas = PreparedData();

    return Card(
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadiusGeometry.circular(16),
      ),
      child: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              'Расходы за 7 дней',
              style: Theme.of(context).textTheme.titleMedium,
            ),
            const SizedBox(height: 16),
            SizedBox(
              height: 200,
              child: FutureBuilder<List<TransactionModel>>(
                future: TransactionStorage.load(),
                builder: (context, snapshot) {
                  if (!snapshot.hasData) {
                    return const SizedBox(
                      height: 200,
                      child: Center(child: CircularProgressIndicator()),
                    );
                  }

                  final txs = snapshot.data!;
                  final spots = preparedDatas.buildSpots(txs);

                  return LineChart(
                    LineChartData(
                      minX: 0,
                      maxX: 6,
                      minY: 0,
                      maxY:
                          spots
                              .map((e) => e.y)
                              .reduce((a, b) => a > b ? a : b) +
                          100,

                      titlesData: FlTitlesData(
                        leftTitles: AxisTitles(
                          sideTitles: SideTitles(
                            showTitles: true,
                            reservedSize: 40,
                            getTitlesWidget: (value, meta) {
                              return Text('${value.toStringAsFixed(0)} руб.');
                            },
                          ),
                        ),
                        bottomTitles: AxisTitles(
                          sideTitles: SideTitles(
                            showTitles: true,
                            getTitlesWidget: (value, meta) {
                              final day = DateTime.now().subtract(
                                Duration(days: 6 - value.toInt()),
                              );
                              return Text('${day.day}.${day.month}');
                            },
                          ),
                        ),
                      ),

                      lineBarsData: [
                        LineChartBarData(
                          spots: spots,
                          isCurved: true,
                          color: Colors.blue,
                          barWidth: 3,
                          dotData: FlDotData(show: true),
                        ),
                      ],
                    ),
                  );
                },
              ),
            ),
          ],
        ),
      ),
    );
  }
}
