import 'package:flutter/material.dart';
import 'package:flutter_map/flutter_map.dart';
import 'package:latlong2/latlong.dart';

class MapLocation {
  final double latitude;
  final double longitude;
  final String? address;

  MapLocation({
    required this.latitude,
    required this.longitude,
    this.address,
  });
}

Future<MapLocation?> showMapPicker(
  BuildContext context, {
  double? initialLatitude,
  double? initialLongitude,
}) {
  return showDialog<MapLocation>(
    context: context,
    builder: (_) => _MapPickerDialog(
      initialLat: initialLatitude ?? 21.0278,
      initialLng: initialLongitude ?? 105.8342,
    ),
  );
}

class _MapPickerDialog extends StatefulWidget {
  final double initialLat;
  final double initialLng;

  const _MapPickerDialog({required this.initialLat, required this.initialLng});

  @override
  State<_MapPickerDialog> createState() => _MapPickerDialogState();
}

class _MapPickerDialogState extends State<_MapPickerDialog> {
  final MapController mapController = MapController();
  late LatLng selectedLocation;

  @override
  void initState() {
    super.initState();
    selectedLocation = LatLng(widget.initialLat, widget.initialLng);
  }

  // MapController does not need to be disposed in newer flutter_map versions

  void _handleTap(TapPosition _, LatLng latLng) {
    setState(() => selectedLocation = latLng);
    // Optional: Move camera to the tapped location for better visibility
    // mapController.move(latLng, mapController.camera.zoom);
  }

  @override
  Widget build(BuildContext context) {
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
              'Select Location on Map',
              style: TextStyle(
                fontSize: 18,
                fontWeight: FontWeight.bold,
                color: Colors.white,
              ),
            ),
          ),
          // map
          SizedBox(
            height: 400,
            child: FlutterMap(
              mapController: mapController,
              options: MapOptions(
                initialCenter: selectedLocation,
                initialZoom: 12,
                onTap: _handleTap,
              ),
              children: [
                TileLayer(
                  urlTemplate: 'https://tile.openstreetmap.org/{z}/{x}/{y}.png',
                  userAgentPackageName: 'com.example.summitrack',
                ),
                // Red pin as a Marker that moves to selected location
                MarkerLayer(
                  markers: [
                    Marker(
                      point: selectedLocation,
                      width: 40,
                      height: 40,
                      child: const Icon(
                        Icons.location_on,
                        color: Colors.red,
                        size: 40,
                        shadows: [Shadow(blurRadius: 3, offset: Offset(0, 2))],
                      ),
                    ),
                  ],
                ),
              ],
            ),
          ),
          // coordinates
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
            child: Row(
              mainAxisAlignment: MainAxisAlignment.spaceAround,
              children: [
                Column(
                  children: [
                    const Text('Latitude', style: TextStyle(fontSize: 12, color: Colors.grey)),
                    Text(selectedLocation.latitude.toStringAsFixed(4),
                        style: const TextStyle(fontSize: 14, fontWeight: FontWeight.bold)),
                  ],
                ),
                Column(
                  children: [
                    const Text('Longitude', style: TextStyle(fontSize: 12, color: Colors.grey)),
                    Text(selectedLocation.longitude.toStringAsFixed(4),
                        style: const TextStyle(fontSize: 14, fontWeight: FontWeight.bold)),
                  ],
                ),
              ],
            ),
          ),
          // buttons
          Padding(
            padding: const EdgeInsets.all(16),
            child: Row(
              children: [
                Expanded(
                  child: OutlinedButton(
                    onPressed: () => Navigator.pop(context),
                    child: const Text('Cancel'),
                  ),
                ),
                const SizedBox(width: 12),
                Expanded(
                  child: ElevatedButton(
                    style: ElevatedButton.styleFrom(backgroundColor: Colors.green),
                    onPressed: () => Navigator.pop(
                      context,
                      MapLocation(
                        latitude: selectedLocation.latitude,
                        longitude: selectedLocation.longitude,
                      ),
                    ),
                    child: const Text('Select', style: TextStyle(color: Colors.white)),
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
