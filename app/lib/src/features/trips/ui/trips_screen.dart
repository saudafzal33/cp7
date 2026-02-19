import 'package:flutter/material.dart';

class TripsScreen extends StatelessWidget {
  const TripsScreen({super.key});
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Trips')),
      body: ListView(
        padding: const EdgeInsets.all(16),
        children: const [
          Card(child: ListTile(title: Text('Upcoming'), subtitle: Text('No upcoming trips yet'))),
          SizedBox(height: 12),
          Card(child: ListTile(title: Text('Past trips'), subtitle: Text('No trip history yet'))),
        ],
      ),
    );
  }
}
