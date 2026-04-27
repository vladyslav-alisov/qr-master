import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:qr_master/app/router/app_router.dart';
import 'package:qr_master/core/services/analytics_service.dart';
import 'package:qr_master/features/app_shell/presentation/controllers/home_tab_controller.dart';
import 'package:qr_master/features/home/presentation/controllers/home_controller.dart';
import 'package:qr_master/features/home/presentation/widgets/home_dashboard_grid.dart';
import 'package:qr_master/features/home/presentation/widgets/home_header.dart';
import 'package:qr_master/features/home/presentation/widgets/recent_activity_section.dart';

class HomePage extends ConsumerWidget {
  const HomePage({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final activities = ref.watch(recentActivitiesProvider);

    return CustomScrollView(
      slivers: [
        SliverPadding(
          padding: const EdgeInsets.only(
            left: 24,
            right: 24,
            top: kToolbarHeight,
            bottom: 24,
          ),
          sliver: SliverList(
            delegate: SliverChildListDelegate([
              const HomeHeader(),
              HomeDashboardGrid(
                onScanTap: () => _setTab(ref, HomeTab.scan),
                onCreateTap: () => _setTab(ref, HomeTab.create),
                onMyCodesTap: () => _setTab(ref, HomeTab.myCodes),
                onHistoryTap: () => _setTab(ref, HomeTab.history),
              ),
              const SizedBox(height: 28),
              RecentActivitySection(
                activities: activities,
                onActivityTap: (activity) => context.pushNamed(
                  AppRoute.historyDetail.name,
                  extra: activity.scan,
                ),
              ),
            ]),
          ),
        ),
      ],
    );
  }

  void _setTab(WidgetRef ref, HomeTab tab) {
    AnalyticsService.logTabSelected(tab);
    ref.read(homeTabControllerProvider.notifier).setTab(tab);
  }
}
