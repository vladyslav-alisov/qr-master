import 'package:qr_master/features/history/domain/entities/qr_scan.dart';

Map<String, List<QrScan>> groupItems(List<QrScan> items) {
  final grouped = <String, List<QrScan>>{};

  for (final item in items) {
    final label = dateLabel(item.scannedAt);
    grouped.putIfAbsent(label, () => []).add(item);
  }

  return grouped;
}

String dateLabel(DateTime date) {
  final now = DateTime.now();
  final today = DateTime(now.year, now.month, now.day);
  final itemDay = DateTime(date.year, date.month, date.day);
  final difference = today.difference(itemDay).inDays;

  if (difference == 0) {
    return 'Today';
  }

  if (difference == 1) {
    return 'Yesterday';
  }

  return '${date.day.toString().padLeft(2, '0')}.${date.month.toString().padLeft(2, '0')}.${date.year}';
}
