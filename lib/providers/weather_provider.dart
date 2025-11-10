import 'package:flutter/material.dart';
import '../models/weather.dart';
import '../services/weather_service.dart';
import '../services/location_service.dart';

class WeatherProvider with ChangeNotifier {
  Weather? _currentWeather;
  List<ForecastDay> _forecast = [];
  bool _isLoading = false;

  Weather? get currentWeather => _currentWeather;
  List<ForecastDay> get forecast => _forecast;
  bool get isLoading => _isLoading;

  Future<void> fetchWeather(String city) async {
    _isLoading = true;
    notifyListeners();

    await Future.delayed(Duration(milliseconds: 500));
    
    _currentWeather = WeatherService.generateRandomWeather(city);
    _forecast = WeatherService.generateForecast(city);
    
    _isLoading = false;
    notifyListeners();
  }

  void clearWeather() {
    _currentWeather = null;
    _forecast = [];
    notifyListeners();
  }

  Future<void> fetchCurrentLocationWeather() async {
    _isLoading = true;
    notifyListeners();

    final city = await LocationService.getCurrentCity();
    if (city != null) {
      await fetchWeather(city);
    } else {
      await fetchWeather('New York'); // Fallback
    }
  }
}