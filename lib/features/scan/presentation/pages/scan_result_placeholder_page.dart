import 'package:flutter/material.dart';
import 'package:qr_master/app/theme/app_theme.dart';
import 'package:qr_master/features/scan/domain/scan_result.dart';
import 'package:qr_master/l10n/app_localizations.dart';

class ScanResultPlaceholderPage extends StatelessWidget {
  const ScanResultPlaceholderPage({required this.result, super.key});

  final ScanResult result;

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context)!;

    return Scaffold(
      appBar: AppBar(
        title: Text(l10n.scanResultTitle),
        leading: IconButton(
          icon: const Icon(Icons.arrow_back_ios_new_rounded),
          onPressed: () => Navigator.of(context).pop(),
        ),
      ),
      body: Center(
        child: Padding(
          padding: const EdgeInsets.all(24),
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Icon(_getIcon(result.type), size: 80, color: AppColors.primary),
              const SizedBox(height: 24),
              Text(
                '${l10n.typeLabel}: ${result.type.name.toUpperCase()}',
                style: Theme.of(context).textTheme.headlineSmall,
              ),
              const SizedBox(height: 16),
              Container(
                padding: const EdgeInsets.all(16),
                decoration: BoxDecoration(color: Colors.grey.shade100, borderRadius: BorderRadius.circular(12)),
                child: SelectableText(
                  result.rawValue,
                  textAlign: TextAlign.center,
                  style: const TextStyle(fontSize: 18),
                ),
              ),
              const SizedBox(height: 32),
              Text(
                l10n.qrContentPlaceholder,
                textAlign: TextAlign.center,
                style: const TextStyle(color: Colors.grey),
              ),
            ],
          ),
        ),
      ),
    );
  }

  IconData _getIcon(ScanResultType type) {
    return switch (type) {
      ScanResultType.url => Icons.link_rounded,
      ScanResultType.wifi => Icons.wifi_rounded,
      ScanResultType.contact => Icons.person_rounded,
      ScanResultType.email => Icons.email_rounded,
      ScanResultType.phone => Icons.phone_rounded,
      ScanResultType.sms => Icons.sms_rounded,
      ScanResultType.geo => Icons.location_on_rounded,
      ScanResultType.calendarEvent => Icons.calendar_today_rounded,
      ScanResultType.driverLicense => Icons.badge_rounded,
      ScanResultType.text => Icons.text_fields_rounded,
      ScanResultType.unknown => Icons.help_outline_rounded,
    };
  }
}
