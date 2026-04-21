import 'package:flutter/foundation.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:plugin_wifi_connect/plugin_wifi_connect.dart';

abstract class ConnectivityService {
  Future<bool> connectToWifi(String ssid, String? password);
}

class WifiConnectivityService implements ConnectivityService {
  @override
  Future<bool> connectToWifi(String ssid, String? password) async {
    try {
      // Best effort connection
      final success = await PluginWifiConnect.connect(ssid);
      return success ?? false;
    } catch (e) {
      debugPrint('Error connecting to WiFi: $e');
      return false;
    }
  }
}

final connectivityServiceProvider = Provider<ConnectivityService>((ref) {
  return WifiConnectivityService();
});
