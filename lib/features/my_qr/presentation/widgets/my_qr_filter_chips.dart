import 'package:flutter/material.dart';
import 'package:qr_master/core/widgets/app_filter_chip.dart';
import 'package:qr_master/features/my_qr/presentation/controllers/my_qr_controller.dart';

class MyQrFilterChips extends StatelessWidget {
  const MyQrFilterChips({super.key, required this.selectedFilter, required this.onChanged});

  final MyQrFilter selectedFilter;
  final ValueChanged<MyQrFilter> onChanged;

  @override
  Widget build(BuildContext context) {
    return SingleChildScrollView(
      scrollDirection: Axis.horizontal,
      padding: const EdgeInsets.symmetric(horizontal: 16),
      child: Row(
        children: MyQrFilter.values.map((filter) {
          final isSelected = selectedFilter == filter;
          return Padding(
            padding: const EdgeInsets.only(right: 10),
            child: AppFilterChip(label: filter.label, isSelected: isSelected, onSelected: (_) => onChanged(filter)),
          );
        }).toList(),
      ),
    );
  }
}
