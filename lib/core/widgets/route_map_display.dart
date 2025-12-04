import 'package:flutter/material.dart';
import 'package:flutter_map/flutter_map.dart';
import 'package:latlong2/latlong.dart';
import 'package:summitrack/features/hikes/model/route.dart';
import 'dart:math' show min, max;

class RouteMapDisplay extends StatefulWidget {
  final HikeRoute route;
  final String hikeName;
  final VoidCallback? onExport;

  const RouteMapDisplay({
    super.key,
    required this.route,
    required this.hikeName,
    this.onExport,
  });

  @override
  State<RouteMapDisplay> createState() => _RouteMapDisplayState();
}

class _RouteMapDisplayState extends State<RouteMapDisplay> {
  late MapController mapController;

  @override
  void initState() {
    super.initState();
    mapController = MapController();
    // auto-fit once built
    WidgetsBinding.instance.addPostFrameCallback((_) => _fitBounds());
  }

  @override
  void dispose() {
    mapController.dispose();
    super.dispose();
  }

  void _fitBounds() {
    final points = widget.route.getLatLngPoints();
    if (points.isEmpty) return;

    if (points.length == 1) {
      mapController.move(points.first, 15);
      return;
    }

    final bounds = LatLngBounds.fromPoints(points);
    mapController.fitCamera(
      CameraFit.bounds(bounds: bounds, padding: const EdgeInsets.all(50)),
    );
  }

  @override
  Widget build(BuildContext context) {
    final points = widget.route.getLatLngPoints();
    final distance = widget.route.calculateDistance();

    return Column(
      children: [
        Expanded(
          child: Stack(
            children: [
              FlutterMap(
                mapController: mapController,
                options: MapOptions(
                  initialCenter: points.isNotEmpty
                      ? points.first
                      : const LatLng(45.5, 10.0),
                  initialZoom: 13,
                ),
                children: [
                  TileLayer(
                    urlTemplate:
                        'https://tile.openstreetmap.org/{z}/{x}/{y}.png',
                    userAgentPackageName: 'com.example.summitrack',
                  ),
                  if (points.isNotEmpty)
                    PolylineLayer(
                      polylines: [
                        Polyline(
                          points: points,
                          color: Colors.green,
                          strokeWidth: 4,
                        ),
                      ],
                    ),
                  if (points.isNotEmpty) ...[
                    MarkerLayer(
                      markers: [
                        Marker(
                          point: points.first,
                          width: 40,
                          height: 40,
                          child: Container(
                            decoration: BoxDecoration(
                              color: Colors.green,
                              borderRadius: BorderRadius.circular(50),
                              border: Border.all(color: Colors.white, width: 2),
                            ),
                            child: const Icon(
                              Icons.play_arrow,
                              color: Colors.white,
                              size: 20,
                            ),
                          ),
                        ),
                        if (points.length > 1)
                          Marker(
                            point: points.last,
                            width: 40,
                            height: 40,
                            child: Container(
                              decoration: BoxDecoration(
                                color: Colors.red,
                                borderRadius: BorderRadius.circular(50),
                                border: Border.all(
                                  color: Colors.white,
                                  width: 2,
                                ),
                              ),
                              child: const Icon(
                                Icons.stop_circle,
                                color: Colors.white,
                                size: 20,
                              ),
                            ),
                          ),
                      ],
                    ),
                  ],
                ],
              ),
              Positioned(
                bottom: 16,
                right: 16,
                child: FloatingActionButton(
                  onPressed: _fitBounds,
                  mini: true,
                  tooltip: 'Fit to bounds',
                  child: const Icon(Icons.zoom_out_map),
                ),
              ),
            ],
          ),
        ),
        // bottom info panel (unchanged)
        Container(
          padding: const EdgeInsets.all(16),
          decoration: BoxDecoration(
            color: Colors.grey[100],
            borderRadius: const BorderRadius.only(
              topLeft: Radius.circular(16),
              topRight: Radius.circular(16),
            ),
          ),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                widget.hikeName,
                style: Theme.of(
                  context,
                ).textTheme.titleMedium?.copyWith(fontWeight: FontWeight.bold),
              ),
              const SizedBox(height: 12),
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  _InfoChip(
                    icon: Icons.route,
                    label: 'Distance',
                    value: '${distance.toStringAsFixed(2)} km',
                  ),
                  if (widget.route.elevationGain != null)
                    _InfoChip(
                      icon: Icons.trending_up,
                      label: 'Elevation',
                      value: '${widget.route.elevationGain}m',
                    ),
                  _InfoChip(
                    icon: Icons.pin_drop,
                    label: 'Points',
                    value: '${points.length}',
                  ),
                ],
              ),
              const SizedBox(height: 12),
              SizedBox(
                width: double.infinity,
                child: ElevatedButton.icon(
                  icon: const Icon(Icons.download),
                  label: const Text('Export Route'),
                  onPressed: widget.onExport,
                ),
              ),
            ],
          ),
        ),
      ],
    );
  }
}

class _InfoChip extends StatelessWidget {
  final IconData icon;
  final String label;
  final String value;
  const _InfoChip({
    required this.icon,
    required this.label,
    required this.value,
  });

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        Icon(icon, size: 20, color: Colors.green),
        const SizedBox(height: 4),
        Text(
          value,
          style: Theme.of(
            context,
          ).textTheme.bodyMedium?.copyWith(fontWeight: FontWeight.bold),
        ),
        Text(
          label,
          style: Theme.of(
            context,
          ).textTheme.bodySmall?.copyWith(color: Colors.grey),
        ),
      ],
    );
  }
}
