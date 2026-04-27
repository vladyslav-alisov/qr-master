import 'package:flutter/gestures.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:qr_master/app/theme/app_theme.dart';
import 'package:qr_master/features/paywall/domain/paywall_state.dart';
import 'package:qr_master/features/paywall/presentation/controllers/paywall_controller.dart';
import 'package:qr_master/features/paywall/presentation/widgets/paywall_feature_row.dart';
import 'package:qr_master/features/paywall/presentation/widgets/paywall_plan_card.dart';
import 'package:qr_master/l10n/app_localizations.dart';
import 'package:url_launcher/url_launcher.dart';

class PaywallPage extends ConsumerWidget {
  const PaywallPage({super.key});

  // ─── Helpers ───────────────────────────────────────────────────────────────

  Future<void> _launchUrl(String url) async {
    final uri = Uri.parse(url);
    if (await canLaunchUrl(uri)) await launchUrl(uri);
  }

  Future<void> _onContinue(BuildContext context, WidgetRef ref) async {
    final success = await ref
        .read(paywallControllerProvider.notifier)
        .purchase();
    if (success && context.mounted) context.pop(true);
  }

  Future<void> _onRestore(BuildContext context, WidgetRef ref) async {
    final hasAccess = await ref
        .read(paywallControllerProvider.notifier)
        .restorePurchases();
    if (!context.mounted) return;
    final l10n = AppLocalizations.of(context)!;
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        content: Text(
          hasAccess ? l10n.purchasesRestored : l10n.noActiveSubscription,
        ),
        behavior: SnackBarBehavior.floating,
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
        margin: const EdgeInsets.all(16),
      ),
    );
    if (hasAccess) context.pop(true);
  }

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final state = ref.watch(paywallControllerProvider);

    ref.listen<String?>(
      paywallControllerProvider.select((state) => state.actionErrorMessage),
      (previous, next) {
        if (next == null || next == previous) {
          return;
        }

        ScaffoldMessenger.of(
          context,
        ).showSnackBar(_floatingSnackBar(context, next, isError: true));
      },
    );

    return Scaffold(
      backgroundColor: const Color(0xFFEAF6FF),
      body: Stack(
        children: [
          // ── Decorative blobs ──────────────────────────────────────────────
          Positioned(
            top: -60,
            right: -60,
            child: Container(
              width: 220,
              height: 220,
              decoration: BoxDecoration(
                shape: BoxShape.circle,
                color: AppColors.primary.withValues(alpha: 0.15),
              ),
            ),
          ),
          Positioned(
            bottom: 120,
            left: -80,
            child: Container(
              width: 180,
              height: 180,
              decoration: BoxDecoration(
                shape: BoxShape.circle,
                color: AppColors.primary.withValues(alpha: 0.1),
              ),
            ),
          ),

          // ── Main scrollable content ───────────────────────────────────────
          SafeArea(
            child: Column(
              children: [
                // Top bar: close + restore
                Padding(
                  padding: const EdgeInsets.symmetric(
                    horizontal: 16,
                    vertical: 8,
                  ),
                  child: Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      // Close button
                      _CircleIconButton(
                        icon: Icons.close_rounded,
                        onTap: () => context.pop(false),
                      ),
                      // Restore
                      state.isRestoring
                          ? const SizedBox(
                              width: 60,
                              child: Center(
                                child: SizedBox(
                                  width: 18,
                                  height: 18,
                                  child: CircularProgressIndicator(
                                    strokeWidth: 2,
                                    color: AppColors.primaryDark,
                                  ),
                                ),
                              ),
                            )
                          : TextButton(
                              onPressed: state.isBusy
                                  ? null
                                  : () => _onRestore(context, ref),
                              style: TextButton.styleFrom(
                                foregroundColor: AppColors.primaryDark,
                                textStyle: const TextStyle(
                                  fontWeight: FontWeight.w600,
                                  fontSize: 15,
                                ),
                              ),
                              child: Text(
                                AppLocalizations.of(context)!.restore,
                              ),
                            ),
                    ],
                  ),
                ),

                // Scrollable body
                Expanded(
                  child: SingleChildScrollView(
                    padding: const EdgeInsets.fromLTRB(20, 0, 20, 24),
                    child: Column(
                      children: [
                        // ── QR Hero ─────────────────────────────────────────
                        Container(
                          width: 130,
                          height: 130,
                          decoration: BoxDecoration(
                            color: AppColors.surface,
                            borderRadius: BorderRadius.circular(24),
                            boxShadow: const [AppShadows.cardLarge],
                          ),
                          child: const Center(
                            child: Icon(
                              Icons.qr_code_2_rounded,
                              size: 90,
                              color: AppColors.primaryDark,
                            ),
                          ),
                        ),
                        const SizedBox(height: 20),

                        // ── Headline ─────────────────────────────────────────
                        Text(
                          AppLocalizations.of(context)!.unlockFullQrTools,
                          textAlign: TextAlign.center,
                          style: Theme.of(context).textTheme.headlineMedium
                              ?.copyWith(
                                fontSize: 26,
                                fontWeight: FontWeight.w800,
                                letterSpacing: -0.6,
                                color: AppColors.textPrimary,
                              ),
                        ),
                        const SizedBox(height: 8),
                        Text(
                          AppLocalizations.of(
                            context,
                          )!.unlockFeaturesDescription,
                          textAlign: TextAlign.center,
                          style: TextStyle(
                            fontSize: 14,
                            color: AppColors.textSecondary,
                            height: 1.4,
                          ),
                        ),
                        const SizedBox(height: 24),

                        // ── Features ─────────────────────────────────────────
                        Container(
                          padding: const EdgeInsets.symmetric(
                            horizontal: 16,
                            vertical: 8,
                          ),
                          decoration: BoxDecoration(
                            color: AppColors.surface.withValues(alpha: 0.8),
                            borderRadius: BorderRadius.circular(AppRadii.xl),
                            boxShadow: const [AppShadows.card],
                          ),
                          child: Column(
                            children: [
                              PaywallFeatureRow(
                                icon: Icons.all_inclusive_rounded,
                                title: AppLocalizations.of(
                                  context,
                                )!.unlimitedScans,
                                subtitle: AppLocalizations.of(
                                  context,
                                )!.unlimitedScansSubtitle,
                              ),
                              const Divider(height: 1, color: AppColors.border),
                              PaywallFeatureRow(
                                icon: Icons.create_rounded,
                                title: AppLocalizations.of(
                                  context,
                                )!.createAllQrTypes,
                                subtitle: AppLocalizations.of(
                                  context,
                                )!.createAllQrTypesSubtitle,
                              ),
                              const Divider(height: 1, color: AppColors.border),
                              PaywallFeatureRow(
                                icon: Icons.block_rounded,
                                title: AppLocalizations.of(context)!.noAds,
                                subtitle: AppLocalizations.of(
                                  context,
                                )!.noAdsSubtitle,
                              ),
                              const Divider(height: 1, color: AppColors.border),
                              PaywallFeatureRow(
                                icon: Icons.cloud_upload_rounded,
                                title: AppLocalizations.of(
                                  context,
                                )!.cloudBackup,
                                subtitle: AppLocalizations.of(
                                  context,
                                )!.cloudBackupSubtitle,
                              ),
                              const Divider(height: 1, color: AppColors.border),
                              PaywallFeatureRow(
                                icon: Icons.bar_chart_rounded,
                                title: AppLocalizations.of(
                                  context,
                                )!.advancedAnalytics,
                                subtitle: AppLocalizations.of(
                                  context,
                                )!.advancedAnalyticsSubtitle,
                              ),
                            ],
                          ),
                        ),
                        const SizedBox(height: 28),

                        // ── Plan cards ────────────────────────────────────────
                        if (state.isLoading) ...[
                          const SizedBox(height: 20),
                          const CircularProgressIndicator(
                            color: AppColors.primaryDark,
                          ),
                          const SizedBox(height: 20),
                        ] else if (state.hasError) ...[
                          Text(
                            state.errorMessage!,
                            textAlign: TextAlign.center,
                            style: const TextStyle(
                              color: AppColors.destructive,
                              fontSize: 14,
                            ),
                          ),
                          const SizedBox(height: 12),
                          TextButton(
                            onPressed: () => ref
                                .read(paywallControllerProvider.notifier)
                                .retry(),
                            child: Text(AppLocalizations.of(context)!.tryAgain),
                          ),
                        ] else ...[
                          // Weekly (most popular)
                          _buildPlanCard(
                            context,
                            ref,
                            state,
                            PaywallPlan.weekly,
                          ),
                          // Monthly
                          _buildPlanCard(
                            context,
                            ref,
                            state,
                            PaywallPlan.monthly,
                          ),
                        ],

                        const SizedBox(height: 28),

                        // ── CTA button ────────────────────────────────────────
                        SizedBox(
                          width: double.infinity,
                          height: 54,
                          child: ElevatedButton(
                            onPressed: (state.isLoading || state.isBusy)
                                ? null
                                : state.productFor(state.selectedPlan) == null
                                ? null
                                : () => _onContinue(context, ref),
                            style: ElevatedButton.styleFrom(
                              backgroundColor: AppColors.primaryDark,
                              foregroundColor: Colors.white,
                              disabledBackgroundColor: AppColors.primaryDark
                                  .withValues(alpha: 0.5),
                              shape: RoundedRectangleBorder(
                                borderRadius: BorderRadius.circular(
                                  AppRadii.xl,
                                ),
                              ),
                              elevation: 0,
                            ),
                            child: state.isPurchasing
                                ? const SizedBox(
                                    width: 22,
                                    height: 22,
                                    child: CircularProgressIndicator(
                                      strokeWidth: 2.5,
                                      color: Colors.white,
                                    ),
                                  )
                                : Text(
                                    AppLocalizations.of(
                                      context,
                                    )!.continueButton,
                                    style: const TextStyle(
                                      fontSize: 16,
                                      fontWeight: FontWeight.w700,
                                      letterSpacing: 0.2,
                                    ),
                                  ),
                          ),
                        ),
                        const SizedBox(height: 10),

                        // ── Fine print ────────────────────────────────────────
                        Text(
                          AppLocalizations.of(
                            context,
                          )!.autoRenewableCancelAnytime,
                          style: const TextStyle(
                            fontSize: 12,
                            color: AppColors.textTertiary,
                          ),
                        ),
                        const SizedBox(height: 10),
                        RichText(
                          textAlign: TextAlign.center,
                          text: TextSpan(
                            style: const TextStyle(
                              fontSize: 12,
                              color: AppColors.textTertiary,
                            ),
                            children: [
                              TextSpan(
                                text: AppLocalizations.of(
                                  context,
                                )!.termsOfService,
                                style: const TextStyle(
                                  decoration: TextDecoration.underline,
                                  color: AppColors.textSecondary,
                                ),
                                recognizer: TapGestureRecognizer()
                                  ..onTap = () => _launchUrl(
                                    'https://com.nicfuno.sonicforgeflow/terms',
                                  ),
                              ),
                              const TextSpan(text: '   •   '),
                              TextSpan(
                                text: AppLocalizations.of(
                                  context,
                                )!.privacyPolicy,
                                style: const TextStyle(
                                  decoration: TextDecoration.underline,
                                  color: AppColors.textSecondary,
                                ),
                                recognizer: TapGestureRecognizer()
                                  ..onTap = () => _launchUrl(
                                    'https://com.nicfuno.sonicforgeflow/privacy',
                                  ),
                              ),
                            ],
                          ),
                        ),
                      ],
                    ),
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }

  SnackBar _floatingSnackBar(
    BuildContext context,
    String message, {
    bool isError = false,
  }) {
    return SnackBar(
      content: Text(message),
      behavior: SnackBarBehavior.floating,
      backgroundColor: isError ? AppColors.destructive : null,
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
      margin: const EdgeInsets.all(16),
    );
  }

  Widget _buildPlanCard(
    BuildContext context,
    WidgetRef ref,
    PaywallState state,
    PaywallPlan plan,
  ) {
    final product = state.productFor(plan);

    // Resolve the localised price string.
    // iOS:     SKProductWrapper.price (double) + priceLocale.currencySymbol
    // Android: ProductDetailsWrapper.oneTimePurchaseOfferDetails.formattedPrice
    //          or first subscription offer's first pricing phase
    String price;
    if (product != null) {
      final sk = product.skProduct;
      if (sk != null) {
        final symbol = sk.priceLocale.currencySymbol ?? '';
        price = '$symbol${sk.price.toStringAsFixed(2)}';
      } else {
        final pd = product.productDetails;
        if (pd != null) {
          // Try one-time purchase price first, then subscription offer
          final otpPrice = pd.oneTimePurchaseOfferDetails?.formattedPrice;
          final subPrice = pd
              .subscriptionOfferDetails
              ?.firstOrNull
              ?.pricingPhases
              .firstOrNull
              ?.formattedPrice;
          price =
              otpPrice ??
              subPrice ??
              (plan == PaywallPlan.weekly ? '\$3.99' : '\$7.99');
        } else {
          price = plan == PaywallPlan.weekly ? '\$3.99' : '\$7.99';
        }
      }
    } else {
      price = plan == PaywallPlan.weekly ? '\$3.99' : '\$7.99';
    }

    return Padding(
      padding: EdgeInsets.only(top: plan == PaywallPlan.weekly ? 14 : 0),
      child: PaywallPlanCard(
        plan: plan,
        isSelected: state.selectedPlan == plan,
        price: price,
        period: plan == PaywallPlan.weekly
            ? AppLocalizations.of(context)!.weekScale
            : AppLocalizations.of(context)!.monthScale,
        caption: plan == PaywallPlan.weekly
            ? AppLocalizations.of(context)!.threeDayTrial
            : AppLocalizations.of(context)!.cancelAnytime,
        badge: plan == PaywallPlan.weekly
            ? AppLocalizations.of(context)!.mostPopular
            : null,
        onTap: () =>
            ref.read(paywallControllerProvider.notifier).selectPlan(plan),
      ),
    );
  }
}

// ── Internal widgets ──────────────────────────────────────────────────────────

class _CircleIconButton extends StatelessWidget {
  const _CircleIconButton({required this.icon, required this.onTap});

  final IconData icon;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onTap,
      child: Container(
        width: 36,
        height: 36,
        decoration: BoxDecoration(
          color: AppColors.controlMuted,
          shape: BoxShape.circle,
        ),
        child: Icon(icon, size: 18, color: AppColors.textSecondary),
      ),
    );
  }
}
