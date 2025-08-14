import 'package:flutter/material.dart';

class BrowseExercisesPage extends StatelessWidget {
	const BrowseExercisesPage({super.key});

	@override
	Widget build(BuildContext context) {
		return Scaffold(
			appBar: AppBar(title: const Text('Exercises')),
			body: const Center(child: Text('Exercises list here')),
		);
	}
}