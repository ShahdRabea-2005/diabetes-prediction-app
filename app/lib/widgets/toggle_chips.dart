import 'package:flutter/material.dart';
import '../theme/app_theme.dart';

/// Row of selectable pills, e.g. Female/Male or Yes/No.
class ToggleChips extends StatelessWidget {
  final List<String> options;
  final String value;
  final ValueChanged<String> onChanged;
  const ToggleChips(
      {super.key,
      required this.options,
      required this.value,
      required this.onChanged});

  @override
  Widget build(BuildContext context) {
    return FittedBox(
      fit: BoxFit.scaleDown,
      alignment: Alignment.centerRight,
      child: Row(
      mainAxisSize: MainAxisSize.min,
      mainAxisAlignment: MainAxisAlignment.end,
      children: options.map((o) {
        final sel = o == value;
        return Padding(
          padding: const EdgeInsets.only(left: 6),
          child: GestureDetector(
            onTap: () => onChanged(o),
            child: AnimatedContainer(
              duration: const Duration(milliseconds: 150),
              padding: const EdgeInsets.symmetric(horizontal: 13, vertical: 10),
              decoration: BoxDecoration(
                color: sel ? AppColors.primary : AppColors.field,
                borderRadius: BorderRadius.circular(20),
                border: Border.all(color: AppColors.border),
              ),
              child: Text(o,
                  style: TextStyle(
                      color: sel ? Colors.white : AppColors.text,
                      fontWeight: FontWeight.w600)),
            ),
          ),
        );
      }).toList(),
    ));
  }
}
