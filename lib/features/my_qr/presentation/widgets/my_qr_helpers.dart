import 'package:intl/intl.dart';
import 'package:qr_master/features/history/domain/entities/qr_scan.dart';
import 'package:qr_master/l10n/app_localizations.dart';

String titleFor(AppLocalizations l10n, QrScan item) {
  final title = item.title?.trim();

  if (title != null && title.isNotEmpty) {
    return title;
  }

  return switch (item.type) {
    'url' => l10n.websiteUrl,
    'wifi' => l10n.wifiNetwork,
    'contact' => l10n.contactInfo,
    'text' => l10n.plainText,
    _ => l10n.genericQrCode,
  };
}

String subtitleFor(AppLocalizations l10n, QrScan item) {
  final rawValue = item.rawValue.trim();

  if (item.type == 'url') {
    return rawValue
        .replaceFirst(RegExp(r'^https?://'), '')
        .replaceFirst(RegExp(r'/$'), '');
  }

  if (item.type == 'wifi') {
    final match = RegExp(r'S:([^;]*)').firstMatch(rawValue);
    return match?.group(1)?.replaceAll(r'\;', ';') ?? rawValue;
  }

  if (item.type == 'contact') {
    return rawValue.contains('MECARD') ? l10n.vCard : rawValue;
  }

  return rawValue;
}

String formatDate(String locale, DateTime date) {
  return DateFormat.yMMMd(locale).format(date);
}
