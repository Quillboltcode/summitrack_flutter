import 'package:permission_handler/permission_handler.dart';

class PermissionHelper {
  /// Requests location permission.
  /// Returns true if permission is granted or limited, false otherwise.
  static Future<bool> requestLocationPermission() async {
    final status = await Permission.location.request();
    
    if (status.isGranted || status.isLimited) {
      return true;
    } else if (status.isPermanentlyDenied) {
      // Open app settings so the user can manually enable permission
      await openAppSettings();
      return false;
    } else {
      return false;
    }
  }

  /// Checks if location permission is currently granted.
  static Future<bool> isLocationGranted() async {
    final status = await Permission.location.status;
    return status.isGranted || status.isLimited;
  }
}
