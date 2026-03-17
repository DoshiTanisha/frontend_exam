import 'package:flutter/material.dart';
import 'clients_screen.dart';
import 'queue_screen.dart';

class ReceptionistScreen extends StatelessWidget {
  const ReceptionistScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text("Receptionist Panel"),
        backgroundColor: Colors.teal,
      ),
      body: Column(
        children: [
          ListTile(
            title: const Text("Add/View Clients"),
            leading: const Icon(Icons.person_add),
            onTap: () {
              Navigator.push(context,
                  MaterialPageRoute(builder: (_) => const ClientsScreen()));
            },
          ),
          ListTile(
            title: const Text("Manage Queue"),
            leading: const Icon(Icons.access_time),
            onTap: () {
              Navigator.push(context,
                  MaterialPageRoute(builder: (_) => const QueueScreen()));
            },
          ),
        ],
      ),
    );
  }
}