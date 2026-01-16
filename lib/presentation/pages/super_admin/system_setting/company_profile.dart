import 'package:flutter/material.dart';

class CompanyProfile extends StatelessWidget {
  const CompanyProfile({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text("Profil Perusahaan"),
      backgroundColor: const Color.fromRGBO(47, 164, 169, 1),
      ),

      body: SingleChildScrollView(
        child: Column(
          children: [

            // =========================
            // HEADER COMPANY
            // =========================
            Container(
              width: double.infinity,
              padding: const EdgeInsets.all(20),
              decoration: BoxDecoration(
                color: const Color.fromRGBO(47, 164, 169, 1),
                borderRadius: const BorderRadius.only(
                  bottomLeft: Radius.circular(20),
                  bottomRight: Radius.circular(20),
                ),
              ),
              child: Column(
                children: [

                  // LOGO COMPANY
                  const CircleAvatar(
                    radius: 40,
                    backgroundColor: Colors.white,
                    child: Icon(
                      Icons.business,
                      size: 40,
                      color: const Color.fromRGBO(47, 164, 169, 1),
                    ),
                  ),

                  const SizedBox(height: 10),

                  // NAMA COMPANY
                  const Text(
                    "PT Maju Jaya Abadi",
                    style: TextStyle(
                      color: Colors.white,
                      fontSize: 20,
                      fontWeight: FontWeight.bold,
                    ),
                  ),

                  const SizedBox(height: 5),

                  const Text(
                    "Sistem Absensi Terintegrasi",
                    style: TextStyle(
                      color: Colors.white70,
                    ),
                  ),
                ],
              ),
            ),

            const SizedBox(height: 16),

            // =========================
            // INFORMASI COMPANY
            // =========================
            Padding(
              padding: const EdgeInsets.all(12),
              child: Card(
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(12),
                ),
                child: Column(
                  children: const [

                    ListTile(
                      leading: Icon(Icons.email, color: Colors.blue),
                      title: Text("Email"),
                      subtitle: Text("company@gmail.com"),
                    ),

                    Divider(),

                    ListTile(
                      leading: Icon(Icons.phone, color: Colors.green),
                      title: Text("Telepon"),
                      subtitle: Text("0812-3456-7890"),
                    ),

                    Divider(),

                    ListTile(
                      leading: Icon(Icons.location_on, color: Colors.red),
                      title: Text("Alamat"),
                      subtitle: Text(
                        "Jl. Sudirman No. 10, Jakarta Pusat",
                      ),
                    ),
                  ],
                ),
              ),
            ),

            // =========================
            // STATISTIK SINGKAT
            // =========================
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 12),
              child: Row(
                children: [

                  Expanded(
                    child: _buildStatCard(
                      title: "Total Staff",
                      value: "25",
                      icon: Icons.people,
                      color: const Color.fromRGBO(47, 164, 169, 1),
                    ),
                  ),

                  Expanded(
                    child: _buildStatCard(
                      title: "Divisi",
                      value: "5",
                      icon: Icons.apartment,
                      color: Colors.orange,
                    ),
                  ),

                  Expanded(
                    child: _buildStatCard(
                      title: "Aktif",
                      value: "22",
                      icon: Icons.check_circle,
                      color: Colors.green,
                    ),
                  ),
                ],
              ),
            ),

            const SizedBox(height: 10),

          ],
        ),
      ),
    );
  }

  // =========================
  // WIDGET STAT CARD
  // =========================
  Widget _buildStatCard({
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
