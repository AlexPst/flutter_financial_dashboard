import 'package:animated_toggle_switch/animated_toggle_switch.dart';
import 'package:flutter/material.dart';
import 'package:flutter_financial_dashboard/screens/dashboard_screens.dart';
import 'package:flutter_financial_dashboard/utilities/theme_provider.dart';
import 'package:provider/provider.dart';

class ThemeSettingCardWidget extends StatefulWidget {
  const ThemeSettingCardWidget({super.key});

  @override
  State<ThemeSettingCardWidget> createState() => _ThemeSettingCardWidgetState();
}

class _ThemeSettingCardWidgetState extends State<ThemeSettingCardWidget> {
  Color? get green => null;
  bool positive = true;

  @override
  Widget build(BuildContext context) {
    final themeProvider = context.watch<ThemeProvider>();
    final isDark = themeProvider.isDark;
    return Column(
      children: [
        SizedBox(height: 34),
        Card(
          shadowColor: Colors.black,
          elevation: 2,
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(16),
          ),
          child: Padding(
            padding: const EdgeInsets.all(16),
            child: Row(
              children: [
                Text(
                  "Цвет темы",
                  style: TextStyle(fontSize: 24, fontWeight: FontWeight.bold),
                ),
                Spacer(),

                AnimatedToggleSwitch<bool>.dual(
                  current: positive,
                  first: false,
                  second: true,
                  spacing: 50.0,
                  style: const ToggleStyle(
                    borderColor: Colors.transparent,
                    boxShadow: [
                      BoxShadow(
                        color: Colors.black26,
                        spreadRadius: 1,
                        blurRadius: 2,
                        offset: Offset(0, 1.5),
                      ),
                    ],
                  ),
                  borderWidth: 5.0,
                  height: 55,
                  onChanged: (b) {
                    context.read<ThemeProvider>().toggleTheme();
                    setState(() => positive = b);
                  },
                  styleBuilder: (b) => ToggleStyle(
                    backgroundColor: b ? Colors.white : Colors.black,
                    indicatorColor: b ? Colors.blue : Colors.red,
                    borderRadius: const BorderRadius.horizontal(
                      left: Radius.circular(4.0),
                      right: Radius.circular(4.0),
                    ),
                    indicatorBorderRadius: BorderRadius.circular(b ? 4.0 : 4.0),
                  ),
                  iconBuilder: (value) => Icon(
                    value ? Icons.light_mode : Icons.dark_mode,
                    size: 32.0,
                    color: value ? Colors.black : Colors.white,
                  ),
                  textBuilder: (value) => value
                      ? const Center(
                          child: Text(
                            'Light',
                            style: TextStyle(color: Colors.black),
                          ),
                        )
                      : const Center(
                          child: Text(
                            'Dark',
                            style: TextStyle(color: Colors.white),
                          ),
                        ),
                ),
              ],
            ),
          ),
        ),
        BackButton(
          color: Colors.white,
          onPressed: () {
            Navigator.of(
              context,
            ).push(MaterialPageRoute(builder: (_) => DashboardScreen()));
          },
        ),
      ],
    );
  }
}
