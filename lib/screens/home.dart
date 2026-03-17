import 'package:flutter/material.dart';
import 'clients_screen.dart';
import 'queue_screen.dart';
import 'admin_screen.dart';
import 'doctor_screen.dart';
import 'receptionist_screen.dart';

class HomeScreen extends StatelessWidget {
  const HomeScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.grey.shade100,
      appBar: AppBar(
        title: const Text("Clinic Dashboard"),
        centerTitle: true,
        backgroundColor: Colors.teal,
      ),
      body: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            const Text(
              "Clinic Queue System",
              style: TextStyle(fontSize: 22, fontWeight: FontWeight.bold),
            ),
            const SizedBox(height: 8),
            const Text(
              "Manage patients easily",
              style: TextStyle(color: Colors.grey),
            ),

            const SizedBox(height: 20),

            // Clients
            DashboardCard(
              title: "Clients",
              icon: Icons.people,
              color: Colors.teal,
              onTap: (){
                Navigator.push(
                  context,
                  MaterialPageRoute(builder: (_) => ClientsScreen()),
                );
              },
            ),

            // Queue
            DashboardCard(
              title: "Queue",
              icon: Icons.access_time,
              color: Colors.orange,
              onTap: (){
                Navigator.push(
                  context,
                  MaterialPageRoute(builder: (_) => QueueScreen()),
                );
              },
            ),

            // Admin
            DashboardCard(
              title: "Admin",
              icon: Icons.admin_panel_settings,
              color: Colors.blue,
              onTap: (){
                Navigator.push(
                  context,
                  MaterialPageRoute(builder: (_) => const AdminScreen()),
                );
              },
            ),

// Doctor
            DashboardCard(
              title: "Doctor",
              icon: Icons.local_hospital,
              color: Colors.red,
              onTap: (){
                Navigator.push(
                  context,
                  MaterialPageRoute(builder: (_) => const DoctorScreen()),
                );
              },
            ),

// Receptionist
            DashboardCard(
              title: "Receptionist",
              icon: Icons.support_agent,
              color: Colors.green,
              onTap: (){
                Navigator.push(
                  context,
                  MaterialPageRoute(builder: (_) => const ReceptionistScreen()),
                );
              },
            ),
          ],
        ),
      ),
    );
  }
}



class DashboardCard extends StatelessWidget {
  final String title;
  final IconData icon;
  final Color color;
  final VoidCallback onTap;

  const DashboardCard({
    super.key,
    required this.title,
    required this.icon,
    required this.color,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onTap,
      child: Card(
        margin: const EdgeInsets.only(bottom: 16),
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(16),
        ),
        elevation: 4,
        child: Padding(
          padding: const EdgeInsets.all(20),
          child: Row(
            children: [
              CircleAvatar(
                radius: 28,
                backgroundColor: color.withOpacity(0.15),
                child: Icon(icon, color: color, size: 30),
              ),
              const SizedBox(width: 16),
              Text(
                title,
                style: const TextStyle(
                  fontSize: 18,
                  fontWeight: FontWeight.w600,
                ),
              ),
              const Spacer(),
              const Icon(Icons.arrow_forward_ios, size: 16),
            ],
          ),
        ),
      ),
    );
  }
}