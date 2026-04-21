import 'package:flutter/material.dart';
import 'package:qr_master/app/theme/app_theme.dart';
import 'package:qr_master/features/home/presentation/controllers/home_controller.dart';
import 'package:qr_master/features/scan/domain/scan_result.dart';
import 'package:qr_master/l10n/app_localizations.dart';

class RecentActivityTile extends StatelessWidget {
  const RecentActivityTile({
    required this.item,
    required this.onTap,
    super.key,
  });

  final HomeRecentActivity item;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context)!;
    final title = _formatTitle(l10n, item);
    final subtitle = _formatSubtitle(l10n, item.scan.scannedAt);

    return Material(
      color: AppColors.surface,
      borderRadius: BorderRadius.circular(AppRadii.lg),
      child: InkWell(
        onTap: onTap,
        borderRadius: BorderRadius.circular(AppRadii.lg),
        child: Container(
          padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 14),
          decoration: BoxDecoration(
            borderRadius: BorderRadius.circular(AppRadii.lg),
            boxShadow: const [AppShadows.card],
          ),
          child: Row(
            children: [
              Container(
                width: 46,
                height: 46,
                decoration: BoxDecoration(
                  color: item.accentColor,
                  shape: BoxShape.circle,
                ),
                child: Icon(item.icon, color: Colors.white, size: 22),
              ),
              const SizedBox(width: 14),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      title,
                      maxLines: 1,
                      overflow: TextOverflow.ellipsis,
                      style: Theme.of(
                        context,
                      ).textTheme.titleLarge?.copyWith(fontSize: 16),
                    ),
                    const SizedBox(height: 4),
                    Text(
                      subtitle,
                      style: Theme.of(
                        context,
                      ).textTheme.bodyMedium?.copyWith(fontSize: 14),
                    ),
                  ],
                ),
              ),
              const SizedBox(width: 8),
              const Icon(
                Icons.chevron_right_rounded,
                color: AppColors.chevron,
                size: 24,
              ),
            ],
          ),
        ),
      ),
    );
  }

  String _formatTitle(AppLocalizations l10n, HomeRecentActivity item) {
    final prefix = item.isCreated ? l10n.created : l10n.scanned;
    final scan = item.scan;

    if (scan.title?.trim().isNotEmpty ?? false) {
      return '$prefix ${scan.title!.trim()}';
    }

    final typeName = switch (item.type) {
      ScanResultType.url => l10n.websiteUrl,
      ScanResultType.wifi => l10n.wifiNetwork,
      ScanResultType.contact => l10n.contactInfo,
      ScanResultType.text => l10n.plainText,
      ScanResultType.email => l10n.emailAddress,
      ScanResultType.phone => l10n.phoneNumber,
      ScanResultType.sms => l10n.smsMessage,
      _ => l10n.genericQrCode,
    };

    return '$prefix $typeName';
  }

  String _formatSubtitle(AppLocalizations l10n, DateTime date) {
    final difference = DateTime.now().difference(date);

    if (difference.inMinutes < 1) {
      return l10n.justNow;
    }

    if (difference.inMinutes < 60) {
      return l10n.minutesAgo(difference.inMinutes);
    }

    if (difference.inHours < 24) {
      return l10n.hoursAgo(difference.inHours);
    }

    if (difference.inDays < 7) {
      return l10n.daysAgo(difference.inDays);
    }

    return '${date.day.toString().padLeft(2, '0')}.${date.month.toString().padLeft(2, '0')}.${date.year}';
  }
}
