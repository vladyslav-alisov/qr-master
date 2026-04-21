import 'package:apphud/apphud.dart';
import 'package:apphud/models/apphud_models/apphud_composite_model.dart';
import 'package:apphud/models/apphud_models/apphud_paywall.dart';
import 'package:apphud/models/apphud_models/apphud_product.dart';
import 'package:apphud/models/apphud_models/apphud_attribution_provider.dart';
import 'package:apphud/models/apphud_models/apphud_attribution_data.dart';
import 'package:apphud/models/apphud_models/composite/apphud_purchase_result.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

/// Central facade over the AppHud SDK.
///
/// Call [ApphudService.init] once during app bootstrap, then use
/// the static helpers or the Riverpod [subscriptionStatusProvider] wherever needed.
class ApphudService {
  ApphudService._();

  static const _paywallId = 'main_paywall';

  // ─── Initialisation ──────────────────────────────────────────────────────

  /// Initialises the SDK.  Must be called before [runApp].
  static Future<void> init(String apiKey) async {
    await Apphud.start(apiKey: apiKey);
  }

  // ─── Subscription status ─────────────────────────────────────────────────

  /// Returns `true` when the user has any active subscription or lifetime purchase.
  static Future<bool> hasPremiumAccess() => Apphud.hasPremiumAccess();

  /// Returns `true` when the user has an active auto-renewable subscription.
  static Future<bool> hasActiveSubscription() => Apphud.hasActiveSubscription();

  // ─── Paywall & products ──────────────────────────────────────────────────

  /// Fetches the configured [_paywallId] paywall from AppHud.
  ///
  /// Awaits until native store products have loaded, so the returned paywall
  /// always contains pricing information.  Returns `null` on error.
  static Future<ApphudPaywall?> fetchPaywall() async {
    try {
      final paywalls = await Apphud.paywallsDidLoadCallback();
      if (paywalls.error != null) return null;
      final list = paywalls.paywalls;
      if (list.isEmpty) return null;
      try {
        return list.firstWhere((p) => p.identifier == _paywallId);
      } catch (_) {
        return null;
      }
    } catch (_) {
      return null;
    }
  }

  /// Returns the products attached to a paywall, ordered as configured in the
  /// Apphud dashboard.
  static List<ApphudProduct> productsFromPaywall(ApphudPaywall paywall) =>
      paywall.products ?? [];

  /// Logs that the paywall was shown – required for A/B testing analytics.
  static Future<void> paywallShown(ApphudPaywall paywall) =>
      Apphud.paywallShown(paywall);

  // ─── Purchases ───────────────────────────────────────────────────────────

  /// Purchases [product] and reports the result to AppHud.
  static Future<ApphudPurchaseResult> purchase(ApphudProduct product) =>
      Apphud.purchase(product: product);

  /// Restores previous purchases and syncs them with AppHud.
  static Future<ApphudComposite> restorePurchases() =>
      Apphud.restorePurchases();

  // ─── Attribution ─────────────────────────────────────────────────────────

  /// Sends raw attribution data to AppHud.
  ///
  /// Example (AppsFlyer):
  /// ```dart
  /// await ApphudService.setAttribution(
  ///   provider: ApphudAttributionProvider.appsFlyer,
  ///   data: ApphudAttributionData(rawData: conversionData),
  ///   identifier: appsflyerId,
  /// );
  /// ```
  static Future<bool> setAttribution({
    required ApphudAttributionProvider provider,
    required ApphudAttributionData data,
    String? identifier,
  }) =>
      Apphud.setAttribution(
        provider: provider,
        data: data,
        identifier: identifier,
      );
}

// ─── Riverpod provider ───────────────────────────────────────────────────────

/// Exposes whether the current user has premium access.
///
/// Refreshed on every provider read; call [ref.invalidate] to force a recheck
/// after a purchase or restore operation.
final subscriptionStatusProvider = FutureProvider<bool>((ref) async {
  return ApphudService.hasPremiumAccess();
});
