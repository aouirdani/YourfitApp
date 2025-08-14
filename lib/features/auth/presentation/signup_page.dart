import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';

import '../../../common/utils/validators.dart';
import '../controllers/auth_controller.dart';

class SignUpPage extends ConsumerStatefulWidget {
	const SignUpPage({super.key});

	@override
	ConsumerState<SignUpPage> createState() => _SignUpPageState();
}

class _SignUpPageState extends ConsumerState<SignUpPage> {
	final _formKey = GlobalKey<FormState>();
	final _nameCtrl = TextEditingController();
	final _emailCtrl = TextEditingController();
	final _passwordCtrl = TextEditingController();
	final _confirmCtrl = TextEditingController();
	DateTime? _dob;

	@override
	Widget build(BuildContext context) {
		final auth = ref.watch(authControllerProvider);
		return Scaffold(
			appBar: AppBar(title: const Text('Sign Up')),
			body: Form(
				key: _formKey,
				child: ListView(
					padding: const EdgeInsets.all(16),
					children: [
						TextFormField(controller: _nameCtrl, decoration: const InputDecoration(labelText: 'Full name'), validator: (v) => Validators.notEmpty(v, field: 'Full name')),
						TextFormField(controller: _emailCtrl, decoration: const InputDecoration(labelText: 'Email'), validator: Validators.email),
						TextFormField(controller: _passwordCtrl, obscureText: true, decoration: const InputDecoration(labelText: 'Password'), validator: Validators.password),
						TextFormField(controller: _confirmCtrl, obscureText: true, decoration: const InputDecoration(labelText: 'Confirm password'), validator: (v) => Validators.confirmPassword(v, _passwordCtrl.text)),
						ListTile(
							title: Text(_dob == null ? 'Date of birth' : _dob!.toLocal().toString().split(' ').first),
							trailing: const Icon(Icons.calendar_month),
							onTap: () async {
								final picked = await showDatePicker(context: context, initialDate: DateTime(2000, 1, 1), firstDate: DateTime(1900), lastDate: DateTime.now());
								if (picked != null) setState(() => _dob = picked);
							},
						),
						const SizedBox(height: 12),
						FilledButton(
							onPressed: auth.isLoading ? null : () async {
								if (_formKey.currentState!.validate() && _dob != null) {
									await ref.read(authControllerProvider.notifier).signup(
										fullName: _nameCtrl.text.trim(),
										email: _emailCtrl.text.trim(),
										password: _passwordCtrl.text,
										confirm: _confirmCtrl.text,
										dateOfBirth: _dob!.toIso8601String(),
									);
									if (mounted && ref.read(authControllerProvider).currentUser != null) {
										context.go('/onboarding');
									}
								}
							},
							child: auth.isLoading ? const CircularProgressIndicator() : const Text('Create account'),
						),
						TextButton(onPressed: () => context.go('/login'), child: const Text('Back to login')),
					],
				),
			),
		);
	}
}