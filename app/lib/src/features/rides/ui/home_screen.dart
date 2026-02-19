import 'package:flutter/material.dart';
import 'find_ride_screen.dart';
import 'offer_ride_screen.dart';

class HomeScreen extends StatelessWidget {
  const HomeScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('PakPool')),
      body: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(children: [
          Card(
            child: ListTile(
              leading: const Icon(Icons.my_location),
              title: const Text('Current location'),
              subtitle: const Text('MVP: static, add GPS later'),
              trailing: TextButton(onPressed: () {}, child: const Text('Change')),
            ),
          ),
          const SizedBox(height: 16),
          Row(children: [
            Expanded(child: _BigAction(icon: Icons.search, title: 'Find Ride', onTap: () => Navigator.of(context).push(MaterialPageRoute(builder: (_) => const FindRideScreen())))),
            const SizedBox(width: 12),
            Expanded(child: _BigAction(icon: Icons.add_road, title: 'Offer Ride', onTap: () => Navigator.of(context).push(MaterialPageRoute(builder: (_) => const OfferRideScreen())))),
          ]),
          const SizedBox(height: 16),
          const Card(child: ListTile(title: Text('Upcoming rides'), subtitle: Text('None yet (MVP)'))),
          const SizedBox(height: 10),
          const Card(child: ListTile(title: Text('Saved routes'), subtitle: Text('Routine routes (stub)'))),
        ]),
      ),
    );
  }
}

class _BigAction extends StatelessWidget {
  final IconData icon;
  final String title;
  final VoidCallback onTap;
  const _BigAction({required this.icon, required this.title, required this.onTap});

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      height: 120,
      child: Card(
        child: InkWell(
          onTap: onTap,
          child: Center(
            child: Column(mainAxisSize: MainAxisSize.min, children: [
              Icon(icon, size: 40),
              const SizedBox(height: 10),
              Text(title, style: const TextStyle(fontSize: 16, fontWeight: FontWeight.w700)),
            ]),
          ),
        ),
      ),
    );
  }
}
