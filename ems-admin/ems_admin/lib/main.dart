import 'package:flutter/material.dart';
import 'screens/auth/login_screen.dart';
import 'utils/app_theme.dart';

void main() {
  runApp(const EmsAdminApp());
}

class EmsAdminApp extends StatelessWidget {
  const EmsAdminApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'EMS Admin',
      debugShowCheckedModeBanner: false,
      theme: AppTheme.lightTheme,
      // Start with Login Screen as requested
      home: const LoginScreen(),
    );
  }
}
