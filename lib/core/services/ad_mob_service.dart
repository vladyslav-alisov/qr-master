import 'dart:async';

import 'package:flutter/foundation.dart';
import 'package:flutter_dotenv/flutter_dotenv.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:google_mobile_ads/google_mobile_ads.dart';
import 'package:qr_master/core/services/apphud_service.dart';

final adMobServiceProvider = Provider<AdMobService>((ref) => AdMobService());

final adsEnabledProvider = FutureProvider<bool>((ref) async {
  final hasPremiumAccess = await ref.watch(subscriptionStatusProvider.future);
  return !hasPremiumAccess;
});

class AdMobService {
  static const _testDeviceIds = ['dd01560772086945b0551c65cb77263a'];
  static const _androidTestBannerAdUnitId =
      'ca-app-pub-3940256099942544/6300978111';
  static const _iosTestBannerAdUnitId =
      'ca-app-pub-3940256099942544/2934735716';
  static const _androidTestInterstitialAdUnitId =
      'ca-app-pub-3940256099942544/1033173712';
  static const _iosTestInterstitialAdUnitId =
      'ca-app-pub-3940256099942544/4411468910';

  static Future<void> init() async {
    await MobileAds.instance.updateRequestConfiguration(
      RequestConfiguration(testDeviceIds: _testDeviceIds),
    );
    await MobileAds.instance.initialize();
  }

  String get bannerAdUnitId {
    return _adUnitIdFromEnv(
      envKey: 'ADMOB_BANNER_AD_UNIT_ID',
      androidFallback: _androidTestBannerAdUnitId,
      iosFallback: _iosTestBannerAdUnitId,
    );
  }

  String get interstitialAdUnitId {
    return _adUnitIdFromEnv(
      envKey: 'ADMOB_INTERSTITIAL_AD_UNIT_ID',
      androidFallback: _androidTestInterstitialAdUnitId,
      iosFallback: _iosTestInterstitialAdUnitId,
    );
  }

  Future<void> showInterstitialAd() async {
    final ad = await _loadInterstitialAd();

    if (ad == null) {
      return;
    }

    final dismissed = Completer<void>();

    ad.fullScreenContentCallback = FullScreenContentCallback(
      onAdDismissedFullScreenContent: (ad) {
        ad.dispose();
        if (!dismissed.isCompleted) {
          dismissed.complete();
        }
      },
      onAdFailedToShowFullScreenContent: (ad, error) {
        ad.dispose();
        if (!dismissed.isCompleted) {
          dismissed.complete();
        }
      },
    );

    await ad.show();
    await dismissed.future.timeout(
      const Duration(seconds: 30),
      onTimeout: () {},
    );
  }

  Future<InterstitialAd?> _loadInterstitialAd() async {
    final completer = Completer<InterstitialAd?>();

    await InterstitialAd.load(
      adUnitId: interstitialAdUnitId,
      request: const AdRequest(),
      adLoadCallback: InterstitialAdLoadCallback(
        onAdLoaded: completer.complete,
        onAdFailedToLoad: (error) => completer.complete(null),
      ),
    );

    return completer.future.timeout(
      const Duration(seconds: 8),
      onTimeout: () => null,
    );
  }

  String _adUnitIdFromEnv({
    required String envKey,
    required String androidFallback,
    required String iosFallback,
  }) {
    final configuredId = dotenv.env[envKey];

    if (configuredId != null && configuredId.isNotEmpty) {
      return configuredId;
    }

    return switch (defaultTargetPlatform) {
      TargetPlatform.iOS => iosFallback,
      _ => androidFallback,
    };
  }
}
