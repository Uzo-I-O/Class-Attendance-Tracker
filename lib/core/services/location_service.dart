import 'package:geolocator/geolocator.dart';

class LocationService {
  
  Future<Position> getCurrentLocation() async {
    /// The one-stop shop for GPS coordinates.
    /// Throws a String error message if anything goes wrong.
    bool serviceEnabled;
    LocationPermission permission;

    //1. Check if GPS hardware is actually turned on.
    serviceEnabled = await Geolocator.isLocationServiceEnabled();
    if (!serviceEnabled) {
      throw 'Location services are disabled. Please turn on GPS.';
    }

    // 2. Check current permission status
    permission = await Geolocator.checkPermission();

    // 3. Handle "Denied" (The first time or if they said no once)
    if (permission == LocationPermission.denied) {
      permission = await Geolocator.requestPermission();
      if (permission == LocationPermission.denied) {
        throw 'Location permissions are denied.';
      }
    }

    // 4. Handle "Denied Forever" (User checked "Never ask again")
    if (permission == LocationPermission.deniedForever) {
      throw 'Location permissions are permanently denied. Please enable them in settings.';
    }

    // 5. If we're here, we have permission! Fetch the position.
    // High accuracy is best for attendance to ensure they are actually in the room.
    return await Geolocator.getCurrentPosition(
      desiredAccuracy: LocationAccuracy.high,
      timeLimit: const Duration(seconds: 15)
    );
  }
}