// core/themes/switcher_theme.dart
import 'package:flutter/material.dart';

import 'package:studyvibe/data/services/shared_preferences_service.dart';

class ThemeNotifier with ChangeNotifier {

  final SharedPreferencesService? _sharedPreferencesService;

  String _currentTheme = 'DARK';


  ThemeNotifier({SharedPreferencesService? sharedPreferencesService})
      : _sharedPreferencesService = sharedPreferencesService {


    if (_sharedPreferencesService != null) {
      _loadInitialTheme();
    }

  }

  String get currentTheme => _currentTheme;
  ThemeMode get themeMode => _currentTheme == 'DARK' ? ThemeMode.dark : ThemeMode.light;

  Future<void> _loadInitialTheme() async {

    final result = await _sharedPreferencesService!.fetchThemeApp();

    if (result.isOk && result.value != null) {
      _currentTheme = result.value!;
      notifyListeners();
    }
  }

  void setCurrentTheme(String theme) async {
    if (_currentTheme == theme) return;

    _currentTheme = theme;
    notifyListeners();

    if (_sharedPreferencesService != null) {
      await _sharedPreferencesService!.saveThemeApp(theme);
    }
  }
}