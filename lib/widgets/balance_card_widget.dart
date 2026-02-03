import 'package:flutter/material.dart';
import 'package:flutter_financial_dashboard/widgets/stat_item_widget.dart';

class BalanceCardWidget extends StatelessWidget {
  final double balance;
  final double income;
  final double expence;
  const BalanceCardWidget({
    super.key,
    required this.balance,
    required this.income,
    required this.expence,
  });

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    // final preparedData = PreparedData();
    return Card(
      elevation: 2,
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
      child: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text('Текущий баланс', style: theme.textTheme.titleMedium),
            SizedBox(height: 8),
            Text(
              'Баланс: $balance',
              style: Theme.of(context).textTheme.headlineMedium,
            ),

            SizedBox(height: 16),

            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                StatItemWidget(
                  label: 'Доход',
                  value: income,
                  color: Colors.green,
                ),

                StatItemWidget(
                  label: 'Расход',
                  value: expence,
                  color: Colors.red,
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }
}
