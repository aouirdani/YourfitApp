import 'package:flutter/material.dart';

class ProgressPage extends StatefulWidget {
	const ProgressPage({super.key});

	@override
	State<ProgressPage> createState() => _ProgressPageState();
}

class _ProgressPageState extends State<ProgressPage> {
	@override
	Widget build(BuildContext context) {
		return Scaffold(
			appBar: AppBar(title: const Text('Progress')),
			body: ListView(
				padding: const EdgeInsets.all(16),
				children: const [
					SizedBox(height: 180, child: Center(child: Text('Weight Chart'))),
					SizedBox(height: 12),
					ListTile(title: Text('Today'), subtitle: Text('Tap + to add body metrics')),
				],
			),
			floatingActionButton: FloatingActionButton(
				onPressed: () {},
				child: const Icon(Icons.add),
			),
		);
	}
}