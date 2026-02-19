import 'package:flutter/material.dart';
import 'package:latlong2/latlong.dart';
import '../../maps/ui/location_picker_screen.dart';
import 'ride_results_screen.dart';

class FindRideScreen extends StatefulWidget {
  const FindRideScreen({super.key});
  @override
  State<FindRideScreen> createState() => _FindRideScreenState();
}

class _FindRideScreenState extends State<FindRideScreen> {
  LocationPickResult? pickup;
  LocationPickResult? drop;

  DateTime date = DateTime.now();
  TimeOfDay time = TimeOfDay.now();
  int seats = 1;

  bool womenOnly = false;
  bool verifiedOnly = true;
  bool ac = false;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Find Ride')),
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
                final res = await Navigator.of(context).push<LocationPickResult>(
                  MaterialPageRoute(builder: (_) => const LocationPickerScreen(initial: LatLng(31.5204, 74.3587), title: 'Pick pickup')),
                );
                if (res != null) setState(() => pickup = res);
              },
            ),
          ),
          const SizedBox(height: 10),
          Card(
            child: ListTile(
              leading: const Icon(Icons.flag),
              title: const Text('Drop'),
              subtitle: Text(drop?.label ?? 'Select on map'),
              trailing: const Icon(Icons.map),
              onTap: () async {
                final res = await Navigator.of(context).push<LocationPickResult>(
                  MaterialPageRoute(builder: (_) => const LocationPickerScreen(initial: LatLng(31.5204, 74.3587), title: 'Pick drop')),
                );
                if (res != null) setState(() => drop = res);
              },
            ),
          ),
          const SizedBox(height: 12),
          Row(children: [
            Expanded(
              child: ListTile(
                title: const Text('Date'),
                subtitle: Text('${date.year}-${date.month}-${date.day}'),
                trailing: const Icon(Icons.calendar_today),
                onTap: () async {
                  final d = await showDatePicker(context: context, firstDate: DateTime.now().subtract(const Duration(days: 1)), lastDate: DateTime.now().add(const Duration(days: 365)), initialDate: date);
                  if (d != null) setState(() => date = d);
                },
              ),
            ),
            Expanded(
              child: ListTile(
                title: const Text('Time'),
                subtitle: Text(time.format(context)),
                trailing: const Icon(Icons.access_time),
                onTap: () async {
                  final t = await showTimePicker(context: context, initialTime: time);
                  if (t != null) setState(() => time = t);
                },
              ),
            ),
          ]),
          Row(children: [
            const Text('Seats:'),
            const SizedBox(width: 10),
            IconButton(onPressed: seats > 1 ? () => setState(() => seats--) : null, icon: const Icon(Icons.remove)),
            Text('$seats', style: const TextStyle(fontSize: 16, fontWeight: FontWeight.w700)),
            IconButton(onPressed: seats < 6 ? () => setState(() => seats++) : null, icon: const Icon(Icons.add)),
          ]),
          const Divider(),
          SwitchListTile(value: womenOnly, onChanged: (v) => setState(() => womenOnly = v), title: const Text('Women-only')),
          SwitchListTile(value: verifiedOnly, onChanged: (v) => setState(() => verifiedOnly = v), title: const Text('Verified drivers only')),
          SwitchListTile(value: ac, onChanged: (v) => setState(() => ac = v), title: const Text('AC required')),
          const SizedBox(height: 16),
          FilledButton.icon(
            icon: const Icon(Icons.search),
            label: const Text('Search'),
            onPressed: (pickup == null || drop == null)
                ? null
                : () {
                    Navigator.of(context).push(MaterialPageRoute(
                      builder: (_) => RideResultsScreen(pickup: pickup!, drop: drop!, when: DateTime(date.year, date.month, date.day, time.hour, time.minute), seats: seats, womenOnly: womenOnly, verifiedOnly: verifiedOnly, ac: ac),
                    ));
                  },
          ),
        ],
      ),
    );
  }
}
