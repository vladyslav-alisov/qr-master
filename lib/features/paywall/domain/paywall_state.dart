import 'package:apphud/models/apphud_models/apphud_paywall.dart';
import 'package:apphud/models/apphud_models/apphud_product.dart';

/// Represents the selected subscription plan on the paywall screen.
enum PaywallPlan { weekly, monthly }

/// Immutable state for the paywall screen.
final class PaywallState {
  const PaywallState({
    this.paywall,
    this.products = const [],
    this.selectedPlan = PaywallPlan.weekly,
    this.isLoading = true,
    this.isPurchasing = false,
    this.isRestoring = false,
    this.errorMessage,
    this.actionErrorMessage,
  });

  final ApphudPaywall? paywall;
  final List<ApphudProduct> products;
  final PaywallPlan selectedPlan;
  final bool isLoading;
  final bool isPurchasing;
  final bool isRestoring;
  final String? errorMessage;
  final String? actionErrorMessage;

  bool get hasError => errorMessage != null;
  bool get isBusy => isPurchasing || isRestoring;
  bool get hasRequiredProducts =>
      productFor(PaywallPlan.weekly) != null &&
      productFor(PaywallPlan.monthly) != null;

  /// Returns the [ApphudProduct] for [plan], or `null` if not yet loaded.
  ApphudProduct? productFor(PaywallPlan plan) {
    const weeklyId = 'sonicforge_weekly';
    const monthlyId = 'sonicforge_monthly';
    try {
      return products.firstWhere(
        (p) =>
            p.productId == (plan == PaywallPlan.weekly ? weeklyId : monthlyId),
      );
    } catch (_) {
      return null;
    }
  }

  PaywallState copyWith({
    ApphudPaywall? paywall,
    List<ApphudProduct>? products,
    PaywallPlan? selectedPlan,
    bool? isLoading,
    bool? isPurchasing,
    bool? isRestoring,
    Object? errorMessage = _sentinel,
    Object? actionErrorMessage = _sentinel,
  }) {
    return PaywallState(
      paywall: paywall ?? this.paywall,
      products: products ?? this.products,
      selectedPlan: selectedPlan ?? this.selectedPlan,
      isLoading: isLoading ?? this.isLoading,
      isPurchasing: isPurchasing ?? this.isPurchasing,
      isRestoring: isRestoring ?? this.isRestoring,
      errorMessage: errorMessage == _sentinel
          ? this.errorMessage
          : errorMessage as String?,
      actionErrorMessage: actionErrorMessage == _sentinel
          ? this.actionErrorMessage
          : actionErrorMessage as String?,
    );
  }
}

const _sentinel = Object();
