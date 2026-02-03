import 'package:flutter/material.dart';
import 'package:flutter_financial_dashboard/screens/dashboard_screens.dart';
import 'package:flutter_financial_dashboard/widgets/theme_setting_card_widget.dart';

class SettingsScreen extends StatelessWidget {
  const SettingsScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text("Настройки")),
      backgroundColor: Colors.white,
      body: Column(
        children: [
          SizedBox(height: 16),

          ThemeSettingCardWidget(),
          SizedBox(height: 16),
          TextButton(
            onPressed: () {
              Navigator.of(
                context,
              ).push(MaterialPageRoute(builder: (_) => DashboardScreen()));
            },
            child: Text(
              "Назад",
              style: TextStyle(
                color: Colors.white,
                fontSize: 24,
                fontWeight: FontWeight.bold,
              ),
            ),
          ),
        ],
      ),
    );
  }
}
