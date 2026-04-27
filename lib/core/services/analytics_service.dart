import 'package:appmetrica_plugin/appmetrica_plugin.dart';
import 'package:firebase_analytics/firebase_analytics.dart';
import 'package:flutter/foundation.dart';
import 'package:flutter/widgets.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:qr_master/features/app_shell/presentation/controllers/home_tab_controller.dart';
import 'package:qr_master/features/create_qr/presentation/controllers/create_qr_controller.dart';
import 'package:qr_master/features/scan/domain/scan_result.dart';

abstract interface class AnalyticsReporter {
  Future<void> logEvent(String name, {Map<String, Object>? parameters});

  Future<void> logScreenView(String screenName);
}

class FirebaseAnalyticsReporter implements AnalyticsReporter {
  FirebaseAnalyticsReporter(this._analytics);

  final FirebaseAnalytics _analytics;

  @override
  Future<void> logEvent(String name, {Map<String, Object>? parameters}) {
    return _analytics.logEvent(name: name, parameters: parameters);
  }

  @override
  Future<void> logScreenView(String screenName) {
    return _analytics.logScreenView(screenName: screenName);
  }
}

class AppMetricaAnalyticsReporter implements AnalyticsReporter {
  const AppMetricaAnalyticsReporter();

  @override
  Future<void> logEvent(String name, {Map<String, Object>? parameters}) {
    return AppMetrica.reportEventWithMap(name, parameters);
  }

  @override
  Future<void> logScreenView(String screenName) {
    return AppMetrica.reportEventWithMap('screen_view', {
      'screen_name': screenName,
    });
  }
}

/// Central app analytics facade.
class AnalyticsService {
  AnalyticsService._();

  static final List<AnalyticsReporter> _reporters = [];
  static bool _initialized = false;
  static bool _appMetricaActivated = false;

  static FirebaseAnalytics get _firebaseAnalytics => FirebaseAnalytics.instance;

  static List<NavigatorObserver> get navigatorObservers {
    if (!_initialized) {
      return const [];
    }

    return [FirebaseAnalyticsObserver(analytics: _firebaseAnalytics)];
  }

  static Future<void> init({String? appMetricaApiKey}) async {
    await _firebaseAnalytics.setAnalyticsCollectionEnabled(true);

    _reporters
      ..clear()
      ..add(FirebaseAnalyticsReporter(_firebaseAnalytics));

    final safeAppMetricaApiKey = appMetricaApiKey?.trim();
    if (safeAppMetricaApiKey != null && safeAppMetricaApiKey.isNotEmpty) {
      if (!_appMetricaActivated) {
        await AppMetrica.activate(
          AppMetricaConfig(safeAppMetricaApiKey, logs: kDebugMode),
        );
        _appMetricaActivated = true;
      }
      _reporters.add(const AppMetricaAnalyticsReporter());
    }

    _initialized = true;
  }

  static Future<void> logScreenView(String screenName) {
    return _logToReporters((reporter) => reporter.logScreenView(screenName));
  }

  static Future<void> logTabSelected(HomeTab tab) {
    return logEvent('tab_selected', parameters: {'tab': tab.name});
  }

  static Future<void> logCreateQrTypeSelected(CreateQrType type) {
    return logEvent('create_qr_type_selected', parameters: {'type': type.name});
  }

  static Future<void> logQrGenerated(CreateQrType type) {
    return logEvent('qr_generated', parameters: {'type': type.name});
  }

  static Future<void> logCreatedQrSaved(CreateQrType type) {
    return logEvent('created_qr_saved', parameters: {'type': type.name});
  }

  static Future<void> logCreatedQrShared(CreateQrType type) {
    return logEvent('created_qr_shared', parameters: {'type': type.name});
  }

  static Future<void> logQrScanned({
    required ScanResultType type,
    required String source,
  }) {
    return logEvent(
      'qr_scanned',
      parameters: {'type': type.name, 'source': source},
    );
  }

  static Future<void> logScanLimitReached() {
    return logEvent('scan_limit_reached');
  }

  static Future<void> logScanResultAction({
    required String action,
    required ScanResultType type,
  }) {
    return logEvent(
      'scan_result_action',
      parameters: {'action': action, 'type': type.name},
    );
  }

  static Future<void> logPaywallShown({String? paywallId}) {
    return logEvent('paywall_shown', parameters: {'paywall_id': ?paywallId});
  }

  static Future<void> logPaywallPlanSelected(String plan) {
    return logEvent('paywall_plan_selected', parameters: {'plan': plan});
  }

  static Future<void> logPurchaseStarted(String plan) {
    return logEvent('purchase_started', parameters: {'plan': plan});
  }

  static Future<void> logPurchaseCompleted(String plan) {
    return logEvent('purchase_completed', parameters: {'plan': plan});
  }

  static Future<void> logPurchaseFailed(String plan) {
    return logEvent('purchase_failed', parameters: {'plan': plan});
  }

  static Future<void> logRestorePurchases({required bool success}) {
    return logEvent(
      'restore_purchases',
      parameters: {'success': success ? 'true' : 'false'},
    );
  }

  static Future<void> logEvent(String name, {Map<String, Object>? parameters}) {
    return _logToReporters(
      (reporter) => reporter.logEvent(name, parameters: parameters),
    );
  }

  static Future<void> _logToReporters(
    Future<void> Function(AnalyticsReporter reporter) log,
  ) async {
    if (!_initialized) {
      return;
    }

    for (final reporter in _reporters) {
      try {
        await log(reporter);
      } catch (error, stackTrace) {
        debugPrint('Analytics event failed: $error');
        debugPrint('$stackTrace');
      }
    }
  }
}

final analyticsServiceProvider = Provider((ref) => AnalyticsService._());
