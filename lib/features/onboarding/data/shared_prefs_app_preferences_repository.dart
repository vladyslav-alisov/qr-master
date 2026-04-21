import 'package:qr_master/features/onboarding/data/app_preferences_repository.dart';
import 'package:shared_preferences/shared_preferences.dart';

class SharedPrefsAppPreferencesRepository implements AppPreferencesRepository {
  SharedPrefsAppPreferencesRepository(this._sharedPreferences);

  static const _onboardingCompletedKey = 'onboarding_completed';

  final SharedPreferences _sharedPreferences;

  @override
  Future<void> completeOnboarding() async {
    await _sharedPreferences.setBool(_onboardingCompletedKey, true);
  }

  @override
  Future<bool> isOnboardingCompleted() async {
    return _sharedPreferences.getBool(_onboardingCompletedKey) ?? false;
  }
}
