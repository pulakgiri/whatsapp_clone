import 'package:flutter/material.dart';
import 'screens/home_screen.dart';
import 'screens/register_screen.dart';
import 'services/auth_service.dart';
import 'services/theme_service.dart';

void main() async {
  WidgetsFlutterBinding.ensureInitialized();
  
  final isRegistered = await AuthService.isRegistered();
  final themeColor = await ThemeService.getThemeColor();
  
  runApp(WhatsAppClone(
    isRegistered: isRegistered,
    themeColor: themeColor,
  ));
}

class WhatsAppClone extends StatelessWidget {
  final bool isRegistered;
  final Color themeColor;

  const WhatsAppClone({
    super.key,
    required this.isRegistered,
    required this.themeColor,
  });

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'WhatsApp',
      debugShowCheckedModeBanner: false,
      theme: ThemeData(
        primaryColor: themeColor,
        colorScheme: ColorScheme.fromSeed(
          seedColor: themeColor,
          secondary: const Color(0xFF25D366),
        ),
        appBarTheme: AppBarTheme(
          backgroundColor: themeColor,
          foregroundColor: Colors.white,
        ),
      ),
      home: isRegistered ? const HomeScreen() : const RegisterScreen(),
    );
  }
}
