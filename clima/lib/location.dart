import 'package:geolocator/geolocator.dart';

class Location {
  double? latitude;
  double? longitude;

  /// Lấy vị trí hiện tại của thiết bị (GPS). Ném lỗi nếu bị từ chối quyền.
  Future<void> getCurrentLocation() async {
    if (!await Geolocator.isLocationServiceEnabled()) {
      throw Exception('Dịch vụ vị trí đang tắt');
    }
    var permission = await Geolocator.checkPermission();
    if (permission == LocationPermission.denied) {
      permission = await Geolocator.requestPermission();
    }
    if (permission == LocationPermission.denied ||
        permission == LocationPermission.deniedForever) {
      throw Exception('Chưa được cấp quyền truy cập vị trí');
    }
    final position = await Geolocator.getCurrentPosition(
      locationSettings: const LocationSettings(accuracy: LocationAccuracy.low),
    );
    latitude = position.latitude;
    longitude = position.longitude;
  }
}
