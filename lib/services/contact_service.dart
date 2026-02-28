import 'package:contacts_service/contacts_service.dart';
import 'package:permission_handler/permission_handler.dart';

class ContactService {
  static Future<List<Contact>> getContacts() async {
    final permission = await Permission.contacts.status;
    
    if (permission.isGranted) {
      final contacts = await ContactsService.getContacts();
      return contacts.toList();
    }
    
    return [];
  }

  static Future<List<Contact>> searchContacts(String query) async {
    final contacts = await getContacts();
    return contacts.where((contact) {
      final name = contact.displayName?.toLowerCase() ?? '';
      return name.contains(query.toLowerCase());
    }).toList();
  }
}
