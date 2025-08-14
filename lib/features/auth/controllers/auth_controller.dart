import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../bootstrap.dart';
import '../../../services/token_storage.dart';
import '../domain/models/user.dart';

class AuthState {
	final User? currentUser;
	final bool isLoading;
	final String? errorMessage;
	final bool profileCompleted;
	const AuthState({this.currentUser, this.isLoading = false, this.errorMessage, this.profileCompleted = false});

	AuthState copyWith({User? currentUser, bool? isLoading, String? errorMessage, bool? profileCompleted}) {
		return AuthState(
			currentUser: currentUser ?? this.currentUser,
			isLoading: isLoading ?? this.isLoading,
			errorMessage: errorMessage,
			profileCompleted: profileCompleted ?? this.profileCompleted,
		);
	}
}

class AuthController extends StateNotifier<AuthState> {
	AuthController(this._ref) : super(const AuthState());
	final Ref _ref;

	Future<void> login({required String email, required String password}) async {
		state = state.copyWith(isLoading: true, errorMessage: null);
		final repos = _ref.read(repositoriesProvider);
		try {
			final (user, token, profileCompleted) = await repos.auth.login(email: email, password: password);
			await _ref.read(tokenStorageProvider).saveToken(token);
			state = state.copyWith(currentUser: user, isLoading: false, profileCompleted: profileCompleted);
		} catch (e) {
			state = state.copyWith(isLoading: false, errorMessage: _toMessage(e));
		}
	}

	Future<void> signup({required String fullName, required String email, required String password, required String confirm, required String dateOfBirth, String? phone}) async {
		state = state.copyWith(isLoading: true, errorMessage: null);
		final repos = _ref.read(repositoriesProvider);
		try {
			final (user, token) = await repos.auth.signup(
				fullName: fullName,
				email: email,
				password: password,
				passwordConfirm: confirm,
				dateOfBirth: dateOfBirth,
				phoneNumber: phone,
			);
			await _ref.read(tokenStorageProvider).saveToken(token);
			state = state.copyWith(currentUser: user, isLoading: false);
		} catch (e) {
			state = state.copyWith(isLoading: false, errorMessage: _toMessage(e));
		}
	}

	Future<void> logout() async {
		await _ref.read(tokenStorageProvider).clearToken();
		state = const AuthState();
	}

	void handleUnauthorized() {
		logout();
	}

	String _toMessage(Object e) {
		return e.toString();
	}
}

final authControllerProvider = StateNotifierProvider<AuthController, AuthState>((ref) => AuthController(ref));