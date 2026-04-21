import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:qr_master/core/services/share_service.dart';
import 'package:qr_master/features/history/application/history_mutation_service.dart';
import 'package:qr_master/features/history/data/repositories/history_repository.dart';
import 'package:qr_master/features/history/domain/entities/qr_scan.dart';

enum HistoryFilter { all, scanned, created }

class HistoryState {
  const HistoryState({this.items = const [], this.filter = HistoryFilter.all});

  final List<QrScan> items;
  final HistoryFilter filter;

  List<QrScan> get visibleItems {
    return switch (filter) {
      HistoryFilter.all => items,
      HistoryFilter.scanned => items.where((item) => !item.isCreated).toList(),
      HistoryFilter.created => items.where((item) => item.isCreated).toList(),
    };
  }

  HistoryState copyWith({List<QrScan>? items, HistoryFilter? filter}) {
    return HistoryState(
      items: items ?? this.items,
      filter: filter ?? this.filter,
    );
  }
}

class HistoryController extends Notifier<HistoryState> {
  @override
  HistoryState build() {
    return HistoryState(
      items: ref.read(historyRepositoryProvider).getHistory(),
    );
  }

  void deleteAll() {
    ref.read(historyMutationServiceProvider).deleteAllScans();
  }

  void deleteItem(int id) {
    ref.read(historyMutationServiceProvider).deleteScan(id);
  }

  void setFilter(HistoryFilter filter) {
    state = state.copyWith(filter: filter);
  }

  void refresh() {
    state = state.copyWith(
      items: ref.read(historyRepositoryProvider).getHistory(),
    );
  }

  Future<void> shareItem(QrScan item) async {
    await ref.read(shareServiceProvider).shareText(item.rawValue);
  }
}

final historyControllerProvider =
    NotifierProvider<HistoryController, HistoryState>(HistoryController.new);
