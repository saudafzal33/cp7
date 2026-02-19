import 'package:flutter/material.dart';
import '../../safety/ui/safety_center_screen.dart';

class ProfileScreen extends StatelessWidget {
  const ProfileScreen({super.key});
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Profile')),
      body: ListView(
        padding: const EdgeInsets.all(16),
        children: [
          const Card(child: ListTile(leading: CircleAvatar(child: Icon(Icons.person)), title: Text('Your Name (MVP)'), subtitle: Text('⭐ 0.0 • Unverified'))),
          const SizedBox(height: 12),
          Card(child: ListTile(leading: const Icon(Icons.card_giftcard), title: const Text('Refer & Earn'), subtitle: const Text('Stub'), trailing: TextButton(onPressed: () {}, child: const Text('Share')))),
          const SizedBox(height: 12),
          Card(child: ListTile(leading: const Icon(Icons.shield), title: const Text('Safety Center'), subtitle: const Text('SOS, share trip, report'), trailing: const Icon(Icons.chevron_right), onTap: () => Navigator.of(context).push(MaterialPageRoute(builder: (_) => const SafetyCenterScreen())))),
        ],
      ),
    );
  }
}
