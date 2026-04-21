import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:qr_master/features/history/data/repositories/history_repository.dart';
import 'package:qr_master/features/history/domain/entities/qr_scan.dart';
import 'package:qr_master/features/history/presentation/controllers/history_controller.dart';
import 'package:qr_master/features/my_qr/presentation/controllers/my_qr_controller.dart';

class HistoryMutationService {
  const HistoryMutationService(this._ref);

  final Ref _ref;

  int saveScan(QrScan scan) {
    final id = _ref.read(historyRepositoryProvider).saveScan(scan);
    _invalidateHistoryConsumers();
    return id;
  }

  void deleteScan(int id) {
    _ref.read(historyRepositoryProvider).deleteScan(id);
    _invalidateHistoryConsumers();
  }

  void updateScan(QrScan scan) {
    _ref.read(historyRepositoryProvider).updateScan(scan);
    _invalidateHistoryConsumers();
  }

  void deleteAllScans() {
    _ref.read(historyRepositoryProvider).deleteAllScans();
    _invalidateHistoryConsumers();
  }

  void _invalidateHistoryConsumers() {
    _ref.invalidate(historyControllerProvider);
    _ref.invalidate(myQrControllerProvider);
  }
}

final historyMutationServiceProvider = Provider<HistoryMutationService>((ref) {
  return HistoryMutationService(ref);
});
