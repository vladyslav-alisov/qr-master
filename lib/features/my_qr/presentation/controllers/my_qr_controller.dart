import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:qr_master/core/services/share_service.dart';
import 'package:qr_master/features/history/application/history_mutation_service.dart';
import 'package:qr_master/features/history/data/repositories/history_repository.dart';
import 'package:qr_master/features/history/domain/entities/qr_scan.dart';
import 'package:qr_master/features/scan/domain/scan_result.dart';

enum MyQrFilter { all, url, text, wifi, contact }

extension MyQrFilterX on MyQrFilter {
  String get label {
    return switch (this) {
      MyQrFilter.all => 'All',
      MyQrFilter.url => 'URL',
      MyQrFilter.text => 'Text',
      MyQrFilter.wifi => 'WiFi',
      MyQrFilter.contact => 'Contact',
    };
  }
}

class MyQrState {
  const MyQrState({
    this.items = const [],
    this.filter = MyQrFilter.all,
    this.searchQuery = '',
  });

  final List<QrScan> items;
  final MyQrFilter filter;
  final String searchQuery;

  List<QrScan> get visibleItems {
    final normalizedQuery = searchQuery.trim().toLowerCase();

    return items.where((item) {
      final matchesFilter = switch (filter) {
        MyQrFilter.all => true,
        MyQrFilter.url => item.type == ScanResultType.url.name,
        MyQrFilter.text => item.type == ScanResultType.text.name,
        MyQrFilter.wifi => item.type == ScanResultType.wifi.name,
        MyQrFilter.contact => item.type == ScanResultType.contact.name,
      };

      if (!matchesFilter) {
        return false;
      }

      if (normalizedQuery.isEmpty) {
        return true;
      }

      return (item.title ?? '').toLowerCase().contains(normalizedQuery) ||
          item.rawValue.toLowerCase().contains(normalizedQuery);
    }).toList();
  }

  MyQrState copyWith({
    List<QrScan>? items,
    MyQrFilter? filter,
    String? searchQuery,
  }) {
    return MyQrState(
      items: items ?? this.items,
      filter: filter ?? this.filter,
      searchQuery: searchQuery ?? this.searchQuery,
    );
  }
}

class MyQrController extends Notifier<MyQrState> {
  @override
  MyQrState build() {
    return MyQrState(items: _createdQrCodes());
  }

  void refresh() {
    state = state.copyWith(items: _createdQrCodes());
  }

  void setFilter(MyQrFilter filter) {
    state = state.copyWith(filter: filter);
  }

  void setSearchQuery(String query) {
    state = state.copyWith(searchQuery: query);
  }

  void deleteItem(int id) {
    ref.read(historyMutationServiceProvider).deleteScan(id);
  }

  Future<void> exportItem(QrScan item) async {
    await ref
        .read(shareServiceProvider)
        .shareQrImage(
          data: item.rawValue,
          fileName: '${_fileNameFor(item)}.png',
        );
  }

  void updateItem(QrScan item) {
    ref.read(historyMutationServiceProvider).updateScan(item);
  }

  List<QrScan> _createdQrCodes() {
    return ref
        .read(historyRepositoryProvider)
        .getHistory()
        .where((item) => item.isCreated)
        .toList();
  }
}

String _fileNameFor(QrScan item) {
  final baseName = (item.title?.trim().isNotEmpty ?? false)
      ? item.title!.trim()
      : 'qr-code-${item.id}';

  return baseName.toLowerCase().replaceAll(RegExp(r'[^a-z0-9]+'), '-');
}

final myQrControllerProvider = NotifierProvider<MyQrController, MyQrState>(
  MyQrController.new,
);
