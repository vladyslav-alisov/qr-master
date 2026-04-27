import 'package:flutter/foundation.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:qr_master/app/localization/locale_provider.dart';
import 'package:qr_master/core/services/analytics_service.dart';
import 'package:qr_master/core/services/apphud_service.dart';
import 'package:qr_master/features/paywall/domain/paywall_state.dart';

class PaywallController extends Notifier<PaywallState> {
  @override
  PaywallState build() {
    Future.microtask(_loadPaywall);
    return const PaywallState();
  }

  Future<void> _loadPaywall() async {
    state = state.copyWith(
      isLoading: true,
      errorMessage: null,
      actionErrorMessage: null,
    );
    final l10n = ref.read(appLocalizationsProvider);

    try {
      final paywall = await ApphudService.fetchPaywall();
      if (paywall == null) {
        state = state.copyWith(
          isLoading: false,
          errorMessage: l10n.errorLoadPlans,
        );
        return;
      }

      final products = ApphudService.productsFromPaywall(paywall);
      final nextState = state.copyWith(products: products);
      if (!nextState.hasRequiredProducts) {
        debugPrint(
          '[AppHud] Required products are unavailable. Loaded product IDs: '
          '${products.map((product) => product.productId).join(', ')}',
        );
        state = state.copyWith(
          isLoading: false,
          paywall: paywall,
          products: products,
          errorMessage: l10n.errorLoadPlans,
        );
        return;
      }

      await ApphudService.paywallShown(paywall);
      AnalyticsService.logPaywallShown(paywallId: paywall.identifier);

      state = state.copyWith(
        isLoading: false,
        paywall: paywall,
        products: products,
      );
    } catch (e) {
      state = state.copyWith(
        isLoading: false,
        errorMessage: l10n.errorLoadPlans,
      );
    }
  }

  void retry() => _loadPaywall();

  void selectPlan(PaywallPlan plan) {
    if (state.selectedPlan == plan) return;
    state = state.copyWith(selectedPlan: plan, actionErrorMessage: null);
    AnalyticsService.logPaywallPlanSelected(plan.name);
  }

  Future<bool> purchase() async {
    final l10n = ref.read(appLocalizationsProvider);
    final product = state.productFor(state.selectedPlan);
    if (product == null) {
      state = state.copyWith(actionErrorMessage: l10n.errorPurchaseFailed);
      return false;
    }

    state = state.copyWith(isPurchasing: true, actionErrorMessage: null);
    AnalyticsService.logPurchaseStarted(state.selectedPlan.name);

    try {
      final result = await ApphudService.purchase(product);

      if (result.error != null) {
        AnalyticsService.logPurchaseFailed(state.selectedPlan.name);
        debugPrint('[AppHud] Purchase failed: ${result.error!.message}');
        state = state.copyWith(
          isPurchasing: false,
          actionErrorMessage: l10n.errorPurchaseFailed,
        );
        return false;
      }

      ref.invalidate(subscriptionStatusProvider);
      AnalyticsService.logPurchaseCompleted(state.selectedPlan.name);
      state = state.copyWith(isPurchasing: false);
      return true;
    } catch (e) {
      AnalyticsService.logPurchaseFailed(state.selectedPlan.name);
      debugPrint('[AppHud] Purchase exception: $e');
      state = state.copyWith(
        isPurchasing: false,
        actionErrorMessage: l10n.errorPurchaseFailed,
      );
      return false;
    }
  }

  Future<bool> restorePurchases() async {
    final l10n = ref.read(appLocalizationsProvider);
    state = state.copyWith(isRestoring: true, actionErrorMessage: null);

    try {
      await ApphudService.restorePurchases();
      final hasActive = await ApphudService.hasPremiumAccess();

      ref.invalidate(subscriptionStatusProvider);
      AnalyticsService.logRestorePurchases(success: hasActive);
      state = state.copyWith(isRestoring: false);

      return hasActive;
    } catch (e) {
      AnalyticsService.logRestorePurchases(success: false);
      debugPrint('[AppHud] Restore exception: $e');
      state = state.copyWith(
        isRestoring: false,
        actionErrorMessage: l10n.errorRestoreFailed,
      );
      return false;
    }
  }
}

final paywallControllerProvider =
    NotifierProvider<PaywallController, PaywallState>(PaywallController.new);
