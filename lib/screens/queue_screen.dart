import 'package:flutter/material.dart';

class QueueScreen extends StatefulWidget {
  const QueueScreen({super.key});

  @override
  State<QueueScreen> createState() => _QueueScreenState();
}

class _QueueScreenState extends State<QueueScreen> {
  List<Map<String, dynamic>> queue = [];
  int token = 1;

  void addToQueue() {
    TextEditingController name = TextEditingController();
    TextEditingController issue = TextEditingController();

    showDialog(
      context: context,
      builder: (_) => AlertDialog(
        title: const Text("Add to Queue"),
        content: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            TextField(
              controller: name,
              decoration: const InputDecoration(labelText: "Client Name"),
            ),
            TextField(
              controller: issue,
              decoration: const InputDecoration(labelText: "Issue"),
            ),
          ],
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(context),
            child: const Text("Cancel"),
          ),
          ElevatedButton(
            onPressed: () {
              if (name.text.isEmpty || issue.text.isEmpty) return;

              setState(() {
                queue.add({
                  "token": token++,
                  "name": name.text,
                  "issue": issue.text,
                  "status": "Waiting",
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

  void markDone(int index) {
    setState(() {
      queue[index]["status"] = "Done";
    });
  }

  // 🗑 Remove from Queue
  void removeFromQueue(int index) {
    setState(() {
      queue.removeAt(index);
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text("Queue"),
        backgroundColor: Colors.teal,
      ),

      body: queue.isEmpty
          ? const Center(child: Text("No clients in queue"))
          : ListView.builder(
        itemCount: queue.length,
        itemBuilder: (context, index) {
          final item = queue[index];

          return Card(
            margin: const EdgeInsets.all(10),
            child: ListTile(
              title: Text("Token ${item["token"]} - ${item["name"]}"),
              subtitle: Text(
                  "Issue: ${item["issue"]} | Status: ${item["status"]}"),

              trailing: Row(
                mainAxisSize: MainAxisSize.min,
                children: [
                  // Done Button
                  IconButton(
                    icon: const Icon(Icons.check,
                        color: Colors.green),
                    onPressed: () => markDone(index),
                  ),

                  // Delete Button
                  IconButton(
                    icon: const Icon(Icons.delete,
                        color: Colors.red),
                    onPressed: () => removeFromQueue(index),
                  ),
                ],
              ),
            ),
          );
        },
      ),

      floatingActionButton: FloatingActionButton(
        backgroundColor: Colors.teal,
        onPressed: addToQueue,
        child: const Icon(Icons.add),
      ),
    );
  }
}