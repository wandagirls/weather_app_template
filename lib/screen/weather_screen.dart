import 'package:flutter/material.dart';
import 'package:geolocator/geolocator.dart';
import 'package:lottie/lottie.dart';
import 'package:weather_app_template/model/weather.dart';
import 'package:weather_app_template/service/weather_service.dart';

class WeatherScreen extends StatefulWidget {
  const WeatherScreen({super.key});

  @override
  State<WeatherScreen> createState() => _WeatherScreenState();
}

class _WeatherScreenState extends State<WeatherScreen> {
  
  final _weatherService = WeatherService('2e098236ac72f0baea6cd9cabfd6d812');
  Weather? _weather;

  _fetchWeather() async {
    Position position = await _weatherService.getCurrentPosition();
    
    try{
      final weather = await _weatherService.getWeather(position.latitude.toStringAsFixed(2),  position.longitude.toStringAsFixed(2));
      setState(() {
        _weather = weather;
      });
    } catch(e) {
      print(e);
    }
  }

  @override
  void initState() {
    super.initState();

    _fetchWeather();
  }


  String getWeatherAnimation(String? mainCondition) {
    final url = 'assets/';
    if(mainCondition == null) return '${url}sunny.json';

    switch(mainCondition.toLowerCase()) {
      case 'clouds':
      case 'mist':
      case 'smoke':
      case 'haze':
      case 'dust':
      case 'fog':
        return '${url}cloudy.json';
      case 'rain':
      case 'drizzle':
      case 'shower rain':
        return '${url}rainy.json';
      case 'thunderstorm':
        return '${url}thunder.json';
      default:
        return '${url}sunny.json';

    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.lightGreen.shade400,
      body: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Text(
              _weather?.cityName ?? "lodaing city...",
              style: TextStyle(
                color: Colors.white,
                fontFamily: 'ChangaOne',
                fontSize: 30,
                fontWeight: FontWeight.bold
              ),
            ),
            SizedBox(height: 30),
            Lottie.asset('assets/rainy.json'),
            SizedBox(height: 30),
            Text(
              '${_weather?.tempaerature.floor()}°C',
              style: TextStyle(
                color: Colors.white,
                fontFamily: 'ChangaOne',
                fontSize: 30,
              ),
            ),
            Text(
              _weather?.mainCondition ?? "",
              style: TextStyle(
                color: Colors.white,
                fontFamily: 'ChangaOne',
                fontSize: 30,
              ),
            ),
          ],
        ),
      ),
    );
  }
}