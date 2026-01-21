import 'package:geolocator/geolocator.dart';

class LocationPermissionHelper {
  static Future<bool> handlePermission() async {
    bool serviceEnabled;
    LocationPermission permission;

    // 1. Cek GPS aktif
    serviceEnabled = await Geolocator.isLocationServiceEnabled();
    if (!serviceEnabled) {
      return false;
    }

    // 2. Cek permission
    permission = await Geolocator.checkPermission();

    // 3. Request jika belum ada
    if (permission == LocationPermission.denied) {
      permission = await Geolocator.requestPermission();
      if (permission == LocationPermission.denied) {
        return false;
      }
    }

    // 4. Denied permanen
    if (permission == LocationPermission.deniedForever) {
      return false;
    }

    return true;
  }
}
