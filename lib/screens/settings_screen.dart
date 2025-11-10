import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../providers/settings_provider.dart';
import '../theme/app_theme.dart';

class SettingsScreen extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text('Settings'),
      ),
      body: Consumer<SettingsProvider>(
        builder: (context, settingsProvider, child) {
          return ListView(
            padding: EdgeInsets.all(16),
            children: [
              Container(
                decoration: BoxDecoration(
                  gradient: LinearGradient(
                    colors: [AppTheme.primaryBlue, AppTheme.lightBlue],
                    begin: Alignment.topLeft,
                    end: Alignment.bottomRight,
                  ),
                  borderRadius: BorderRadius.circular(16),
                  boxShadow: [
                    BoxShadow(
                      color: AppTheme.primaryBlue.withOpacity(0.3),
                      blurRadius: 8,
                      offset: Offset(0, 4),
                    ),
                  ],
                ),
                child: Column(
                  children: [
                    ListTile(
                      leading: Container(
                        padding: EdgeInsets.all(8),
                        decoration: BoxDecoration(
                          color: Colors.white24,
                          borderRadius: BorderRadius.circular(8),
                        ),
                        child: Icon(Icons.thermostat, color: Colors.white),
                      ),
                      title: Text('Temperature Unit', style: TextStyle(color: Colors.white, fontWeight: FontWeight.bold)),
                      subtitle: Text(settingsProvider.isCelsius ? 'Celsius' : 'Fahrenheit', style: TextStyle(color: Colors.white70)),
                      trailing: Switch(
                        value: settingsProvider.isCelsius,
                        onChanged: (_) => settingsProvider.toggleTemperatureUnit(),
                        activeColor: Colors.white,
                        activeTrackColor: Colors.white38,
                      ),
                    ),
                    Divider(height: 1, color: Colors.white24),
                    ListTile(
                      leading: Container(
                        padding: EdgeInsets.all(8),
                        decoration: BoxDecoration(
                          color: Colors.white24,
                          borderRadius: BorderRadius.circular(8),
                        ),
                        child: Icon(settingsProvider.isDarkMode ? Icons.dark_mode : Icons.light_mode, color: Colors.white),
                      ),
                      title: Text('Theme', style: TextStyle(color: Colors.white, fontWeight: FontWeight.bold)),
                      subtitle: Text(settingsProvider.isDarkMode ? 'Dark Mode' : 'Light Mode', style: TextStyle(color: Colors.white70)),
                      trailing: Switch(
                        value: settingsProvider.isDarkMode,
                        onChanged: (_) => settingsProvider.toggleTheme(),
                        activeColor: Colors.white,
                        activeTrackColor: Colors.white38,
                      ),
                    ),
                  ],
                ),
              ),
              SizedBox(height: 20),
              Container(
                decoration: BoxDecoration(
                  gradient: LinearGradient(
                    colors: [AppTheme.orange, AppTheme.lightOrange],
                    begin: Alignment.topLeft,
                    end: Alignment.bottomRight,
                  ),
                  borderRadius: BorderRadius.circular(16),
                  boxShadow: [
                    BoxShadow(
                      color: AppTheme.orange.withOpacity(0.3),
                      blurRadius: 8,
                      offset: Offset(0, 4),
                    ),
                  ],
                ),
                child: Column(
                  children: [
                    ListTile(
                      leading: Container(
                        padding: EdgeInsets.all(8),
                        decoration: BoxDecoration(
                          color: Colors.white24,
                          borderRadius: BorderRadius.circular(8),
                        ),
                        child: Icon(Icons.info, color: Colors.white),
                      ),
                      title: Text('About', style: TextStyle(color: Colors.white, fontWeight: FontWeight.bold)),
                      subtitle: Text('Weather App v1.0.0', style: TextStyle(color: Colors.white70)),
                    ),
                    Divider(height: 1, color: Colors.white24),
                    ListTile(
                      leading: Container(
                        padding: EdgeInsets.all(8),
                        decoration: BoxDecoration(
                          color: Colors.white24,
                          borderRadius: BorderRadius.circular(8),
                        ),
                        child: Icon(Icons.code, color: Colors.white),
                      ),
                      title: Text('Data Source', style: TextStyle(color: Colors.white, fontWeight: FontWeight.bold)),
                      subtitle: Text('Random generated weather data', style: TextStyle(color: Colors.white70)),
                    ),
                  ],
                ),
              ),
            ],
          );
        },
      ),
    );
  }
}