import 'package:flutter/material.dart';
import 'package:intl/intl.dart';
import 'package:qr_master/app/theme/app_theme.dart';
import 'package:qr_master/features/history/domain/entities/qr_scan.dart';
import 'package:qr_master/features/scan/domain/scan_result.dart';
import 'package:qr_master/l10n/app_localizations.dart';

class HistoryRecordTile extends StatelessWidget {
  const HistoryRecordTile({
    required this.item,
    required this.onOpen,
    required this.onShare,
    required this.onDelete,
    super.key,
  });

  final QrScan item;
  final VoidCallback onOpen;
  final VoidCallback onShare;
  final Future<bool> Function() onDelete;

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context)!;
    final type = _scanType;
    final accentColor = _accentColor(type);

    return Dismissible(
      key: ValueKey(item.id),
      direction: DismissDirection.endToStart,
      confirmDismiss: (_) => onDelete(),
      background: Container(
        alignment: Alignment.centerRight,
        padding: const EdgeInsets.only(right: 22),
        decoration: BoxDecoration(
          color: Colors.redAccent,
          borderRadius: BorderRadius.circular(AppRadii.lg),
        ),
        child: const Icon(Icons.delete_rounded, color: Colors.white),
      ),
      child: Material(
        color: Colors.white,
        borderRadius: BorderRadius.circular(AppRadii.lg),
        child: InkWell(
          onTap: onOpen,
          borderRadius: BorderRadius.circular(AppRadii.lg),
          child: Container(
            padding: const EdgeInsets.all(16),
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
                    color: accentColor,
                    shape: BoxShape.circle,
                  ),
                  child: Icon(_icon(type), color: Colors.white, size: 23),
                ),
                const SizedBox(width: 14),
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        _title(l10n, type),
                        maxLines: 1,
                        overflow: TextOverflow.ellipsis,
                        style: Theme.of(
                          context,
                        ).textTheme.titleLarge?.copyWith(fontSize: 17),
                      ),
                      const SizedBox(height: 4),
                      Text(
                        _subtitle,
                        maxLines: 1,
                        overflow: TextOverflow.ellipsis,
                        style: Theme.of(context).textTheme.bodyLarge?.copyWith(
                          color: AppColors.textSecondary,
                          fontSize: 15,
                        ),
                      ),
                      const SizedBox(height: 5),
                      Text(
                        '${_kindLabel(l10n)} • ${_timeLabel(item.scannedAt)}',
                        style: Theme.of(context).textTheme.bodySmall?.copyWith(
                          color: const Color(0xFF9EA2AA),
                          fontSize: 12,
                        ),
                      ),
                    ],
                  ),
                ),
                const SizedBox(width: 8),
                _CircleActionButton(
                  icon: Icons.copy_rounded,
                  onTap: () {
                    // Open/reuse result. Copy is handled on the result page too,
                    // but the screenshot presents this as a quick action slot.
                    onOpen();
                  },
                ),
                const SizedBox(width: 10),
                _CircleActionButton(icon: Icons.reply_rounded, onTap: onShare),
              ],
            ),
          ),
        ),
      ),
    );
  }

  ScanResultType get _scanType {
    return ScanResultType.values.firstWhere(
      (type) => type.name == item.type,
      orElse: () => ScanResultType.unknown,
    );
  }

  String _kindLabel(AppLocalizations l10n) =>
      item.isCreated ? l10n.created : l10n.scanned;

  String get _subtitle => item.rawValue;

  Color _accentColor(ScanResultType type) {
    return switch (type) {
      ScanResultType.wifi => AppColors.success,
      ScanResultType.contact => AppColors.success,
      ScanResultType.url => AppColors.primary,
      ScanResultType.text => AppColors.primary,
      _ => AppColors.accent,
    };
  }

  IconData _icon(ScanResultType type) {
    return switch (type) {
      ScanResultType.wifi => Icons.add_rounded,
      ScanResultType.contact => Icons.person_rounded,
      ScanResultType.url => Icons.qr_code_2_rounded,
      ScanResultType.text => Icons.qr_code_2_rounded,
      ScanResultType.email => Icons.email_rounded,
      ScanResultType.phone => Icons.phone_rounded,
      ScanResultType.sms => Icons.sms_rounded,
      _ => Icons.qr_code_rounded,
    };
  }

  String _timeLabel(DateTime date) {
    return DateFormat.jm().format(date);
  }

  String _title(AppLocalizations l10n, ScanResultType type) {
    final customTitle = item.title?.trim();

    if (customTitle != null && customTitle.isNotEmpty) {
      return customTitle;
    }

    return switch (type) {
      ScanResultType.url => l10n.websiteUrl,
      ScanResultType.wifi => l10n.wifiNetwork,
      ScanResultType.contact => l10n.contactInfo,
      ScanResultType.email => l10n.emailAddress,
      ScanResultType.phone => l10n.phoneNumber,
      ScanResultType.sms => l10n.smsMessage,
      ScanResultType.text => l10n.plainText,
      _ => l10n.genericQrCode,
    };
  }
}

class _CircleActionButton extends StatelessWidget {
  const _CircleActionButton({required this.icon, required this.onTap});

  final IconData icon;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    return InkWell(
      onTap: onTap,
      customBorder: const CircleBorder(),
      child: Container(
        width: 34,
        height: 34,
        decoration: const BoxDecoration(
          color: AppColors.controlMuted,
          shape: BoxShape.circle,
        ),
        child: Icon(icon, color: AppColors.textSecondary, size: 18),
      ),
    );
  }
}
