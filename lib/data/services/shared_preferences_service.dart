import 'package:shared_preferences/shared_preferences.dart';
import '../../utils/result.dart';
import 'package:logging/logging.dart';

/// Сервіс для роботи з локальним сховищем (SharedPreferences)
class SharedPreferencesService {
  static const _tokenKey = 'auth_token';
  final _log = Logger('SharedPreferencesService');

  /// Зберегти токен автентифікації
  Future<Result<void>> saveToken(String? token) async {
    try {
      final prefs = await SharedPreferences.getInstance();

      if (token == null) {
        _log.info('Removing auth token from SharedPreferences');
        await prefs.remove(_tokenKey);
      } else {
        _log.info('Saving auth token to SharedPreferences');
        await prefs.setString(_tokenKey, token);
      }

      return const Ok(null);
    } catch (e, stack) {
      _log.severe('Failed to save token', e, stack);
      return Result.error2('Failed to save token: $e');
    }
  }

  /// Отримати токен (повертає Ok(null), якщо токену немає)
  Future<Result<String?>> fetchToken() async {
    try {
      final prefs = await SharedPreferences.getInstance();
      final token = prefs.getString(_tokenKey);
      _log.info(token != null
          ? 'Fetched token from SharedPreferences'
          : 'No token found in SharedPreferences');
      return Ok(token);
    } catch (e, stack) {
      _log.severe('Failed to fetch token', e, stack);
      return Result.error2('Failed to fetch token: $e');
    }
  }

  /// Очистити всі дані з SharedPreferences (використовується при логауті)
  Future<Result<void>> clear() async {
    try {
      final prefs = await SharedPreferences.getInstance();
      await prefs.clear();
      _log.info('Cleared all data from SharedPreferences');
      return const Ok(null);
    } catch (e, stack) {
      _log.severe('Failed to clear SharedPreferences', e, stack);
      return Result.error2('Failed to clear SharedPreferences: $e');
    }
  }
}
