import 'package:riverpod_annotation/riverpod_annotation.dart';
import 'package:geolocator/geolocator.dart';
import 'package:local_auth/local_auth.dart';

part 'attendance_provider.g.dart';

@riverpod
class AttendanceNotifier extends _$AttendanceNotifier {
  final _auth = LocalAuthentication();

  @override
  AsyncValue<bool> build() {
    return const AsyncValue.data(false);
  }

  Future<void> checkIn({
    required double targetLat,
    required double targetLng,
    double radiusInMeters = 100,
  }) async {
    state = const AsyncValue.loading();
    try {
      // 1. Check Location
      final position = await _getCurrentLocation();
      final distance = Geolocator.distanceBetween(
        position.latitude,
        position.longitude,
        targetLat,
        targetLng,
      );

      if (distance > radiusInMeters) {
        state = AsyncValue.error('You are too far from the office.', StackTrace.current);
        return;
      }

      // 2. Biometric Auth
      final didAuthenticate = await _authenticate();
      if (didAuthenticate) {
        state = const AsyncValue.data(true);
      } else {
        state = AsyncValue.error('Biometric authentication failed.', StackTrace.current);
      }
    } catch (e, st) {
      state = AsyncValue.error(e, st);
    }
  }

  Future<Position> _getCurrentLocation() async {
    bool serviceEnabled;
    LocationPermission permission;

    serviceEnabled = await Geolocator.isLocationServiceEnabled();
    if (!serviceEnabled) {
      throw 'Location services are disabled.';
    }

    permission = await Geolocator.checkPermission();
    if (permission == LocationPermission.denied) {
      permission = await Geolocator.requestPermission();
      if (permission == LocationPermission.denied) {
        throw 'Location permissions are denied';
      }
    }

    if (permission == LocationPermission.deniedForever) {
      throw 'Location permissions are permanently denied, we cannot request permissions.';
    }

    return await Geolocator.getCurrentPosition();
  }

  Future<bool> _authenticate() async {
    try {
      final bool canAuthenticateWithBiometrics = await _auth.canCheckBiometrics;
      final bool canAuthenticate =
          canAuthenticateWithBiometrics || await _auth.isDeviceSupported();

      if (!canAuthenticate) return false;

      return await _auth.authenticate(
        localizedReason: 'Please authenticate to mark your attendance',
        options: const AuthenticationOptions(
          stickyAuth: true,
          biometricOnly: true,
        ),
      );
    } catch (e) {
      return false;
    }
  }
}
