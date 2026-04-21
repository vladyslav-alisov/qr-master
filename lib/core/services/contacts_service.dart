import 'package:flutter/foundation.dart';
import 'package:flutter_contacts/flutter_contacts.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:qr_master/features/scan/domain/scan_result.dart';

abstract class ContactsService {
  Future<bool> addContact(ScanResult result);
}

class FlutterContactsService implements ContactsService {
  @override
  Future<bool> addContact(ScanResult result) async {
    try {
      // Permission is not strictly required for showCreator as it uses system UI,
      // but it's good practice to check/request for better UX if we were to do silent inserts.
      final status = await FlutterContacts.permissions.request(PermissionType.readWrite);
      if (status == PermissionStatus.granted) {
        final contact = Contact(
          name: Name(first: result.contactName ?? ''),
          phones: result.contactPhone != null ? [Phone(number: result.contactPhone!)] : [],
          emails: result.contactEmail != null ? [Email(address: result.contactEmail!)] : [],
        );
        
        // Use the native creator to allow user to confirm/edit before saving
        final contactId = await FlutterContacts.native.showCreator(contact: contact);
        
        // Returns null if user cancelled, or the ID if created
        return contactId != null;
      }
      return false;
    } catch (e) {
      debugPrint('Error adding contact: $e');
      return false;
    }
  }
}

final contactsServiceProvider = Provider<ContactsService>((ref) {
  return FlutterContactsService();
});
