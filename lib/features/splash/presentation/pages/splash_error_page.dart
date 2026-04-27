import 'package:flutter/material.dart';
import 'package:flutter/foundation.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:lottie/lottie.dart';
import 'package:qr_master/app/router/app_router.dart';
import 'package:qr_master/app/theme/app_theme.dart';
import 'package:qr_master/core/constants/app_spacing.dart';
import 'package:qr_master/core/widgets/app_primary_button.dart';
import 'package:qr_master/features/onboarding/presentation/controllers/app_launch_coordinator.dart';
import 'package:qr_master/features/splash/presentation/widgets/splash_decorations.dart';
import 'package:qr_master/l10n/app_localizations.dart';

class SplashErrorPage extends ConsumerWidget {
  const SplashErrorPage({super.key, this.error});

  final Object? error;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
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
                        Lottie.asset(
                          'assets/animations/error.json',
                          width: 260,
                          height: 260,
                          fit: BoxFit.contain,
                        ),
                        const SizedBox(height: AppSpacing.xl),
                        Text(
                          l10n.errorUnknown,
                          textAlign: TextAlign.center,
                          style: Theme.of(context).textTheme.titleLarge
                              ?.copyWith(
                                fontWeight: FontWeight.w700,
                                color: AppColors.textPrimary,
                              ),
                        ),
                        const SizedBox(height: AppSpacing.md),
                        Text(
                          _friendlyErrorMessage(error, l10n.errorUnknown),
                          textAlign: TextAlign.center,
                          style: Theme.of(context).textTheme.bodyLarge
                              ?.copyWith(color: AppColors.textSecondary),
                        ),
                        const SizedBox(height: AppSpacing.xxl),
                        AppPrimaryButton(
                          label: l10n.tryAgain,
                          icon: Icons.refresh_rounded,
                          onPressed: () {
                            ref.invalidate(launchDecisionProvider);
                            context.goNamed(AppRoute.splash.name);
                          },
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

  String _friendlyErrorMessage(Object? error, String fallback) {
    if (error == null || !kDebugMode) {
      return fallback;
    }

    return error.toString();
  }
}
