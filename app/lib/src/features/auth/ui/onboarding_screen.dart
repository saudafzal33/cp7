import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';

class OnboardingScreen extends StatefulWidget {
  const OnboardingScreen({super.key});
  @override
  State<OnboardingScreen> createState() => _OnboardingScreenState();
}

class _OnboardingScreenState extends State<OnboardingScreen> {
  final _pc = PageController();
  int _i = 0;

  void _next() {
    if (_i < 2) {
      _pc.animateToPage(_i + 1, duration: const Duration(milliseconds: 250), curve: Curves.easeOut);
    } else {
      context.go('/login');
    }
  }

  @override
  Widget build(BuildContext context) {
    const pages = [
      _Page(icon: Icons.savings, title: 'Save Money', subtitle: 'Share rides, cut fuel costs.'),
      _Page(icon: Icons.map, title: 'Maps included', subtitle: 'OpenStreetMap: no paid keys for MVP.'),
      _Page(icon: Icons.lock, title: 'Trust', subtitle: 'Safety center + verification stubs.'),
    ];
    return Scaffold(
      body: SafeArea(
        child: Column(children: [
          Expanded(
            child: PageView(
              controller: _pc,
              onPageChanged: (v) => setState(() => _i = v),
              children: pages,
            ),
          ),
          Padding(
            padding: const EdgeInsets.all(16),
            child: Row(children: [
              TextButton(onPressed: () => context.go('/login'), child: const Text('Skip')),
              const Spacer(),
              FilledButton(onPressed: _next, child: Text(_i < 2 ? 'Next' : 'Get Started')),
            ]),
          ),
        ]),
      ),
    );
  }
}

class _Page extends StatelessWidget {
  final IconData icon;
  final String title;
  final String subtitle;
  const _Page({required this.icon, required this.title, required this.subtitle});

  @override
  Widget build(BuildContext context) {
    return Center(
      child: Padding(
        padding: const EdgeInsets.all(24),
        child: Column(mainAxisSize: MainAxisSize.min, children: [
          Icon(icon, size: 92),
          const SizedBox(height: 18),
          Text(title, style: const TextStyle(fontSize: 26, fontWeight: FontWeight.w800)),
          const SizedBox(height: 10),
          Text(subtitle, textAlign: TextAlign.center, style: const TextStyle(fontSize: 16)),
        ]),
      ),
    );
  }
}
