import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:shared_preferences/shared_preferences.dart';

import '../core/errors/failures.dart';
import '../core/networking/dio_client.dart';
import 'data/auth_api.dart';
import 'data/auth_repository.dart';
import 'domain/user.dart';

/// Provider for SharedPreferences
final sharedPreferencesProvider = Provider<SharedPreferences>((ref) {
  throw UnimplementedError('SharedPreferences not initialized');
});

/// Provider for AuthApi
final authApiProvider = Provider<AuthApi>((ref) {
  final dioClient = ref.watch(dioClientProvider);
  return AuthApi(dioClient);
});

/// Provider for AuthRepository
final authRepositoryProvider = Provider<AuthRepository>((ref) {
  final api = ref.watch(authApiProvider);
  final dioClient = ref.watch(dioClientProvider);
  final prefs = ref.watch(sharedPreferencesProvider);
  
  return AuthRepository(
    api: api,
    dioClient: dioClient,
    prefs: prefs,
  );
});

/// Auth state enum
enum AuthStatus {
  initial,
  loading,
  authenticated,
  unauthenticated,
  error,
}

/// Auth state class
class AuthState {
  final AuthStatus status;
  final User? user;
  final Failure? failure;
  final bool isFirstRun;
  
  const AuthState({
    this.status = AuthStatus.initial,
    this.user,
    this.failure,
    this.isFirstRun = true,
  });
  
  AuthState copyWith({
    AuthStatus? status,
    User? user,
    Failure? failure,
    bool? isFirstRun,
  }) {
    return AuthState(
      status: status ?? this.status,
      user: user ?? this.user,
      failure: failure ?? this.failure,
      isFirstRun: isFirstRun ?? this.isFirstRun,
    );
  }
}

/// Auth state notifier
class AuthNotifier extends StateNotifier<AuthState> {
  final AuthRepository _repository;
  
  AuthNotifier(this._repository) : super(const AuthState());
  
  /// Initialize auth state
  Future<void> initialize() async {
    state = state.copyWith(status: AuthStatus.loading);
    
    await _repository.initialize();
    
    if (_repository.isAuthenticated) {
      state = state.copyWith(
        status: AuthStatus.authenticated,
        user: _repository.currentUser,
        isFirstRun: _repository.isFirstRun,
      );
    } else {
      state = state.copyWith(
        status: AuthStatus.unauthenticated,
        isFirstRun: _repository.isFirstRun,
      );
    }
  }
  
  /// Complete first run
  Future<void> completeFirstRun() async {
    await _repository.completeFirstRun();
    state = state.copyWith(isFirstRun: false);
  }
  
  /// Login user
  Future<void> login({
    required String email,
    required String password,
  }) async {
    state = state.copyWith(status: AuthStatus.loading);
    
    try {
      final user = await _repository.login(
        email: email,
        password: password,
      );
      
      state = state.copyWith(
        status: AuthStatus.authenticated,
        user: user,
        failure: null,
      );
    } on Failure catch (e) {
      state = state.copyWith(
        status: AuthStatus.error,
        failure: e,
      );
    }
  }
  
  /// Register user
  Future<void> register({
    required String email,
    required String password,
    required String username,
  }) async {
    state = state.copyWith(status: AuthStatus.loading);
    
    try {
      final user = await _repository.register(
        email: email,
        password: password,
        username: username,
      );
      
      state = state.copyWith(
        status: AuthStatus.authenticated,
        user: user,
        failure: null,
      );
    } on Failure catch (e) {
      state = state.copyWith(
        status: AuthStatus.error,
        failure: e,
      );
    }
  }
  
  /// Logout user
  Future<void> logout() async {
    await _repository.logout();
    state = const AuthState(status: AuthStatus.unauthenticated);
  }
}

/// Auth state provider
final authStateProvider = StateNotifierProvider<AuthNotifier, AuthState>((ref) {
  final repository = ref.watch(authRepositoryProvider);
  return AuthNotifier(repository);
});