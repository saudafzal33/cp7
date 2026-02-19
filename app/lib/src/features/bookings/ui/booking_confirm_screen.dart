import 'package:flutter/material.dart';

class BookingConfirmScreen extends StatefulWidget {
  final String rideId;
  final int amount;
  const BookingConfirmScreen({super.key, required this.rideId, required this.amount});

  @override
  State<BookingConfirmScreen> createState() => _BookingConfirmScreenState();
}

class _BookingConfirmScreenState extends State<BookingConfirmScreen> {
  int seats = 1;
  bool agree = false;
  bool payCash = true;

  @override
  Widget build(BuildContext context) {
    final total = widget.amount * seats;
    return Scaffold(
      appBar: AppBar(title: const Text('Confirm Booking')),
      body: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(children: [
          Card(child: ListTile(title: const Text('Amount'), subtitle: Text('Rs ${widget.amount} per seat'), trailing: Text('Total: Rs $total', style: const TextStyle(fontWeight: FontWeight.w900)))),
          const SizedBox(height: 12),
          Row(children: [
            const Text('Seats'),
            const SizedBox(width: 10),
            IconButton(onPressed: seats > 1 ? () => setState(() => seats--) : null, icon: const Icon(Icons.remove)),
            Text('$seats', style: const TextStyle(fontWeight: FontWeight.w800)),
            IconButton(onPressed: seats < 4 ? () => setState(() => seats++) : null, icon: const Icon(Icons.add)),
          ]),
          SwitchListTile(value: payCash, onChanged: (v) => setState(() => payCash = v), title: const Text('Pay with cash (free-first)'), subtitle: const Text('Later: integrate wallet + gateways')),
          CheckboxListTile(value: agree, onChanged: (v) => setState(() => agree = v ?? false), title: const Text('Agree to cancellation & safety policy')),
          const Spacer(),
          FilledButton(
            onPressed: agree ? () {
              ScaffoldMessenger.of(context).showSnackBar(const SnackBar(content: Text('Booking created (stub).')));
              Navigator.pop(context);
            } : null,
            child: const Text('Confirm Booking'),
          ),
        ]),
      ),
    );
  }
}
