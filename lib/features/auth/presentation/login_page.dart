import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';

import '../../../common/utils/validators.dart';
import '../controllers/auth_controller.dart';

class LoginPage extends ConsumerStatefulWidget {
	const LoginPage({super.key});

	@override
	ConsumerState<LoginPage> createState() => _LoginPageState();
}

class _LoginPageState extends ConsumerState<LoginPage> {
	final _formKey = GlobalKey<FormState>();
	final _emailCtrl = TextEditingController();
	final _passwordCtrl = TextEditingController();

	@override
	Widget build(BuildContext context) {
		final auth = ref.watch(authControllerProvider);
		return Scaffold(
			appBar: AppBar(title: const Text('Login')),
			body: Form(
				key: _formKey,
				child: Padding(
					padding: const EdgeInsets.all(16.0),
					child: Column(
						children: [
							TextFormField(
								controller: _emailCtrl,
								decoration: const InputDecoration(labelText: 'Email'),
								validator: Validators.email,
							),
							TextFormField(
								controller: _passwordCtrl,
								obscureText: true,
								decoration: const InputDecoration(labelText: 'Password'),
								validator: Validators.password,
							),
							const SizedBox(height: 16),
							if (auth.errorMessage != null) Text(auth.errorMessage!, style: TextStyle(color: Theme.of(context).colorScheme.error)),
							const SizedBox(height: 8),
							FilledButton(
								onPressed: auth.isLoading ? null : () async {
									if (_formKey.currentState!.validate()) {
										await ref.read(authControllerProvider.notifier).login(
											email: _emailCtrl.text.trim(),
											password: _passwordCtrl.text,
										);
										if (mounted && ref.read(authControllerProvider).currentUser != null) {
											if (ref.read(authControllerProvider).profileCompleted) {
												context.go('/');
											} else {
												context.go('/onboarding');
											}
										}
									}
								},
								child: auth.isLoading ? const CircularProgressIndicator() : const Text('Sign in'),
							),
							TextButton(onPressed: () => context.go('/forgot'), child: const Text('Forgot password?')),
							TextButton(onPressed: () => context.go('/signup'), child: const Text('Create account')),
						],
					),
				),
			),
		);
	}
}