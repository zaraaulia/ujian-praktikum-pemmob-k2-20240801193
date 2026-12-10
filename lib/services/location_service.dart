import 'package:geolocator/geolocator.dart';

class LocationService {
  const LocationService();

  // Fallback koordinat kampus bila izin ditolak / emulator tanpa GPS.
  static const double fallbackLat = -6.1754;
  static const double fallbackLng = 106.8272;

  Future<({double lat, double lng})> current() async {
    try {
      if (!await Geolocator.isLocationServiceEnabled()) {
        return (lat: fallbackLat, lng: fallbackLng);
      }
      var permission = await Geolocator.checkPermission();
      if (permission == LocationPermission.denied) {
        permission = await Geolocator.requestPermission();
      }
      if (permission == LocationPermission.denied ||
          permission == LocationPermission.deniedForever) {
        return (lat: fallbackLat, lng: fallbackLng);
      }
      final pos = await Geolocator.getCurrentPosition(
        locationSettings: const LocationSettings(
          accuracy: LocationAccuracy.high,
          timeLimit: Duration(seconds: 8),
        ),
      );
      return (lat: pos.latitude, lng: pos.longitude);
    } catch (_) {
      return (lat: fallbackLat, lng: fallbackLng);
    }
  }
}
