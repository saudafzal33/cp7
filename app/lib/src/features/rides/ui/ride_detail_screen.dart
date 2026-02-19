import 'package:flutter/material.dart';
import 'package:flutter_map/flutter_map.dart';
import 'package:latlong2/latlong.dart';
import '../../maps/ui/location_picker_screen.dart';
import '../../bookings/ui/booking_confirm_screen.dart';
import '../../chat/ui/chat_thread_screen.dart';
import '../../tracking/ui/live_trip_screen.dart';

class RideDetailScreen extends StatelessWidget {
  final dynamic data;
  final LocationPickResult pickup;
  final LocationPickResult drop;

  const RideDetailScreen({super.key, required this.data, required this.pickup, required this.drop});

  @override
  Widget build(BuildContext context) {
    final center = LatLng((pickup.latLng.latitude + drop.latLng.latitude) / 2, (pickup.latLng.longitude + drop.latLng.longitude) / 2);

    return Scaffold(
      appBar: AppBar(title: const Text('Ride Details')),
      body: ListView(
        padding: const EdgeInsets.all(16),
        children: [
          Card(child: ListTile(title: Text('${data.driverName} • ${data.car}'), subtitle: Text('⭐ ${data.rating.toStringAsFixed(1)} • Seats ${data.seatsAvailable}'), trailing: Text('Rs ${data.price}', style: const TextStyle(fontWeight: FontWeight.w900, fontSize: 16)))),
          const SizedBox(height: 12),
          SizedBox(
            height: 220,
            child: ClipRRect(
              borderRadius: BorderRadius.circular(12),
              child: FlutterMap(
                options: MapOptions(initialCenter: center, initialZoom: 12),
                children: [
                  TileLayer(urlTemplate: 'https://tile.openstreetmap.org/{z}/{x}/{y}.png', userAgentPackageName: 'com.example.pakpool'),
                  MarkerLayer(markers: [
                    Marker(point: pickup.latLng, width: 40, height: 40, child: const Icon(Icons.trip_origin, color: Colors.blue, size: 34)),
                    Marker(point: drop.latLng, width: 40, height: 40, child: const Icon(Icons.flag, color: Colors.red, size: 34)),
                  ]),
                ],
              ),
            ),
          ),
          const SizedBox(height: 12),
          Row(children: [
            Expanded(child: OutlinedButton.icon(icon: const Icon(Icons.chat_bubble_outline), label: const Text('Chat Driver'), onPressed: () => Navigator.of(context).push(MaterialPageRoute(builder: (_) => ChatThreadScreen(threadId: data.rideId, peerName: data.driverName))))),
            const SizedBox(width: 12),
            Expanded(child: FilledButton.icon(icon: const Icon(Icons.event_seat), label: const Text('Book Seat'), onPressed: () => Navigator.of(context).push(MaterialPageRoute(builder: (_) => BookingConfirmScreen(rideId: data.rideId, amount: data.price))))),
          ]),
          const SizedBox(height: 10),
          FilledButton.icon(icon: const Icon(Icons.location_searching), label: const Text('Live tracking (demo)'), onPressed: () => Navigator.of(context).push(MaterialPageRoute(builder: (_) => LiveTripScreen(rideId: data.rideId, driverId: data.driverId)))),
        ],
      ),
    );
  }
}
