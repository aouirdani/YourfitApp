import '../domain/models/user.dart';

abstract class AuthRepository {
	Future<(User user, String token, bool profileCompleted)> login({required String email, required String password});
	Future<(User user, String token)> signup({
		required String fullName,
		required String email,
		required String password,
		required String passwordConfirm,
		required String dateOfBirth,
		String? phoneNumber,
	});
	Future<void> forgotPassword({required String email});
	Future<void> resetPassword({required String token, required String newPassword, required String confirmPassword});
	Future<User> getProfile();
	Future<bool> fetchProfileCompleted();
	Future<void> submitFitnessProfile(Map<String, dynamic> profile);
}