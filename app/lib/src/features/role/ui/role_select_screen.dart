import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';

enum UserMode { rider, driver, both }

class RoleSelectScreen extends StatefulWidget {
  const RoleSelectScreen({super.key});

  @override
  State<RoleSelectScreen> createState() => _RoleSelectScreenState();
}

class _RoleSelectScreenState extends State<RoleSelectScreen> {
  UserMode mode = UserMode.both;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Choose Mode')),
      body: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          children: [
            const Text(
              'Pick how you want to use PakPool. You can change this later in Profile.',
              style: TextStyle(fontSize: 14),
            ),
            const SizedBox(height: 16),
            SegmentedButton<UserMode>(
              segments: const <ButtonSegment<UserMode>>[
                ButtonSegment(value: UserMode.rider, label: Text('Ride'), icon: Icon(Icons.person)),
                ButtonSegment(value: UserMode.driver, label: Text('Drive'), icon: Icon(Icons.directions_car)),
                ButtonSegment(value: UserMode.both, label: Text('Both'), icon: Icon(Icons.swap_horiz)),
              ],
              selected: <UserMode>{mode},
              onSelectionChanged: (set) {
                setState(() => mode = set.first);
              },
            ),
            const Spacer(),
            FilledButton(
              onPressed: () {
                // Full build: PATCH /users/me role = mode.name
                context.go('/app');
              },
              child: const Text('Continue'),
            ),
          ],
        ),
      ),
    );
  }
}
