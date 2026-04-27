import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:qr_master/app/theme/app_theme.dart';
import 'package:qr_master/core/services/analytics_service.dart';
import 'package:qr_master/core/widgets/ad_banner.dart';
import 'package:qr_master/features/app_shell/presentation/controllers/home_tab_controller.dart';
import 'package:qr_master/features/app_shell/presentation/widgets/app_bottom_nav_bar.dart';
import 'package:qr_master/features/home/presentation/pages/home_page.dart';
import 'package:qr_master/features/create_qr/presentation/create_qr_tab.dart';
import 'package:qr_master/features/history/presentation/history_tab.dart';
import 'package:qr_master/features/my_qr/presentation/my_qr_tab.dart';
import 'package:qr_master/features/scan/presentation/scan_tab.dart';

class AppShell extends ConsumerWidget {
  const AppShell({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final currentTab = ref.watch(homeTabControllerProvider);

    return AnnotatedRegion<SystemUiOverlayStyle>(
      value: const SystemUiOverlayStyle(
        statusBarColor: Colors.white,
        statusBarIconBrightness: Brightness.dark,
        statusBarBrightness: Brightness.light,
      ),
      child: Scaffold(
        body: SafeArea(
          bottom: false,
          top: false,
          child: IndexedStack(
            index: currentTab.index,
            children: const [
              HomePage(),
              ScanTab(),
              CreateQrTab(),
              MyQrTab(),
              HistoryTab(),
            ],
          ),
        ),
        bottomNavigationBar: DecoratedBox(
          decoration: const BoxDecoration(color: AppColors.surface),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              const AdBanner(),
              AppBottomNavBar(
                currentTab: currentTab,
                onTabSelected: (tab) {
                  AnalyticsService.logTabSelected(tab);
                  ref.read(homeTabControllerProvider.notifier).setTab(tab);
                },
              ),
            ],
          ),
        ),
      ),
    );
  }
}
