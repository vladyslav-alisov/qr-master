import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:qr_master/app/router/app_router.dart';
import 'package:qr_master/features/onboarding/data/app_preferences_repository.dart';

class AppLaunchCoordinator {
  AppLaunchCoordinator(this._preferencesRepository);

  final AppPreferencesRepository _preferencesRepository;

  Future<AppRoute> resolveInitialRoute() async {
    await Future<void>.delayed(const Duration(milliseconds: 1800));

    final onboardingCompleted = await _preferencesRepository
        .isOnboardingCompleted();

    return onboardingCompleted ? AppRoute.home : AppRoute.onboarding;
  }
}

final appLaunchCoordinatorProvider = Provider<AppLaunchCoordinator>(
  (ref) => AppLaunchCoordinator(ref.watch(appPreferencesRepositoryProvider)),
);

final launchDecisionProvider = FutureProvider<AppRoute>(
  (ref) => ref.watch(appLaunchCoordinatorProvider).resolveInitialRoute(),
);
