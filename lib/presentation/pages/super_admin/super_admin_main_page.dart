import 'package:app_wherehouse/presentation/pages/admin/profile/profile_pages.dart';
import 'package:app_wherehouse/presentation/pages/super_admin/manage_data/manage_data.dart';
import 'package:app_wherehouse/presentation/pages/super_admin/monitoring_page/monitoring_page.dart';
import 'package:flutter/material.dart';

// DASHBOARD
import 'dashboard/super_admin_dashboard_page.dart';

// MANAGEMENT
import 'manage_user/manage_user_page.dart';
import '../super_admin/system_setting/system_setting_page.dart';
import '../super_admin/manage_data/manage_data.dart';

// WIDGET
import '../../widgets/super_admin_buttom_navbar.dart';

class SuperAdminMainPage extends StatefulWidget {
  const SuperAdminMainPage({super.key});

  @override
  State<SuperAdminMainPage> createState() => _SuperAdminMainPageState();
}

class _SuperAdminMainPageState extends State<SuperAdminMainPage> {
  int _index = 0;

  final pages = const [
    SuperAdminDashboardPage(),
    ManageUserPage(),
    ManageDataPage(),
    MonitoringPage(),
    SystemSettingPage(),
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: pages[_index],

      bottomNavigationBar: SuperAdminBottomNavbar(
        currentIndex: _index,
        onTap: (i) {
          setState(() {
            _index = i;
          });
        },
      ),
    );
  }
}
