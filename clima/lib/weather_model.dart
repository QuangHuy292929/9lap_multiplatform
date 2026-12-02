import 'package:flutter/material.dart';

class WeatherModel {
  WeatherModel({
    required this.city,
    required this.country,
    required this.temperature,
    required this.feelsLike,
    required this.tempMin,
    required this.tempMax,
    required this.humidity,
    required this.windSpeed,
    required this.description,
    required this.conditionId,
    required this.timezoneOffset,
  });

  final String city;
  final String country;
  final int temperature;
  final int feelsLike;
  final int tempMin;
  final int tempMax;
  final int humidity;
  final double windSpeed;
  final String description;
  final int conditionId;
  final int timezoneOffset; // giây so với UTC

  factory WeatherModel.fromJson(Map<String, dynamic> json) {
    final main = json['main'] as Map<String, dynamic>;
    final weather = (json['weather'] as List).first as Map<String, dynamic>;
    return WeatherModel(
      city: json['name'] as String? ?? '',
      country: (json['sys'] as Map<String, dynamic>?)?['country'] as String? ?? '',
      temperature: (main['temp'] as num).round(),
      feelsLike: (main['feels_like'] as num).round(),
      tempMin: (main['temp_min'] as num).round(),
      tempMax: (main['temp_max'] as num).round(),
      humidity: (main['humidity'] as num).toInt(),
      windSpeed: ((json['wind'] as Map<String, dynamic>?)?['speed'] as num? ?? 0).toDouble(),
      description: weather['description'] as String,
      conditionId: (weather['id'] as num).toInt(),
      timezoneOffset: (json['timezone'] as num? ?? 0).toInt(),
    );
  }

  /// Biểu tượng thay đổi theo mã điều kiện thời tiết của OpenWeatherMap.
  IconData get icon {
    if (conditionId < 300) return Icons.thunderstorm;
    if (conditionId < 600) return Icons.grain; // mưa phùn / mưa
    if (conditionId < 700) return Icons.ac_unit; // tuyết
    if (conditionId < 800) return Icons.foggy;
    if (conditionId == 800) return Icons.wb_sunny;
    if (conditionId <= 802) return Icons.wb_cloudy;
    return Icons.cloud;
  }

  /// Giờ địa phương của thành phố, ví dụ "11:24 PM".
  String get localTime {
    final t = DateTime.now().toUtc().add(Duration(seconds: timezoneOffset));
    final h = t.hour % 12 == 0 ? 12 : t.hour % 12;
    final m = t.minute.toString().padLeft(2, '0');
    return '$h:$m ${t.hour >= 12 ? 'PM' : 'AM'}';
  }
}
