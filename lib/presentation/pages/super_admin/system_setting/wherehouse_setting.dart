import 'package:flutter/material.dart';

class WherehouseSetting extends StatelessWidget {
  const WherehouseSetting({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text("Pengaturan Gudang"),
        backgroundColor: Colors.blue.shade700,
      ),

      body: SingleChildScrollView(
        padding: const EdgeInsets.all(12),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [

            // =====================================
            // INFORMASI UTAMA GUDANG
            // =====================================
            const Text(
              "Informasi Gudang",
              style: TextStyle(
                fontSize: 16,
                fontWeight: FontWeight.bold,
              ),
            ),

            const SizedBox(height: 8),

            Card(
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(12),
              ),
              child: const Column(
                children: [

                  ListTile(
                    leading: Icon(Icons.warehouse, color: Colors.blue),
                    title: Text("Nama Gudang"),
                    subtitle: Text("Gudang Pusat Jakarta"),
                  ),

                  Divider(),

                  ListTile(
                    leading: Icon(Icons.location_on, color: Colors.red),
                    title: Text("Alamat"),
                    subtitle: Text(
                      "Jl. Industri No. 12, Jakarta Utara",
                    ),
                  ),

                  Divider(),

                  ListTile(
                    leading: Icon(Icons.phone, color: Colors.green),
                    title: Text("Kontak"),
                    subtitle: Text("0812-9000-1234"),
                  ),
                ],
              ),
            ),

            const SizedBox(height: 16),

            // =====================================
            // KAPASITAS GUDANG
            // =====================================
            const Text(
              "Kapasitas",
              style: TextStyle(
                fontSize: 16,
                fontWeight: FontWeight.bold,
              ),
            ),

            const SizedBox(height: 8),

            Row(
              children: [
                Expanded(
                  child: _buildCapacityCard(
                    title: "Total Rak",
                    value: "24",
                    icon: Icons.grid_view,
                    color: Colors.orange,
                  ),
                ),
                Expanded(
                  child: _buildCapacityCard(
                    title: "Terpakai",
                    value: "18",
                    icon: Icons.inventory,
                    color: Colors.green,
                  ),
                ),
                Expanded(
                  child: _buildCapacityCard(
                    title: "Kosong",
                    value: "6",
                    icon: Icons.inbox,
                    color: Colors.blue,
                  ),
                ),
              ],
            ),

            const SizedBox(height: 16),

            // =====================================
            // PENGATURAN OPERASIONAL
            // =====================================
            const Text(
              "Operasional",
              style: TextStyle(
                fontSize: 16,
                fontWeight: FontWeight.bold,
              ),
            ),

            const SizedBox(height: 8),

            Card(
              child: Column(
                children: [

                  ListTile(
                    leading: const Icon(Icons.access_time, color: Colors.purple),
                    title: const Text("Jam Operasional"),
                    subtitle: const Text("08:00 - 17:00"),
                    trailing: const Icon(Icons.edit, size: 18),
                    onTap: () {
                      ScaffoldMessenger.of(context).showSnackBar(
                        const SnackBar(
                          content: Text("Ubah jam operasional"),
                        ),
                      );
                    },
                  ),

                  const Divider(),

                  SwitchListTile(
                    title: const Text("Terima Barang Otomatis"),
                    subtitle: const Text("Barang masuk langsung approve"),
                    value: true,
                    onChanged: (val) {},
                  ),

                  const Divider(),

                  SwitchListTile(
                    title: const Text("Notifikasi Stok Menipis"),
                    subtitle: const Text("Peringatan jika stok < batas"),
                    value: true,
                    onChanged: (val) {},
                  ),
                ],
              ),
            ),

            const SizedBox(height: 16),

            // =====================================
            // MENU MANAJEMEN
            // =====================================
            const Text(
              "Manajemen",
              style: TextStyle(
                fontSize: 16,
                fontWeight: FontWeight.bold,
              ),
            ),

            const SizedBox(height: 8),

            Card(
              child: Column(
                children: [

                  ListTile(
                    leading: const Icon(Icons.shelves, color: Colors.blue),
                    title: const Text("Kelola Rak"),
                    trailing: const Icon(Icons.arrow_forward_ios, size: 16),
                    onTap: () {},
                  ),

                  const Divider(),

                  ListTile(
                    leading: const Icon(Icons.category, color: Colors.orange),
                    title: const Text("Kategori Barang"),
                    trailing: const Icon(Icons.arrow_forward_ios, size: 16),
                    onTap: () {},
                  ),

                  const Divider(),

                  ListTile(
                    leading: const Icon(Icons.people, color: Colors.green),
                    title: const Text("Penanggung Jawab"),
                    trailing: const Icon(Icons.arrow_forward_ios, size: 16),
                    onTap: () {},
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }

  // =====================================
  // WIDGET CARD KAPASITAS
  // =====================================
  Widget _buildCapacityCard({
    required String title,
    required String value,
    required IconData icon,
    required Color color,
  }) {
    return Card(
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(10),
      ),
      child: Padding(
        padding: const EdgeInsets.all(12),
        child: Column(
          children: [

            Icon(icon, color: color),

            const SizedBox(height: 6),

            Text(
              value,
              style: const TextStyle(
                fontSize: 18,
                fontWeight: FontWeight.bold,
              ),
            ),

            Text(
              title,
              style: const TextStyle(fontSize: 12),
            ),
          ],
        ),
      ),
    );
  }
}
