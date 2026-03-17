import 'package:flutter/material.dart';

class ClientDetailScreen extends StatelessWidget {
  final Map<String, dynamic> item;

  const ClientDetailScreen({required this.item});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text("Client Details"),
        backgroundColor: Colors.teal,
      ),
      body: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              "Name: ${item["name"]}",
              style: const TextStyle(fontSize: 20),
            ),
            const SizedBox(height: 10),

            Text(
              "Phone: ${item["phone"]}",
              style: const TextStyle(fontSize: 20),
            ),
            const SizedBox(height: 10),

            Text(
              "Problem: ${item["issue"]}",
              style: const TextStyle(fontSize: 20),
            ),
          ],
        ),
      ),
    );
  }
}