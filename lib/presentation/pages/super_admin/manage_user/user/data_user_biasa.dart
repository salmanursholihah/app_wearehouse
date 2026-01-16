import 'package:flutter/material.dart';

class UserListPage extends StatefulWidget {
  const UserListPage({super.key});

  @override
  State<UserListPage> createState() => _UserListPageState();
}

class _UserListPageState extends State<UserListPage> {
  static const primaryColor = Color(0xFF2FA4A9);

  final List<Map<String, String>> users = [
    {
      "name": "Budi Santoso",
      "role": "Staff Gudang",
      "status": "Active",
      "email": "budi@mail.com"
    },
    {
      "name": "Siti Aminah",
      "role": "Staff Admin",
      "status": "Active",
      "email": "siti@mail.com"
    },
    {
      "name": "Andi Pratama",
      "role": "Staff Gudang",
      "status": "Nonaktif",
      "email": "andi@mail.com"
    },
  ];

  String search = "";
  String filterStatus = "All";

  @override
  Widget build(BuildContext context) {
    final filtered = users.where((u) {
      final matchSearch =
          u["name"]!.toLowerCase().contains(search.toLowerCase());

      final matchStatus =
          filterStatus == "All" || u["status"] == filterStatus;

      return matchSearch && matchStatus;
    }).toList();

    return Scaffold(
      appBar: AppBar(
        title: const Text("Manajemen User"),
        backgroundColor: primaryColor,
        actions: [
          PopupMenuButton(
            onSelected: (v) {
              setState(() => filterStatus = v);
            },
            itemBuilder: (_) => const [
              PopupMenuItem(value: "All", child: Text("Semua")),
              PopupMenuItem(value: "Active", child: Text("Active")),
              PopupMenuItem(value: "Nonaktif", child: Text("Nonaktif")),
            ],
          )
        ],
      ),

      floatingActionButton: FloatingActionButton(
        backgroundColor: primaryColor,
        onPressed: _dialogAddUser,
        child: const Icon(Icons.person_add),
      ),

      body: Column(
        children: [
          _searchBar(),

          Expanded(
            child: filtered.isEmpty
                ? _emptyState()
                : ListView.builder(
                    padding: const EdgeInsets.all(8),
                    itemCount: filtered.length,
                    itemBuilder: (context, index) {
                      final u = filtered[index];
                      return _userCard(u);
                    },
                  ),
          ),
        ],
      ),
    );
  }

  // ================= UI COMPONENT =================

  Widget _searchBar() {
    return Padding(
      padding: const EdgeInsets.all(12),
      child: TextField(
        onChanged: (v) => setState(() => search = v),
        decoration: InputDecoration(
          hintText: "Cari user...",
          prefixIcon: const Icon(Icons.search),
          filled: true,
          fillColor: Colors.white,
          border: OutlineInputBorder(
            borderRadius: BorderRadius.circular(14),
            borderSide: BorderSide.none,
          ),
        ),
      ),
    );
  }

  Widget _userCard(Map<String, String> u) {
    final isActive = u["status"] == "Active";

    return Card(
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(14),
      ),
      margin: const EdgeInsets.only(bottom: 10),
      child: ListTile(
        leading: CircleAvatar(
          backgroundColor: primaryColor.withOpacity(0.1),
          child: const Icon(Icons.person, color: primaryColor),
        ),

        title: Text(u["name"]!),
        subtitle: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(u["role"]!),
            Text(
              u["email"]!,
              style: const TextStyle(fontSize: 12),
            ),
          ],
        ),

        trailing: Row(
          mainAxisSize: MainAxisSize.min,
          children: [
            _statusBadge(isActive),

            IconButton(
              icon: const Icon(Icons.edit, color: Colors.orange),
              onPressed: () => _dialogEdit(u),
            ),

            IconButton(
              icon: const Icon(Icons.delete, color: Colors.red),
              onPressed: () => _dialogDelete(u),
            ),
          ],
        ),

        onTap: () => _dialogDetail(u),
      ),
    );
  }

  Widget _statusBadge(bool active) {
    return Container(
      padding: const EdgeInsets.symmetric(
        horizontal: 10,
        vertical: 4,
      ),
      decoration: BoxDecoration(
        color: active ? Colors.green.shade50 : Colors.red.shade50,
        borderRadius: BorderRadius.circular(10),
      ),
      child: Text(
        active ? "Active" : "Nonaktif",
        style: TextStyle(
          fontSize: 12,
          color: active ? Colors.green : Colors.red,
        ),
      ),
    );
  }

  Widget _emptyState() {
    return const Center(
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Icon(Icons.people_outline, size: 80, color: Colors.grey),
          SizedBox(height: 10),
          Text("User tidak ditemukan"),
        ],
      ),
    );
  }

  // ================= DIALOG =================

  void _dialogDetail(Map<String, String> u) {
    showDialog(
      context: context,
      builder: (_) => AlertDialog(
        title: const Text("Detail User"),
        content: Column(
          mainAxisSize: MainAxisSize.min,
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text("Nama : ${u["name"]}"),
            Text("Role : ${u["role"]}"),
            Text("Email: ${u["email"]}"),
            Text("Status: ${u["status"]}"),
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

  void _dialogAddUser() {
    ScaffoldMessenger.of(context).showSnackBar(
      const SnackBar(content: Text("Tambah user (dummy action)")),
    );
  }

  void _dialogEdit(Map<String, String> u) {
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(content: Text("Edit ${u["name"]} (dummy)")),
    );
  }

  void _dialogDelete(Map<String, String> u) {
    showDialog(
      context: context,
      builder: (_) => AlertDialog(
        title: const Text("Hapus User"),
        content: Text("Yakin hapus ${u["name"]}?"),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(context),
            child: const Text("Batal"),
          ),
          ElevatedButton(
            style: ElevatedButton.styleFrom(backgroundColor: Colors.red),
            onPressed: () {
              Navigator.pop(context);
              ScaffoldMessenger.of(context).showSnackBar(
                const SnackBar(content: Text("User dihapus (dummy)")),
              );
            },
            child: const Text("Hapus"),
          ),
        ],
      ),
    );
  }
}
