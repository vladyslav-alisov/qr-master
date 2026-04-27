import 'package:apphud/apphud.dart';
import 'package:apphud/models/apphud_models/apphud_composite_model.dart';
import 'package:apphud/models/apphud_models/apphud_paywall.dart';
import 'package:apphud/models/apphud_models/apphud_product.dart';
import 'package:apphud/models/apphud_models/apphud_attribution_provider.dart';
import 'package:apphud/models/apphud_models/apphud_attribution_data.dart';
import 'package:apphud/models/apphud_models/composite/apphud_purchase_result.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

class ApphudService {
  ApphudService._();

  static const _paywallId = 'main_paywall';
  static String? _apiKey;

  static Future<void> init(String apiKey) async {
    _apiKey = apiKey;
    await Apphud.start(apiKey: apiKey);
  }

  static Future<void> logoutForDebug() async {
    await Apphud.logout();

    final apiKey = _apiKey;
    if (apiKey != null && apiKey.isNotEmpty) {
      await Apphud.start(apiKey: apiKey);
    }
  }

  static Future<bool> hasPremiumAccess() => Apphud.hasPremiumAccess();

  static Future<bool> hasActiveSubscription() => Apphud.hasActiveSubscription();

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

  static List<ApphudProduct> productsFromPaywall(ApphudPaywall paywall) =>
      paywall.products ?? [];

  static Future<void> paywallShown(ApphudPaywall paywall) =>
      Apphud.paywallShown(paywall);

  static Future<ApphudPurchaseResult> purchase(ApphudProduct product) =>
      Apphud.purchase(product: product);

  static Future<ApphudComposite> restorePurchases() =>
      Apphud.restorePurchases();

  static Future<bool> setAttribution({
    required ApphudAttributionProvider provider,
    required ApphudAttributionData data,
    String? identifier,
  }) => Apphud.setAttribution(
    provider: provider,
    data: data,
    identifier: identifier,
  );
}

final subscriptionStatusProvider = FutureProvider<bool>((ref) async {
  return ApphudService.hasPremiumAccess();
});
