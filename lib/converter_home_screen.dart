import 'package:flutter/material.dart';
import 'unit_converter_screen.dart';
import 'main.dart';

class ConverterHomeScreen extends StatelessWidget {
  const ConverterHomeScreen({super.key});

  final List<Map<String, dynamic>> types = const [
    {"name": "ДЛИНА", "icon": Icons.straighten},
    {"name": "ТЕМПЕРАТУРА", "icon": Icons.thermostat},
    {"name": "ВЕС", "icon": Icons.monitor_weight},
    {"name": "ПЛОЩАДЬ", "icon": Icons.layers},
    {"name": "ВАЛЮТА", "icon": Icons.attach_money},
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        backgroundColor: AppColors.background,
        title: const Text(
          "CONVERTER",
          style: TextStyle(color: AppColors.secondaryText),
        ),
      ),
      body: ListView.builder(
        padding: const EdgeInsets.all(12),
        itemCount: types.length,
        itemBuilder: (context, index) {
          return Container(
            margin: const EdgeInsets.only(bottom: 10),
            decoration: BoxDecoration(
              color: AppColors.displayBg,
              borderRadius: BorderRadius.circular(12),
              border: Border.all(
                color: AppColors.secondaryText.withOpacity(0.2),
              ),
            ),
            child: ListTile(
              leading: Icon(types[index]["icon"], color: AppColors.accent),
              title: Text(
                types[index]["name"],
                style: const TextStyle(color: AppColors.primaryText),
              ),
              trailing: const Icon(
                Icons.chevron_right,
                color: AppColors.secondaryText,
              ),
              onTap: () => Navigator.push(
                context,
                MaterialPageRoute(
                  builder: (_) =>
                      UnitConverterScreen(type: types[index]["name"]),
                ),
              ),
            ),
          );
        },
      ),
    );
  }
}
