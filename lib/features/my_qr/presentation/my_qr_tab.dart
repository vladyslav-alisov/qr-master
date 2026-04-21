import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:qr_master/app/theme/app_theme.dart';
import 'package:qr_master/features/history/domain/entities/qr_scan.dart';
import 'package:qr_master/features/history/presentation/widgets/delete_record_confirmation_dialog.dart';
import 'package:qr_master/core/widgets/app_empty_state.dart';
import 'package:qr_master/app/router/app_router.dart';
import 'package:qr_master/features/my_qr/presentation/controllers/my_qr_controller.dart';
import 'package:qr_master/features/my_qr/presentation/widgets/my_qr_card.dart';
import 'package:qr_master/features/my_qr/presentation/widgets/my_qr_filter_chips.dart';
import 'package:qr_master/features/my_qr/presentation/widgets/my_qr_header.dart';
import 'package:qr_master/features/my_qr/presentation/widgets/my_qr_helpers.dart';
import 'package:qr_master/features/my_qr/presentation/widgets/qr_detail_sheet.dart';
import 'package:qr_master/l10n/app_localizations.dart';

class MyQrTab extends ConsumerStatefulWidget {
  const MyQrTab({super.key});

  @override
  ConsumerState<MyQrTab> createState() => _MyQrTabState();
}

class _MyQrTabState extends ConsumerState<MyQrTab> {
  final TextEditingController _searchController = TextEditingController();
  bool _isSearching = false;
  int? _openMenuItemId;

  @override
  void dispose() {
    _searchController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final state = ref.watch(myQrControllerProvider);
    final items = state.visibleItems;

    return GestureDetector(
      behavior: HitTestBehavior.translucent,
      onTap: () {
        FocusManager.instance.primaryFocus?.unfocus();
        _closeMenu();
      },
      child: Scaffold(
        appBar: MyQrHeader(
          isSearching: _isSearching,
          searchController: _searchController,
          onSearchTap: _toggleSearch,
          onSearchChanged: ref.read(myQrControllerProvider.notifier).setSearchQuery,
          bottom: PreferredSize(
            preferredSize: const Size.fromHeight(60), // padding + chips height
            child: Padding(
              padding: const EdgeInsets.symmetric(horizontal: 0, vertical: 16),
              child: MyQrFilterChips(
                selectedFilter: state.filter,
                onChanged: ref.read(myQrControllerProvider.notifier).setFilter,
              ),
            ),
          ),
        ),
      body: RefreshIndicator(
        color: AppColors.primary,
        onRefresh: () async {
          ref.read(myQrControllerProvider.notifier).refresh();
        },
        child: items.isEmpty
            ? SingleChildScrollView(
                physics: const AlwaysScrollableScrollPhysics(),
                child: SizedBox(
                  height: MediaQuery.of(context).size.height -
                      kToolbarHeight -
                      kBottomNavigationBarHeight -
                      100, // Approximate height adjustment
                  child: Center(
                    child: AppEmptyState(
                      icon: Icons.qr_code_rounded,
                      title: state.searchQuery.trim().isNotEmpty
                          ? AppLocalizations.of(context)!.noMatchingResults
                          : AppLocalizations.of(context)!.noCreatedQrYet,
                      description: state.searchQuery.trim().isNotEmpty
                          ? AppLocalizations.of(context)!.tryDifferentSearch
                          : AppLocalizations.of(context)!.generatedQrAppearHere,
                    ),
                  ),
                ),
              )
            : GridView.builder(
                padding: const EdgeInsets.all(24),
                itemCount: items.length,
                gridDelegate: const SliverGridDelegateWithMaxCrossAxisExtent(
                  maxCrossAxisExtent: 190,
                  mainAxisSpacing: 16,
                  crossAxisSpacing: 16,
                  childAspectRatio: 0.78,
                ),
                itemBuilder: (context, index) {
                  final item = items[index];

                  return MyQrCard(
                    item: item,
                    isMenuOpen: _openMenuItemId == item.id,
                    onTap: () => _showDetailSheet(item),
                    onMoreTap: () => _toggleCardMenu(item.id),
                    onView: () {
                      _closeMenu();
                      _showDetailSheet(item);
                    },
                    onEdit: () {
                      _closeMenu();
                      _navigateToEdit(item);
                    },
                    onShare: () {
                      _closeMenu();
                      ref.read(myQrControllerProvider.notifier).exportItem(item);
                    },
                    onDelete: () {
                      _closeMenu();
                      _confirmDelete(item);
                    },
                  );
                },
              ),
      ),
      ),
    );
  }

  void _toggleSearch() {
    setState(() {
      _isSearching = !_isSearching;
    });

    if (_isSearching) {
      return;
    }

    _searchController.clear();
    ref.read(myQrControllerProvider.notifier).setSearchQuery('');
    FocusManager.instance.primaryFocus?.unfocus();
  }

  void _toggleCardMenu(int itemId) {
    setState(() {
      _openMenuItemId = _openMenuItemId == itemId ? null : itemId;
    });
  }

  void _closeMenu() {
    if (_openMenuItemId == null) {
      return;
    }

    setState(() {
      _openMenuItemId = null;
    });
  }

  Future<void> _showDetailSheet(QrScan item) async {
    await showModalBottomSheet<void>(
      context: context,
      isScrollControlled: true,
      backgroundColor: Colors.transparent,
      builder: (context) {
        return QrDetailSheet(
          item: item,
          onEdit: () {
            Navigator.of(context).pop();
            _navigateToEdit(item);
          },
          onShare: () {
            Navigator.of(context).pop();
            ref.read(myQrControllerProvider.notifier).exportItem(item);
          },
          onDelete: () {
            Navigator.of(context).pop();
            _confirmDelete(item);
          },
        );
      },
    );
  }

  Future<void> _confirmDelete(QrScan item) async {
    final l10n = AppLocalizations.of(context)!;
    final shouldDelete = await confirmRecordDeletion(
      context: context,
      title: l10n.deleteRecord,
      message: l10n.deleteRecordMessage(titleFor(l10n, item)),
    );

    if (shouldDelete) {
      ref.read(myQrControllerProvider.notifier).deleteItem(item.id);
    }
  }

  Future<void> _navigateToEdit(QrScan item) async {
    final result = await context.pushNamed<bool>(AppRoute.editQr.name, extra: item);
    if (result == true) {
      ref.read(myQrControllerProvider.notifier).refresh();
    }
  }
}
