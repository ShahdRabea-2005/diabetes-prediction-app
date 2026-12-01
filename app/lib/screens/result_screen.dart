import 'package:flutter/material.dart';
import '../theme/app_theme.dart';
import '../widgets/header.dart';
import '../widgets/primary_button.dart';

class ResultScreen extends StatelessWidget {
  final bool hasDiabetes;
  const ResultScreen({super.key, required this.hasDiabetes});

  static const _tips = [
    'Maintain a healthy diet with more fruits and vegetables.',
    'Exercise regularly (at least 30 min daily).',
    'Keep your weight in a healthy range.',
    'Monitor your health regularly.',
  ];
  static const _tipsDiabetes = [
    'Consult a doctor for a confirmed diagnosis.',
    'Reduce sugar and refined carbohydrates.',
    'Exercise regularly (at least 30 min daily).',
    'Monitor your blood glucose regularly.',
  ];

  @override
  Widget build(BuildContext context) {
    final color = hasDiabetes ? AppColors.red : AppColors.green;
    final bg = hasDiabetes ? AppColors.redBg : AppColors.greenBg;
    final tips = hasDiabetes ? _tipsDiabetes : _tips;
    return Scaffold(
      body: SingleChildScrollView(
        child: Column(
          children: [
            const AppHeader(showNav: true, height: 170),
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 16),
              child: Column(
                children: [
                  const Icon(Icons.bloodtype,
                      size: 90, color: AppColors.primary),
                  const SizedBox(height: 12),
                  Container(
                    padding: const EdgeInsets.all(16),
                    decoration: BoxDecoration(
                        color: bg,
                        borderRadius: BorderRadius.circular(20),
                        border: Border.all(color: color.withOpacity(0.3))),
                    child: Row(
                      children: [
                        CircleAvatar(
                          radius: 36,
                          backgroundColor: color,
                          child: Icon(hasDiabetes ? Icons.close : Icons.check,
                              color: Colors.white, size: 44),
                        ),
                        const SizedBox(width: 14),
                        Expanded(
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Text(hasDiabetes ? 'Diabetes' : 'No Diabetes',
                                  style: TextStyle(
                                      fontSize: 28,
                                      fontWeight: FontWeight.bold,
                                      color: color)),
                              const SizedBox(height: 4),
                              Text(
                                  hasDiabetes
                                      ? 'Based on the provided information, you may be at risk of diabetes.'
                                      : 'Based on the provided information, you are not at risk of diabetes.',
                                  style: const TextStyle(fontSize: 13)),
                            ],
                          ),
                        ),
                      ],
                    ),
                  ),
                  const SizedBox(height: 16),
                  Container(
                    width: double.infinity,
                    padding: const EdgeInsets.all(16),
                    decoration: BoxDecoration(
                        color: Colors.white,
                        borderRadius: BorderRadius.circular(20)),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        const Row(children: [
                          Icon(Icons.lightbulb_outline,
                              color: AppColors.primary),
                          SizedBox(width: 8),
                          Text('Health Tips',
                              style: TextStyle(
                                  fontSize: 18,
                                  fontWeight: FontWeight.bold,
                                  color: AppColors.text)),
                        ]),
                        const SizedBox(height: 10),
                        for (final t in tips)
                          Padding(
                            padding: const EdgeInsets.symmetric(vertical: 5),
                            child: Row(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                const Icon(Icons.check_circle,
                                    color: AppColors.green, size: 20),
                                const SizedBox(width: 8),
                                Expanded(child: Text(t)),
                              ],
                            ),
                          ),
                      ],
                    ),
                  ),
                  const SizedBox(height: 18),
                  PrimaryButton(
                      text: 'Check Again',
                      icon: Icons.refresh,
                      outlined: true,
                      onPressed: () => Navigator.of(context).pop()),
                  const SizedBox(height: 20),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}
