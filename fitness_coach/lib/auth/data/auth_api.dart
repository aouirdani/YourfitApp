import 'package:dio/dio.dart';

import '../../core/errors/failures.dart';
import '../../core/networking/dio_client.dart';
import '../domain/user.dart';

/// Auth API client for authentication endpoints
class AuthApi {
  final DioClient _dioClient;
  
  AuthApi(this._dioClient);
  
  /// Register a new user
  Future<AuthResponse> register({
    required String email,
    required String password,
    required String username,
  }) async {
    try {
      final response = await _dioClient.dio.post(
        '/auth/register',
        data: {
          'email': email,
          'password': password,
          'username': username,
        },
      );
      
      return AuthResponse.fromJson(response.data);
    } on DioException catch (e) {
      throw _handleError(e);
    }
  }
  
  /// Login an existing user
  Future<AuthResponse> login({
    required String email,
    required String password,
  }) async {
    try {
      final response = await _dioClient.dio.post(
        '/auth/login',
        data: {
          'email': email,
          'password': password,
        },
      );
      
      return AuthResponse.fromJson(response.data);
    } on DioException catch (e) {
      throw _handleError(e);
    }
  }
  
  /// Get current user profile
  Future<User> getCurrentUser() async {
    try {
      final response = await _dioClient.dio.get('/auth/me');
      return User.fromJson(response.data);
    } on DioException catch (e) {
      throw _handleError(e);
    }
  }
  
  /// Handle API errors
  Failure _handleError(DioException error) {
    if (error.response != null) {
      final statusCode = error.response!.statusCode;
      final data = error.response!.data;
      final message = data is Map ? (data['message'] ?? 'Server error') : 'Server error';
      
      switch (statusCode) {
        case 401:
          return const Failure.unauthorized();
        case 400:
        case 409:
          return Failure.validation(message: message);
        case 500:
        case 502:
        case 503:
          return Failure.server(message: message, statusCode: statusCode);
        default:
          return Failure.unknown(message: message);
      }
    }
    
    if (error.type == DioExceptionType.connectionTimeout ||
        error.type == DioExceptionType.receiveTimeout ||
        error.type == DioExceptionType.connectionError) {
      return const Failure.network(message: 'Network connection error');
    }
    
    return Failure.unknown(message: error.message ?? 'Unknown error');
  }
}