import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:qr_master/core/services/apphud_service.dart';
import 'package:qr_master/features/paywall/domain/paywall_state.dart';

class PaywallController extends Notifier<PaywallState> {
  @override
  PaywallState build() {
    Future.microtask(_loadPaywall);
    return const PaywallState();
  }

  Future<void> _loadPaywall() async {
    state = state.copyWith(isLoading: true, errorMessage: null);

    final paywall = await ApphudService.fetchPaywall();
    if (paywall == null) {
      state = state.copyWith(isLoading: false, errorMessage: 'Unable to load subscription plans. Please try again.');
      return;
    }

    final products = ApphudService.productsFromPaywall(paywall);

    await ApphudService.paywallShown(paywall);

    state = state.copyWith(isLoading: false, paywall: paywall, products: products);
  }

  void retry() => _loadPaywall();

  void selectPlan(PaywallPlan plan) {
    if (state.selectedPlan == plan) return;
    state = state.copyWith(selectedPlan: plan);
  }

  Future<bool> purchase() async {
    final product = state.productFor(state.selectedPlan);
    if (product == null) return false;

    state = state.copyWith(isPurchasing: true, errorMessage: null);

    final result = await ApphudService.purchase(product);

    if (result.error != null) {
      state = state.copyWith(isPurchasing: false, errorMessage: result.error!.message);
      return false;
    }

    // Invalidate the global subscription status so other screens refresh
    ref.invalidate(subscriptionStatusProvider);
    state = state.copyWith(isPurchasing: false);
    return true;
  }

  // ─── Restore ─────────────────────────────────────────────────────────────

  /// Restores previous purchases.
  /// Returns `true` if an active subscription was found.
  Future<bool> restorePurchases() async {
    state = state.copyWith(isRestoring: true, errorMessage: null);

    await ApphudService.restorePurchases();
    final hasActive = await ApphudService.hasPremiumAccess();

    ref.invalidate(subscriptionStatusProvider);
    state = state.copyWith(isRestoring: false);

    return hasActive;
  }
}

final paywallControllerProvider = NotifierProvider<PaywallController, PaywallState>(PaywallController.new);
