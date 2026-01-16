import 'package:flutter/material.dart';

class UserDetailCenterPage extends StatefulWidget {
  const UserDetailCenterPage({super.key});

  @override
  State<UserDetailCenterPage> createState() => _UserDetailCenterPageState();
}

class _UserDetailCenterPageState extends State<UserDetailCenterPage> {

  final List<Map<String, String>> allUsers = [
    {"name": "Budi", "role": "Staff", "company": "PT Maju", "email": "budi@mail.com"},
    {"name": "Admin A", "role": "Admin", "company": "PT Maju", "email": "admin@mail.com"},
    {"name": "Siti", "role": "Staff", "company": "PT Sejahtera", "email": "siti@mail.com"},
    {"name": "Andi", "role": "Staff", "company": "PT Sejahtera", "email": "andi@mail.com"},
  ];

  String search = "";
  String filterRole = "All";

  @override
  Widget build(BuildContext context) {

    final filtered = allUsers.where((u) {
      final matchSearch =
          u["name"]!.toLowerCase().contains(search.toLowerCase());

      final matchRole =
          filterRole == "All" || u["role"] == filterRole;

      return matchSearch && matchRole;
    }).toList();

    return Scaffold(
      backgroundColor: const Color(0xFFF6F8FA),

      appBar: AppBar(
        title: const Text("User Detail Center"),
        backgroundColor: const Color(0xFF2FA4A9),
      ),

      body: Column(
        children: [

          // ===== SEARCH + FILTER =====
          Padding(
            padding: const EdgeInsets.all(12),
            child: Column(
              children: [

                // Search
                TextField(
                  decoration: InputDecoration(
                    hintText: "Search user...",
                    prefixIcon: const Icon(Icons.search),
                    filled: true,
                    fillColor: Colors.white,
                    border: OutlineInputBorder(
                      borderRadius: BorderRadius.circular(14),
                      borderSide: BorderSide.none,
                    ),
                  ),
                  onChanged: (v) {
                    setState(() => search = v);
                  },
                ),

                const SizedBox(height: 10),

                // Filter Role
                Row(
                  children: [
                    _filterChip("All"),
                    _filterChip("Staff"),
                    _filterChip("Admin"),
                  ],
                )
              ],
            ),
          ),

          // ===== LIST USER =====
          Expanded(
            child: ListView.builder(
              padding: const EdgeInsets.symmetric(horizontal: 12),
              itemCount: filtered.length,
              itemBuilder: (context, i) {
                final u = filtered[i];

                return _userCard(context, u);
              },
            ),
          ),
        ],
      ),
    );
  }

  // ================= COMPONENT =================

  Widget _filterChip(String role) {
    final isActive = filterRole == role;

    return Padding(
      padding: const EdgeInsets.only(right: 8),
      child: ChoiceChip(
        label: Text(role),
        selected: isActive,
        selectedColor: const Color(0xFF2FA4A9),
        labelStyle: TextStyle(
          color: isActive ? Colors.white : Colors.black,
        ),
        onSelected: (_) {
          setState(() => filterRole = role);
        },
      ),
    );
  }

  Widget _userCard(BuildContext context, Map<String, String> u) {

    final isAdmin = u["role"] == "Admin";

    return Card(
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(16),
      ),
      margin: const EdgeInsets.only(bottom: 12),

      child: ListTile(
        contentPadding: const EdgeInsets.all(12),

        leading: CircleAvatar(
          backgroundColor: isAdmin
              ? Colors.orange.withOpacity(0.2)
              : const Color(0xFF2FA4A9).withOpacity(0.2),
          child: Icon(
            isAdmin ? Icons.admin_panel_settings : Icons.person,
            color: isAdmin ? Colors.orange : const Color(0xFF2FA4A9),
          ),
        ),

        title: Text(
          u["name"]!,
          style: const TextStyle(fontWeight: FontWeight.bold),
        ),

        subtitle: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text("${u["role"]} - ${u["company"]}"),
            Text(
              u["email"] ?? "-",
              style: const TextStyle(fontSize: 12),
            ),
          ],
        ),

        trailing: const Icon(Icons.chevron_right),

        onTap: () => _showDetail(context, u),
      ),
    );
  }

  // ================= DIALOG DETAIL =================

  void _showDetail(BuildContext context, Map<String, String> u) {
    showModalBottomSheet(
      context: context,
      shape: const RoundedRectangleBorder(
        borderRadius: BorderRadius.vertical(
          top: Radius.circular(20),
        ),
      ),

      builder: (_) {
        return Padding(
          padding: const EdgeInsets.all(16),

          child: Column(
            mainAxisSize: MainAxisSize.min,
            crossAxisAlignment: CrossAxisAlignment.start,

            children: [

              Center(
                child: Container(
                  width: 60,
                  height: 6,
                  decoration: BoxDecoration(
                    color: Colors.grey.shade300,
                    borderRadius: BorderRadius.circular(10),
                  ),
                ),
              ),

              const SizedBox(height: 16),

              Text(
                u["name"]!,
                style: const TextStyle(
                  fontSize: 18,
                  fontWeight: FontWeight.bold,
                ),
              ),

              const SizedBox(height: 10),

              _infoRow(Icons.badge, "Role", u["role"]!),
              _infoRow(Icons.apartment, "Company", u["company"]!),
              _infoRow(Icons.email, "Email", u["email"] ?? "-"),

              const SizedBox(height: 20),

              Row(
                children: [
                  Expanded(
                    child: OutlinedButton.icon(
                      icon: const Icon(Icons.edit),
                      label: const Text("Edit"),
                      onPressed: () {},
                    ),
                  ),

                  const SizedBox(width: 10),

                  Expanded(
                    child: ElevatedButton.icon(
                      style: ElevatedButton.styleFrom(
                        backgroundColor: Colors.red,
                      ),
                      icon: const Icon(Icons.delete),
                      label: const Text("Delete"),
                      onPressed: () {},
                    ),
                  ),
                ],
              ),

              const SizedBox(height: 10),
            ],
          ),
        );
      },
    );
  }

  Widget _infoRow(IconData icon, String label, String value) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 8),
      child: Row(
        children: [
          Icon(icon, size: 18, color: const Color(0xFF2FA4A9)),
          const SizedBox(width: 8),
          Text("$label : "),
          Text(
            value,
            style: const TextStyle(fontWeight: FontWeight.bold),
          ),
        ],
      ),
    );
  }
}
