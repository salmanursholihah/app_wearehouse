import 'package:flutter/material.dart';

class RoleManagementPage extends StatefulWidget {
  const RoleManagementPage({super.key});

  @override
  State<RoleManagementPage> createState() => _RoleManagementPageState();
}

class _RoleManagementPageState extends State<RoleManagementPage> {
  static const primaryColor = Color(0xFF2FA4A9);

  List<Map<String, dynamic>> roles = [
    {
      "role": "Staff",
      "scan": true,
      "adjust": false,
      "approve": false,
    },
    {
      "role": "Admin",
      "scan": true,
      "adjust": true,
      "approve": true,
    },
  ];

  // ============== DIALOG EDIT ROLE ==============
  void _showEditDialog(int index) {
    final role = roles[index];

    bool scan = role["scan"];
    bool adjust = role["adjust"];
    bool approve = role["approve"];

    showDialog(
      context: context,
      builder: (context) {
        return StatefulBuilder(
          builder: (context, setDialog) {
            return AlertDialog(
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(18),
              ),
              title: Text("Edit Role - ${role["role"]}"),
              content: Column(
                mainAxisSize: MainAxisSize.min,
                children: [
                  SwitchListTile(
                    value: scan,
                    title: const Text("Scan Product"),
                    onChanged: (v) => setDialog(() => scan = v),
                  ),
                  SwitchListTile(
                    value: adjust,
                    title: const Text("Adjust Stock"),
                    onChanged: (v) => setDialog(() => adjust = v),
                  ),
                  SwitchListTile(
                    value: approve,
                    title: const Text("Approve Transaction"),
                    onChanged: (v) => setDialog(() => approve = v),
                  ),
                ],
              ),
              actions: [
                TextButton(
                  onPressed: () => Navigator.pop(context),
                  child: const Text("Cancel"),
                ),
                ElevatedButton(
                  style: ElevatedButton.styleFrom(
                    backgroundColor: primaryColor,
                  ),
                  onPressed: () {
                    setState(() {
                      roles[index]["scan"] = scan;
                      roles[index]["adjust"] = adjust;
                      roles[index]["approve"] = approve;
                    });

                    Navigator.pop(context);

                    ScaffoldMessenger.of(context).showSnackBar(
                      const SnackBar(
                        content: Text("Permission updated"),
                      ),
                    );
                  },
                  child: const Text("Save"),
                ),
              ],
            );
          },
        );
      },
    );
  }

  // ============== ADD ROLE DUMMY ==============
  void _addRole() {
    setState(() {
      roles.add({
        "role": "New Role",
        "scan": false,
        "adjust": false,
        "approve": false,
      });
    });
  }

  // ============== CARD ROLE ==============
  Widget _roleCard(int index) {
    final r = roles[index];

    return Container(
      margin: const EdgeInsets.only(bottom: 12),
      padding: const EdgeInsets.all(14),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(16),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withOpacity(0.05),
            blurRadius: 8,
            offset: const Offset(0, 4),
          ),
        ],
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          // ===== HEADER =====
          Row(
            children: [
              CircleAvatar(
                backgroundColor: primaryColor.withOpacity(0.15),
                child: const Icon(Icons.security, color: primaryColor),
              ),
              const SizedBox(width: 12),
              Expanded(
                child: Text(
                  r["role"],
                  style: const TextStyle(
                    fontSize: 16,
                    fontWeight: FontWeight.bold,
                  ),
                ),
              ),
              IconButton(
                onPressed: () => _showEditDialog(index),
                icon: const Icon(Icons.edit, color: primaryColor),
              ),
            ],
          ),

          const Divider(height: 20),

          // ===== PERMISSION DETAIL =====
          _permissionRow(
            "Scan Product",
            r["scan"],
            Icons.qr_code_scanner,
          ),
          _permissionRow(
            "Adjust Stock",
            r["adjust"],
            Icons.edit,
          ),
          _permissionRow(
            "Approve Transaction",
            r["approve"],
            Icons.check_circle,
          ),
        ],
      ),
    );
  }

  Widget _permissionRow(String title, bool active, IconData icon) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 8),
      child: Row(
        children: [
          Icon(icon,
              size: 20, color: active ? primaryColor : Colors.grey),
          const SizedBox(width: 8),
          Expanded(child: Text(title)),
          Container(
            padding: const EdgeInsets.symmetric(
              horizontal: 8,
              vertical: 4,
            ),
            decoration: BoxDecoration(
              color: active
                  ? Colors.green.withOpacity(0.1)
                  : Colors.red.withOpacity(0.1),
              borderRadius: BorderRadius.circular(8),
            ),
            child: Text(
              active ? "Allowed" : "Denied",
              style: TextStyle(
                fontSize: 12,
                color: active ? Colors.green : Colors.red,
              ),
            ),
          ),
        ],
      ),
    );
  }

  // ============== UI ==============
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.grey.shade100,

      appBar: AppBar(
        title: const Text("Role & Permission"),
        backgroundColor: primaryColor,
      ),

      floatingActionButton: FloatingActionButton(
        backgroundColor: primaryColor,
        onPressed: _addRole,
        child: const Icon(Icons.add),
      ),

      body: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            const Text(
              "Manage Role Access",
              style: TextStyle(
                fontSize: 16,
                fontWeight: FontWeight.bold,
              ),
            ),

            const SizedBox(height: 12),

            Expanded(
              child: ListView.builder(
                itemCount: roles.length,
                itemBuilder: (context, i) => _roleCard(i),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
