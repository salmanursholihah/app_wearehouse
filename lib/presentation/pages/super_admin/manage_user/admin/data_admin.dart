import 'package:flutter/material.dart';

class AdminListPage extends StatefulWidget {
  const AdminListPage({super.key});

  @override
  State<AdminListPage> createState() => _AdminListPageState();
}

class _AdminListPageState extends State<AdminListPage> {
  static const primaryColor = Color(0xFF2FA4A9);

  final List<Map<String, String>> admins = [
    {
      "name": "Admin A",
      "company": "PT Maju",
      "email": "admina@mail.com",
      "status": "Active"
    },
    {
      "name": "Admin B",
      "company": "PT Sejahtera",
      "email": "adminb@mail.com",
      "status": "Active"
    },
    {
      "name": "Admin C",
      "company": "PT Sukses",
      "email": "adminc@mail.com",
      "status": "Nonaktif"
    },
  ];

  String keyword = "";

  @override
  Widget build(BuildContext context) {
    final data = admins
        .where((e) =>
            e["name"]!.toLowerCase().contains(keyword.toLowerCase()) ||
            e["company"]!.toLowerCase().contains(keyword.toLowerCase()))
        .toList();

    return Scaffold(
      appBar: AppBar(
        title: const Text("User Admin"),
        backgroundColor: primaryColor,
      ),

      floatingActionButton: FloatingActionButton(
        backgroundColor: primaryColor,
        onPressed: _dialogAddAdmin,
        child: const Icon(Icons.add),
      ),

      body: Column(
        children: [
          _searchBar(),

          Expanded(
            child: ListView.builder(
              padding: const EdgeInsets.all(12),
              itemCount: data.length,
              itemBuilder: (context, i) {
                final a = data[i];
                return _adminCard(a);
              },
            ),
          )
        ],
      ),
    );
  }

  // ================= SEARCH =================
  Widget _searchBar() {
    return Padding(
      padding: const EdgeInsets.all(12),
      child: TextField(
        onChanged: (v) => setState(() => keyword = v),
        decoration: InputDecoration(
          hintText: "Cari admin / company",
          prefixIcon: const Icon(Icons.search),
          filled: true,
          fillColor: Colors.white,
          border: OutlineInputBorder(
            borderRadius: BorderRadius.circular(16),
            borderSide: BorderSide.none,
          ),
        ),
      ),
    );
  }

  // ================= CARD ADMIN =================
  Widget _adminCard(Map<String, String> a) {
    final isActive = a["status"] == "Active";

    return Card(
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(16),
      ),
      elevation: 2,
      margin: const EdgeInsets.only(bottom: 12),
      child: ListTile(
        contentPadding: const EdgeInsets.all(12),

        leading: CircleAvatar(
          backgroundColor:
              isActive ? primaryColor.withOpacity(0.2) : Colors.red.shade100,
          child: Icon(
            Icons.admin_panel_settings,
            color: isActive ? primaryColor : Colors.red,
          ),
        ),

        title: Text(
          a["name"]!,
          style: const TextStyle(fontWeight: FontWeight.bold),
        ),

        subtitle: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(a["company"]!),
            Text(
              a["email"]!,
              style: const TextStyle(fontSize: 12),
            ),
          ],
        ),

        trailing: Row(
          mainAxisSize: MainAxisSize.min,
          children: [
            Container(
              padding: const EdgeInsets.symmetric(
                horizontal: 10,
                vertical: 4,
              ),
              decoration: BoxDecoration(
                color: isActive ? Colors.green.shade50 : Colors.red.shade50,
                borderRadius: BorderRadius.circular(10),
              ),
              child: Text(
                a["status"]!,
                style: TextStyle(
                  fontSize: 12,
                  color: isActive ? Colors.green : Colors.red,
                ),
              ),
            ),

            PopupMenuButton<int>(
              onSelected: (v) => _actionMenu(v, a),
              itemBuilder: (_) => const [
                PopupMenuItem(
                  value: 1,
                  child: Text("Detail"),
                ),
                PopupMenuItem(
                  value: 2,
                  child: Text("Reset Password"),
                ),
                PopupMenuItem(
                  value: 3,
                  child: Text("Aktif / Nonaktif"),
                ),
                PopupMenuItem(
                  value: 4,
                  child: Text("Hapus"),
                ),
              ],
            )
          ],
        ),

        onTap: () => _openDetail(a),
      ),
    );
  }

  // ================= ACTION =================
  void _actionMenu(int v, Map<String, String> a) {
    switch (v) {
      case 1:
        _openDetail(a);
        break;

      case 2:
        _snack("Password ${a["name"]} berhasil direset");
        break;

      case 3:
        setState(() {
          a["status"] =
              a["status"] == "Active" ? "Nonaktif" : "Active";
        });
        break;

      case 4:
        setState(() {
          admins.remove(a);
        });
        _snack("Admin dihapus");
        break;
    }
  }

  // ================= DETAIL DUMMY =================
  void _openDetail(Map<String, String> a) {
    showDialog(
      context: context,
      builder: (_) => AlertDialog(
        title: const Text("Detail Admin"),
        content: Column(
          mainAxisSize: MainAxisSize.min,
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text("Nama : ${a["name"]}"),
            Text("Company : ${a["company"]}"),
            Text("Email : ${a["email"]}"),
            Text("Status : ${a["status"]}"),
          ],
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(context),
            child: const Text("Tutup"),
          )
        ],
      ),
    );
  }

  // ================= ADD ADMIN (DUMMY) =================
  void _dialogAddAdmin() {
    ScaffoldMessenger.of(context).showSnackBar(
      const SnackBar(content: Text("Fitur tambah admin (dummy)")),
    );
  }

  void _snack(String msg) {
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(content: Text(msg)),
    );
  }
}
