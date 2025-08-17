import 'package:dio/dio.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:logger/logger.dart';

import '../env/app_env.dart';

/// Custom Dio client with interceptors
class DioClient {
  late final Dio _dio;
  final Logger _logger = Logger();
  final AppEnv _env;
  String? _accessToken;
  String? _refreshToken;
  
  DioClient(this._env) {
    _dio = Dio(
      BaseOptions(
        baseUrl: _env.apiBaseUrl,
        connectTimeout: const Duration(seconds: 10),
        receiveTimeout: const Duration(seconds: 10),
        headers: {
          'Content-Type': 'application/json',
          'Accept': 'application/json',
        },
      ),
    );
    
    _setupInterceptors();
  }
  
  void _setupInterceptors() {
    _dio.interceptors.add(
      InterceptorsWrapper(
        onRequest: (options, handler) {
          // Update base URL if it has changed
          if (_dio.options.baseUrl != _env.apiBaseUrl) {
            _dio.options.baseUrl = _env.apiBaseUrl;
          }
          
          // Add auth token if available
          if (_accessToken != null) {
            options.headers['Authorization'] = 'Bearer $_accessToken';
          }
          
          _logger.d('Request: ${options.method} ${options.path}');
          handler.next(options);
        },
        onResponse: (response, handler) {
          _logger.d('Response: ${response.statusCode} ${response.requestOptions.path}');
          handler.next(response);
        },
        onError: (error, handler) async {
          _logger.e('Error: ${error.message}', error: error.error);
          
          // Handle 401 - attempt token refresh
          if (error.response?.statusCode == 401 && _refreshToken != null) {
            try {
              await _refreshAccessToken();
              // Retry the request
              final response = await _dio.request(
                error.requestOptions.path,
                options: Options(
                  method: error.requestOptions.method,
                  headers: {
                    ...error.requestOptions.headers,
                    'Authorization': 'Bearer $_accessToken',
                  },
                ),
                data: error.requestOptions.data,
                queryParameters: error.requestOptions.queryParameters,
              );
              handler.resolve(response);
              return;
            } catch (e) {
              _logger.e('Token refresh failed', error: e);
            }
          }
          
          // Retry on network errors
          if (error.type == DioExceptionType.connectionTimeout ||
              error.type == DioExceptionType.receiveTimeout ||
              error.type == DioExceptionType.connectionError) {
            final retryCount = error.requestOptions.extra['retryCount'] ?? 0;
            if (retryCount < 2) {
              error.requestOptions.extra['retryCount'] = retryCount + 1;
              _logger.d('Retrying request (attempt ${retryCount + 1})');
              
              await Future.delayed(Duration(seconds: retryCount + 1));
              
              try {
                final response = await _dio.request(
                  error.requestOptions.path,
                  options: Options(
                    method: error.requestOptions.method,
                    headers: error.requestOptions.headers,
                  ),
                  data: error.requestOptions.data,
                  queryParameters: error.requestOptions.queryParameters,
                );
                handler.resolve(response);
                return;
              } catch (e) {
                _logger.e('Retry failed', error: e);
              }
            }
          }
          
          handler.next(error);
        },
      ),
    );
    
    // Add logging interceptor
    _dio.interceptors.add(
      LogInterceptor(
        request: false,
        requestHeader: false,
        requestBody: false,
        responseHeader: false,
        responseBody: false,
        error: false,
      ),
    );
  }
  
  Future<void> _refreshAccessToken() async {
    // Mock refresh - in production, call refresh endpoint
    if (_refreshToken != null) {
      // Simulate new token
      _accessToken = 'refreshed-${DateTime.now().millisecondsSinceEpoch}';
    }
  }
  
  void setTokens({String? accessToken, String? refreshToken}) {
    _accessToken = accessToken;
    _refreshToken = refreshToken;
  }
  
  void clearTokens() {
    _accessToken = null;
    _refreshToken = null;
  }
  
  Dio get dio => _dio;
}

/// Provider for DioClient
final dioClientProvider = Provider<DioClient>((ref) {
  final env = ref.watch(appEnvProvider);
  return DioClient(env);
});