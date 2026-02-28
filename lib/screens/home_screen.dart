import 'package:flutter/material.dart';
import 'package:permission_handler/permission_handler.dart';
import 'chats_screen.dart';
import 'status_screen.dart';
import 'calls_screen.dart';
import 'settings_screen.dart';
import 'contacts_screen.dart';
import '../utils/permission_handler.dart';
import '../widgets/permission_dialog.dart';
import '../services/notification_service.dart';

class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> with SingleTickerProviderStateMixin {
  late TabController _tabController;
  Color _themeColor = const Color(0xFF075E54);

  @override
  void initState() {
    super.initState();
    _tabController = TabController(length: 3, vsync: this, initialIndex: 0);
    _requestInitialPermissions();
    NotificationService.initialize();
  }

  Future<void> _requestInitialPermissions() async {
    final results = await PermissionService.requestAllPermissions();
    
    final deniedPermissions = results.entries
        .where((entry) => !entry.value.isGranted)
        .map((entry) => entry.key)
        .toList();

    if (deniedPermissions.isNotEmpty && mounted) {
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
          content: const Text(
            'Some permissions were denied. Features may be limited.',
          ),
          action: SnackBarAction(
            label: 'Settings',
            onPressed: () => openAppSettings(),
          ),
        ),
      );
    }
  }

  void _updateTheme(Color color) {
    setState(() => _themeColor = color);
  }

  Future<void> _openSettings() async {
    await Navigator.push(
      context,
      MaterialPageRoute(
        builder: (_) => SettingsScreen(
          onThemeChanged: _updateTheme,
          currentTheme: _themeColor,
        ),
      ),
    );
  }

  Future<void> _openContacts() async {
    final contact = await Navigator.push(
      context,
      MaterialPageRoute(builder: (_) => const ContactsScreen()),
    );

    if (contact != null && mounted) {
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(content: Text('Selected: ${contact.displayName}')),
      );
      
      // Show notification demo
      await NotificationService.showMessageNotification(
        senderName: contact.displayName ?? 'Unknown',
        message: 'New message',
      );
    }
  }

  @override
  void dispose() {
    _tabController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        backgroundColor: _themeColor,
        title: const Text('WhatsApp'),
        actions: [
          IconButton(icon: const Icon(Icons.search), onPressed: () {}),
          IconButton(
            icon: const Icon(Icons.settings),
            onPressed: _openSettings,
          ),
        ],
        bottom: TabBar(
          controller: _tabController,
          indicatorColor: Colors.white,
          tabs: const [
            Tab(text: 'CHATS'),
            Tab(text: 'STATUS'),
            Tab(text: 'CALLS'),
          ],
        ),
      ),
      body: TabBarView(
        controller: _tabController,
        children: const [
          ChatsScreen(),
          StatusScreen(),
          CallsScreen(),
        ],
      ),
      floatingActionButton: FloatingActionButton(
        backgroundColor: const Color(0xFF25D366),
        onPressed: _openContacts,
        child: const Icon(Icons.message, color: Colors.white),
      ),
    );
  }
}
