// ignore_for_file: constant_identifier_names

class AppEnv {
	static const String _defaultApiBaseUrl = 'https://yourfitsaas-production.up.railway.app';

	static const String apiBaseUrl = String.fromEnvironment(
		'API_BASE_URL', defaultValue: _defaultApiBaseUrl,
	);

	static const bool useMock = bool.fromEnvironment('USE_MOCK', defaultValue: false);
}