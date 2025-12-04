import 'dart:convert';
import 'dart:math';
// import 'package:google_maps_flutter/google_maps_flutter.dart'; // ← Google LatLng
import 'package:latlong2/latlong.dart'; // ← NOT google_maps_flutter

/* ---------------------------------------------------- */
/* 1.  POINT                                            */
/* ---------------------------------------------------- */
class RoutePoint {
  final double latitude;
  final double longitude;
  final double? elevation;

  RoutePoint({
    required this.latitude,
    required this.longitude,
    this.elevation,
  });

  factory RoutePoint.fromJson(List<dynamic> json) =>
      RoutePoint(
        longitude: json[0] as double,
        latitude: json[1] as double,
        elevation: json.length > 2 ? json[2] as double : null,
      );

  List<dynamic> toJson() => [longitude, latitude, if (elevation != null) elevation];

  /// Google LatLng
  LatLng toLatLng() => LatLng(latitude, longitude);
}

/* ---------------------------------------------------- */
/* 2.  ROUTE                                            */
/* ---------------------------------------------------- */
class HikeRoute {
  final List<RoutePoint> points;
  final double? elevationGain;
  final double? startLat;
  final double? startLong;
  final double? endLat;
  final double? endLong;

  HikeRoute({
    required this.points,
    this.elevationGain,
    this.startLat,
    this.startLong,
    this.endLat,
    this.endLong,
  });

  /// Create a HikeRoute from a list of LatLng points (e.g., from map tap events)
  factory HikeRoute.fromLatLngList(List<LatLng> latLngs) {
    if (latLngs.isEmpty) {
      return HikeRoute(points: []);
    }
    return HikeRoute(
      points: latLngs
          .map((p) => RoutePoint(latitude: p.latitude, longitude: p.longitude))
          .toList(),
      startLat: latLngs.first.latitude,
      startLong: latLngs.first.longitude,
      endLat: latLngs.last.latitude,
      endLong: latLngs.last.longitude,
      // Elevation gain would require external API lookup or manual entry
      elevationGain: 0, 
    );
  }

  /* ----------  GeoJSON (storage)  ---------- */
  String toGeoJson() {
    final geojson = {
      'type': 'FeatureCollection',
      'features': [
        {
          'type': 'Feature',
          'properties': {
            'elevation_gain': elevationGain,
            'point_count': points.length,
          },
          'geometry': {
            'type': 'LineString',
            'coordinates': points.map((p) => p.toJson()).toList(),
          },
        },
      ],
    };
    return jsonEncode(geojson);
  }

  static HikeRoute fromGeoJson(
    String geojson, {
    double? elevationGain,
    double? startLat,
    double? startLong,
    double? endLat,
    double? endLong,
  }) {
    try {
      final decoded = jsonDecode(geojson) as Map<String, dynamic>;
      final coords = (decoded['features'].first['geometry']['coordinates'] as List)
          .cast<List<dynamic>>();
      final routePoints = coords.map(RoutePoint.fromJson).toList();

      return HikeRoute(
        points: routePoints,
        elevationGain: elevationGain,
        startLat: startLat,
        startLong: startLong,
        endLat: endLat,
        endLong: endLong,
      );
    } catch (e) {
      // Fallback or return empty route if parsing fails
      return HikeRoute(points: []);
    }
  }

  /* ----------  Google Maps  ---------- */
  /// List of LatLng for polyline / markers
  List<LatLng> getLatLngPoints() => points.map((p) => p.toLatLng()).toList();

  /// **Encoded polyline** (Google-optimized string)
  String get encodedPolyline => _encode(points);

  /* ----------  Export  ---------- */
  String toGpx(String hikeName) {
    final now = DateTime.now().toIso8601String();
    final trkPts = points.map((p) {
      final ele = p.elevation != null ? '<ele>${p.elevation}</ele>' : '';
      return '<trkpt lat="${p.latitude}" lon="${p.longitude}">$ele</trkpt>';
    }).join();

    return '''<?xml version="1.0" encoding="UTF-8"?>
<gpx version="1.1" creator="SummitTrack">
  <trk>
    <name>$hikeName</name>
    <trkseg>$trkPts</trkseg>
  </trk>
</gpx>''';
  }

  /* ----------  Distance  ---------- */
double calculateDistance() {
  if (points.length < 2) return 0;
  double total = 0;
  const R = 6371000; // Earth radius (m)
  for (int i = 0; i < points.length - 1; i++) {
    final p1 = points[i];
    final p2 = points[i + 1];
    final lat1 = p1.latitude * pi / 180;
    final lat2 = p2.latitude * pi / 180;
    final dLat = lat2 - lat1;
    final dLng = (p2.longitude - p1.longitude) * pi / 180;

    final a = sin(dLat / 2) * sin(dLat / 2) +
        cos(lat1) * cos(lat2) * sin(dLng / 2) * sin(dLng / 2);
    final c = 2 * atan2(sqrt(a), sqrt(1 - a));
    total += R * c;
  }
  return total / 1000; // km
}
}

/* ---------------------------------------------------- */
/* 3.  POLYLINE ENCODER  (Google)                       */
/* ---------------------------------------------------- */
String _encode(List<RoutePoint> points) {
  int lastLat = 0;
  int lastLng = 0;
  final buffer = StringBuffer();

  for (final p in points) {
    int lat = (p.latitude * 1E5).round();
    int lng = (p.longitude * 1E5).round();

    _encodeDiff(buffer, lat - lastLat);
    _encodeDiff(buffer, lng - lastLng);

    lastLat = lat;
    lastLng = lng;
  }
  return buffer.toString();
}

void _encodeDiff(StringBuffer buffer, int diff) {
  int shifted = diff << 1;
  if (diff < 0) shifted = ~shifted;
  int rem = shifted;
  while (rem >= 0x20) {
    buffer.writeCharCode(((0x20 | (rem & 0x1f)) + 63));
    rem >>= 5;
  }
  buffer.writeCharCode((rem + 63));
}