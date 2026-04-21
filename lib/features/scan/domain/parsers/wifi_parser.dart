import 'package:mobile_scanner/mobile_scanner.dart';

class WifiData {
  final String? ssid;
  final String? password;
  final String? encryption;

  const WifiData({this.ssid, this.password, this.encryption});
}

class WifiParser {
  static WifiData parse(Barcode barcode) {
    final rawValue = barcode.rawValue ?? '';
    final upperRaw = rawValue.toUpperCase();

    String? parsedWifiName = barcode.wifi?.ssid;
    String? parsedWifiPassword = barcode.wifi?.password;
    String? parsedWifiEncryption = _mapWifiEncryption(barcode.wifi?.encryptionType);

    // Fallback parsing for WIFI that mobile_scanner misses
    if (upperRaw.startsWith('WIFI:')) {
      // Extract values using regex. WIFI fields are usually separated by ';' or end of string.
      // S: SSID, P: Password, T: Type
      parsedWifiName ??= RegExp(r'S:([^;]+)(?:;|$)').firstMatch(rawValue)?.group(1);
      parsedWifiPassword ??= RegExp(r'P:([^;]+)(?:;|$)').firstMatch(rawValue)?.group(1);
      
      if (parsedWifiEncryption == null) {
        final tMatch = RegExp(r'T:([^;]+)(?:;|$)').firstMatch(upperRaw)?.group(1);
        if (tMatch != null) {
          if (tMatch.startsWith('WPA')) {
            parsedWifiEncryption = 'WPA';
          } else if (tMatch == 'WEP') {
            parsedWifiEncryption = 'WEP';
          } else if (tMatch == 'NOPASS') {
            parsedWifiEncryption = 'Open';
          } else {
            parsedWifiEncryption = tMatch; // fallback
          }
        }
      }
    }

    return WifiData(
      ssid: parsedWifiName?.isNotEmpty == true ? parsedWifiName : null,
      password: parsedWifiPassword?.isNotEmpty == true ? parsedWifiPassword : null,
      encryption: parsedWifiEncryption?.isNotEmpty == true ? parsedWifiEncryption : null,
    );
  }

  static bool isWifiFormat(String rawValue) {
    return rawValue.toUpperCase().startsWith('WIFI:');
  }

  static String? _mapWifiEncryption(EncryptionType? type) {
    if (type == null) return null;
    return switch (type) {
      EncryptionType.open => 'Open',
      EncryptionType.wep => 'WEP',
      EncryptionType.wpa => 'WPA',
      _ => 'Unknown',
    };
  }
}
