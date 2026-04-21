import 'package:flutter/material.dart';
import 'package:qr_flutter/qr_flutter.dart';
import 'package:qr_master/app/theme/app_theme.dart';
import 'package:qr_master/features/history/domain/entities/qr_scan.dart';
import 'package:qr_master/features/my_qr/presentation/widgets/my_qr_helpers.dart';
import 'package:qr_master/l10n/app_localizations.dart';

class MyQrCard extends StatelessWidget {
  const MyQrCard({
    super.key,
    required this.item,
    required this.isMenuOpen,
    required this.onTap,
    required this.onMoreTap,
    required this.onView,
    required this.onEdit,
    required this.onShare,
    required this.onDelete,
  });

  final QrScan item;
  final bool isMenuOpen;
  final VoidCallback onTap;
  final VoidCallback onMoreTap;
  final VoidCallback onView;
  final VoidCallback onEdit;
  final VoidCallback onShare;
  final VoidCallback onDelete;

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context)!;

    return Stack(
      clipBehavior: Clip.none,
      children: [
        InkWell(
          onTap: onTap,
          borderRadius: BorderRadius.circular(16),
          child: Container(
            padding: const EdgeInsets.all(14),
            decoration: BoxDecoration(
              color: AppColors.surface,
              borderRadius: BorderRadius.circular(16),
              boxShadow: const [AppShadows.card],
            ),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Expanded(
                  child: Container(
                    width: double.infinity,
                    padding: const EdgeInsets.all(12),
                    decoration: BoxDecoration(color: AppColors.primary, borderRadius: BorderRadius.circular(8)),
                    child: Center(
                      child: QrImageView(
                        data: item.rawValue,
                        backgroundColor: AppColors.primary,
                        eyeStyle: const QrEyeStyle(eyeShape: QrEyeShape.square, color: Colors.white),
                        dataModuleStyle: const QrDataModuleStyle(
                          dataModuleShape: QrDataModuleShape.square,
                          color: Colors.white,
                        ),
                      ),
                    ),
                  ),
                ),
                const SizedBox(height: 12),
                Row(
                  children: [
                    Expanded(
                      child: Text(
                        titleFor(l10n, item),
                        maxLines: 1,
                        overflow: TextOverflow.ellipsis,
                        style: Theme.of(
                          context,
                        ).textTheme.titleLarge?.copyWith(fontSize: 16, fontWeight: FontWeight.w700),
                      ),
                    ),
                    InkWell(
                      onTap: onMoreTap,
                      customBorder: const CircleBorder(),
                      child: const Padding(
                        padding: EdgeInsets.all(4),
                        child: Icon(Icons.more_horiz_rounded, size: 20, color: AppColors.textSecondary),
                      ),
                    ),
                  ],
                ),
                const SizedBox(height: 6),
                Text(
                  subtitleFor(l10n, item),
                  maxLines: 1,
                  overflow: TextOverflow.ellipsis,
                  style: Theme.of(context).textTheme.bodyMedium?.copyWith(color: AppColors.textSecondary),
                ),
                const SizedBox(height: 8),
                Row(
                  children: [
                    Expanded(
                      child: Text(
                        formatDate(Localizations.localeOf(context).languageCode, item.scannedAt),
                        style: Theme.of(context).textTheme.bodySmall?.copyWith(color: AppColors.textTertiary),
                      ),
                    ),
                    const Icon(Icons.remove_red_eye_rounded, size: 14, color: AppColors.textTertiary),
                    const SizedBox(width: 4),
                    Text(
                      item.id.toString(),
                      style: Theme.of(context).textTheme.bodySmall?.copyWith(color: AppColors.textTertiary),
                    ),
                  ],
                ),
              ],
            ),
          ),
        ),
        Positioned(
          top: 72,
          right: 0,
          child: AnimatedScale(
            duration: const Duration(milliseconds: 150),
            scale: isMenuOpen ? 1 : 0.92,
            alignment: Alignment.topRight,
            child: AnimatedOpacity(
              duration: const Duration(milliseconds: 150),
              opacity: isMenuOpen ? 1 : 0,
              child: IgnorePointer(
                ignoring: !isMenuOpen,
                child: CardOptionsMenu(onShare: onShare, onEdit: onEdit, onDelete: onDelete),
              ),
            ),
          ),
        ),
      ],
    );
  }
}

class CardOptionsMenu extends StatelessWidget {
  const CardOptionsMenu({super.key, required this.onShare, required this.onEdit, required this.onDelete});

  final VoidCallback onShare;
  final VoidCallback onEdit;
  final VoidCallback onDelete;

  @override
  Widget build(BuildContext context) {
    return Material(
      color: Colors.transparent,
      child: Container(
        width: 156,
        height: 72,
        padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 10),
        decoration: BoxDecoration(
          color: AppColors.surface,
          borderRadius: BorderRadius.circular(10),
          boxShadow: const [BoxShadow(color: Color(0x18000000), blurRadius: 18, offset: Offset(0, 8))],
        ),
        child: Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            CardMenuAction(
              label: AppLocalizations.of(context)!.share,
              icon: Icons.reply_rounded,
              color: AppColors.success,
              onTap: onShare,
            ),
            CardMenuAction(
              label: AppLocalizations.of(context)!.edit,
              icon: Icons.edit_square,
              color: AppColors.primary,
              onTap: onEdit,
            ),
            CardMenuAction(
              label: AppLocalizations.of(context)!.delete,
              icon: Icons.delete_rounded,
              color: AppColors.accent,
              onTap: onDelete,
            ),
          ],
        ),
      ),
    );
  }
}

class CardMenuAction extends StatelessWidget {
  const CardMenuAction({super.key, required this.label, required this.icon, required this.color, required this.onTap});

  final String label;
  final IconData icon;
  final Color color;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    return InkWell(
      onTap: onTap,
      borderRadius: BorderRadius.circular(16),
      child: SizedBox(
        width: 40,
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Container(
              width: 30,
              height: 30,
              decoration: BoxDecoration(color: color, shape: BoxShape.circle),
              child: Icon(icon, color: Colors.white, size: 15),
            ),
            const SizedBox(height: 8),
            Text(
              label,
              textAlign: TextAlign.center,
              maxLines: 1,
              overflow: TextOverflow.ellipsis,
              style: Theme.of(context).textTheme.bodySmall?.copyWith(
                color: AppColors.textSecondary,
                fontSize: 10,
                fontWeight: FontWeight.w500,
              ),
            ),
          ],
        ),
      ),
    );
  }
}
