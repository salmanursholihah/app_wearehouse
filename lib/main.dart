import 'package:app_wherehouse/presentation/pages/super_admin/dashboard/super_admin_dashboard_page.dart';
import 'package:app_wherehouse/presentation/pages/super_admin/super_admin_main_page.dart';
import 'package:flutter/material.dart';
import 'presentation/pages/auth/splash_page.dart';
import 'presentation/pages/auth/landing_page.dart';
import 'presentation/pages/auth/login_page.dart';
import 'presentation/pages/auth/choose_role_page.dart';
import 'presentation/pages/admin/admin_main_page.dart';
import 'presentation/pages/user/user_main_page.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      initialRoute: '/splash',
      routes: {
        '/splash': (_) => const SplashScreen(),
        '/landing': (_) => const LandingPage(),
        '/login': (_) => const LoginPage(),
        '/choose-role': (_) => const ChooseRolePage(),
        '/admin': (_) => const AdminMainPage(),
        '/user': (_) => const UserMainPage(),
        '/super-admin': (_) => const SuperAdminMainPage(),
        
      },
    );
  }
}
