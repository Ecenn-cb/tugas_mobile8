import 'package:flutter/material.dart';
import 'package:shared_preferences/shared_preferences.dart';

//flutter pub add shared_preferences

class ThemeProvider extends ChangeNotifier {
  ThemeMode _themeMode = ThemeMode.light;
  ThemeMode get themeMode => _themeMode;
  bool get isDarkMode => _themeMode == ThemeMode.dark;

  static const String _themeKey = 'theme_key';

  ThemeProvider() {
    _loadTheme();
  }

  void _loadTheme() async {
    final pref = await SharedPreferences.getInstance();
    final isDark = pref.getBool(_themeKey) ?? false;
    _themeMode = isDark ? ThemeMode.dark : ThemeMode.light;
    notifyListeners();
  }

  void toggleTheme(bool isOn) async {
    _themeMode = isOn ? ThemeMode.dark : ThemeMode.light;
    notifyListeners();

    final pref = await SharedPreferences.getInstance();
    pref.setBool(_themeKey, isOn);
  }
}