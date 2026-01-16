import 'package:flutter/material.dart';

// NANTI HALAMAN DETAIL
import 'package:app_wherehouse/presentation/pages/super_admin/manage_user/user/data_user_biasa.dart';
import 'package:app_wherehouse/presentation/pages/super_admin/manage_user/admin/data_admin.dart';
import 'package:app_wherehouse/presentation/pages/super_admin/manage_user/role/data_role.dart';
import 'package:app_wherehouse/presentation/pages/super_admin/manage_user/detail_center/detail_center.dart';  


class ManageUserPage extends StatelessWidget {
  const ManageUserPage({super.key});

  static const primary = Color(0xFF2FA4A9);

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text("User Management"),
        backgroundColor: primary,
      ),

      body: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          children: [

            _menuCard(
              context,
              icon: Icons.people,
              title: "User Biasa",
              subtitle: "Kelola staff & member",
              page: const UserListPage(),
            ),

            _menuCard(
              context,
              icon: Icons.admin_panel_settings,
              title: "User Admin",
              subtitle: "Admin tiap company",
              page: const AdminListPage(),
            ),

            _menuCard(
              context,
              icon: Icons.security,
              title: "Role & Permission",
              subtitle: "Atur hak akses sistem",
              page: const RoleManagementPage(),
            ),

            _menuCard(
              context,
              icon: Icons.account_box,
              title: "User Detail Center",
              subtitle: "Lihat detail semua user",
              page: const UserDetailCenterPage(),
            ),
          ],
        ),
      ),
    );
  }

  Widget _menuCard(
    BuildContext context, {
    required IconData icon,
    required String title,
    required String subtitle,
    required Widget page,
  }) {
    return Card(
      margin: const EdgeInsets.only(bottom: 12),
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(14),
      ),
      child: ListTile(
        leading: CircleAvatar(
          backgroundColor: primary.withOpacity(0.1),
          child: Icon(icon, color: primary),
        ),
        title: Text(title),
        subtitle: Text(subtitle),
        trailing: const Icon(Icons.arrow_forward_ios, size: 16),
        onTap: () {
          Navigator.push(
            context,
            MaterialPageRoute(builder: (_) => page),
          );
        },
      ),
    );
  }
}
