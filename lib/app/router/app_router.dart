import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:qr_master/core/services/analytics_service.dart';
import 'package:qr_master/features/app_shell/presentation/app_shell.dart';
import 'package:qr_master/features/onboarding/presentation/pages/onboarding_page.dart';
import 'package:qr_master/features/paywall/presentation/pages/paywall_page.dart';
import 'package:qr_master/features/scan/domain/scan_result.dart';
import 'package:qr_master/features/scan/presentation/pages/result_page.dart';
import 'package:qr_master/features/splash/presentation/pages/splash_error_page.dart';
import 'package:qr_master/features/splash/presentation/pages/splash_page.dart';
import 'package:qr_master/features/my_qr/presentation/pages/edit_qr_page.dart';
import 'package:qr_master/features/history/presentation/pages/history_detail_page.dart';
import 'package:qr_master/features/history/domain/entities/qr_scan.dart';

final routeObserverProvider = Provider<RouteObserver<ModalRoute<dynamic>>>(
  (ref) => RouteObserver<ModalRoute<dynamic>>(),
);

enum AppRoute {
  splash('/'),
  initError('/init-error'),
  onboarding('/onboarding'),
  home('/home'),
  paywall('/paywall'),
  scanResult('/scan-result'),
  historyDetail('/history-detail'),
  editQr('/edit-qr');

  const AppRoute(this.path);

  final String path;
}

final appRouterProvider = Provider<GoRouter>((ref) {
  final routeObserver = ref.watch(routeObserverProvider);

  return GoRouter(
    initialLocation: AppRoute.splash.path,
    observers: [routeObserver, ...AnalyticsService.navigatorObservers],
    routes: [
      GoRoute(
        path: AppRoute.splash.path,
        name: AppRoute.splash.name,
        builder: (context, state) => const SplashPage(),
      ),
      GoRoute(
        path: AppRoute.initError.path,
        name: AppRoute.initError.name,
        builder: (context, state) => SplashErrorPage(error: state.extra),
      ),
      GoRoute(
        path: AppRoute.onboarding.path,
        name: AppRoute.onboarding.name,
        builder: (context, state) => const OnboardingPage(),
      ),
      GoRoute(
        path: AppRoute.home.path,
        name: AppRoute.home.name,
        builder: (context, state) => const AppShell(),
      ),
      GoRoute(
        path: AppRoute.paywall.path,
        name: AppRoute.paywall.name,
        pageBuilder: (context, state) =>
            const MaterialPage(fullscreenDialog: true, child: PaywallPage()),
      ),
      GoRoute(
        path: AppRoute.scanResult.path,
        name: AppRoute.scanResult.name,
        builder: (context, state) {
          final result = state.extra as ScanResult;
          return ResultPage(result: result);
        },
      ),
      GoRoute(
        path: AppRoute.historyDetail.path,
        name: AppRoute.historyDetail.name,
        builder: (context, state) {
          final item = state.extra as QrScan;
          return HistoryDetailPage(item: item);
        },
      ),
      GoRoute(
        path: AppRoute.editQr.path,
        name: AppRoute.editQr.name,
        builder: (context, state) {
          final item = state.extra as QrScan;
          return EditQrPage(item: item);
        },
      ),
    ],
  );
});
