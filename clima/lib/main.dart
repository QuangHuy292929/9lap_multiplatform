import 'package:flutter/material.dart';

import 'location.dart';
import 'networking.dart';
import 'weather_model.dart';

void main() => runApp(const ClimaApp());

const _blue = Color(0xFF2196F3);

class ClimaApp extends StatelessWidget {
  const ClimaApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Weather App',
      debugShowCheckedModeBanner: false,
      theme: ThemeData(colorScheme: ColorScheme.fromSeed(seedColor: _blue)),
      home: const WeatherPage(),
    );
  }
}

class WeatherPage extends StatefulWidget {
  const WeatherPage({super.key});

  @override
  State<WeatherPage> createState() => _WeatherPageState();
}

class _WeatherPageState extends State<WeatherPage> {
  final _controller = TextEditingController();
  final _network = NetworkHelper();
  WeatherModel? _weather;
  String? _error;
  bool _loading = false;

  @override
  void initState() {
    super.initState();
    _loadInitial();
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  Future<void> _run(Future<WeatherModel> Function() job) async {
    setState(() {
      _loading = true;
      _error = null;
    });
    try {
      final result = await job();
      if (!mounted) return;
      setState(() => _weather = result);
    } catch (e) {
      if (!mounted) return;
      setState(() => _error = e.toString().replaceFirst('Exception: ', ''));
    } finally {
      if (mounted) setState(() => _loading = false);
    }
  }

  /// Ưu tiên vị trí GPS; nếu không được thì dùng Hà Nội.
  Future<void> _loadInitial() => _run(() async {
        try {
          final loc = Location();
          await loc.getCurrentLocation();
          return await _network.byCoordinates(loc.latitude!, loc.longitude!);
        } on Exception catch (e) {
          if (e.toString().contains('API key')) rethrow;
          return _network.byCity('Hanoi');
        }
      });

  Future<void> _search() {
    final city = _controller.text.trim();
    if (city.isEmpty) return Future.value();
    return _run(() => _network.byCity(city));
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFE5EDFB),
      body: SafeArea(
        child: Container(
          margin: const EdgeInsets.all(12),
          decoration: BoxDecoration(
            gradient: const LinearGradient(
              begin: Alignment.topLeft,
              end: Alignment.bottomRight,
              colors: [Color(0xFFF3F7FF), Color(0xFFEAEAFB)],
            ),
            borderRadius: BorderRadius.circular(24),
            border: Border.all(color: Colors.white70),
          ),
          child: ListView(
            padding: const EdgeInsets.all(16),
            children: [
              const Center(
                child: Text(
                  'Weather App',
                  style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold),
                ),
              ),
              const SizedBox(height: 16),
              Row(
                children: [
                  Expanded(
                    child: SizedBox(
                      height: 40,
                      child: TextField(
                        controller: _controller,
                        textInputAction: TextInputAction.search,
                        onSubmitted: (_) => _search(),
                        style: const TextStyle(fontSize: 12),
                        decoration: InputDecoration(
                          prefixIcon: const Icon(Icons.search, size: 16),
                          hintText: 'Enter city name (e.g. London)',
                          hintStyle: const TextStyle(fontSize: 11),
                          contentPadding: EdgeInsets.zero,
                          border: OutlineInputBorder(
                            borderRadius: BorderRadius.circular(8),
                          ),
                        ),
                      ),
                    ),
                  ),
                  const SizedBox(width: 8),
                  SizedBox(
                    height: 40,
                    child: FilledButton.icon(
                      style: FilledButton.styleFrom(
                        backgroundColor: _blue,
                        shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(8),
                        ),
                      ),
                      onPressed: _search,
                      icon: const Icon(Icons.search, size: 14),
                      label: const Text('Search', style: TextStyle(fontSize: 11)),
                    ),
                  ),
                ],
              ),
              const SizedBox(height: 20),
              if (_loading)
                const Center(child: CircularProgressIndicator())
              else if (_error != null)
                Text(
                  _error!,
                  textAlign: TextAlign.center,
                  style: TextStyle(color: Theme.of(context).colorScheme.error),
                )
              else if (_weather != null)
                _WeatherView(weather: _weather!),
            ],
          ),
        ),
      ),
    );
  }
}

class _WeatherView extends StatelessWidget {
  const _WeatherView({required this.weather});

  final WeatherModel weather;

  Widget _tile(IconData icon, String label, String value) {
    return Container(
      decoration: BoxDecoration(
        color: Colors.white.withValues(alpha: 0.8),
        borderRadius: BorderRadius.circular(12),
      ),
      padding: const EdgeInsets.symmetric(horizontal: 12),
      child: Row(
        children: [
          Icon(icon, size: 18, color: _blue),
          const SizedBox(width: 8),
          Expanded(
            child: Column(
              mainAxisAlignment: MainAxisAlignment.center,
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(label, style: const TextStyle(fontSize: 11, fontWeight: FontWeight.w600)),
                Text(value, style: const TextStyle(fontSize: 10, color: Colors.black54)),
              ],
            ),
          ),
        ],
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        Row(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            const Icon(Icons.location_on, color: _blue, size: 18),
            Text(
              '${weather.city}, ${weather.country}',
              style: const TextStyle(fontSize: 16, fontWeight: FontWeight.bold),
            ),
          ],
        ),
        Text(
          '${weather.localTime} local time',
          style: const TextStyle(fontSize: 10, color: Colors.black38),
        ),
        const SizedBox(height: 16),
        Container(
          width: double.infinity,
          padding: const EdgeInsets.all(16),
          decoration: BoxDecoration(
            color: Colors.white.withValues(alpha: 0.35),
            borderRadius: BorderRadius.circular(16),
          ),
          child: Column(
            children: [
              Icon(weather.icon, size: 64, color: _blue),
              const SizedBox(height: 8),
              Text(weather.description, style: const TextStyle(fontSize: 14)),
              Text(
                '${weather.temperature}°C',
                style: const TextStyle(fontSize: 36, fontWeight: FontWeight.w600),
              ),
              Text(
                'Feels like ${weather.feelsLike}°C',
                style: const TextStyle(fontSize: 10, color: Colors.black38),
              ),
              const SizedBox(height: 16),
              GridView.count(
                crossAxisCount: 2,
                shrinkWrap: true,
                mainAxisSpacing: 8,
                crossAxisSpacing: 8,
                childAspectRatio: 2.8,
                physics: const NeverScrollableScrollPhysics(),
                children: [
                  _tile(Icons.water_drop, 'Humidity', '${weather.humidity}%'),
                  _tile(Icons.air, 'Wind Speed', '${weather.windSpeed} m/s'),
                  _tile(Icons.thermostat, 'Min Temp', '${weather.tempMin}°C'),
                  _tile(Icons.thermostat, 'Max Temp', '${weather.tempMax}°C'),
                ],
              ),
            ],
          ),
        ),
      ],
    );
  }
}
