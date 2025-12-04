import 'dart:io';
import 'package:path_provider/path_provider.dart';
import 'package:share_plus/share_plus.dart';
import 'package:summitrack/features/hikes/model/route.dart';

class RouteExportService {
  /// Export route as GeoJSON file
  static Future<void> exportAsGeojson(
    HikeRoute route,
    String hikeName,
  ) async {
    try {
      final directory = await getApplicationDocumentsDirectory();
      final timestamp = DateTime.now().millisecondsSinceEpoch;
      final fileName = '${hikeName.replaceAll(' ', '_')}_$timestamp.geojson';
      final file = File('${directory.path}/$fileName');

      await file.writeAsString(route.toGeoJson());

      await Share.shareXFiles(
        [XFile(file.path)],
        subject: 'Export: $hikeName Route (GeoJSON)',
      );
    } catch (e) {
      rethrow;
    }
  }

  /// Export route as GPX file
  static Future<void> exportAsGpx(
    HikeRoute route,
    String hikeName,
  ) async {
    try {
      final directory = await getApplicationDocumentsDirectory();
      final timestamp = DateTime.now().millisecondsSinceEpoch;
      final fileName = '${hikeName.replaceAll(' ', '_')}_$timestamp.gpx';
      final file = File('${directory.path}/$fileName');

      await file.writeAsString(route.toGpx(hikeName));

      await Share.shareXFiles(
        [XFile(file.path)],
        subject: 'Export: $hikeName Route (GPX)',
      );
    } catch (e) {
      rethrow;
    }
  }

  /// Export route as KML file (for Google Earth)
  static Future<void> exportAsKml(
    HikeRoute route,
    String hikeName,
  ) async {
    try {
      final directory = await getApplicationDocumentsDirectory();
      final timestamp = DateTime.now().millisecondsSinceEpoch;
      final fileName = '${hikeName.replaceAll(' ', '_')}_$timestamp.kml';
      final file = File('${directory.path}/$fileName');

      final kmlContent = _generateKml(route, hikeName);
      await file.writeAsString(kmlContent);

      await Share.shareXFiles(
        [XFile(file.path)],
        subject: 'Export: $hikeName Route (KML)',
      );
    } catch (e) {
      rethrow;
    }
  }

  /// Generate KML content
  static String _generateKml(HikeRoute route, String hikeName) {
    final coordinates = route.points
        .map((p) => '${p.longitude},${p.latitude},${p.elevation ?? 0}')
        .join('\n          ');

    return '''<?xml version="1.0" encoding="UTF-8"?>
<kml xmlns="http://www.opengis.net/kml/2.2">
  <Document>
    <name>$hikeName</name>
    <Placemark>
      <name>$hikeName Route</name>
      <description>Elevation Gain: ${route.elevationGain ?? 'N/A'}m</description>
      <LineString>
        <extrude>1</extrude>
        <tessellate>1</tessellate>
        <altitudeMode>relativeToGround</altitudeMode>
        <coordinates>
          $coordinates
        </coordinates>
      </LineString>
    </Placemark>
  </Document>
</kml>''';
  }

  /// Export as CSV for data analysis
  static Future<void> exportAsCsv(
    HikeRoute route,
    String hikeName,
  ) async {
    try {
      final directory = await getApplicationDocumentsDirectory();
      final timestamp = DateTime.now().millisecondsSinceEpoch;
      final fileName = '${hikeName.replaceAll(' ', '_')}_$timestamp.csv';
      final file = File('${directory.path}/$fileName');

      final csvContent = _generateCsv(route);
      await file.writeAsString(csvContent);

      await Share.shareXFiles(
        [XFile(file.path)],
        subject: 'Export: $hikeName Route (CSV)',
      );
    } catch (e) {
      rethrow;
    }
  }

  /// Generate CSV content
  static String _generateCsv(HikeRoute route) {
    final buffer = StringBuffer();
    buffer.writeln('latitude,longitude,elevation');

    for (final point in route.points) {
      buffer.writeln('${point.latitude},${point.longitude},${point.elevation ?? ""}');
    }

    return buffer.toString();
  }
}
