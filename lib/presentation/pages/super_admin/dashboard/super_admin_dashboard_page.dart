import 'package:app_wherehouse/presentation/pages/super_admin/manage_user/admin/data_admin.dart';
import 'package:app_wherehouse/presentation/pages/super_admin/manage_user/role/data_role.dart';
import 'package:app_wherehouse/presentation/pages/super_admin/manage_user/user/data_user_biasa.dart';
import 'package:app_wherehouse/presentation/pages/super_admin/system_setting/system_setting_page.dart';
import 'package:flutter/material.dart';

class SuperAdminDashboardPage extends StatelessWidget {
  const SuperAdminDashboardPage({super.key});

  static const primaryColor = Color(0xFF2FA4A9);

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFF6F8FA),
      appBar: AppBar(
        backgroundColor: primaryColor,
        elevation: 0,
        title: const Text(
          "Super Admin Dashboard",
          style: TextStyle(fontWeight: FontWeight.w600),
        ),
        automaticallyImplyLeading: false,
        actions: [
          IconButton(
            icon: const Icon(Icons.logout),
            onPressed: () {
              Navigator.pushReplacementNamed(context, '/login');
            },
          ),
        ],
      ),
      body: Padding(
        padding: const EdgeInsets.all(20),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // =========================
            // HEADER
            // =========================
            const Text(
              "Welcome, Super Admin 👑",
              style: TextStyle(
                fontSize: 20,
                fontWeight: FontWeight.bold,
              ),
            ),
            const SizedBox(height: 6),
            const Text(
              "Full access to system management",
              style: TextStyle(color: Colors.grey),
            ),

            const SizedBox(height: 24),

            // =========================
            // GRID MENU
            // =========================
            Expanded(
              child: GridView.count(
                crossAxisCount: 2,
                crossAxisSpacing: 16,
                mainAxisSpacing: 16,
                childAspectRatio: 1.05,
                children: [
                  _menuCard(
                    icon: Icons.supervisor_account,
                    title: "Manage Admin",
                    onTap: () {
                    Navigator.push(context,
                     MaterialPageRoute(builder: (context) => const AdminListPage()));
                    },
                  ),
                  _menuCard(
                    icon: Icons.people,
                    title: "Manage User",
                    onTap: () {
                      Navigator.push(context,
                       MaterialPageRoute(builder: (context) => const UserListPage()));
                    },
                  ),
                  _menuCard(
                    icon: Icons.settings,
                    title: "System Settings",
                    onTap: () {
                      Navigator.push(context,
                       MaterialPageRoute(builder: (context) => const SystemSettingPage()));
                    },
                  ),
                  _menuCard(
                    icon: Icons.analytics,
                    title: "Global Reports",
                    onTap: () {
                      // Navigator.push(context,
                      //  MaterialPageRoute(builder: (context) => const GlobalReportsPage()));
                    },
                  ),
                  _menuCard(
                    icon: Icons.security,
                    title: "Access Control",
                    onTap: () {
                      Navigator.push(context,
                       MaterialPageRoute(builder: (context) => const RoleManagementPage()));
                    },
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }

  // =========================
  // MENU CARD
  // =========================
  Widget _menuCard({
    required IconData icon,
    required String title,
    required VoidCallback onTap,
  }) {
    return InkWell(
      onTap: onTap,
      borderRadius: BorderRadius.circular(18),
      child: Container(
        padding: const EdgeInsets.all(18),
        decoration: BoxDecoration(
          color: Colors.white,
          borderRadius: BorderRadius.circular(18),
          boxShadow: [
            BoxShadow(
              color: Colors.black.withOpacity(0.06),
              blurRadius: 10,
              offset: const Offset(0, 6),
            ),
          ],
        ),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Container(
              height: 56,
              width: 56,
              decoration: BoxDecoration(
                color: primaryColor.withOpacity(0.15),
                borderRadius: BorderRadius.circular(16),
              ),
              child: Icon(icon, color: primaryColor, size: 30),
            ),
            const SizedBox(height: 14),
            Text(
              title,
              textAlign: TextAlign.center,
              style: const TextStyle(
                fontSize: 14,
                fontWeight: FontWeight.w600,
              ),
            ),
          ],
        ),
      ),
    );
  }
}
