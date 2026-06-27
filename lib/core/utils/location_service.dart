import 'package:geolocator/geolocator.dart';

/// Optional coarse location capture when user opts in via settings.
class LocationService {
  Future<({double lat, double lng, double acc})?> captureIfEnabled(
    bool enabled,
  ) async {
    if (!enabled) return null;

    final serviceEnabled = await Geolocator.isLocationServiceEnabled();
    if (!serviceEnabled) return null;

    var permission = await Geolocator.checkPermission();
    if (permission == LocationPermission.denied) {
      permission = await Geolocator.requestPermission();
    }
    if (permission == LocationPermission.denied ||
        permission == LocationPermission.deniedForever) {
      return null;
    }

    final position = await Geolocator.getCurrentPosition(
      locationSettings: const LocationSettings(
        accuracy: LocationAccuracy.low,
        timeLimit: Duration(seconds: 5),
      ),
    );

    return (lat: position.latitude, lng: position.longitude, acc: position.accuracy);
  }
}
