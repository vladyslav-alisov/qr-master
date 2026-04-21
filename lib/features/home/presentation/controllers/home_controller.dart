import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:qr_master/app/theme/app_theme.dart';
import 'package:qr_master/features/history/domain/entities/qr_scan.dart';
import 'package:qr_master/features/history/presentation/controllers/history_controller.dart';
import 'package:qr_master/features/scan/domain/scan_result.dart';

class HomeRecentActivity {
  const HomeRecentActivity({
    required this.scan,
    required this.type,
    required this.isCreated,
    required this.accentColor,
    required this.icon,
  });

  final QrScan scan;
  final ScanResultType type;
  final bool isCreated;
  final Color accentColor;
  final IconData icon;
}

final recentActivitiesProvider = Provider<List<HomeRecentActivity>>((ref) {
  final history = ref.watch(historyControllerProvider).items;

  return history.take(3).map(_activityFromScan).toList();
});

HomeRecentActivity _activityFromScan(QrScan scan) {
  final isCreated = scan.isCreated;
  final type = ScanResultType.values.firstWhere((type) => type.name == scan.type, orElse: () => ScanResultType.unknown);

  return HomeRecentActivity(
    scan: scan,
    type: type,
    isCreated: isCreated,
    accentColor: isCreated ? AppColors.success : _accentColorFor(type),
    icon: isCreated ? Icons.add_rounded : _iconFor(type),
  );
}

IconData _iconFor(ScanResultType type) {
  return switch (type) {
    ScanResultType.url => Icons.link_rounded,
    ScanResultType.wifi => Icons.wifi_rounded,
    ScanResultType.contact => Icons.person_rounded,
    ScanResultType.text => Icons.notes_rounded,
    _ => Icons.qr_code_2_rounded,
  };
}

Color _accentColorFor(ScanResultType type) {
  return switch (type) {
    ScanResultType.url => AppColors.primary,
    ScanResultType.wifi => AppColors.success,
    ScanResultType.contact => AppColors.accent,
    _ => AppColors.primary,
  };
}
