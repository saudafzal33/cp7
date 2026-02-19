import 'package:flutter/material.dart';

class WalletScreen extends StatelessWidget {
  const WalletScreen({super.key});
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Wallet')),
      body: ListView(
        padding: const EdgeInsets.all(16),
        children: const [
          Card(child: ListTile(title: Text('Balance'), subtitle: Text('Rs 0 (stub)'))),
          SizedBox(height: 12),
          Card(child: ListTile(title: Text('Transactions'), subtitle: Text('No transactions yet'))),
        ],
      ),
    );
  }
}
