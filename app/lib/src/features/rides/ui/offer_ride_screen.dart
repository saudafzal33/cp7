import 'package:flutter/material.dart';
import 'package:latlong2/latlong.dart';
import '../../maps/ui/location_picker_screen.dart';

class OfferRideScreen extends StatefulWidget {
  const OfferRideScreen({super.key});
  @override
  State<OfferRideScreen> createState() => _OfferRideScreenState();
}

class _OfferRideScreenState extends State<OfferRideScreen> {
  LocationPickResult? pickup;
  LocationPickResult? drop;
  final price = TextEditingController(text: '300');
  int seats = 3;
  bool womenOnly = false;
  bool ac = true;
  DateTime date = DateTime.now();
  TimeOfDay time = TimeOfDay.now();

  @override
  void dispose() { price.dispose(); super.dispose(); }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Offer Ride')),
      body: ListView(
        padding: const EdgeInsets.all(16),
        children: [
          Card(
            child: ListTile(
              leading: const Icon(Icons.trip_origin),
              title: const Text('Pickup'),
              subtitle: Text(pickup?.label ?? 'Select on map'),
              trailing: const Icon(Icons.map),
              onTap: () async {
                final res = await Navigator.of(context).push<LocationPickResult>(MaterialPageRoute(builder: (_) => const LocationPickerScreen(initial: LatLng(31.5204, 74.3587), title: 'Pick pickup')));
                if (res != null) setState(() => pickup = res);
              },
            ),
          ),
          const SizedBox(height: 10),
          Card(
            child: ListTile(
              leading: const Icon(Icons.flag),
              title: const Text('Destination'),
              subtitle: Text(drop?.label ?? 'Select on map'),
              trailing: const Icon(Icons.map),
              onTap: () async {
                final res = await Navigator.of(context).push<LocationPickResult>(MaterialPageRoute(builder: (_) => const LocationPickerScreen(initial: LatLng(31.5204, 74.3587), title: 'Pick drop')));
                if (res != null) setState(() => drop = res);
              },
            ),
          ),
          const SizedBox(height: 12),
          Row(children: [
            Expanded(child: ListTile(title: const Text('Date'), subtitle: Text('${DateTime.now().year}-${DateTime.now().month}-${DateTime.now().day}'), onTap: () async {
              final d = await showDatePicker(context: context, firstDate: DateTime.now().subtract(const Duration(days: 1)), lastDate: DateTime.now().add(const Duration(days: 365)), initialDate: date);
              if (d != null) setState(() => date = d);
            })),
            Expanded(child: ListTile(title: const Text('Time'), subtitle: Text(time.format(context)), onTap: () async {
              final t = await showTimePicker(context: context, initialTime: time);
              if (t != null) setState(() => time = t);
            })),
          ]),
          Row(children: [
            const Text('Seats:'),
            IconButton(onPressed: seats > 1 ? () => setState(() => seats--) : null, icon: const Icon(Icons.remove)),
            Text('$seats', style: const TextStyle(fontWeight: FontWeight.w800)),
            IconButton(onPressed: seats < 6 ? () => setState(() => seats++) : null, icon: const Icon(Icons.add)),
          ]),
          const Divider(),
          TextField(controller: price, keyboardType: TextInputType.number, decoration: const InputDecoration(labelText: 'Price per seat (PKR)')),
          SwitchListTile(value: womenOnly, onChanged: (v) => setState(() => womenOnly = v), title: const Text('Women-only')),
          SwitchListTile(value: ac, onChanged: (v) => setState(() => ac = v), title: const Text('AC')),
          const SizedBox(height: 16),
          FilledButton.icon(
            icon: const Icon(Icons.publish),
            label: const Text('Publish Ride'),
            onPressed: (pickup == null || drop == null) ? null : () {
              ScaffoldMessenger.of(context).showSnackBar(const SnackBar(content: Text('Ride published (MVP stub).')));
              Navigator.pop(context);
            },
          )
        ],
      ),
    );
  }
}
