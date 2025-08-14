import 'dart:async';
import 'package:flutter_secure_storage/flutter_secure_storage.dart';
import '../../../services/persistence/hive_boxes.dart';
import '../domain/models/user.dart';
import '../domain/models/fitness_profile.dart';
import 'auth_repository.dart';

/// Mock implementation of AuthRepository for offline mode
class MockAuthRepository implements AuthRepository {
  final FlutterSecureStorage _storage = const FlutterSecureStorage();
  static const String _tokenKey = 'mock_auth_token';
  static const String _userKey = 'mock_current_user';
  
  @override
  Future<({User user, String token})> signUp({
    required String fullName,
    required String email,
    required String password,
    required String passwordConfirm,
    required DateTime dateOfBirth,
    String? phoneNumber,
  }) async {
    await Future.delayed(const Duration(seconds: 1));
    
    final user = User(
      id: DateTime.now().millisecondsSinceEpoch,
      fullName: fullName,
      email: email,
      dateOfBirth: dateOfBirth,
      phoneNumber: phoneNumber,
      createdAt: DateTime.now(),
      fitnessProfileSet: false,
    );
    
    final token = 'mock_token_${DateTime.now().millisecondsSinceEpoch}';
    
    await saveToken(token);
    await HiveBoxes.user.put(_userKey, user.toJson());
    
    return (user: user, token: token);
  }
  
  @override
  Future<({User user, String token, bool profileCompleted})> signIn({
    required String email,
    required String password,
  }) async {
    await Future.delayed(const Duration(seconds: 1));
    
    // In mock mode, accept any credentials
    final existingUser = await getCurrentUser();
    final user = existingUser ?? User(
      id: 1,
      fullName: 'Test User',
      email: email,
      dateOfBirth: DateTime(1990, 1, 1),
      createdAt: DateTime.now(),
      fitnessProfileSet: false,
    );
    
    final token = 'mock_token_${DateTime.now().millisecondsSinceEpoch}';
    
    await saveToken(token);
    await HiveBoxes.user.put(_userKey, user.toJson());
    
    return (
      user: user,
      token: token,
      profileCompleted: user.fitnessProfileSet,
    );
  }
  
  @override
  Future<void> signOut() async {
    await clearToken();
    await HiveBoxes.user.delete(_userKey);
  }
  
  @override
  Future<User?> getCurrentUser() async {
    final userData = HiveBoxes.user.get(_userKey);
    if (userData != null) {
      return User.fromJson(Map<String, dynamic>.from(userData));
    }
    return null;
  }
  
  @override
  Future<bool> isAuthenticated() async {
    final token = await getToken();
    return token != null && token.isNotEmpty;
  }
  
  @override
  Future<bool> getProfileStatus() async {
    final user = await getCurrentUser();
    return user?.fitnessProfileSet ?? false;
  }
  
  @override
  Future<FitnessProfile> setupProfile({
    required FitnessProfile profile,
  }) async {
    await Future.delayed(const Duration(seconds: 1));
    
    await HiveBoxes.profile.put('fitness_profile', profile.toJson());
    
    final user = await getCurrentUser();
    if (user != null) {
      final updatedUser = user.copyWith(fitnessProfileSet: true);
      await HiveBoxes.user.put(_userKey, updatedUser.toJson());
    }
    
    return profile;
  }
  
  @override
  Future<FitnessProfile> updateProfile({
    required FitnessProfile profile,
  }) async {
    await Future.delayed(const Duration(milliseconds: 500));
    
    await HiveBoxes.profile.put('fitness_profile', profile.toJson());
    
    return profile;
  }
  
  @override
  Future<void> forgotPassword({required String email}) async {
    await Future.delayed(const Duration(seconds: 1));
    // In mock mode, just simulate success
  }
  
  @override
  Future<void> resetPassword({
    required String token,
    required String newPassword,
    required String confirmPassword,
  }) async {
    await Future.delayed(const Duration(seconds: 1));
    // In mock mode, just simulate success
  }
  
  @override
  Future<String?> getToken() async {
    return await _storage.read(key: _tokenKey);
  }
  
  @override
  Future<void> saveToken(String token) async {
    await _storage.write(key: _tokenKey, value: token);
  }
  
  @override
  Future<void> clearToken() async {
    await _storage.delete(key: _tokenKey);
  }
}
