import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:qr_master/app/localization/locale_provider.dart';
import 'package:qr_master/core/services/apphud_service.dart';

enum UsageLimitAction { scan, create }

final usageLimitServiceProvider = Provider<UsageLimitService>((ref) {
  return UsageLimitService(ref);
});

class UsageLimitService {
  UsageLimitService(this._ref);

  static const _freeDailyLimit = 1;
  static const _scanDateKey = 'usage_limit_scan_date';
  static const _scanCountKey = 'usage_limit_scan_count';
  static const _createDateKey = 'usage_limit_create_date';
  static const _createCountKey = 'usage_limit_create_count';

  final Ref _ref;

  Future<bool> consumeIfAllowed(UsageLimitAction action) async {
    final hasPremiumAccess = await _hasPremiumAccess();

    if (hasPremiumAccess) {
      return true;
    }

    final prefs = _ref.read(sharedPreferencesProvider);
    final dateKey = _dateKeyFor(action);
    final countKey = _countKeyFor(action);
    final today = _todayKey();
    final storedDate = prefs.getString(dateKey);
    final storedCount = storedDate == today ? prefs.getInt(countKey) ?? 0 : 0;

    if (storedCount >= _freeDailyLimit) {
      return false;
    }

    await prefs.setString(dateKey, today);
    await prefs.setInt(countKey, storedCount + 1);
    return true;
  }

  Future<bool> _hasPremiumAccess() async {
    try {
      return await _ref.read(subscriptionStatusProvider.future);
    } catch (_) {
      return false;
    }
  }

  String _dateKeyFor(UsageLimitAction action) {
    return switch (action) {
      UsageLimitAction.scan => _scanDateKey,
      UsageLimitAction.create => _createDateKey,
    };
  }

  String _countKeyFor(UsageLimitAction action) {
    return switch (action) {
      UsageLimitAction.scan => _scanCountKey,
      UsageLimitAction.create => _createCountKey,
    };
  }

  String _todayKey() {
    final now = DateTime.now();
    return '${now.year.toString().padLeft(4, '0')}-'
        '${now.month.toString().padLeft(2, '0')}-'
        '${now.day.toString().padLeft(2, '0')}';
  }
}
