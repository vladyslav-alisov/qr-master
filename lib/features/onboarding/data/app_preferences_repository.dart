import 'package:flutter_riverpod/flutter_riverpod.dart';

abstract class AppPreferencesRepository {
  Future<bool> isOnboardingCompleted();

  Future<void> completeOnboarding();
}

final appPreferencesRepositoryProvider = Provider<AppPreferencesRepository>(
  (ref) => throw UnimplementedError('AppPreferencesRepository is not set.'),
);
