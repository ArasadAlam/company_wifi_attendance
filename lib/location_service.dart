import 'package:geolocator/geolocator.dart';

class LocationService {
  /// 🔹 Check if device GPS is enabled
  static Future<bool> isLocationEnabled() async {
    return await Geolocator.isLocationServiceEnabled();
  }

  /// 🔹 Request location permission from user
  static Future<bool> requestPermission() async {
    LocationPermission permission = await Geolocator.checkPermission();

    if (permission == LocationPermission) {
      permission = await Geolocator.requestPermission();
    }

    if (permission == LocationPermission.deniedForever) {
      return false;
    }

    return permission == LocationPermission.always ||
        permission == LocationPermission.whileInUse;
  }

  /// 🔹 Get current employee location with high accuracy
  static Future<Position> getCurrentLocation() async {
    try {
      return await Geolocator.getCurrentPosition(
        desiredAccuracy: LocationAccuracy.bestForNavigation, // Max accuracy
        timeLimit: const Duration(seconds: 15), // Fresh GPS wait
      );
    } catch (e) {
      print("Error fetching location: $e");
      // Fallback: Last known position OR default Position
      return await Geolocator.getLastKnownPosition() ??
          Position(
            latitude: 0.0,
            longitude: 0.0,
            timestamp: DateTime.now(),
            accuracy: 0.0,
            altitude: 0.0,
            heading: 0.0,
            speed: 0.0,
            speedAccuracy: 0.0,
            headingAccuracy: 0.0,
            altitudeAccuracy: 0.0, // ✅ correct parameter name
          );
    }
  }

  /// 🔹 Calculate distance between office and employee in meters
  static double calculateDistance({
    required double startLat,
    required double startLng,
    required double endLat,
    required double endLng,
  }) {
    return Geolocator.distanceBetween(
      startLat,
      startLng,
      endLat,
      endLng,
    );
  }
}
