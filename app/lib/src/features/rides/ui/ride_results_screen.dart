import 'package:flutter/material.dart';
import '../../maps/ui/location_picker_screen.dart';
import 'ride_detail_screen.dart';

class RideResultsScreen extends StatelessWidget {
  final LocationPickResult pickup;
  final LocationPickResult drop;
  final DateTime when;
  final int seats;
  final bool womenOnly;
  final bool verifiedOnly;
  final bool ac;

  const RideResultsScreen({super.key, required this.pickup, required this.drop, required this.when, required this.seats, required this.womenOnly, required this.verifiedOnly, required this.ac});

  @override
  Widget build(BuildContext context) {
    final sample = List.generate(6, (i) => _RideCardData(
      rideId: 'ride_$i',
      driverId: 'driver_$i',
      driverName: 'Driver ${i + 1}',
      rating: 4.2 + (i % 3) * 0.2,
      car: i % 2 == 0 ? 'Corolla' : 'Civic',
      price: 250 + i * 30,
      seatsAvailable: 3 - (i % 2),
      etaMin: 6 + i,
      verified: i % 2 == 0,
    ));

    return Scaffold(
      appBar: AppBar(title: const Text('Results')),
      body: ListView.builder(
        itemCount: sample.length,
        itemBuilder: (_, idx) {
          final r = sample[idx];
          return Card(
            margin: const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
            child: ListTile(
              leading: CircleAvatar(child: Text(r.driverName.substring(0, 1))),
              title: Text('${r.driverName} • ${r.car}'),
              subtitle: Text('⭐ ${r.rating.toStringAsFixed(1)} • ETA ${r.etaMin} min • Seats ${r.seatsAvailable}'),
              trailing: Text('Rs ${r.price}', style: const TextStyle(fontWeight: FontWeight.w800)),
              onTap: () => Navigator.of(context).push(MaterialPageRoute(builder: (_) => RideDetailScreen(data: r, pickup: pickup, drop: drop))),
            ),
          );
        },
      ),
    );
  }
}

class _RideCardData {
  final String rideId;
  final String driverId;
  final String driverName;
  final double rating;
  final String car;
  final int price;
  final int seatsAvailable;
  final int etaMin;
  final bool verified;

  _RideCardData({required this.rideId, required this.driverId, required this.driverName, required this.rating, required this.car, required this.price, required this.seatsAvailable, required this.etaMin, required this.verified});
}
