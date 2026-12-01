import 'package:flutter/material.dart';
import '../theme/app_theme.dart';

/// Icon + label on the left, input widget on the right.
class FormRow extends StatelessWidget {
  final IconData icon;
  final String label;
  final Widget child;
  const FormRow(
      {super.key, required this.icon, required this.label, required this.child});

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 7),
      child: Row(
        children: [
          Icon(icon, color: AppColors.primary, size: 28),
          const SizedBox(width: 8),
          Expanded(
            flex: 11,
            child: Text(label,
                style: const TextStyle(
                    fontSize: 14,
                    fontWeight: FontWeight.w600,
                    color: AppColors.text)),
          ),
          const SizedBox(width: 10),
          Expanded(flex: 10, child: child),
        ],
      ),
    );
  }
}
