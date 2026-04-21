import 'package:flutter/material.dart';
import 'package:qr_master/app/theme/app_theme.dart';
import 'package:qr_master/features/scan/domain/scan_result.dart';
import 'package:qr_master/l10n/app_localizations.dart';

class ResultDetailCard extends StatelessWidget {
  const ResultDetailCard({required this.result, super.key});

  final ScanResult result;

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context)!;

    return Container(
      width: double.infinity,
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(24),
        boxShadow: [BoxShadow(color: Colors.black.withValues(alpha: 0.04), blurRadius: 20, offset: const Offset(0, 8))],
      ),
      padding: const EdgeInsets.all(24),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              Container(
                width: 48,
                height: 48,
                decoration: BoxDecoration(
                  color: AppColors.primary.withValues(alpha: 0.1),
                  borderRadius: BorderRadius.circular(12),
                ),
                child: Icon(_getIcon(), color: AppColors.primary, size: 24),
              ),
              const SizedBox(width: 16),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      _getTitle(l10n),
                      style: const TextStyle(color: AppColors.textSecondary, fontSize: 14, fontWeight: FontWeight.w500),
                    ),
                    const SizedBox(height: 4),
                    Text(
                      _getDisplayContent(l10n),
                      style: const TextStyle(fontSize: 18, fontWeight: FontWeight.w700, height: 1.2),
                      maxLines: 2,
                      overflow: TextOverflow.ellipsis,
                    ),
                  ],
                ),
              ),
            ],
          ),
          const Padding(
            padding: EdgeInsets.symmetric(vertical: 24),
            child: Divider(height: 1, color: Color(0xFFF1F2F4)),
          ),
          Container(
            width: double.infinity,
            padding: const EdgeInsets.all(16),
            decoration: BoxDecoration(color: const Color(0xFFF8F9FB), borderRadius: BorderRadius.circular(16)),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  l10n.fullContent,
                  style: const TextStyle(color: AppColors.textSecondary, fontSize: 12, fontWeight: FontWeight.w600),
                ),
                const SizedBox(height: 12),
                Text(result.rawValue, style: const TextStyle(fontSize: 14, height: 1.5, color: Colors.black87)),
              ],
            ),
          ),
          const SizedBox(height: 24),
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              _buildInfoItem(l10n.scannedAt, l10n.justNow),
              _buildInfoItem(l10n.typeLabel, result.type.name.toUpperCase()),
            ],
          ),
        ],
      ),
    );
  }

  Widget _buildInfoItem(String label, String value) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(label, style: const TextStyle(color: AppColors.textSecondary, fontSize: 13)),
        const SizedBox(height: 4),
        Text(value, style: const TextStyle(fontWeight: FontWeight.w700, fontSize: 15)),
      ],
    );
  }

  IconData _getIcon() {
    return switch (result.type) {
      ScanResultType.url => Icons.link_rounded,
      ScanResultType.wifi => Icons.wifi_rounded,
      ScanResultType.contact => Icons.person_rounded,
      ScanResultType.email => Icons.email_rounded,
      ScanResultType.phone => Icons.phone_rounded,
      ScanResultType.sms => Icons.sms_rounded,
      ScanResultType.text => Icons.text_snippet_rounded,
      _ => Icons.qr_code_rounded,
    };
  }

  String _getTitle(AppLocalizations l10n) {
    return switch (result.type) {
      ScanResultType.url => l10n.websiteUrl,
      ScanResultType.wifi => l10n.wifiNetwork,
      ScanResultType.contact => l10n.contactInfo,
      ScanResultType.email => l10n.emailAddress,
      ScanResultType.phone => l10n.phoneNumber,
      ScanResultType.sms => l10n.smsMessage,
      ScanResultType.text => l10n.plainText,
      _ => l10n.qrContent,
    };
  }

  String _getDisplayContent(AppLocalizations l10n) {
    if (result.type == ScanResultType.url) {
      return (result.url ?? result.rawValue).replaceFirst(RegExp(r'^https?://'), '');
    }
    if (result.type == ScanResultType.wifi) {
      return result.wifiName ?? l10n.unknownNetwork;
    }
    if (result.type == ScanResultType.contact) {
      return result.contactName ?? l10n.noNameLabel;
    }
    return result.rawValue;
  }
}
