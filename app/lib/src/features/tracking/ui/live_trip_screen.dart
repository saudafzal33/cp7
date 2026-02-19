import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_map/flutter_map.dart';
import 'package:latlong2/latlong.dart';
import '../../../core/providers/core_providers.dart';
import '../../realtime/ws_client.dart';

class LiveTripScreen extends ConsumerStatefulWidget {
  final String rideId;
  final String driverId;
  const LiveTripScreen({super.key, required this.rideId, required this.driverId});

  @override
  ConsumerState<LiveTripScreen> createState() => _LiveTripScreenState();
}

class _LiveTripScreenState extends ConsumerState<LiveTripScreen> {
  final WsClient _ws = WsClient();
  LatLng driver = const LatLng(31.5204, 74.3587);

  @override
  void initState() {
    super.initState();
    _connect();
  }

  Future<void> _connect() async {
    final token = await ref.read(tokenStoreProvider).read() ?? '';
    _ws.connect(token: token, onMessage: (m) {
      if (m['type'] == 'driver_location' && m['rideId'] == widget.rideId) {
        setState(() => driver = LatLng((m['lat'] as num).toDouble(), (m['lng'] as num).toDouble()));
      }
    });
    _ws.send({'type': 'track_subscribe', 'rideId': widget.rideId});
  }

  @override
  void dispose() { _ws.close(); super.dispose(); }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Live Tracking (Demo)')),
      body: FlutterMap(
        options: MapOptions(initialCenter: driver, initialZoom: 13),
        children: [
          TileLayer(urlTemplate: 'https://tile.openstreetmap.org/{z}/{x}/{y}.png', userAgentPackageName: 'com.example.pakpool'),
          MarkerLayer(markers: [Marker(point: driver, width: 50, height: 50, child: const Icon(Icons.directions_car, size: 40, color: Colors.green))]),
        ],
      ),
      floatingActionButton: FloatingActionButton.extended(
        onPressed: () {
          final next = LatLng(driver.latitude + 0.0006, driver.longitude + 0.0006);
          _ws.send({'type': 'driver_location_update', 'rideId': widget.rideId, 'lat': next.latitude, 'lng': next.longitude});
        },
        icon: const Icon(Icons.send),
        label: const Text('Simulate move'),
      ),
    );
  }
}
