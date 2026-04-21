import 'package:app_tracking_transparency/app_tracking_transparency.dart';
import 'package:flutter/widgets.dart';
import 'package:flutter_dotenv/flutter_dotenv.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:qr_master/app/app.dart';
import 'package:qr_master/app/localization/locale_provider.dart';
import 'package:qr_master/core/services/apphud_service.dart';
import 'package:qr_master/core/services/appsflyer_service.dart';
import 'package:qr_master/features/onboarding/data/app_preferences_repository.dart';
import 'package:qr_master/features/onboarding/data/shared_prefs_app_preferences_repository.dart';
import 'package:qr_master/objectbox/objectbox_service.dart';
import 'package:shared_preferences/shared_preferences.dart';

Future<void> bootstrap() async {
  WidgetsFlutterBinding.ensureInitialized();

  // Request App Tracking Transparency authorization
  final status = await AppTrackingTransparency.trackingAuthorizationStatus;
  if (status == TrackingStatus.notDetermined) {
    await AppTrackingTransparency.requestTrackingAuthorization();
  }

  // Load environment variables from .env asset
  await dotenv.load(fileName: '.env');
  final apphudApiKey = dotenv.env['APPHUD_API_KEY'] ?? '';
  final appsflyerDevKey = dotenv.env['APPSFLYER_DEV_KEY'] ?? '';
  final appsflyerAppId = dotenv.env['APPSFLYER_APP_ID'] ?? '';

  // Initialise SDKs before the widget tree is built
  await ApphudService.init(apphudApiKey);
  await AppsflyerService.init(devKey: appsflyerDevKey, appId: appsflyerAppId);

  final objectBox = await ObjectBoxService.create();
  final sharedPreferences = await SharedPreferences.getInstance();

  runApp(
    ProviderScope(
      overrides: [
        objectBoxServiceProvider.overrideWithValue(objectBox),
        sharedPreferencesProvider.overrideWithValue(sharedPreferences),
        appPreferencesRepositoryProvider.overrideWith((ref) => SharedPrefsAppPreferencesRepository(sharedPreferences)),
      ],
      child: const QrMasterApp(),
    ),
  );
}
