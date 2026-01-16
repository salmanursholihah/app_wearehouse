import 'package:flutter/material.dart';
import '../constants/colors.dart';

class NotifDialog {
  static void show(BuildContext context) {
    showDialog(
      context: context,
      builder: (BuildContext context) {
        return AlertDialog(
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(16.0),
          ),
          title: const Row(
            children: [
              Icon(Icons.construction, color: AppColors.primary),
              SizedBox(width: 8),
              Text("Notifikasi"),
            ],
          ),
          content: const Text("Fitur ini sedang dalam tahap pembangunan."),
          actions: [
            TextButton(
              child: const Text("Tutup", style: TextStyle(color: AppColors.primary)),
              onPressed: () {
                Navigator.of(context).pop();
              },
            ),
          ],
        );
      },
    );
  }
}