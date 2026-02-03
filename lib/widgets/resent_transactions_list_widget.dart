import 'package:flutter/material.dart';
import 'package:flutter_financial_dashboard/models/transaction.dart';
import 'package:flutter_financial_dashboard/services/transaction_storage.dart';

class ResentTransactionsList extends StatelessWidget {
  const ResentTransactionsList({super.key});

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          'Последние транзакции',
          style: Theme.of(context).textTheme.titleMedium,
        ),
        const SizedBox(height: 8),

        FutureBuilder<List<TransactionModel>>(
          future: TransactionStorage.load(),
          builder: (context, snapshot) {
            if (!snapshot.hasData) {
              return const SizedBox(
                height: 200,
                child: Center(child: CircularProgressIndicator()),
              );
            }
            final List<TransactionModel> transactions = snapshot.data!;

            final sorted = [...transactions]
              ..sort((a, b) => b.date.compareTo(a.date));
            return ListView.builder(
              shrinkWrap: true,
              physics: const NeverScrollableScrollPhysics(),
              itemCount: sorted.length,
              itemBuilder: (ctx, i) {
                final tx = sorted[i];
                return ListTile(
                  leading: CircleAvatar(
                    backgroundColor: tx.isIncome ? Colors.green : Colors.red,
                    child: Icon(
                      tx.isIncome ? Icons.arrow_downward : Icons.arrow_upward,
                      color: Colors.white,
                      size: 18,
                    ),
                  ),
                  title: Text(tx.title),
                  subtitle: Text(
                    '${tx.category} • ${tx.date.day}.${tx.date.month}.${tx.date.year}',
                  ),
                  trailing: Text(
                    '${tx.isIncome ? '+' : '-'}${tx.amount.toStringAsFixed(2)} руб.',
                    style: TextStyle(
                      color: tx.isIncome ? Colors.green : Colors.red,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                );
              },
            );
          },
        ),
      ],
    );
  }
}
