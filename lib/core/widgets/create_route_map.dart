// lib/core/widgets/create_route_map.dart
import 'dart:math'; // Import for Point
import 'package:flutter/material.dart';
import 'package:flutter_map/flutter_map.dart';
import 'package:latlong2/latlong.dart';
import 'package:summitrack/features/hikes/model/route.dart';

/// Returns a HikeRoute or null if user cancels.
Future<HikeRoute?> showCreateRouteDialog(BuildContext context) async {
  return showDialog<HikeRoute>(
    context: context,
    barrierDismissible: false,
    builder: (_) => const _CreateRouteDialog(),
  );
}

class _CreateRouteDialog extends StatefulWidget {
  const _CreateRouteDialog();

  @override
  State<_CreateRouteDialog> createState() => _CreateRouteDialogState();
}

class _CreateRouteDialogState extends State<_CreateRouteDialog> {
  final MapController mapController = MapController();
  final List<LatLng> tappedPoints = [];

  /* ---------- map events ---------- */
  void _onTap(TapPosition _, LatLng latLng) {
    setState(() => tappedPoints.add(latLng));
  }

  /* ---------- UI ---------- */
  @override
  Widget build(BuildContext context) {
    final distance = tappedPoints.length < 2
        ? 0.0
        : HikeRoute(
            points: tappedPoints
                .map((p) =>
                    RoutePoint(latitude: p.latitude, longitude: p.longitude))
                .toList(),
          ).calculateDistance();

    return Dialog(
      insetPadding: const EdgeInsets.all(16),
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          // header
          Container(
            padding: const EdgeInsets.all(16),
            decoration: const BoxDecoration(
              color: Colors.green,
              borderRadius: BorderRadius.only(
                topLeft: Radius.circular(16),
                topRight: Radius.circular(16),
              ),
            ),
            child: const Text(
              'Create Route – Tap to add points',
              style:
                  TextStyle(color: Colors.white, fontWeight: FontWeight.bold),
            ),
          ),
          // map
          SizedBox(
            height: 400,
            child: FlutterMap(
              mapController: mapController,
              options: MapOptions(
                initialCenter: const LatLng(45.5, 10.0),
                initialZoom: 13,
                onTap: _onTap,
              ),
              children: [
                TileLayer(
                  urlTemplate:
                      'https://tile.openstreetmap.org/{z}/{x}/{y}.png',
                ),
                if (tappedPoints.isNotEmpty)
                  PolylineLayer(
                    polylines: [
                      Polyline(
                        points: tappedPoints,
                        color: Colors.blue,
                        strokeWidth: 4,
                      ),
                    ],
                  ),
                MarkerLayer(
                  markers: tappedPoints
                      .asMap()
                      .entries
                      .map(
                        (e) => Marker(
                          point: e.value,
                          width: 40,
                          height: 40,
                          child: Icon(
                            e.key == 0 ? Icons.play_arrow : Icons.location_on,
                            color: e.key == 0 ? Colors.green : Colors.red,
                            size: 30,
                          ),
                        ),
                      )
                      .toList(),
                ),
              ],
            ),
          ),
          // stats / actions
          Padding(
            padding: const EdgeInsets.all(16),
            child: Column(
              children: [
                Text(
                    'Points: ${tappedPoints.length}   Distance: ${distance.toStringAsFixed(2)} km'),
                const SizedBox(height: 12),
                Row(
                  children: [
                    TextButton(
                      onPressed: () => setState(() => tappedPoints.clear()),
                      child: const Text('CLEAR'),
                    ),
                    const Spacer(),
                    TextButton(
                      onPressed: () => Navigator.pop(context),
                      child: const Text('CANCEL'),
                    ),
                    const SizedBox(width: 8),
                    ElevatedButton(
                      onPressed: tappedPoints.length < 2
                          ? null
                          : () => Navigator.pop(
                                context,
                                HikeRoute.fromLatLngList(tappedPoints),
                              ),
                      child: const Text('SAVE ROUTE'),
                    ),
                  ],
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
