import 'package:flutter_dotenv/flutter_dotenv.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:shared_preferences/shared_preferences.dart';

/// Environment configuration manager
/// Loads API base URL from .env with runtime override capability
class AppEnv {
  static const String _apiBaseUrlKey = 'api_base_url_override';
  static const String _defaultApiBaseUrl = 'http://localhost:3000/api';
  
  late final SharedPreferences _prefs;
  String? _overrideUrl;
  
  AppEnv._();
  
  static final AppEnv _instance = AppEnv._();
  static AppEnv get instance => _instance;
  
  /// Initialize environment configuration
  Future<void> initialize() async {
    await dotenv.load(fileName: '.env');
    _prefs = await SharedPreferences.getInstance();
    _overrideUrl = _prefs.getString(_apiBaseUrlKey);
  }
  
  /// Get the current API base URL
  /// Priority: 1. Runtime override, 2. .env file, 3. Default
  String get apiBaseUrl {
    if (_overrideUrl != null && _overrideUrl!.isNotEmpty) {
      return _overrideUrl!;
    }
    return dotenv.env['API_BASE_URL'] ?? _defaultApiBaseUrl;
  }
  
  /// Set a runtime override for the API base URL
  Future<void> setApiBaseUrlOverride(String? url) async {
    _overrideUrl = url;
    if (url != null && url.isNotEmpty) {
      await _prefs.setString(_apiBaseUrlKey, url);
    } else {
      await _prefs.remove(_apiBaseUrlKey);
    }
  }
  
  /// Clear the runtime override
  Future<void> clearApiBaseUrlOverride() async {
    await setApiBaseUrlOverride(null);
  }
  
  /// Check if there's an active override
  bool get hasOverride => _overrideUrl != null && _overrideUrl!.isNotEmpty;
}

/// Provider for AppEnv instance
final appEnvProvider = Provider<AppEnv>((ref) {
  return AppEnv.instance;
});