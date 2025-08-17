import 'package:shared_preferences/shared_preferences.dart';

import '../../core/errors/failures.dart';
import '../../core/networking/dio_client.dart';
import '../domain/user.dart';
import 'auth_api.dart';

/// Repository for authentication operations
class AuthRepository {
  static const String _accessTokenKey = 'access_token';
  static const String _refreshTokenKey = 'refresh_token';
  static const String _userKey = 'user_data';
  static const String _firstRunKey = 'first_run';
  
  final AuthApi _api;
  final DioClient _dioClient;
  final SharedPreferences _prefs;
  
  User? _currentUser;
  
  AuthRepository({
    required AuthApi api,
    required DioClient dioClient,
    required SharedPreferences prefs,
  })  : _api = api,
        _dioClient = dioClient,
        _prefs = prefs;
  
  /// Get current user
  User? get currentUser => _currentUser;
  
  /// Check if user is authenticated
  bool get isAuthenticated => _currentUser != null && hasTokens;
  
  /// Check if tokens exist
  bool get hasTokens {
    final accessToken = _prefs.getString(_accessTokenKey);
    return accessToken != null && accessToken.isNotEmpty;
  }
  
  /// Check if this is the first run
  bool get isFirstRun {
    return _prefs.getBool(_firstRunKey) ?? true;
  }
  
  /// Mark first run as complete
  Future<void> completeFirstRun() async {
    await _prefs.setBool(_firstRunKey, false);
  }
  
  /// Initialize repository (load saved user)
  Future<void> initialize() async {
    final accessToken = _prefs.getString(_accessTokenKey);
    final refreshToken = _prefs.getString(_refreshTokenKey);
    
    if (accessToken != null && refreshToken != null) {
      _dioClient.setTokens(
        accessToken: accessToken,
        refreshToken: refreshToken,
      );
      
      // Try to load user from cache or fetch from API
      final userJson = _prefs.getString(_userKey);
      if (userJson != null) {
        try {
          _currentUser = User.fromJson(
            Map<String, dynamic>.from(
              Uri.splitQueryString(userJson),
            ),
          );
        } catch (_) {
          // If parsing fails, fetch from API
          await _fetchCurrentUser();
        }
      } else {
        await _fetchCurrentUser();
      }
    }
  }
  
  /// Register a new user
  Future<User> register({
    required String email,
    required String password,
    required String username,
  }) async {
    try {
      final response = await _api.register(
        email: email,
        password: password,
        username: username,
      );
      
      await _saveAuthData(response);
      return response.user;
    } on Failure {
      rethrow;
    } catch (e) {
      throw Failure.unknown(message: e.toString());
    }
  }
  
  /// Login user
  Future<User> login({
    required String email,
    required String password,
  }) async {
    try {
      final response = await _api.login(
        email: email,
        password: password,
      );
      
      await _saveAuthData(response);
      return response.user;
    } on Failure {
      rethrow;
    } catch (e) {
      throw Failure.unknown(message: e.toString());
    }
  }
  
  /// Logout user
  Future<void> logout() async {
    await _clearAuthData();
    _dioClient.clearTokens();
    _currentUser = null;
  }
  
  /// Fetch current user from API
  Future<User?> _fetchCurrentUser() async {
    try {
      _currentUser = await _api.getCurrentUser();
      if (_currentUser != null) {
        await _prefs.setString(
          _userKey,
          Uri(queryParameters: _currentUser!.toJson().map(
            (key, value) => MapEntry(key, value.toString()),
          )).query,
        );
      }
      return _currentUser;
    } on Failure catch (e) {
      if (e is UnauthorizedFailure) {
        await logout();
      }
      return null;
    }
  }
  
  /// Save authentication data
  Future<void> _saveAuthData(AuthResponse response) async {
    await _prefs.setString(_accessTokenKey, response.accessToken);
    await _prefs.setString(_refreshTokenKey, response.refreshToken);
    await _prefs.setString(
      _userKey,
      Uri(queryParameters: response.user.toJson().map(
        (key, value) => MapEntry(key, value.toString()),
      )).query,
    );
    
    _dioClient.setTokens(
      accessToken: response.accessToken,
      refreshToken: response.refreshToken,
    );
    
    _currentUser = response.user;
  }
  
  /// Clear authentication data
  Future<void> _clearAuthData() async {
    await _prefs.remove(_accessTokenKey);
    await _prefs.remove(_refreshTokenKey);
    await _prefs.remove(_userKey);
  }
}