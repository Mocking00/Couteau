import 'package:flutter/material.dart';
import 'package:http/http.dart' as http;
import 'dart:convert';

class WeatherView extends StatefulWidget {
  const WeatherView({super.key});

  @override
  State<WeatherView> createState() => _WeatherViewState();
}

class _WeatherViewState extends State<WeatherView> {
  String _temperature = "Cargando...";
  String _condition = "";

  @override
  void initState() {
    super.initState();
    _fetchWeather();
  }

  Future<void> _fetchWeather() async {
    // Coordenadas de Santo Domingo, RD
    final response = await http.get(Uri.parse(
        'https://api.open-meteo.com/v1/forecast?latitude=18.4861&longitude=-69.9312&current_weather=true'));

    if (response.statusCode == 200) {
      final data = json.decode(response.body);
      setState(() {
        _temperature = "${data['current_weather']['temperature']} °C";
        _condition = "Viento: ${data['current_weather']['windspeed']} km/h";
      });
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Clima en RD')),
      body: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            const Icon(Icons.wb_sunny, size: 100, color: Colors.orange),
            const SizedBox(height: 20),
            Text(_temperature, style: const TextStyle(fontSize: 48, fontWeight: FontWeight.bold)),
            Text(_condition, style: const TextStyle(fontSize: 20)),
          ],
        ),
      ),
    );
  }
}