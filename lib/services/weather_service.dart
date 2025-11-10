import 'dart:math';
import '../models/weather.dart';

class WeatherService {
  static final _random = Random();
  
  static final List<String> _cities = [
    'New York', 'London', 'Tokyo', 'Paris', 'Sydney', 'Mumbai', 'Berlin',
    'Toronto', 'Dubai', 'Singapore', 'Los Angeles', 'Chicago', 'Madrid'
  ];
  
  static final List<String> _conditions = [
    'Sunny', 'Cloudy', 'Rainy', 'Snowy', 'Thunderstorm', 'Partly Cloudy'
  ];
  
  static final Map<String, String> _conditionIcons = {
    'Sunny': '☀️',
    'Cloudy': '☁️',
    'Rainy': '🌧️',
    'Snowy': '❄️',
    'Thunderstorm': '⛈️',
    'Partly Cloudy': '⛅',
  };

  static Weather generateRandomWeather(String city) {
    final condition = _conditions[_random.nextInt(_conditions.length)];
    return Weather(
      city: city,
      temperature: 15 + _random.nextDouble() * 25,
      condition: condition,
      icon: _conditionIcons[condition]!,
      humidity: 30 + _random.nextInt(70),
      windSpeed: _random.nextDouble() * 20,
      date: DateTime.now(),
    );
  }

  static List<ForecastDay> generateForecast(String city) {
    return List.generate(5, (index) {
      final condition = _conditions[_random.nextInt(_conditions.length)];
      final baseTemp = 15 + _random.nextDouble() * 25;
      return ForecastDay(
        date: DateTime.now().add(Duration(days: index + 1)),
        maxTemp: baseTemp + _random.nextDouble() * 5,
        minTemp: baseTemp - _random.nextDouble() * 5,
        condition: condition,
        icon: _conditionIcons[condition]!,
      );
    });
  }

  static List<String> get cities => _cities;
}