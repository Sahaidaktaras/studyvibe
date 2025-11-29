import 'package:go_router/go_router.dart';
import '../../../data/services/shared_preferences_service.dart';
import '../../../../data/repositories/auth/auth_repository.dart';
import 'package:flutter/material.dart';
import '../../../data/services/shared_preferences_service.dart';
import '../../../data/repositories/auth/auth_repository.dart';

 //додати репозиторій в ініціалізаці, потім викликати функцію logout


class SettingsViewModel with ChangeNotifier {
  SettingsViewModel({
    required AuthRepository authRepository,
    SharedPreferencesService? sharedPreferencesService,
  })  : _authRepository = authRepository,
        _sharedPreferencesService = sharedPreferencesService {
    _loadInitialTheme();
  }

  final SharedPreferencesService? _sharedPreferencesService;
  final AuthRepository _authRepository;
  String get title => 'SETTINGS';
  String currentLanguage = 'ENG';
  String _currentTheme = 'DARK';
  String get currentTheme => _currentTheme;

  Future<void> _loadInitialTheme() async {
    if (_sharedPreferencesService == null) {
      return;
    }

    try {
      final result = await _sharedPreferencesService!.fetchThemeApp();
      if (result.isOk && result.value != null) {
        _currentTheme = result.value!;
        notifyListeners();
      }
    } catch (e) {
      debugPrint("Не вдалося завантажити тему: $e");
    }
  }
  void setLanguage(String lang) {
    currentLanguage = lang;
    notifyListeners();
  }
  void setCurrentTheme(String theme) {
    if (_sharedPreferencesService != null) {
      _currentTheme = theme;
      _sharedPreferencesService!.saveThemeApp(theme);
      notifyListeners();
    }
  }
  void logout(BuildContext context) async {
    final result = await _authRepository.logout();
    if (result.isOk && context.mounted) {
      context.go('/login');
      notifyListeners();
    }
  }
}