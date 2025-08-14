import '../domain/models/user.dart';
import '../domain/models/fitness_profile.dart';

/// Authentication repository interface
abstract class AuthRepository {
  /// Sign up a new user
  Future<({User user, String token})> signUp({
    required String fullName,
    required String email,
    required String password,
    required String passwordConfirm,
    required DateTime dateOfBirth,
    String? phoneNumber,
  });

  /// Sign in an existing user
  Future<({User user, String token, bool profileCompleted})> signIn({
    required String email,
    required String password,
  });

  /// Sign out the current user
  Future<void> signOut();

  /// Get the current user
  Future<User?> getCurrentUser();

  /// Check if user is authenticated
  Future<bool> isAuthenticated();

  /// Get profile completion status
  Future<bool> getProfileStatus();

  /// Setup fitness profile
  Future<FitnessProfile> setupProfile({
    required FitnessProfile profile,
  });

  /// Update fitness profile
  Future<FitnessProfile> updateProfile({
    required FitnessProfile profile,
  });

  /// Forgot password
  Future<void> forgotPassword({
    required String email,
  });

  /// Reset password
  Future<void> resetPassword({
    required String token,
    required String newPassword,
    required String confirmPassword,
  });

  /// Get stored token
  Future<String?> getToken();

  /// Save token
  Future<void> saveToken(String token);

  /// Clear token
  Future<void> clearToken();
}