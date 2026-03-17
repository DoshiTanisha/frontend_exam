import 'package:flutter/material.dart';

class ClientsScreen extends StatefulWidget {
  const ClientsScreen({super.key});

  @override
  State<ClientsScreen> createState() => _ClientsScreenState();
}

class _ClientsScreenState extends State<ClientsScreen> {
  List<Map<String, dynamic>> clients = [];


  void addClient() {
    TextEditingController name = TextEditingController();
    TextEditingController phone = TextEditingController();
    TextEditingController issue = TextEditingController();

    showDialog(
      context: context,
      builder: (_) => AlertDialog(
        title: const Text("Add Client"),
        content: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            TextField(controller: name, decoration: const InputDecoration(labelText: "Name")),
            TextField(controller: phone, decoration: const InputDecoration(labelText: "Phone")),
            TextField(controller: issue, decoration: const InputDecoration(labelText: "Issue")),
          ],
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(context),
            child: const Text("Cancel"),
          ),
          ElevatedButton(
            onPressed: () {
              if (name.text.isEmpty || phone.text.isEmpty || issue.text.isEmpty) return;

              setState(() {
                clients.add({
                  "name": name.text,
                  "phone": phone.text,
                  "issue": issue.text,
                });
              });

              Navigator.pop(context);
            },
            child: const Text("Add"),
          ),
        ],
      ),
    );
  }

  void editClient(int index) {
    TextEditingController name =
    TextEditingController(text: clients[index]["name"]);
    TextEditingController phone =
    TextEditingController(text: clients[index]["phone"]);
    TextEditingController issue =
    TextEditingController(text: clients[index]["issue"]);

    showDialog(
      context: context,
      builder: (_) => AlertDialog(
        title: const Text("Edit Client"),
        content: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            TextField(controller: name, decoration: const InputDecoration(labelText: "Name")),
            TextField(controller: phone, decoration: const InputDecoration(labelText: "Phone")),
            TextField(controller: issue, decoration: const InputDecoration(labelText: "Issue")),
          ],
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(context),
            child: const Text("Cancel"),
          ),
          ElevatedButton(
            onPressed: () {
              setState(() {
                clients[index] = {
                  "name": name.text,
                  "phone": phone.text,
                  "issue": issue.text,
                };
              });

              Navigator.pop(context);
            },
            child: const Text("Update"),
          ),
        ],
      ),
    );
  }


  void deleteClient(int index) {
    setState(() {
      clients.removeAt(index);
    });
  }


  void viewClient(Map<String, dynamic> client) {
    showDialog(
      context: context,
      builder: (_) => AlertDialog(
        title: const Text("Client Details"),
        content: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            Text("Name: ${client["name"]}"),
            Text("Phone: ${client["phone"]}"),
            Text("Issue: ${client["issue"]}"),
          ],
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(context),
            child: const Text("Close"),
          )
        ],
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text("Clients"),
        backgroundColor: Colors.teal,
      ),

      body: clients.isEmpty
          ? const Center(child: Text("No clients added"))
          : ListView.builder(
        itemCount: clients.length,
        itemBuilder: (context, index) {
          final client = clients[index];

          return Card(
            margin: const EdgeInsets.all(10),
            child: ListTile(
              title: Text(client["name"]),
              subtitle: Text(client["phone"]),
              onTap: () => viewClient(client),

              trailing: Row(
                mainAxisSize: MainAxisSize.min,
                children: [
                  IconButton(
                    icon: const Icon(Icons.edit, color: Colors.teal),
                    onPressed: () => editClient(index),
                  ),
                  IconButton(
                    icon: const Icon(Icons.delete, color: Colors.red),
                    onPressed: () => deleteClient(index),
                  ),
                ],
              ),
            ),
          );
        },
      ),

      floatingActionButton: FloatingActionButton(
        backgroundColor: Colors.teal,
        onPressed: addClient,
        child: const Icon(Icons.add),
      ),
    );
  }
}