import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';

import '../../../bootstrap.dart';

class OnboardingFlow extends ConsumerStatefulWidget {
	const OnboardingFlow({super.key});

	@override
	ConsumerState<OnboardingFlow> createState() => _OnboardingFlowState();
}

class _OnboardingFlowState extends ConsumerState<OnboardingFlow> {
	final _formKey = GlobalKey<FormState>();
	final _heightCtrl = TextEditingController();
	final _weightCtrl = TextEditingController();
	String _gender = 'Homme';
	String _goal = 'Maintien';
	int _weekly = 3;
	bool _saving = false;
	String? _error;

	@override
	Widget build(BuildContext context) {
		return Scaffold(
			appBar: AppBar(title: const Text('Setup Profile')),
			body: Form(
				key: _formKey,
				child: ListView(
					padding: const EdgeInsets.all(16),
					children: [
						TextFormField(controller: _heightCtrl, decoration: const InputDecoration(labelText: 'Height (cm)'), keyboardType: TextInputType.number),
						TextFormField(controller: _weightCtrl, decoration: const InputDecoration(labelText: 'Weight (kg)'), keyboardType: TextInputType.number),
						DropdownButtonFormField<String>(
							value: _gender,
							items: ['Homme', 'Femme', 'Autre'].map((e) => DropdownMenuItem(value: e, child: Text(e))).toList(),
							onChanged: (v) => setState(() => _gender = v ?? 'Homme'),
							decoration: const InputDecoration(labelText: 'Gender'),
						),
						DropdownButtonFormField<String>(
							value: _goal,
							items: ['Perte de poids', 'Prise de muscle', 'Endurance', 'Maintien', 'Force'].map((e) => DropdownMenuItem(value: e, child: Text(e))).toList(),
							onChanged: (v) => setState(() => _goal = v ?? 'Maintien'),
							decoration: const InputDecoration(labelText: 'Primary Goal'),
						),
						Slider(
							value: _weekly.toDouble(),
							min: 1,
							max: 7,
							divisions: 6,
							label: _weekly.toString() + ' workouts / week',
							onChanged: (v) => setState(() => _weekly = v.round()),
						),
						if (_error != null) Text(_error!, style: TextStyle(color: Theme.of(context).colorScheme.error)),
						const SizedBox(height: 12),
						FilledButton(
							onPressed: _saving ? null : () async {
								setState(() => _saving = true);
								try {
									final repos = ref.read(repositoriesProvider);
									await repos.auth.submitFitnessProfile({
										'height': double.tryParse(_heightCtrl.text) ?? 175,
										'heightUnit': 'cm',
										'weight': double.tryParse(_weightCtrl.text) ?? 70,
										'weightUnit': 'kg',
										'gender': _gender,
										'primaryGoal': _goal,
										'weeklyWorkoutGoal': _weekly,
									});
									if (mounted) context.go('/');
								} catch (e) {
									setState(() => _error = e.toString());
								} finally {
									setState(() => _saving = false);
								}
							},
							child: _saving ? const CircularProgressIndicator() : const Text('Finish'),
						),
					],
				),
			),
		);
	}
}