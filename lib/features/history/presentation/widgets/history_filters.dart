import 'package:flutter/material.dart';
import 'package:qr_master/core/widgets/app_filter_chip.dart';
import 'package:qr_master/features/history/presentation/controllers/history_controller.dart';
import 'package:qr_master/l10n/app_localizations.dart';

class HistoryFilters extends StatelessWidget {
  const HistoryFilters({super.key, required this.selectedFilter, required this.onFilterSelected});

  final HistoryFilter selectedFilter;
  final ValueChanged<HistoryFilter> onFilterSelected;

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context)!;

    return SingleChildScrollView(
      physics: const AlwaysScrollableScrollPhysics(),
      scrollDirection: Axis.horizontal,
      padding: const EdgeInsets.symmetric(horizontal: 16),
      child: Row(
        children: HistoryFilter.values.map((filter) {
          final isSelected = selectedFilter == filter;

          return Padding(
            padding: const EdgeInsets.only(right: 10),
            child: AppFilterChip(
              label: _filterLabel(filter, l10n),
              isSelected: isSelected,
              onSelected: (_) => onFilterSelected(filter),
            ),
          );
        }).toList(),
      ),
    );
  }

  String _filterLabel(HistoryFilter filter, AppLocalizations l10n) {
    return switch (filter) {
      HistoryFilter.all => l10n.all,
      HistoryFilter.scanned => l10n.scanned,
      HistoryFilter.created => l10n.created,
    };
  }
}
