import 'package:flutter/material.dart';
import 'package:qr_master/app/theme/app_theme.dart';
import 'package:qr_master/features/home/presentation/widgets/dashboard_action_card.dart';
import 'package:qr_master/l10n/app_localizations.dart';

class HomeDashboardGrid extends StatelessWidget {
  const HomeDashboardGrid({
    required this.onScanTap,
    required this.onCreateTap,
    required this.onMyCodesTap,
    required this.onHistoryTap,
    super.key,
  });

  final VoidCallback onScanTap;
  final VoidCallback onCreateTap;
  final VoidCallback onMyCodesTap;
  final VoidCallback onHistoryTap;

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context)!;

    return GridView.count(
      crossAxisCount: 2,
      mainAxisSpacing: 16,
      crossAxisSpacing: 16,
      shrinkWrap: true,
      physics: const NeverScrollableScrollPhysics(),
      childAspectRatio: 0.9,
      children: [
        DashboardActionCard(
          title: l10n.scanQr,
          subtitle: l10n.quickScan,
          icon: Icons.qr_code_scanner_rounded,
          accentColor: AppColors.primary,
          onTap: onScanTap,
        ),
        DashboardActionCard(
          title: l10n.createQr,
          subtitle: l10n.generateNew,
          icon: Icons.add_rounded,
          accentColor: AppColors.success,
          onTap: onCreateTap,
        ),
        DashboardActionCard(
          title: l10n.myQrCodes,
          subtitle: l10n.savedCodes,
          icon: Icons.folder_open_rounded,
          accentColor: AppColors.accent,
          onTap: onMyCodesTap,
        ),
        DashboardActionCard(
          title: l10n.history,
          subtitle: l10n.recentScans,
          icon: Icons.history_rounded,
          accentColor: AppColors.neutralAction,
          onTap: onHistoryTap,
        ),
      ],
    );
  }
}
