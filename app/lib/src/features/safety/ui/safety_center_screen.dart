import 'package:flutter/material.dart';

class SafetyCenterScreen extends StatelessWidget {
  const SafetyCenterScreen({super.key});
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Safety Center')),
      body: ListView(
        padding: const EdgeInsets.all(16),
        children: [
          Card(child: ListTile(leading: const Icon(Icons.sos), title: const Text('SOS'), subtitle: const Text('Stub'), trailing: FilledButton(onPressed: () => ScaffoldMessenger.of(context).showSnackBar(const SnackBar(content: Text('SOS sent (stub).'))), child: const Text('Send')))),
          const SizedBox(height: 12),
          Card(child: ListTile(leading: const Icon(Icons.share), title: const Text('Share Trip'), subtitle: const Text('Stub'), trailing: OutlinedButton(onPressed: () => ScaffoldMessenger.of(context).showSnackBar(const SnackBar(content: Text('Share link generated (stub).'))), child: const Text('Generate')))),
          const SizedBox(height: 12),
          Card(child: ListTile(leading: const Icon(Icons.report), title: const Text('Report'), subtitle: const Text('Stub'), trailing: TextButton(onPressed: () {}, child: const Text('Report')))),
        ],
      ),
    );
  }
}
