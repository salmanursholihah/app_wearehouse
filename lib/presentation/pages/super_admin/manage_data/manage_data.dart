import 'package:flutter/material.dart';

import 'category/data_category.dart';
import 'manage_inventory/data_inventory.dart';
import 'manage_product/data_product.dart';

class ManageDataPage extends StatelessWidget {
  const ManageDataPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text("Manage Master Data"),
      ),

      body: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          children: [

            _menuCard(
              context,
              title: "Category",
              icon: Icons.category,
              page: const CategoryPage(),
            ),

            _menuCard(
              context,
              title: "Inventory",
              icon: Icons.inventory_2,
              page: const InventoryPage(),
            ),

            _menuCard(
              context,
              title: "Product",
              icon: Icons.shopping_bag,
              page: const ProductPage(),
            ),

          ],
        ),
      ),
    );
  }

  Widget _menuCard(BuildContext context,
      {required String title,
      required IconData icon,
      required Widget page}) {
    return Card(
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(16),
      ),
      child: ListTile(
        leading: Icon(icon, color: Colors.teal),
        title: Text(title),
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
