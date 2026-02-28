import 'package:flutter/material.dart';
import 'package:contacts_service/contacts_service.dart';
import '../services/contact_service.dart';
import '../utils/permission_handler.dart';
import '../widgets/permission_dialog.dart';
import 'package:permission_handler/permission_handler.dart';

class ContactsScreen extends StatefulWidget {
  const ContactsScreen({super.key});

  @override
  State<ContactsScreen> createState() => _ContactsScreenState();
}

class _ContactsScreenState extends State<ContactsScreen> {
  List<Contact> _contacts = [];
  List<Contact> _filteredContacts = [];
  bool _isLoading = false;
  final _searchController = TextEditingController();

  @override
  void initState() {
    super.initState();
    _loadContacts();
  }

  @override
  void dispose() {
    _searchController.dispose();
    super.dispose();
  }

  Future<void> _loadContacts() async {
    final hasPermission = await PermissionService.isPermissionGranted(Permission.contacts);

    if (!hasPermission) {
      if (mounted) {
        showDialog(
          context: context,
          builder: (context) => PermissionDialog(
            title: 'Contacts Permission',
            message: 'WhatsApp needs access to your contacts.',
            onGranted: () async {
              final granted = await PermissionService.requestContactsPermission();
              if (granted) {
                _fetchContacts();
              } else if (mounted) {
                PermissionDialog.showPermissionDeniedDialog(context, 'Contacts');
              }
            },
          ),
        );
      }
      return;
    }

    _fetchContacts();
  }

  Future<void> _fetchContacts() async {
    setState(() => _isLoading = true);

    final contacts = await ContactService.getContacts();
    contacts.sort((a, b) {
      final nameA = a.displayName ?? '';
      final nameB = b.displayName ?? '';
      return nameA.compareTo(nameB);
    });

    setState(() {
      _contacts = contacts;
      _filteredContacts = contacts;
      _isLoading = false;
    });
  }

  void _filterContacts(String query) {
    setState(() {
      if (query.isEmpty) {
        _filteredContacts = _contacts;
      } else {
        _filteredContacts = _contacts.where((contact) {
          final name = contact.displayName?.toLowerCase() ?? '';
          return name.contains(query.toLowerCase());
        }).toList();
      }
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Select Contact'),
        bottom: PreferredSize(
          preferredSize: const Size.fromHeight(60),
          child: Padding(
            padding: const EdgeInsets.all(8.0),
            child: TextField(
              controller: _searchController,
              onChanged: _filterContacts,
              decoration: InputDecoration(
                hintText: 'Search contacts...',
                prefixIcon: const Icon(Icons.search),
                filled: true,
                fillColor: Colors.white,
                border: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(8),
                  borderSide: BorderSide.none,
                ),
              ),
            ),
          ),
        ),
      ),
      body: _isLoading
          ? const Center(child: CircularProgressIndicator())
          : _filteredContacts.isEmpty
              ? const Center(
                  child: Text('No contacts found'),
                )
              : ListView.builder(
                  itemCount: _filteredContacts.length,
                  itemBuilder: (context, index) {
                    final contact = _filteredContacts[index];
                    final name = contact.displayName ?? 'Unknown';
                    final phone = contact.phones?.isNotEmpty == true
                        ? contact.phones!.first.value ?? ''
                        : '';

                    return ListTile(
                      leading: CircleAvatar(
                        backgroundColor: Colors.grey,
                        child: Text(
                          name.isNotEmpty ? name[0].toUpperCase() : '?',
                          style: const TextStyle(color: Colors.white),
                        ),
                      ),
                      title: Text(name),
                      subtitle: phone.isNotEmpty ? Text(phone) : null,
                      onTap: () {
                        Navigator.pop(context, contact);
                      },
                    );
                  },
                ),
    );
  }
}
