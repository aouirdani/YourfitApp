import 'dart:convert';

import 'package:dio/dio.dart';

import '../../../dio/dio_client.dart';
import '../domain/models/user.dart';
import 'auth_repository.dart';

class RestAuthRepository implements AuthRepository {
	RestAuthRepository(this._dio);
	final Dio _dio;

	@override
	Future<(User user, String token, bool profileCompleted)> login({required String email, required String password}) async {
		final resp = await _dio.post('/api/auth/login', data: {'email': email, 'password': password});
		final data = resp.data as Map<String, dynamic>;
		final user = User.fromJson(data['user'] as Map<String, dynamic>);
		final token = data['token'] as String;
		final profileCompleted = data['profileCompleted'] as bool? ?? false;
		return (user, token, profileCompleted);
	}

	@override
	Future<(User user, String token)> signup({required String fullName, required String email, required String password, required String passwordConfirm, required String dateOfBirth, String? phoneNumber}) async {
		final resp = await _dio.post('/api/auth/signup', data: {
			'fullName': fullName,
			'email': email,
			'password': password,
			'passwordConfirm': passwordConfirm,
			'dateOfBirth': dateOfBirth,
			'phoneNumber': phoneNumber,
		});
		final data = resp.data as Map<String, dynamic>;
		final user = User.fromJson(data['user'] as Map<String, dynamic>);
		final token = data['token'] as String;
		return (user, token);
	}

	@override
	Future<void> forgotPassword({required String email}) async {
		await _dio.post('/api/auth/forgot-password', data: {'email': email});
	}

	@override
	Future<void> resetPassword({required String token, required String newPassword, required String confirmPassword}) async {
		await _dio.post('/api/auth/reset-password', data: {
			'token': token,
			'newPassword': newPassword,
			'confirmPassword': confirmPassword,
		});
	}

	@override
	Future<User> getProfile() async {
		final resp = await _dio.get('/api/user/profile');
		return User.fromJson(resp.data as Map<String, dynamic>);
	}

	@override
	Future<bool> fetchProfileCompleted() async {
		final resp = await _dio.get('/api/user/profile-status');
		return (resp.data as Map<String, dynamic>)['profileCompleted'] as bool? ?? false;
	}

	@override
	Future<void> submitFitnessProfile(Map<String, dynamic> profile) async {
		await _dio.post('/api/user/setup', data: profile);
	}
}