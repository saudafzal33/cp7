import 'package:flutter/material.dart';
import 'package:flutter_map/flutter_map.dart';
import 'package:latlong2/latlong.dart';

class LocationPickResult {
  final LatLng latLng;
  final String label;
  LocationPickResult(this.latLng, this.label);
}

class LocationPickerScreen extends StatefulWidget {
  final LatLng initial;
  final String title;
  const LocationPickerScreen({super.key, required this.initial, required this.title});

  @override
  State<LocationPickerScreen> createState() => _LocationPickerScreenState();
}

class _LocationPickerScreenState extends State<LocationPickerScreen> {
  late LatLng pin;
  @override
  void initState() { super.initState(); pin = widget.initial; }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text(widget.title)),
      body: Stack(children: [
        FlutterMap(
          options: MapOptions(initialCenter: pin, initialZoom: 13, onTap: (_, latLng) => setState(() => pin = latLng)),
          children: [
            TileLayer(urlTemplate: 'https://tile.openstreetmap.org/{z}/{x}/{y}.png', userAgentPackageName: 'com.example.pakpool'),
            MarkerLayer(markers: [Marker(point: pin, width: 40, height: 40, child: const Icon(Icons.location_pin, size: 40, color: Colors.red))]),
          ],
        ),
        Positioned(
          left: 12, right: 12, bottom: 12,
          child: Card(
            child: Padding(
              padding: const EdgeInsets.all(12),
              child: Column(mainAxisSize: MainAxisSize.min, children: [
                Text('Selected: ${pin.latitude.toStringAsFixed(5)}, ${pin.longitude.toStringAsFixed(5)}'),
                const SizedBox(height: 8),
                FilledButton.icon(
                  icon: const Icon(Icons.check),
                  label: const Text('Use this location'),
                  onPressed: () => Navigator.pop(context, LocationPickResult(pin, 'Pinned location')),
                ),
              ]),
            ),
          ),
        )
      ]),
    );
  }
}
