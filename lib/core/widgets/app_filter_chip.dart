import 'package:flutter/material.dart';
import 'package:qr_master/app/theme/app_theme.dart';

class AppFilterChip extends StatelessWidget {
  const AppFilterChip({super.key, required this.label, required this.isSelected, required this.onSelected});

  final String label;
  final bool isSelected;
  final ValueChanged<bool> onSelected;

  @override
  Widget build(BuildContext context) {
    return ChoiceChip(
      selected: isSelected,
      label: Text(label),
      showCheckmark: false,
      selectedColor: AppColors.primary,
      backgroundColor: AppColors.chipMuted,
      labelStyle: Theme.of(context).textTheme.bodyLarge?.copyWith(
        color: isSelected ? Colors.white : AppColors.textSecondary,
        fontWeight: FontWeight.w600,
      ),
      side: BorderSide.none,
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(24)),
      padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 8),
      onSelected: onSelected,
    );
  }
}
