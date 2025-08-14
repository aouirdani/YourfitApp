import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';

import '../services/token_storage.dart';
import '../bootstrap.dart';
import '../features/auth/presentation/login_page.dart';
import '../features/auth/presentation/signup_page.dart';
import '../features/auth/presentation/forgot_password_page.dart';
import '../features/onboarding/presentation/onboarding_flow.dart';
import '../features/dashboard/presentation/dashboard_page.dart';

final authGateNotifierProvider = Provider<_AuthGateNotifier>((ref) => _AuthGateNotifier(ref));

class _AuthGateNotifier extends ChangeNotifier {
	_AuthGateNotifier(this._ref);
	final Ref _ref;
	void notifyAuthChanged() => notifyListeners();
}

final appRouterProvider = Provider<GoRouter>((ref) {
	final notifier = ref.watch(authGateNotifierProvider);
	return GoRouter(
		initialLocation: '/splash',
		refreshListenable: notifier,
		redirect: (context, state) async {
			final token = await ref.read(tokenStorageProvider).readToken();
			final isAuthRoute = state.matchedLocation.startsWith('/login') || state.matchedLocation.startsWith('/signup') || state.matchedLocation.startsWith('/forgot');
			if (token == null || token.isEmpty) {
				return isAuthRoute ? null : '/login';
			}
			if (state.matchedLocation == '/splash' || isAuthRoute) {
				bool completed = false;
				try {
					completed = await ref.read(repositoriesProvider).auth.fetchProfileCompleted();
				} catch (_) {}
				return completed ? '/' : '/onboarding';
			}
			return null;
		},
		routes: [
			GoRoute(
				path: '/splash',
				builder: (context, state) => const _SplashPage(),
			),
			GoRoute(path: '/login', builder: (context, state) => const LoginPage()),
			GoRoute(path: '/signup', builder: (context, state) => const SignUpPage()),
			GoRoute(path: '/forgot', builder: (context, state) => const ForgotPasswordPage()),
			GoRoute(path: '/onboarding', builder: (context, state) => const OnboardingFlow()),
			GoRoute(path: '/', builder: (context, state) => const DashboardPage()),
		],
	);
});

class _SplashPage extends StatelessWidget {
	const _SplashPage();
	@override
	Widget build(BuildContext context) {
		return const Scaffold(body: Center(child: CircularProgressIndicator()));
	}
}