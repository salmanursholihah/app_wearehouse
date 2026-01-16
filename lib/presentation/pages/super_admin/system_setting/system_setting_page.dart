import 'package:app_wherehouse/presentation/pages/admin/profile/edit_profile.dart';
import 'package:app_wherehouse/presentation/pages/super_admin/manage_user/role/data_role.dart';
import 'package:app_wherehouse/presentation/pages/super_admin/system_setting/company_profile.dart';
import 'package:app_wherehouse/presentation/pages/super_admin/system_setting/edit_password.dart';
import 'package:app_wherehouse/presentation/pages/super_admin/system_setting/wherehouse_setting.dart';
import 'package:flutter/material.dart';

class SystemSettingPage extends StatefulWidget {
  const SystemSettingPage({super.key});

  @override
  State<SystemSettingPage> createState() => _SystemSettingPageState();
}

class _SystemSettingPageState extends State<SystemSettingPage> {
  bool darkMode = false;
  bool notification = true;
  bool autoBackup = true;

  static const primaryColor = Color(0xFF2FA4A9);

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text("System Setting"),
        backgroundColor: const Color.fromRGBO(47, 164, 169, 1),
      ),

      body: ListView(
        padding: const EdgeInsets.all(16),
        children: [
          _sectionTitle("General"),

          Card(
            shape: RoundedRectangleBorder(
              borderRadius: BorderRadius.circular(14),
            ),
            child: Column(
              children: [
                SwitchListTile(
                  value: darkMode,
                  title: const Text("Dark Mode"),
                  subtitle: const Text("Tampilan aplikasi gelap"),
                  onChanged: (v) {
                    setState(() => darkMode = v);
                  },
                ),

                const Divider(height: 1),

                SwitchListTile(
                  value: notification,
                  title: const Text("Notification"),
                  subtitle: const Text("Notifikasi sistem & stok"),
                  onChanged: (v) {
                    setState(() => notification = v);
                  },
                ),

                const Divider(height: 1),

                SwitchListTile(
                  value: autoBackup,
                  title: const Text("Auto Backup"),
                  subtitle: const Text("Backup data otomatis"),
                  onChanged: (v) {
                    setState(() => autoBackup = v);
                  },
                ),
              ],
            ),
          ),

          const SizedBox(height: 20),

          _sectionTitle("Company Setting"),

          _menuTile(
            icon: Icons.apartment,
            title: "Company Profile",
            subtitle: "Nama, alamat, kontak",
            onTap: () {
              Navigator.push(
                context,
                MaterialPageRoute(
                  builder: (_) => const CompanyProfile(),
                ),
              );
            },
          ),

          _menuTile(
            icon: Icons.warehouse,
            title: "Warehouse Setting",
            subtitle: "Lokasi & gudang aktif",
            onTap: () {
              Navigator.push(
                context,
                MaterialPageRoute(
                  builder: (_) => const WherehouseSetting(),
                ),
              );
            },
          ),

          const SizedBox(height: 20),

          _sectionTitle("Security"),

          _menuTile(
            icon: Icons.lock,
            title: "Change Password",
            subtitle: "Update password akun",
            onTap: () {
              Navigator.push(
                context,
                MaterialPageRoute(
                  builder: (_) => const ChangePasswordPage(),
                ),
              );
            },
          ),
          _menuTile(
            icon: Icons.supervised_user_circle,
            title: "Change profile",
            subtitle: "Update profile akun",
            onTap: () {
              Navigator.push(
                context,
                MaterialPageRoute(
                  builder: (_) => const EditProfilePage(),
                ),
              );
            },
          ),

          _menuTile(
            icon: Icons.admin_panel_settings,
            title: "Role Permission",
            subtitle: "Hak akses user",
            onTap: () {
              Navigator.push(
                context,
                MaterialPageRoute(
                  builder: (_) => const RoleManagementPage(),
                ),
              );
            },
          ),

          const SizedBox(height: 20),

          _sectionTitle("Data Management"),

          _menuTile(
            icon: Icons.cloud_upload,
            title: "Backup Data",
            subtitle: "Backup ke server",
            onTap: _dialogBackup,
          ),

          _menuTile(
            icon: Icons.restore,
            title: "Restore Data",
            subtitle: "Kembalikan data",
            onTap: _dialogRestore,
          ),

          _menuTile(
            icon: Icons.delete_forever,
            title: "Reset System",
            subtitle: "Hapus semua data",
            color: Colors.red,
            onTap: _dialogReset,
          ),

          const SizedBox(height: 30),


           _sectionTitle("Log Out"),

          _menuTile(
            icon: Icons.logout,
            title: "Log Out",
            subtitle: "keluar dari akun ini ",
            onTap: _dialogLogout,
          ),

          const Center(
            child: Text("Version 1.0.0", style: TextStyle(color: Colors.grey)),
          ),
        ],
      ),
    );
  }

  // ================= COMPONENT =================

  Widget _sectionTitle(String title) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 8),
      child: Text(
        title,
        style: const TextStyle(fontSize: 16, fontWeight: FontWeight.bold),
      ),
    );
  }

  Widget _menuTile({
    required IconData icon,
    required String title,
    required String subtitle,
    Color color = primaryColor,
    required VoidCallback onTap,
  }) {
    return Card(
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(14)),
      child: ListTile(
        leading: Icon(icon, color: color),
        title: Text(title),
        subtitle: Text(subtitle),
        trailing: const Icon(Icons.chevron_right),
        onTap: onTap,
      ),
    );
  }

  // ================= DIALOG =================

  void _dialogBackup() {
    showDialog(
      context: context,
      builder: (_) => AlertDialog(
        title: const Text("Backup Data"),
        content: const Text("Backup data sekarang?"),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(context),
            child: const Text("Batal"),
          ),
          ElevatedButton(
            onPressed: () {
              Navigator.pop(context);
              _snack("Backup berhasil");
            },
            child: const Text("Backup"),
          ),
        ],
      ),
    );
  }

  void _dialogRestore() {
    showDialog(
      context: context,
      builder: (_) => AlertDialog(
        title: const Text("Restore Data"),
        content: const Text("Restore data terakhir?"),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(context),
            child: const Text("Batal"),
          ),
          ElevatedButton(
            onPressed: () {
              Navigator.pop(context);
              _snack("Restore berhasil");
            },
            child: const Text("Restore"),
          ),
        ],
      ),
    );
  }

  void _dialogReset() {
    showDialog(
      context: context,
      builder: (_) => AlertDialog(
        title: const Text("Reset System"),
        content: const Text("Semua data akan dihapus permanen! Lanjutkan?"),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(context),
            child: const Text("Batal"),
          ),
          ElevatedButton(
            style: ElevatedButton.styleFrom(backgroundColor: Colors.red),
            onPressed: () {
              Navigator.pop(context);
              _snack("System berhasil direset");
            },
            child: const Text("Reset"),
          ),
        ],
      ),
    );
  }
  void _dialogLogout() {
    showDialog(
      context: context,
      builder: (_) => AlertDialog(
        title: const Text("Log Out"),
        content: const Text("Apakah Anda yakin ingin keluar dari akun ini?"),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(context),
            child: const Text("Batal"),
          ),
          ElevatedButton(
            style: ElevatedButton.styleFrom(backgroundColor: Colors.red),
            onPressed: () {
              Navigator.pop(context);
              _snack("Berhasil keluar dari akun");
            },
            child: const Text("Log Out"),
          ),
        ],
      ),
    );
  }

  void _snack(String msg) {
    ScaffoldMessenger.of(context).showSnackBar(SnackBar(content: Text(msg)));
  }
}
