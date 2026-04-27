import 'dart:async';

import 'package:flutter_test/flutter_test.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:qr_master/app/app.dart';
import 'package:qr_master/app/localization/locale_provider.dart';
import 'package:qr_master/app/router/app_router.dart';
import 'package:qr_master/features/onboarding/data/app_preferences_repository.dart';
import 'package:qr_master/features/onboarding/presentation/controllers/app_launch_coordinator.dart';
import 'package:shared_preferences/shared_preferences.dart';

class FakeAppPreferencesRepository implements AppPreferencesRepository {
  FakeAppPreferencesRepository({this.onboardingCompleted = false});

  bool onboardingCompleted;

  @override
  Future<void> completeOnboarding() async {
    onboardingCompleted = true;
  }

  @override
  Future<bool> isOnboardingCompleted() async => onboardingCompleted;
}

void main() {
  testWidgets('shows branded splash screen on startup', (tester) async {
    SharedPreferences.setMockInitialValues({});
    final sharedPreferences = await SharedPreferences.getInstance();

    await tester.pumpWidget(
      ProviderScope(
        overrides: [
          sharedPreferencesProvider.overrideWithValue(sharedPreferences),
          appPreferencesRepositoryProvider.overrideWithValue(
            FakeAppPreferencesRepository(),
          ),
          launchDecisionProvider.overrideWith(
            (ref) => Completer<AppRoute>().future,
          ),
        ],
        child: const QrMasterApp(),
      ),
    );

    expect(find.text('QR Master'), findsOneWidget);
    expect(find.text('Loading...'), findsOneWidget);
  });
}
