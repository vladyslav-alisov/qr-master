import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:qr_master/features/history/domain/entities/qr_scan.dart';
import 'package:qr_master/objectbox/objectbox_service.dart';
import 'package:qr_master/objectbox.g.dart';

abstract class HistoryRepository {
  List<QrScan> getHistory();
  int saveScan(QrScan scan);
  void updateScan(QrScan scan);
  void deleteScan(int id);
  void deleteAllScans();
}

class ObjectBoxHistoryRepository implements HistoryRepository {
  ObjectBoxHistoryRepository(this._objectBoxService);

  final ObjectBoxService _objectBoxService;

  @override
  List<QrScan> getHistory() {
    final query = _objectBoxService.qrScanBox
        .query()
        .order(QrScan_.scannedAt, flags: Order.descending)
        .build();

    try {
      return query.find();
    } finally {
      query.close();
    }
  }

  @override
  int saveScan(QrScan scan) {
    // 1. Save the new scan
    final id = _objectBoxService.qrScanBox.put(scan);

    // 2. Limit history to 200 items
    _limitHistory(200);

    return id;
  }

  @override
  void updateScan(QrScan scan) {
    _objectBoxService.qrScanBox.put(scan);
  }

  @override
  void deleteScan(int id) {
    _objectBoxService.qrScanBox.remove(id);
  }

  @override
  void deleteAllScans() {
    _objectBoxService.qrScanBox.removeAll();
  }

  void _limitHistory(int limit) {
    final count = _objectBoxService.qrScanBox.count();
    if (count > limit) {
      final query = _objectBoxService.qrScanBox
          .query()
          .order(QrScan_.scannedAt)
          .build();

      query.limit = count - limit;
      final oldestItems = query.find();

      if (oldestItems.isNotEmpty) {
        _objectBoxService.qrScanBox.removeMany(
          oldestItems.map((e) => e.id).toList(),
        );
      }
      query.close();
    }
  }
}

final historyRepositoryProvider = Provider<HistoryRepository>((ref) {
  final objectBox = ref.watch(objectBoxServiceProvider);
  return ObjectBoxHistoryRepository(objectBox);
});
