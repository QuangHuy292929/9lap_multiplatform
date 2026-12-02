import 'dart:convert';

import 'package:http/http.dart' as http;

import 'weather_model.dart';

/// Truyền khoá API khi chạy: flutter run --dart-define=OWM_API_KEY=xxxx
const String kApiKey = String.fromEnvironment('OWM_API_KEY');
const String _base = 'https://api.openweathermap.org/data/2.5/weather';

class NetworkHelper {
  Future<WeatherModel> _get(Map<String, String> query) async {
    if (kApiKey.isEmpty) {
      throw Exception(
        'Thiếu API key. Chạy với --dart-define=OWM_API_KEY=<khoá của bạn>',
      );
    }
    final uri = Uri.parse(_base).replace(
      queryParameters: {...query, 'appid': kApiKey, 'units': 'metric'},
    );
    final response = await http.get(uri);
    if (response.statusCode == 404) {
      throw Exception('Không tìm thấy thành phố');
    }
    if (response.statusCode != 200) {
      throw Exception('Lỗi máy chủ (${response.statusCode})');
    }
    return WeatherModel.fromJson(jsonDecode(response.body) as Map<String, dynamic>);
  }

  Future<WeatherModel> byCity(String city) => _get({'q': city});

  Future<WeatherModel> byCoordinates(double lat, double lon) =>
      _get({'lat': '$lat', 'lon': '$lon'});
}
