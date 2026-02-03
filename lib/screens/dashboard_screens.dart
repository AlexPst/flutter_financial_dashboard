import 'package:flutter/material.dart';
import 'package:flutter_financial_dashboard/models/transaction.dart';
import 'package:flutter_financial_dashboard/screens/add_transaction_screen.dart';
import 'package:flutter_financial_dashboard/services/transaction_storage.dart';
import 'package:flutter_financial_dashboard/utilities/prepared_data.dart';
import 'package:flutter_financial_dashboard/widgets/balance_card_widget.dart';
import 'package:flutter_financial_dashboard/widgets/category_pie_chart_widget.dart';
import 'package:flutter_financial_dashboard/widgets/expence_line_chart_widget.dart';
import 'package:flutter_financial_dashboard/widgets/resent_transactions_list_widget.dart';
import 'package:flutter_financial_dashboard/widgets/theme_setting_card_widget.dart';

class DashboardScreen extends StatefulWidget {
  const DashboardScreen({super.key});

  @override
  State<DashboardScreen> createState() => _DashboardScreenState();
}

class _DashboardScreenState extends State<DashboardScreen> {
  List<TransactionModel> transactions = [];
  @override
  void initState() {}

  void _addTransaction(TransactionModel tx) async {
    final list = await TransactionStorage.load();
    list.add(tx);
    await TransactionStorage.save(list);

    setState(() {});
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Мой финансовый дашборд'),
        centerTitle: true,
        actions: [
          IconButton(
            onPressed: () {
              Navigator.of(context).push(
                MaterialPageRoute(builder: (_) => ThemeSettingCardWidget()),
              );
            },
            icon: Icon(Icons.settings),
          ),
          IconButton(
            onPressed: () {
              Navigator.of(context).push(
                MaterialPageRoute(
                  builder: (_) =>
                      AddTransactionScreen(onSubmit: _addTransaction),
                ),
              );
            },
            icon: Icon(Icons.add),
          ),
        ],
      ),
      body: SafeArea(
        child: SingleChildScrollView(
          padding: const EdgeInsets.all(16),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              //BalanceCardWidget(),
              FutureBuilder(
                future: TransactionStorage.load(),
                builder: (context, snapshot) {
                  if (!snapshot.hasData) {
                    return const Center(child: CircularProgressIndicator());
                  }
                  final preparedData = PreparedData();
                  final txs = snapshot.data!;
                  final income = preparedData.calculateTotalIncome(txs);
                  final expence = preparedData.calculateExpence(txs);
                  final balance = preparedData.calculateBalance(txs);
                  return BalanceCardWidget(
                    income: income,
                    expence: expence,
                    balance: balance,
                  );
                },
              ),
              SizedBox(height: 16),
              ExpenceLineChartWidget(),
              SizedBox(height: 16),
              CategoryPieChartWidget(),
              SizedBox(height: 16),
              ResentTransactionsList(),
            ],
          ),
        ),
      ),
    );
  }
}
