import 'package:mobile_scanner/mobile_scanner.dart';
import 'package:qr_master/features/history/domain/entities/qr_scan.dart';
import 'package:qr_master/features/scan/domain/parsers/contact_parser.dart';
import 'package:qr_master/features/scan/domain/parsers/url_parser.dart';
import 'package:qr_master/features/scan/domain/parsers/wifi_parser.dart';

enum ScanResultType {
  url,
  text,
  wifi,
  contact,
  email,
  phone,
  sms,
  geo,
  calendarEvent,
  driverLicense,
  unknown,
}

class ScanResult {
  const ScanResult({
    required this.rawValue,
    required this.type,
    this.displayValue,
    this.wifiName,
    this.wifiPassword,
    this.wifiEncryption,
    this.contactName,
    this.contactPhone,
    this.contactEmail,
    this.url,
  });

  final String rawValue;
  final ScanResultType type;
  final String? displayValue;

  // WiFi specific
  final String? wifiName;
  final String? wifiPassword;
  final String? wifiEncryption;

  // Contact specific
  final String? contactName;
  final String? contactPhone;
  final String? contactEmail;

  // URL specific
  final String? url;

  factory ScanResult.fromBarcode(Barcode barcode) {
    final rawValue = barcode.rawValue ?? '';
    final pluginType = _mapBarcodeType(barcode.type);
    final normalizedUrl = UrlParser.normalize(rawValue);
    var type = normalizedUrl == null ? pluginType : ScanResultType.url;

    if (ContactParser.isContactFormat(rawValue)) {
      type = ScanResultType.contact;
    } else if (WifiParser.isWifiFormat(rawValue)) {
      type = ScanResultType.wifi;
    }

    final contactData = ContactParser.parse(barcode);
    final wifiData = WifiParser.parse(barcode);

    return ScanResult(
      rawValue: rawValue,
      type: type,
      displayValue: barcode.displayValue,
      wifiName: wifiData.ssid,
      wifiPassword: wifiData.password,
      wifiEncryption: wifiData.encryption,
      contactName: contactData.name,
      contactPhone: contactData.phone,
      contactEmail: contactData.email,
      url: barcode.url?.url ?? normalizedUrl,
    );
  }

  factory ScanResult.fromHistory(QrScan scan) {
    final parsedType = ScanResultType.values.firstWhere(
      (type) => type.name == scan.type,
      orElse: () => ScanResultType.unknown,
    );
    final normalizedUrl = UrlParser.normalize(scan.rawValue);
    final type = normalizedUrl == null ? parsedType : ScanResultType.url;

    return ScanResult(
      rawValue: scan.rawValue,
      type: type,
      displayValue: scan.title,
      url: normalizedUrl,
    );
  }

  String get actionableValue {
    return type == ScanResultType.url ? url ?? rawValue : rawValue;
  }

  static ScanResultType _mapBarcodeType(BarcodeType type) {
    return switch (type) {
      BarcodeType.url => ScanResultType.url,
      BarcodeType.wifi => ScanResultType.wifi,
      BarcodeType.contactInfo => ScanResultType.contact,
      BarcodeType.email => ScanResultType.email,
      BarcodeType.phone => ScanResultType.phone,
      BarcodeType.sms => ScanResultType.sms,
      BarcodeType.geo => ScanResultType.geo,
      BarcodeType.calendarEvent => ScanResultType.calendarEvent,
      BarcodeType.driverLicense => ScanResultType.driverLicense,
      BarcodeType.text => ScanResultType.text,
      _ => ScanResultType.unknown,
    };
  }
}
