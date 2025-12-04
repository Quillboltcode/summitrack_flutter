import 'package:geolocator/geolocator.dart';
import 'package:summitrack/core/utils/permission_helper.dart';

class LocationService {
  /// Stream of current position updates.
  /// Throws an exception if permission is not granted.
  Stream<Position> get positionStream {
    return Geolocator.getPositionStream(
      locationSettings: const LocationSettings(
        accuracy: LocationAccuracy.high,
        distanceFilter: 10, // Update every 10 meters
      ),
    );
  }

  /// Gets the current position one time.
  Future<Position?> getCurrentPosition() async {
    final hasPermission = await PermissionHelper.isLocationGranted();
    if (!hasPermission) {
      final granted = await PermissionHelper.requestLocationPermission();
      if (!granted) return null;
    }
    
    return await Geolocator.getCurrentPosition(
      locationSettings: const LocationSettings(
        accuracy: LocationAccuracy.high,
      ),
    );
  }
}
