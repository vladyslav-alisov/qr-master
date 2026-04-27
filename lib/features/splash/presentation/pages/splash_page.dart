import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:qr_master/app/theme/app_theme.dart';
import 'package:qr_master/app/router/app_router.dart';
import 'package:qr_master/core/constants/app_spacing.dart';
import 'package:qr_master/features/onboarding/presentation/controllers/app_launch_coordinator.dart';
import 'package:qr_master/features/splash/presentation/widgets/loading_dots.dart';
import 'package:qr_master/features/splash/presentation/widgets/splash_decorations.dart';
import 'package:qr_master/features/splash/presentation/widgets/splash_mark.dart';
import 'package:qr_master/l10n/app_localizations.dart';

class SplashPage extends ConsumerWidget {
  const SplashPage({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    ref.listen<AsyncValue<AppRoute>>(launchDecisionProvider, (previous, next) {
      next.whenOrNull(
        data: (route) => WidgetsBinding.instance.addPostFrameCallback((_) {
          if (!context.mounted) {
            return;
          }

          context.goNamed(route.name);
        }),
        error: (error, stackTrace) =>
            WidgetsBinding.instance.addPostFrameCallback((_) {
              if (!context.mounted) {
                return;
              }

              context.goNamed(AppRoute.initError.name, extra: error);
            }),
      );
    });

    final decision = ref.watch(launchDecisionProvider);

    final l10n = AppLocalizations.of(context)!;

    return Scaffold(
      body: DecoratedBox(
        decoration: const BoxDecoration(
          gradient: LinearGradient(
            begin: Alignment.topCenter,
            end: Alignment.bottomCenter,
            colors: [AppColors.backgroundTop, AppColors.backgroundBottom],
          ),
        ),
        child: Stack(
          children: [
            const Positioned.fill(child: SplashDecorations()),
            SafeArea(
              child: Center(
                child: ConstrainedBox(
                  constraints: const BoxConstraints(maxWidth: 420),
                  child: Padding(
                    padding: const EdgeInsets.symmetric(
                      horizontal: AppSpacing.lg,
                    ),
                    child: Column(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        const SplashMark(),
                        const SizedBox(height: AppSpacing.xxl),
                        Text(
                          l10n.appTitle,
                          style: Theme.of(context).textTheme.headlineLarge
                              ?.copyWith(
                                fontSize: 31,
                                fontWeight: FontWeight.w700,
                                letterSpacing: -1.1,
                              ),
                        ),
                        const SizedBox(height: AppSpacing.sm),
                        Text(
                          l10n.appSlogan,
                          textAlign: TextAlign.center,
                          style: Theme.of(context).textTheme.titleMedium
                              ?.copyWith(
                                color: AppColors.textSecondary,
                                fontWeight: FontWeight.w500,
                              ),
                        ),
                        const SizedBox(height: 56),
                        const LoadingDots(),
                        const SizedBox(height: 18),
                        Text(
                          decision.isLoading ? l10n.loading : l10n.opening,
                          style: Theme.of(context).textTheme.bodyLarge
                              ?.copyWith(
                                color: AppColors.textSecondary,
                                fontWeight: FontWeight.w400,
                              ),
                        ),
                        const SizedBox(height: 80),
                        Text(
                          l10n.version('1.0.0'),
                          style: Theme.of(context).textTheme.bodyMedium
                              ?.copyWith(color: const Color(0xFFB9BCC3)),
                        ),
                      ],
                    ),
                  ),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
