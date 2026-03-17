import 'package:flutter/material.dart';

class EditClientScreen extends StatelessWidget {
  final Map<String, dynamic> client;

  EditClientScreen({required this.client});

  @override
  Widget build(BuildContext context) {
    final TextEditingController name =
    TextEditingController(text: client["name"]);
    final TextEditingController phone =
    TextEditingController(text: client["phone"]);
    final TextEditingController issue =
    TextEditingController(text: client["issue"]);

    return Scaffold(
      backgroundColor: Colors.grey[100],
      appBar: AppBar(
        title: const Text("Edit Client"),
        centerTitle: true,
        backgroundColor: Colors.teal,
        elevation: 0,
      ),
      body: SingleChildScrollView(
        child: Padding(
          padding: const EdgeInsets.all(24),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              const SizedBox(height: 20),
              const Text(
                "Update Client Details",
                textAlign: TextAlign.center,
                style: TextStyle(
                  fontSize: 22,
                  fontWeight: FontWeight.bold,
                  color: Colors.teal,
                ),
              ),
              const SizedBox(height: 30),

              // Name Field
              TextField(
                controller: name,
                decoration: InputDecoration(
                  labelText: "Client Name",
                  hintText: "Enter full name",
                  prefixIcon: const Icon(Icons.person),
                  filled: true,
                  fillColor: Colors.white,
                  border: OutlineInputBorder(
                    borderRadius: BorderRadius.circular(12),
                    borderSide: BorderSide.none,
                  ),
                ),
              ),
              const SizedBox(height: 20),

              // Phone Field
              TextField(
                controller: phone,
                keyboardType: TextInputType.phone,
                decoration: InputDecoration(
                  labelText: "Phone Number",
                  hintText: "Enter phone number",
                  prefixIcon: const Icon(Icons.phone),
                  filled: true,
                  fillColor: Colors.white,
                  border: OutlineInputBorder(
                    borderRadius: BorderRadius.circular(12),
                    borderSide: BorderSide.none,
                  ),
                ),
              ),
              const SizedBox(height: 20),

              // Issue Field
              TextField(
                controller: issue,
                decoration: InputDecoration(
                  labelText: "Problem / Reason",
                  hintText: "Enter symptoms",
                  prefixIcon: const Icon(Icons.local_hospital),
                  filled: true,
                  fillColor: Colors.white,
                  border: OutlineInputBorder(
                    borderRadius: BorderRadius.circular(12),
                    borderSide: BorderSide.none,
                  ),
                ),
              ),
              const SizedBox(height: 30),

              // Update Button
              SizedBox(
                height: 50,
                child: ElevatedButton(
                  onPressed: () {
                    if (name.text.isEmpty ||
                        phone.text.isEmpty ||
                        issue.text.isEmpty) {
                      ScaffoldMessenger.of(context).showSnackBar(
                        const SnackBar(
                            content: Text("Please fill all fields")),
                      );
                      return;
                    }

                    Navigator.pop(context, {
                      "name": name.text,
                      "phone": phone.text,
                      "issue": issue.text,
                    });
                  },
                  style: ElevatedButton.styleFrom(
                    backgroundColor: Colors.teal,
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(12),
                    ),
                  ),
                  child: const Text(
                    "Update Client",
                    style: TextStyle(
                        fontSize: 18, fontWeight: FontWeight.bold),
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}