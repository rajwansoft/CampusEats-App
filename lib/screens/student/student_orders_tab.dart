import 'package:flutter/material.dart';

class StudentOrdersTab extends StatelessWidget {
  const StudentOrdersTab({super.key});

  @override
  Widget build(BuildContext context) {
    return Center(
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Icon(Icons.receipt_long_outlined, size: 64, color: Colors.grey),
          const SizedBox(height: 16),
          const Text(
            "No orders yet",
            style: TextStyle(fontSize: 24, fontWeight: FontWeight.bold),
          ),
          const SizedBox(height: 8),
          const Text(
            "Your order history will appear here",
            style: TextStyle(color: Colors.grey),
          ),
        ],
      ),
    );
  }
}
