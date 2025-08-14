/// Environment configuration for the YourFit app
/// Reads configuration from dart-define build arguments
class AppEnv {
  AppEnv._();

  /// API base URL for the backend server
  /// Can be overridden with --dart-define=API_BASE_URL=<url>
  static const String apiBaseUrl = String.fromEnvironment(
    'API_BASE_URL',
    defaultValue: 'https://yourfitsaas-production.up.railway.app',
  );

  /// Whether to use mock data instead of real API calls
  /// Can be overridden with --dart-define=USE_MOCK=true
  static const bool useMock = bool.fromEnvironment(
    'USE_MOCK',
    defaultValue: false,
  );

  /// App name
  static const String appName = 'YourFit';

  /// App version
  static const String appVersion = '1.0.0';

  /// Whether we're in debug mode
  static const bool isDebug = bool.fromEnvironment('dart.vm.product') == false;

  /// Print current configuration
  static void printConfig() {
    print('=== YourFit Environment Configuration ===');
    print('API Base URL: $apiBaseUrl');
    print('Use Mock: $useMock');
    print('Debug Mode: $isDebug');
    print('========================================');
  }
}