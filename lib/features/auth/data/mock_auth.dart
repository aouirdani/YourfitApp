import 'dart:math';

import 'package:hive_flutter/hive_flutter.dart';

import '../../../persistence/hive_boxes.dart';
import '../domain/models/user.dart';
import 'auth_repository.dart';

class MockAuthRepository implements AuthRepository {
	final Box _auth = Hive.box(HiveBoxes.mockAuthBox);

	@override
	Future<(User user, String token, bool profileCompleted)> login({required String email, required String password}) async {
		final token = 'mock-' + Random().nextInt(999999).toString();
		final user = _getOrCreateUser(email);
		final completed = _auth.get('profileCompleted_' + email, defaultValue: false) as bool;
		_auth.put('token_' + email, token);
		return (user, token, completed);
	}

	@override
	Future<(User user, String token)> signup({required String fullName, required String email, required String password, required String passwordConfirm, required String dateOfBirth, String? phoneNumber}) async {
		final user = _getOrCreateUser(email, fullName: fullName, dob: DateTime.tryParse(dateOfBirth));
		final token = 'mock-' + Random().nextInt(999999).toString();
		_auth.put('token_' + email, token);
		return (user, token);
	}

	@override
	Future<void> forgotPassword({required String email}) async {
		await Future<void>.delayed(const Duration(milliseconds: 300));
	}

	@override
	Future<void> resetPassword({required String token, required String newPassword, required String confirmPassword}) async {
		await Future<void>.delayed(const Duration(milliseconds: 300));
	}

	@override
	Future<User> getProfile() async {
		final email = _auth.get('last_email') as String?;
		if (email == null) throw StateError('No session');
		return _getOrCreateUser(email);
	}

	@override
	Future<bool> fetchProfileCompleted() async {
		final email = _auth.get('last_email') as String?;
		if (email == null) return false;
		return _auth.get('profileCompleted_' + email, defaultValue: false) as bool;
	}

	@override
	Future<void> submitFitnessProfile(Map<String, dynamic> profile) async {
		final email = _auth.get('last_email') as String?;
		if (email == null) throw StateError('No session');
		_auth.put('fitnessProfile_' + email, profile);
		_auth.put('profileCompleted_' + email, true);
	}

	User _getOrCreateUser(String email, {String? fullName, DateTime? dob}) {
		_auth.put('last_email', email);
		final map = _auth.get('user_' + email) as Map?;
		if (map != null) {
			return User(
				id: map['id'] as int,
				fullName: map['fullName'] as String,
				email: map['email'] as String,
				dateOfBirth: DateTime.parse(map['dob'] as String),
				phoneNumber: map['phone'] as String?,
				createdAt: DateTime.parse(map['createdAt'] as String),
				fitnessProfileSet: _auth.get('profileCompleted_' + email, defaultValue: false) as bool,
			);
		}
		final now = DateTime.now();
		final user = User(
			id: Random().nextInt(1000000),
			fullName: fullName ?? 'Mock User',
			email: email,
			dateOfBirth: dob ?? DateTime(now.year - 25, now.month, now.day),
			createdAt: now,
			fitnessProfileSet: false,
		);
		_auth.put('user_' + email, {
			'id': user.id,
			'fullName': user.fullName,
			'email': user.email,
			'dob': user.dateOfBirth.toIso8601String(),
			'phone': user.phoneNumber,
			'createdAt': user.createdAt.toIso8601String(),
		});
		return user;
	}
}