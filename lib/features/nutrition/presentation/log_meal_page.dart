import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../bootstrap.dart';
import '../controllers/nutrition_controller.dart';

class LogMealPage extends ConsumerStatefulWidget {
	const LogMealPage({super.key, required this.date, required this.mealId});
	final String date;
	final int mealId;

	@override
	ConsumerState<LogMealPage> createState() => _LogMealPageState();
}

class _LogMealPageState extends ConsumerState<LogMealPage> {
	final _queryCtrl = TextEditingController();
	int _grams = 100;
	List<Map<String, dynamic>> _results = [];
	bool _loading = false;

	@override
	Widget build(BuildContext context) {
		return Scaffold(
			appBar: AppBar(title: const Text('Add Food')),
			body: Padding(
				padding: const EdgeInsets.all(16),
				child: Column(
					children: [
						TextField(controller: _queryCtrl, decoration: const InputDecoration(labelText: 'Search foods')),
						Row(
							children: [
								Expanded(
									child: Slider(
										value: _grams.toDouble(), min: 10, max: 500, divisions: 49, label: _grams.toString() + ' g',
										onChanged: (v) => setState(() => _grams = v.round()),
									),
								),
								Text(_grams.toString() + ' g'),
							],
						),
						FilledButton(
							onPressed: _loading ? null : () async {
								setState(() => _loading = true);
								try {
									final repos = ref.read(repositoriesProvider);
									final foods = await repos.nutrition.searchFoods(_queryCtrl.text.trim());
									setState(() => _results = foods.map((f) => f.toJson()).toList());
								} finally {
									setState(() => _loading = false);
								}
							},
							child: _loading ? const CircularProgressIndicator() : const Text('Search'),
						),
						const SizedBox(height: 12),
						Expanded(
							child: ListView.builder(
								itemCount: _results.length,
								itemBuilder: (c, i) {
									final f = _results[i];
									return ListTile(
										title: Text(f['name'] as String),
										subtitle: Text((f['kcal_per_100g'] as num).toString() + ' kcal / 100g'),
										onTap: () async {
											await ref.read(nutritionControllerProvider.notifier).addItem(mealId: widget.mealId, foodId: f['id'] as int, grams: _grams);
											if (mounted) Navigator.pop(context);
										},
									);
								},
							),
						),
					],
				),
			),
		);
	}
}