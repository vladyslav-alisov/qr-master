import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:path_provider/path_provider.dart';
import 'package:qr_master/features/history/domain/entities/qr_scan.dart';
import 'package:qr_master/features/onboarding/domain/app_preferences.dart';
import 'package:qr_master/objectbox.g.dart';

class ObjectBoxService {
  ObjectBoxService._(this.store);

  final Store store;

  Box<AppPreferences> get preferencesBox => store.box<AppPreferences>();
  Box<QrScan> get qrScanBox => store.box<QrScan>();

  static Future<ObjectBoxService> create() async {
    final directory = await getApplicationDocumentsDirectory();
    final store = await openStore(
      directory: '${directory.path}/qr_master_objectbox',
    );

    return ObjectBoxService._(store);
  }
}

final objectBoxServiceProvider = Provider<ObjectBoxService>(
  (ref) => throw UnimplementedError('ObjectBoxService is not set.'),
);
