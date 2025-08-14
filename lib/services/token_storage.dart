import 'package:flutter_secure_storage/flutter_secure_storage.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

class TokenStorage {
	static const String _keyJwt = 'jwt_token';
	final FlutterSecureStorage _secureStorage;

	const TokenStorage(this._secureStorage);

	Future<void> saveToken(String token) async {
		await _secureStorage.write(key: _keyJwt, value: token);
	}

	Future<String?> readToken() async {
		return _secureStorage.read(key: _keyJwt);
	}

	Future<void> clearToken() async {
		await _secureStorage.delete(key: _keyJwt);
	}
}

final tokenStorageProvider = Provider<TokenStorage>((ref) {
	return const TokenStorage(FlutterSecureStorage());
});