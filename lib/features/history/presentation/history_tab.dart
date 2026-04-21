import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:qr_master/app/router/app_router.dart';
import 'package:qr_master/app/theme/app_theme.dart';
import 'package:qr_master/core/widgets/app_tab_header.dart';
import 'package:qr_master/features/history/domain/entities/qr_scan.dart';
import 'package:qr_master/features/history/presentation/controllers/history_controller.dart';
import 'package:qr_master/features/history/presentation/widgets/delete_record_confirmation_dialog.dart';
import 'package:qr_master/features/history/presentation/widgets/history_record_tile.dart';
import 'package:qr_master/core/widgets/app_empty_state.dart';
import 'package:qr_master/features/history/presentation/widgets/history_filters.dart';
import 'package:qr_master/features/history/presentation/widgets/history_helpers.dart';
import 'package:qr_master/l10n/app_localizations.dart';

enum HistoryMenuAction { deleteAll }

class HistoryTab extends ConsumerWidget {
  const HistoryTab({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final l10n = AppLocalizations.of(context)!;
    final state = ref.watch(historyControllerProvider);
    final controller = ref.read(historyControllerProvider.notifier);
    final groupedItems = groupItems(state.visibleItems);

    return Scaffold(
      appBar: AppTabHeader(
        title: l10n.history,
        trailing: PopupMenuButton<HistoryMenuAction>(
          icon: const Icon(Icons.tune_rounded),
          color: Colors.white,
          shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(AppRadii.lg)),
          onSelected: (action) {
            switch (action) {
              case HistoryMenuAction.deleteAll:
                _confirmDeleteAll(context, controller, l10n);
            }
          },
          itemBuilder: (context) => [
            PopupMenuItem(value: HistoryMenuAction.deleteAll, child: Text(l10n.deleteAllRecords)),
          ],
        ),
        bottom: PreferredSize(
          preferredSize: const Size.fromHeight(60),
          child: Padding(
            padding: const EdgeInsets.symmetric(horizontal: 0, vertical: 16),
            child: Align(
              alignment: Alignment.centerLeft,
              child: SizedBox(
                width: double.infinity,
                child: HistoryFilters(selectedFilter: state.filter, onFilterSelected: controller.setFilter),
              ),
            ),
          ),
        ),
      ),
      body: RefreshIndicator(
        color: AppColors.primary,
        onRefresh: () async {
          ref.read(historyControllerProvider.notifier).refresh();
        },
        child: SingleChildScrollView(
          physics: const AlwaysScrollableScrollPhysics(),
          padding: const EdgeInsets.all(24),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              if (state.visibleItems.isEmpty)
                SizedBox(
                  height: MediaQuery.of(context).size.height -
                      kToolbarHeight -
                      kBottomNavigationBarHeight -
                      160,
                  child: Center(
                    child: AppEmptyState(
                      icon: Icons.history_rounded,
                      title: l10n.noHistoryYet,
                      description: l10n.noHistoryMessage,
                    ),
                  ),
                )
              else
                ...groupedItems.entries.expand(
                  (entry) => [
                    Padding(
                      padding: const EdgeInsets.only(bottom: 14),
                      child: Text(
                        entry.key,
                        style: Theme.of(
                          context,
                        ).textTheme.headlineMedium?.copyWith(fontSize: 18, fontWeight: FontWeight.w700),
                      ),
                    ),
                    ...entry.value.map(
                      (item) => Padding(
                        padding: const EdgeInsets.only(bottom: 12),
                        child: HistoryRecordTile(
                          item: item,
                          onDelete: () => _confirmDeleteRecord(context, controller, item, l10n),
                          onOpen: () => context.pushNamed(AppRoute.historyDetail.name, extra: item),
                          onShare: () => controller.shareItem(item),
                        ),
                      ),
                    ),
                    const SizedBox(height: 16),
                  ],
                ),
            ],
          ),
        ),
      ),
    );
  }

  Future<void> _confirmDeleteAll(BuildContext context, HistoryController controller, AppLocalizations l10n) async {
    final shouldDelete = await confirmRecordDeletion(
      context: context,
      title: l10n.deleteAllHistory,
      message: l10n.deleteAllHistoryMessage,
      cancelLabel: l10n.cancel,
      confirmLabel: l10n.delete,
    );

    if (shouldDelete) {
      controller.deleteAll();
    }
  }

  Future<bool> _confirmDeleteRecord(
    BuildContext context,
    HistoryController controller,
    QrScan item,
    AppLocalizations l10n,
  ) async {
    final shouldDelete = await confirmRecordDeletion(
      context: context,
      title: l10n.deleteRecord,
      message: l10n.deleteRecordMessage(item.title ?? l10n.thisHistoryRecord),
      cancelLabel: l10n.cancel,
      confirmLabel: l10n.delete,
    );

    if (shouldDelete) {
      controller.deleteItem(item.id);
      return true;
    }

    return false;
  }
}
