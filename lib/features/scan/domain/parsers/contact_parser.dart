import 'package:mobile_scanner/mobile_scanner.dart';

class ContactData {
  final String? name;
  final String? phone;
  final String? email;

  const ContactData({this.name, this.phone, this.email});
}

class ContactParser {
  static ContactData parse(Barcode barcode) {
    final rawValue = barcode.rawValue ?? '';
    final contact = barcode.contactInfo;

    String? parsedName = contact?.name?.formattedName;
    if (parsedName == null || parsedName.isEmpty) {
      if (contact?.name?.first != null && contact?.name?.last != null) {
        parsedName = '${contact!.name!.first} ${contact.name!.last}'.trim();
      } else {
        parsedName = contact?.name?.first ?? contact?.name?.last;
      }
    }
    String? parsedPhone = contact?.phones.firstOrNull?.number;
    String? parsedEmail = contact?.emails.firstOrNull?.address;

    // Fallback parsing for common QR generators that mobile_scanner misses
    if (parsedName == null || parsedPhone == null || parsedEmail == null) {
      if (rawValue.contains('BEGIN:VCARD')) {
        parsedName ??= RegExp(r'^FN.*?:(.+)$', multiLine: true).firstMatch(rawValue)?.group(1)?.trim();
        if (parsedName == null || parsedName.isEmpty) {
          final nMatch = RegExp(r'^N.*?:(.+)$', multiLine: true).firstMatch(rawValue)?.group(1)?.trim();
          if (nMatch != null && nMatch.isNotEmpty) {
            final parts = nMatch.split(';');
            if (parts.length >= 2 && parts[1].isNotEmpty) {
              parsedName = '${parts[1]} ${parts[0]}'.trim();
            } else {
              parsedName = parts[0].trim();
            }
          }
        }
        parsedPhone ??= RegExp(r'^TEL.*?:(.+)$', multiLine: true).firstMatch(rawValue)?.group(1)?.trim();
        parsedEmail ??= RegExp(r'^EMAIL.*?:(.+)$', multiLine: true).firstMatch(rawValue)?.group(1)?.trim();
      } else if (rawValue.startsWith('MECARD:')) {
        parsedName ??= RegExp(r'N:([^;]+);').firstMatch(rawValue)?.group(1)?.trim();
        if (parsedName != null && parsedName.contains(',')) {
          final parts = parsedName.split(',');
          if (parts.length >= 2) {
            parsedName = '${parts[1]} ${parts[0]}'.trim();
          }
        }
        parsedPhone ??= RegExp(r'TEL:([^;]+);').firstMatch(rawValue)?.group(1)?.trim();
        parsedEmail ??= RegExp(r'EMAIL:([^;]+);').firstMatch(rawValue)?.group(1)?.trim();
      }
    }

    return ContactData(
      name: parsedName?.isNotEmpty == true ? parsedName : null,
      phone: parsedPhone?.isNotEmpty == true ? parsedPhone : null,
      email: parsedEmail?.isNotEmpty == true ? parsedEmail : null,
    );
  }

  static bool isContactFormat(String rawValue) {
    final upperRaw = rawValue.toUpperCase();
    return upperRaw.contains('BEGIN:VCARD') || upperRaw.startsWith('MECARD:');
  }
}
