import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:mobile_scanner/mobile_scanner.dart';
import 'package:qr_master/app/router/app_router.dart';
import 'package:qr_master/app/theme/app_theme.dart';
import 'package:qr_master/core/services/ad_mob_service.dart';
import 'package:qr_master/core/services/analytics_service.dart';
import 'package:qr_master/core/services/apphud_service.dart';
import 'package:qr_master/core/services/usage_limit_service.dart';
import 'package:qr_master/core/widgets/ad_loading_overlay.dart';
import 'package:qr_master/core/widgets/app_tab_header.dart';
import 'package:qr_master/features/app_shell/presentation/controllers/home_tab_controller.dart';
import 'package:qr_master/features/scan/domain/scan_result.dart';
import 'package:qr_master/features/scan/presentation/controllers/scan_controller.dart';
import 'package:qr_master/features/scan/presentation/widgets/scanner_overlay.dart';
import 'package:qr_master/l10n/app_localizations.dart';

class ScanTab extends ConsumerStatefulWidget {
  const ScanTab({super.key});

  @override
  ConsumerState<ScanTab> createState() => _ScanTabState();
}

class _ScanTabState extends ConsumerState<ScanTab>
    with WidgetsBindingObserver, RouteAware {
  RouteObserver<ModalRoute<dynamic>>? _routeObserver;
  ModalRoute<dynamic>? _subscribedRoute;
  bool _isRouteVisible = true;
  bool _isAppResumed = true;
  bool _isShowingLimitPaywall = false;

  @override
  void initState() {
    super.initState();
    WidgetsBinding.instance.addObserver(this);
  }

  @override
  void didChangeDependencies() {
    super.didChangeDependencies();

    final route = ModalRoute.of(context);
    final observer = ref.read(routeObserverProvider);

    if (_subscribedRoute == route) {
      return;
    }

    if (_subscribedRoute != null && _routeObserver != null) {
      _routeObserver!.unsubscribe(this);
    }

    if (route != null) {
      observer.subscribe(this, route);
      _routeObserver = observer;
      _subscribedRoute = route;
    }
  }

  @override
  void dispose() {
    WidgetsBinding.instance.removeObserver(this);
    _routeObserver?.unsubscribe(this);
    super.dispose();
  }

  @override
  void didChangeAppLifecycleState(AppLifecycleState state) {
    _isAppResumed = state == AppLifecycleState.resumed;
    _syncScannerVisibility();
  }

  @override
  void didPop() {
    _isRouteVisible = false;
    _syncScannerVisibility();
  }

  @override
  void didPopNext() {
    _isRouteVisible = true;
    _syncScannerVisibility();
  }

  @override
  void didPush() {
    _isRouteVisible = true;
    _syncScannerVisibility();
  }

  @override
  void didPushNext() {
    _isRouteVisible = false;
    _syncScannerVisibility();
  }

  void _syncScannerVisibility() {
    final currentTab = ref.read(homeTabControllerProvider);
    final shouldBeActive =
        currentTab == HomeTab.scan && _isRouteVisible && _isAppResumed;

    ref
        .read(scanControllerProvider.notifier)
        .setScannerVisibility(shouldBeActive);
  }

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context)!;
    final currentTab = ref.watch(homeTabControllerProvider);
    final scanState = ref.watch(scanControllerProvider);
    final scanController = ref.read(scanControllerProvider.notifier);

    ref.listen<HomeTab>(homeTabControllerProvider, (previous, next) {
      _syncScannerVisibility();
    });

    WidgetsBinding.instance.addPostFrameCallback((_) {
      if (!mounted) {
        return;
      }

      final shouldBeActive =
          currentTab == HomeTab.scan && _isRouteVisible && _isAppResumed;
      scanController.setScannerVisibility(shouldBeActive);
    });

    return Scaffold(
      appBar: AppTabHeader(title: l10n.scanQrCodeTitle),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(24),
        child: Column(
          children: [
            _ScannerInfoCard(isScannerActive: scanState.isScannerActive),
            const SizedBox(height: 16),
            _ScannerViewport(
              isAnalyzing: scanState.isAnalyzing,
              child: MobileScanner(
                controller: scanController.scannerController,
                onDetect: (capture) async {
                  final result = await scanController.handleDetection(capture);

                  if (result == null || !context.mounted) {
                    return;
                  }

                  final isAllowed = await ref
                      .read(usageLimitServiceProvider)
                      .consumeIfAllowed(UsageLimitAction.scan);

                  if (!isAllowed) {
                    AnalyticsService.logScanLimitReached();
                    await _showDailyLimitPaywall();

                    if (!mounted) {
                      return;
                    }

                    final shouldResumeScanning =
                        ref.read(homeTabControllerProvider) == HomeTab.scan &&
                        _isRouteVisible &&
                        _isAppResumed;

                    await scanController.onResultFlowFinished(
                      shouldResumeScanning: shouldResumeScanning,
                    );
                    return;
                  }

                  if (!context.mounted) {
                    return;
                  }

                  await _showPreResultInterstitialIfNeeded(context);

                  if (!context.mounted) {
                    return;
                  }

                  await context.pushNamed(
                    AppRoute.scanResult.name,
                    extra: result,
                  );

                  if (!mounted) {
                    return;
                  }

                  final shouldResumeScanning =
                      ref.read(homeTabControllerProvider) == HomeTab.scan &&
                      _isRouteVisible &&
                      _isAppResumed;

                  await scanController.onResultFlowFinished(
                    shouldResumeScanning: shouldResumeScanning,
                  );
                },
              ),
            ),
            const SizedBox(height: 16),
            _ScannerControls(
              scanState: scanState,
              currentTab: currentTab,
              isRouteVisible: _isRouteVisible,
              isAppResumed: _isAppResumed,
              scanController: scanController,
              onGalleryResult: (result) async {
                final isAllowed = await ref
                    .read(usageLimitServiceProvider)
                    .consumeIfAllowed(UsageLimitAction.scan);

                if (!isAllowed) {
                  AnalyticsService.logScanLimitReached();
                  await _showDailyLimitPaywall();
                  return;
                }

                if (!context.mounted) {
                  return;
                }

                await _showPreResultInterstitialIfNeeded(context);

                if (!context.mounted) {
                  return;
                }

                await context.pushNamed(
                  AppRoute.scanResult.name,
                  extra: result,
                );
              },
            ),
          ],
        ),
      ),
    );
  }

  Future<void> _showPreResultInterstitialIfNeeded(BuildContext context) async {
    try {
      final shouldShowAds = await ref.read(adsEnabledProvider.future);

      if (!mounted || !shouldShowAds) {
        return;
      }

      if (!context.mounted) {
        return;
      }

      await showAdLoadingOverlay(
        context: context,
        action: () => ref.read(adMobServiceProvider).showInterstitialAd(),
      );
    } catch (_) {
      // Ad display should never block the scanner result flow.
    }
  }

  Future<void> _showDailyLimitPaywall() async {
    if (_isShowingLimitPaywall || !mounted) {
      return;
    }

    _isShowingLimitPaywall = true;
    await context.pushNamed<bool>(AppRoute.paywall.name);

    if (mounted) {
      ref.invalidate(subscriptionStatusProvider);
    }

    _isShowingLimitPaywall = false;
  }
}

class _ScannerInfoCard extends StatelessWidget {
  const _ScannerInfoCard({required this.isScannerActive});

  final bool isScannerActive;

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context)!;

    return Container(
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: AppColors.surface,
        borderRadius: BorderRadius.circular(20),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withValues(alpha: 0.05),
            blurRadius: 10,
            offset: const Offset(0, 4),
          ),
        ],
      ),
      child: Row(
        children: [
          Container(
            padding: const EdgeInsets.all(10),
            decoration: BoxDecoration(
              color: AppColors.primary.withValues(alpha: 0.1),
              shape: BoxShape.circle,
            ),
            child: const Icon(
              Icons.info_outline_rounded,
              color: AppColors.primary,
              size: 24,
            ),
          ),
          const SizedBox(width: 16),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  l10n.alignQrCode,
                  style: Theme.of(context).textTheme.titleMedium?.copyWith(
                    fontWeight: FontWeight.w600,
                  ),
                ),
                Text(
                  isScannerActive ? l10n.keepSteady : l10n.scannerPaused,
                  style: Theme.of(context).textTheme.bodySmall?.copyWith(
                    color: AppColors.textSecondary,
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}

class _ScannerViewport extends StatelessWidget {
  const _ScannerViewport({required this.child, required this.isAnalyzing});

  final Widget child;
  final bool isAnalyzing;

  @override
  Widget build(BuildContext context) {
    return LayoutBuilder(
      builder: (context, constraints) {
        final size = constraints.maxWidth;

        return Container(
          width: size,
          height: size,
          decoration: BoxDecoration(
            color: Colors.black,
            borderRadius: BorderRadius.circular(AppRadii.scanner),
            boxShadow: [
              BoxShadow(
                color: AppColors.primary.withValues(alpha: 0.16),
                blurRadius: 24,
                offset: const Offset(0, 10),
              ),
            ],
          ),
          child: ClipRRect(
            borderRadius: BorderRadius.circular(AppRadii.scanner),
            child: Stack(
              fit: StackFit.expand,
              children: [
                child,
                const ScannerOverlay(),
                if (isAnalyzing)
                  Container(
                    color: Colors.black.withValues(alpha: 0.44),
                    child: const Center(
                      child: CircularProgressIndicator(color: Colors.white),
                    ),
                  ),
              ],
            ),
          ),
        );
      },
    );
  }
}

class _ScannerControls extends StatelessWidget {
  const _ScannerControls({
    required this.scanState,
    required this.currentTab,
    required this.isRouteVisible,
    required this.isAppResumed,
    required this.scanController,
    required this.onGalleryResult,
  });

  final ScanState scanState;
  final HomeTab currentTab;
  final bool isRouteVisible;
  final bool isAppResumed;
  final ScanController scanController;
  final Future<void> Function(ScanResult result) onGalleryResult;

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.symmetric(vertical: 20, horizontal: 24),
      decoration: BoxDecoration(
        color: AppColors.surface,
        borderRadius: BorderRadius.circular(AppRadii.xxl),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withValues(alpha: 0.08),
            blurRadius: 20,
            offset: const Offset(0, 6),
          ),
        ],
      ),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceAround,
        children: [
          _ScannerAction(
            icon: scanState.isFlashOn
                ? Icons.flash_on_rounded
                : Icons.flash_off_rounded,
            label: AppLocalizations.of(context)!.flash,
            isActive: scanState.isFlashOn,
            onTap: scanController.toggleFlash,
          ),
          _ScannerAction(
            icon: Icons.flip_camera_ios_rounded,
            label: AppLocalizations.of(context)!.switchCamera,
            onTap: scanController.switchCamera,
          ),
          _ScannerAction(
            icon: Icons.image_rounded,
            label: AppLocalizations.of(context)!.gallery,
            onTap: () async {
              final result = await scanController.scanFromGallery();

              if (result != null && context.mounted) {
                await onGalleryResult(result);

                await scanController.onResultFlowFinished(
                  shouldResumeScanning:
                      currentTab == HomeTab.scan &&
                      isRouteVisible &&
                      isAppResumed,
                );
                return;
              }

              await scanController.onResultFlowFinished(
                shouldResumeScanning:
                    currentTab == HomeTab.scan &&
                    isRouteVisible &&
                    isAppResumed,
              );
            },
          ),
        ],
      ),
    );
  }
}

class _ScannerAction extends StatelessWidget {
  const _ScannerAction({
    required this.icon,
    required this.label,
    required this.onTap,
    this.isActive = false,
  });

  final IconData icon;
  final String label;
  final Future<void> Function() onTap;
  final bool isActive;

  @override
  Widget build(BuildContext context) {
    return InkWell(
      onTap: onTap,
      borderRadius: BorderRadius.circular(16),
      child: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 8),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            Container(
              width: 52,
              height: 52,
              decoration: BoxDecoration(
                color: isActive
                    ? AppColors.primary
                    : Colors.grey.withValues(alpha: 0.1),
                shape: BoxShape.circle,
              ),
              child: Icon(
                icon,
                color: isActive ? Colors.white : const Color(0xFF555555),
                size: 26,
              ),
            ),
            const SizedBox(height: 8),
            Text(
              label,
              style: TextStyle(
                fontSize: 14,
                fontWeight: FontWeight.w600,
                color: Colors.grey.shade700,
              ),
            ),
          ],
        ),
      ),
    );
  }
}
