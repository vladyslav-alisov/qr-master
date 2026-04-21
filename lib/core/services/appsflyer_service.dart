import 'package:appsflyer_sdk/appsflyer_sdk.dart';
import 'package:flutter/foundation.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:qr_master/core/services/apphud_service.dart';
import 'package:apphud/models/apphud_models/apphud_attribution_provider.dart';
import 'package:apphud/models/apphud_models/apphud_attribution_data.dart';

/// Service to handle AppsFlyer integration and report attribution to AppHud.
class AppsflyerService {
  AppsflyerService._();

  static late AppsflyerSdk _appsflyerSdk;

  /// Initialises the AppsFlyer SDK and sets up conversion data listeners.
  static Future<void> init({
    required String devKey,
    required String appId,
  }) async {
    final AppsFlyerOptions options = AppsFlyerOptions(
      afDevKey: devKey,
      appId: appId,
      showDebug: kDebugMode,
      timeToWaitForATTUserAuthorization: 15,
      manualStart: true,
    );

    _appsflyerSdk = AppsflyerSdk(options);

    // Set up conversion data listener
    _appsflyerSdk.onInstallConversionData((data) {
      debugPrint('[AppsFlyer] onInstallConversionData: $data');
      _reportToApphud(data);
    });

    _appsflyerSdk.onAppOpenAttribution((data) {
      debugPrint('[AppsFlyer] onAppOpenAttribution: $data');
      _reportToApphud(data);
    });

    // Initialize and start
    await _appsflyerSdk.initSdk(
      registerConversionDataCallback: true,
      registerOnAppOpenAttributionCallback: true,
    );
    
    _appsflyerSdk.startSDK();
    debugPrint('[AppsFlyer] SDK started');
  }

  /// Reports conversion/attribution data to AppHud.
  static Future<void> _reportToApphud(Map<dynamic, dynamic> data) async {
    try {
      final appsflyerId = await _appsflyerSdk.getAppsFlyerUID();
      
      // Convert Map<dynamic, dynamic> to Map<String, dynamic> for AppHud
      final rawData = data.map((key, value) => MapEntry(key.toString(), value));

      await ApphudService.setAttribution(
        provider: ApphudAttributionProvider.appsFlyer,
        data: ApphudAttributionData(rawData: rawData),
        identifier: appsflyerId,
      );
      debugPrint('[AppsFlyer] Attribution reported to AppHud for ID: $appsflyerId');
    } catch (e) {
      debugPrint('[AppsFlyer] Error reporting to AppHud: $e');
    }
  }

  /// Logs a custom event to AppsFlyer.
  static Future<bool?> logEvent(String eventName, Map<String, dynamic> eventValues) {
    return _appsflyerSdk.logEvent(eventName, eventValues);
  }

  /// Returns the AppsFlyer UID.
  static Future<String?> getAppsFlyerUID() {
    return _appsflyerSdk.getAppsFlyerUID();
  }
}

/// Provider to access the AppsflyerService if needed elsewhere.
final appsflyerServiceProvider = Provider((ref) => AppsflyerService._());
