import 'dart:async';

import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:qr_master/features/onboarding/data/app_preferences_repository.dart';

class OnboardingController extends AsyncNotifier<void> {
  @override
  FutureOr<void> build() {}

  Future<void> completeOnboarding() async {
    state = const AsyncLoading();
    state = await AsyncValue.guard(
      () => ref.read(appPreferencesRepositoryProvider).completeOnboarding(),
    );
  }
}

final onboardingControllerProvider =
    AsyncNotifierProvider<OnboardingController, void>(OnboardingController.new);
