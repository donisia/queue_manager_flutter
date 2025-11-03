import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'queue_manager.dart';

class HomeScreen extends StatelessWidget {
  const HomeScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final queueManager = Provider.of<QueueManager>(context);

    return Scaffold(
      appBar: AppBar(
        title: const Text(
          'Digital Queue Manager',
          style: TextStyle(fontWeight: FontWeight.bold),
        ),
        backgroundColor: Colors.deepPurple,
        centerTitle: true,
      ),
      body: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          children: [
            // --- Current ticket info
            Card(
              shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
              elevation: 3,
              child: ListTile(
                leading: const Icon(Icons.confirmation_number, color: Colors.deepPurple),
                title: const Text('Your Ticket'),
                subtitle: Text(queueManager.userTicket ?? 'Not assigned'),
              ),
            ),
            const SizedBox(height: 20),

            // --- Department dropdown
            DropdownButtonFormField<String>(
              decoration: InputDecoration(
                labelText: 'Select Department',
                border: OutlineInputBorder(borderRadius: BorderRadius.circular(8)),
              ),
              value: queueManager.selectedDepartment,
              items: queueManager.departments.keys
                  .map((dept) => DropdownMenuItem(value: dept, child: Text(dept)))
                  .toList(),
              onChanged: (value) {
                if (value != null) {
                  queueManager.setDepartment(value);
                }
              },
            ),
            const SizedBox(height: 20),

            // --- Generate or clear ticket button
            ElevatedButton.icon(
              icon: Icon(queueManager.userTicket == null ? Icons.add : Icons.refresh),
              label: Text(queueManager.userTicket == null ? 'Take Ticket' : 'Reset'),
              style: ElevatedButton.styleFrom(
                backgroundColor: Colors.deepPurple,
                minimumSize: const Size(double.infinity, 48),
              ),
              onPressed: () {
                if (queueManager.userTicket == null) {
                  queueManager.generateTicket(queueManager.selectedDepartment!);
                } else {
                  queueManager.resetTicket();
                }
              },
            ),
            const SizedBox(height: 20),

            // --- Serve next (for demo admin behavior)
            ElevatedButton.icon(
              icon: const Icon(Icons.play_arrow),
              label: const Text('Serve Next (Demo)'),
              style: ElevatedButton.styleFrom(
                backgroundColor: Colors.green,
                minimumSize: const Size(double.infinity, 48),
              ),
              onPressed: queueManager.selectedDepartment != null
                  ? () => queueManager.serveNext(queueManager.selectedDepartment!)
                  : null,
            ),
            const SizedBox(height: 20),

            // --- Queue view
            Expanded(
              child: Card(
                elevation: 3,
                shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
                child: Padding(
                  padding: const EdgeInsets.all(12.0),
                  child: Column(
                    children: [
                      Text(
                        'Queue for ${queueManager.selectedDepartment ?? "None"}',
                        style: const TextStyle(
                            fontWeight: FontWeight.bold, fontSize: 18),
                      ),
                      const Divider(),
                      Expanded(
                        child: ListView.builder(
                          itemCount: queueManager.selectedDepartment == null
                              ? 0
                              : queueManager
                                  .departments[queueManager.selectedDepartment]!.length,
                          itemBuilder: (context, index) {
                            final tickets = queueManager
                                .departments[queueManager.selectedDepartment]!;
                            return ListTile(
                              leading: const Icon(Icons.confirmation_number),
                              title: Text('Ticket ${tickets[index]}'),
                            );
                          },
                        ),
                      ),
                    ],
                  ),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
