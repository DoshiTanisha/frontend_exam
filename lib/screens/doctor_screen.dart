import 'package:flutter/material.dart';
import 'queue_screen.dart';

class DoctorScreen extends StatelessWidget {
  const DoctorScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text("Doctor Panel"),
        backgroundColor: Colors.teal,
      ),
      body: Center(
        child: ElevatedButton(
          child: const Text("View Queue"),
          onPressed: () {
            Navigator.push(context,
                MaterialPageRoute(builder: (_) => const QueueScreen()));
          },
        ),
      ),
    );
  }
}