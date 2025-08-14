import 'auth_repository.dart';
import '../domain/models/user.dart';
import '../domain/models/fitness_profile.dart';
import '../../../dio/dio_client.dart';
import 'package:flutter_secure_storage/flutter_secure_storage.dart';

class AuthApiRepository implements AuthRepository {
  final DioClient dio;
  final FlutterSecureStorage storage;

  AuthApiRepository({required this.dio, required this.storage});

  @override
  Future<({User user, String token})> signUp({
    required String fullName,
    required String email,
    required String password,
    required String passwordConfirm,
    required DateTime dateOfBirth,
    String? phoneNumber,
  }) async {
    final response = await dio.post('/api/auth/signup', data: {
      'fullName': fullName,
      'email': email,
      'password': password,
      'passwordConfirm': passwordConfirm,
      'dateOfBirth': dateOfBirth.toIso8601String(),
      'phoneNumber': phoneNumber,
    });
    
    return (
      user: User.fromJson(response.data['user']),
      token: response.data['token'],
    );
  }

  @override
  Future<({User user, String token, bool profileCompleted})> signIn({
    required String email,
    required String password,
  }) async {
    final response = await dio.post('/api/auth/login', data: {
      'email': email,
      'password': password,
    });
    
    return (
      user: User.fromJson(response.data['user']),
      token: response.data['token'],
      profileCompleted: response.data['profileCompleted'] ?? false,
    );
  }

  @override
  Future<void> signOut() async {
    await clearToken();
  }

  @override
  Future<User?> getCurrentUser() async {
    try {
      final response = await dio.get('/api/user/profile');
      return User.fromJson(response.data);
    } catch (e) {
      return null;
    }
  }

  @override
  Future<bool> isAuthenticated() async {
    final token = await getToken();
    return token != null;
  }

  @override
  Future<bool> getProfileStatus() async {
    try {
      final response = await dio.get('/api/user/profile-status');
      return response.data['profileCompleted'] ?? false;
    } catch (e) {
      return false;
    }
  }

  @override
  Future<FitnessProfile> setupProfile({required FitnessProfile profile}) async {
    final response = await dio.post('/api/user/setup', data: profile.toJson());
    return FitnessProfile.fromJson(response.data['profile']);
  }

  @override
  Future<FitnessProfile> updateProfile({required FitnessProfile profile}) async {
    final response = await dio.put('/api/user/profile', data: profile.toJson());
    return FitnessProfile.fromJson(response.data);
  }

  @override
  Future<void> forgotPassword({required String email}) async {
    await dio.post('/api/auth/forgot-password', data: {'email': email});
  }

  @override
  Future<void> resetPassword({
    required String token,
    required String newPassword,
    required String confirmPassword,
  }) async {
    await dio.post('/api/auth/reset-password', data: {
      'token': token,
      'newPassword': newPassword,
      'confirmPassword': confirmPassword,
    });
  }

  @override
  Future<String?> getToken() async {
    return await storage.read(key: 'auth_token');
  }

  @override
  Future<void> saveToken(String token) async {
    await storage.write(key: 'auth_token', value: token);
  }

  @override
  Future<void> clearToken() async {
    await storage.delete(key: 'auth_token');
  }
}
