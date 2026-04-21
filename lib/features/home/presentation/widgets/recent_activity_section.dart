import 'package:flutter/material.dart';
import 'package:qr_master/app/theme/app_theme.dart';
import 'package:qr_master/features/home/presentation/controllers/home_controller.dart';
import 'package:qr_master/features/home/presentation/widgets/recent_activity_tile.dart';
import 'package:qr_master/l10n/app_localizations.dart';

class RecentActivitySection extends StatelessWidget {
  const RecentActivitySection({required this.activities, required this.onActivityTap, super.key});

  final List<HomeRecentActivity> activities;
  final ValueChanged<HomeRecentActivity> onActivityTap;

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context)!;

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          l10n.recentActivity,
          style: Theme.of(context).textTheme.headlineMedium?.copyWith(fontSize: 22, fontWeight: FontWeight.w700),
        ),
        const SizedBox(height: 16),
        if (activities.isEmpty)
          const _EmptyRecentActivity()
        else
          ...activities.map(
            (activity) => Padding(
              padding: const EdgeInsets.only(bottom: 12),
              child: RecentActivityTile(item: activity, onTap: () => onActivityTap(activity)),
            ),
          ),
      ],
    );
  }
}

class _EmptyRecentActivity extends StatelessWidget {
  const _EmptyRecentActivity();

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context)!;

    return Container(
      width: double.infinity,
      padding: const EdgeInsets.all(18),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(AppRadii.lg),
        boxShadow: const [AppShadows.card],
      ),
      child: Text(
        l10n.noRecentActivity,
        style: Theme.of(context).textTheme.bodyLarge?.copyWith(color: AppColors.textSecondary),
      ),
    );
  }
}
