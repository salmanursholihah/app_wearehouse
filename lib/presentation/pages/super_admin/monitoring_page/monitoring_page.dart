import 'package:flutter/material.dart';

class MonitoringPage extends StatefulWidget {
  const MonitoringPage({super.key});

  @override
  State<MonitoringPage> createState() => _MonitoringPageState();
}

class _MonitoringPageState extends State<MonitoringPage> {

  static const primaryColor = Color(0xFF2FA4A9);

  String filter = "Today";

  Future<void> _refresh() async {
    await Future.delayed(const Duration(seconds: 1));
    setState(() {});
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text("Monitoring"),
        backgroundColor: primaryColor,
        actions: [
          PopupMenuButton(
            onSelected: (v) => setState(() => filter = v),
            itemBuilder: (_) => const [
              PopupMenuItem(value: "Today", child: Text("Today")),
              PopupMenuItem(value: "Week", child: Text("This Week")),
              PopupMenuItem(value: "Month", child: Text("This Month")),
            ],
          )
        ],
      ),

      body: RefreshIndicator(
        onRefresh: _refresh,

        child: SingleChildScrollView(
          physics: const AlwaysScrollableScrollPhysics(),
          padding: const EdgeInsets.all(16),

          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [

              _sectionTitle("Overview • $filter"),
              const SizedBox(height: 10),

              _summaryGrid(),

              const SizedBox(height: 22),

              _sectionTitle("Low Stock Alert"),
              const SizedBox(height: 10),

              _lowStockList(),

              const SizedBox(height: 22),

              _sectionTitle("Recent Activity"),
              const SizedBox(height: 10),

              _activityList(),

              const SizedBox(height: 22),

              _sectionTitle("Job Status"),
              const SizedBox(height: 10),

              _jobStatusList(),
            ],
          ),
        ),
      ),
    );
  }

  // ================= SUMMARY =================
  Widget _summaryGrid() {
    return GridView.count(
      shrinkWrap: true,
      physics: const NeverScrollableScrollPhysics(),
      crossAxisCount: 2,
      crossAxisSpacing: 12,
      mainAxisSpacing: 12,
      childAspectRatio: 1.25,
      children: const [
        _SummaryCard(
          title: "Total Stock",
          value: "580",
          icon: Icons.inventory_2,
        ),
        _SummaryCard(
          title: "Low Stock",
          value: "8",
          icon: Icons.warning,
          isAlert: true,
        ),
        _SummaryCard(
          title: "Outbound",
          value: "14",
          icon: Icons.upload,
        ),
        _SummaryCard(
          title: "Active Job",
          value: "5",
          icon: Icons.build,
        ),
      ],
    );
  }

  // ================= LOW STOCK =================
  Widget _lowStockList() {

    final data = [
      {"name": "Air Filter AF-128", "stock": 3, "min": 10},
      {"name": "Kabel NYM 2x1.5", "stock": 5, "min": 15},
      {"name": "Oli Mesin 1L", "stock": 2, "min": 8},
    ];

    return Column(
      children: data.map((item) {

        int need =
            (item["min"] as int) -
            (item["stock"] as int);

        return Card(
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(14),
          ),

          child: ListTile(
            leading: const CircleAvatar(
              backgroundColor: Colors.orange,
              child: Icon(Icons.inventory,
                  color: Colors.white),
            ),

            title: Text(item["name"].toString()),

            subtitle: Column(
              crossAxisAlignment:
                  CrossAxisAlignment.start,
              children: [
                Text("Stock: ${item["stock"]}"),
                Text("Rekomendasi tambah: $need pcs"),
              ],
            ),

            trailing: ElevatedButton.icon(
              onPressed: () => _dialogRestock(
                  item["name"].toString()),

              style: ElevatedButton.styleFrom(
                backgroundColor: Colors.orange,
              ),

              icon: const Icon(Icons.add),
              label: const Text("Restock"),
            ),
          ),
        );
      }).toList(),
    );
  }

  void _dialogRestock(String name) {
    showDialog(
      context: context,
      builder: (_) => AlertDialog(
        title: const Text("Restock"),
        content: Text("Buat permintaan restock untuk $name?"),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(context),
            child: const Text("Batal"),
          ),
          ElevatedButton(
            onPressed: () {
              Navigator.pop(context);
              _snack("Request restock dikirim");
            },
            child: const Text("Kirim"),
          )
        ],
      ),
    );
  }

  // ================= ACTIVITY =================
  Widget _activityList() {

    final logs = [
      {
        "text": "Andi → Ambil Air Filter (2 pcs)",
        "time": "10:32"
      },
      {
        "text": "Budi → Outbound ke Distributor",
        "time": "09:10"
      },
      {
        "text": "Admin → Adjust +10 Kabel",
        "time": "08:55"
      },
    ];

    return Column(
      children: logs.map((e) {

        return Card(
          child: ListTile(
            leading: const Icon(Icons.history),
            title: Text(e["text"].toString()),
            subtitle: Text(e["time"].toString()),
            onTap: () => _detailActivity(e["text"]!),
          ),
        );
      }).toList(),
    );
  }

  void _detailActivity(String text) {
    showDialog(
      context: context,
      builder: (_) => AlertDialog(
        title: const Text("Detail Aktivitas"),
        content: Text(text),
      ),
    );
  }

  // ================= JOB STATUS =================
  Widget _jobStatusList() {

    final jobs = [
      {"job": "Service AC", "progress": 1.0},
      {"job": "Perbaikan Panel", "progress": 0.4},
      {"job": "Instalasi Kabel", "progress": 0.8},
    ];

    return Column(
      children: jobs.map((e) {

        double p = e["progress"] as double;

        return Card(
          child: ListTile(
            leading: const Icon(Icons.work),

            title: Text(e["job"].toString()),

            subtitle: Column(
              crossAxisAlignment:
                  CrossAxisAlignment.start,
              children: [
                const SizedBox(height: 6),

                LinearProgressIndicator(
                  value: p,
                  color: p == 1
                      ? Colors.green
                      : primaryColor,
                ),

                const SizedBox(height: 4),

                Text("${(p * 100).toInt()}%"),
              ],
            ),

            trailing: Chip(
              label: Text(
                p == 1 ? "Selesai" : "On Progress",
              ),
              backgroundColor: p == 1
                  ? Colors.green.shade100
                  : Colors.blue.shade100,
            ),
          ),
        );
      }).toList(),
    );
  }

  Widget _sectionTitle(String title) {
    return Text(
      title,
      style: const TextStyle(
        fontSize: 16,
        fontWeight: FontWeight.bold,
      ),
    );
  }

  void _snack(String msg) {
    ScaffoldMessenger.of(context)
        .showSnackBar(
      SnackBar(content: Text(msg)),
    );
  }
}

////////////////////////////////////////////////////////////////////////////////
/// COMPONENT
////////////////////////////////////////////////////////////////////////////////

class _SummaryCard extends StatelessWidget {
  final String title;
  final String value;
  final IconData icon;
  final bool isAlert;

  const _SummaryCard({
    required this.title,
    required this.value,
    required this.icon,
    this.isAlert = false,
  });

  @override
  Widget build(BuildContext context) {

    final color =
        isAlert ? Colors.red : const Color(0xFF2FA4A9);

    return AnimatedContainer(
      duration: const Duration(milliseconds: 300),

      padding: const EdgeInsets.all(14),

      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(16),

        boxShadow: [
          BoxShadow(
            color: Colors.black.withOpacity(0.05),
            blurRadius: 8,
          ),
        ],
      ),

      child: Column(
        crossAxisAlignment:
            CrossAxisAlignment.start,

        children: [
          CircleAvatar(
            backgroundColor:
                color.withOpacity(0.15),
            child:
                Icon(icon, color: color),
          ),

          const Spacer(),

          Text(title),

          Text(
            value,
            style: const TextStyle(
              fontSize: 18,
              fontWeight: FontWeight.bold,
            ),
          ),
        ],
      ),
    );
  }
}
