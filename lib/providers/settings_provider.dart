import 'package:flutter/material.dart';
import 'package:shared_preferences/shared_preferences.dart';

class SettingsProvider with ChangeNotifier {
  bool _isDarkMode = false;
  bool _isCelsius = true;

  bool get isDarkMode => _isDarkMode;
  bool get isCelsius => _isCelsius;

  SettingsProvider() {
    _loadSettings();
  }

  void toggleTheme() {
    _isDarkMode = !_isDarkMode;
    _saveSettings();
    notifyListeners();
  }

  void toggleTemperatureUnit() {
    _isCelsius = !_isCelsius;
    _saveSettings();
    notifyListeners();
  }

  double convertTemperature(double celsius) {
    return _isCelsius ? celsius : (celsius * 9 / 5) + 32;
  }

  String get temperatureUnit => _isCelsius ? '°C' : '°F';

  Future<void> _loadSettings() async {
    final prefs = await SharedPreferences.getInstance();
    _isDarkMode = prefs.getBool('isDarkMode') ?? false;
    _isCelsius = prefs.getBool('isCelsius') ?? true;
    notifyListeners();
  }

  Future<void> _saveSettings() async {
    final prefs = await SharedPreferences.getInstance();
    await prefs.setBool('isDarkMode', _isDarkMode);
    await prefs.setBool('isCelsius', _isCelsius);
  }
}