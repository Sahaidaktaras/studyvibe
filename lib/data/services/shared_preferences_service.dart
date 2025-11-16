import 'package:shared_preferences/shared_preferences.dart';
import '../../utils/result.dart';
import 'package:logging/logging.dart';

class SharedPreferencesService {
  static const _tokenKey = 'auth_token_key';
  static const _themeKey = 'theme_key';
  final _log = Logger('SharedPreferencesService');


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
  Future<Result<void>> saveThemeApp(String? theme) async {
    try {
      final prefs = await SharedPreferences.getInstance();
      if (theme != null) {
        await prefs.setString(_themeKey, theme);
        _log.info('Saving AppTheme from SharedPreferences');
      }
      else {
        _log.info('Failed to saving AppTheme from SharedPreferences');
      }
      return Result.ok("theme saved successfully");
    } catch (e, stack) {
      _log.severe('Failed to saving AppTheme from SharedPreferences', e, stack);
      return Result.error2('Failed to saving App theme $e');
    }
  }

  Future<Result<String?>> fetchThemeApp() async {
    try {
      final prefs = await SharedPreferences.getInstance();
      final theme = prefs.getString(_themeKey);

      _log.info(theme != null
          ? 'Fetched appTheme from SharedPreferences'
          : 'No appTheme found in SharedPreferences');
      return Ok(theme);

    } catch (e, stack) {
      _log.severe('Failed to fetch appTheme', e, stack);
      return Result.error2("Failed to fetch appTheme $e");
    }
  }}