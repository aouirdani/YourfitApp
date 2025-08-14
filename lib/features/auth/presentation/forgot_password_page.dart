import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../common/utils/validators.dart';
import '../../../bootstrap.dart';

class ForgotPasswordPage extends ConsumerStatefulWidget {
	const ForgotPasswordPage({super.key});

	@override
	ConsumerState<ForgotPasswordPage> createState() => _ForgotPasswordPageState();
}

class _ForgotPasswordPageState extends ConsumerState<ForgotPasswordPage> {
	final _formKey = GlobalKey<FormState>();
	final _emailCtrl = TextEditingController();
	bool _loading = false;
	String? _message;

	@override
	Widget build(BuildContext context) {
		return Scaffold(
			appBar: AppBar(title: const Text('Forgot Password')),
			body: Form(
				key: _formKey,
				child: Padding(
					padding: const EdgeInsets.all(16.0),
					child: Column(
						children: [
							TextFormField(controller: _emailCtrl, decoration: const InputDecoration(labelText: 'Email'), validator: Validators.email),
							const SizedBox(height: 12),
							if (_message != null) Text(_message!),
							const SizedBox(height: 12),
							FilledButton(
								onPressed: _loading ? null : () async {
									if (_formKey.currentState!.validate()) {
										setState(() => _loading = true);
										try {
											final repos = ref.read(repositoriesProvider);
											await repos.auth.forgotPassword(email: _emailCtrl.text.trim());
											setState(() => _message = 'If the email exists, a reset link has been sent.');
										} catch (e) {
											setState(() => _message = e.toString());
										} finally {
											setState(() => _loading = false);
										}
									}
								},
								child: _loading ? const CircularProgressIndicator() : const Text('Send reset link'),
							),
						],
					),
				),
			),
		);
	}
}