import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../common/extensions/date_ext.dart';
import '../controllers/nutrition_controller.dart';
import 'log_meal_page.dart';

class DailySummaryPage extends ConsumerStatefulWidget {
	const DailySummaryPage({super.key});

	@override
	ConsumerState<DailySummaryPage> createState() => _DailySummaryPageState();
}

class _DailySummaryPageState extends ConsumerState<DailySummaryPage> {
	late String _ymd;

	@override
	void initState() {
		super.initState();
		_ymd = DateTime.now().yMd();
		Future.microtask(() => ref.read(nutritionControllerProvider.notifier).loadDay(_ymd));
	}

	@override
	Widget build(BuildContext context) {
		final state = ref.watch(nutritionControllerProvider);
		final meals = (state.day?['meals'] as List?)?.cast<Map<String, dynamic>>() ?? <Map<String, dynamic>>[];
		return Scaffold(
			appBar: AppBar(title: const Text('Nutrition')),
			body: RefreshIndicator(
				onRefresh: () => ref.read(nutritionControllerProvider.notifier).loadDay(_ymd),
				child: ListView(
					padding: const EdgeInsets.all(16),
					children: [
						for (final m in meals)
							Card(
								child: ListTile(
									title: Text(m['type'] as String),
									subtitle: Text(((m['totals'] as Map)['kcal'] as num?)?.toStringAsFixed(0) ?? '0' + ' kcal'),
									trailing: IconButton(
										icon: const Icon(Icons.add),
										onPressed: () => Navigator.push(context, MaterialPageRoute(builder: (_) => LogMealPage(date: _ymd, mealId: m['id'] as int))),
									),
								),
							),
					],
				),
			),
			floatingActionButton: FloatingActionButton(
				onPressed: () async {
					final type = await _chooseMealType(context);
					if (type != null) {
						await ref.read(nutritionControllerProvider.notifier).createMeal(date: _ymd, type: type);
					}
				},
				child: const Icon(Icons.add),
			),
		);
	}

	Future<String?> _chooseMealType(BuildContext context) => showDialog<String>(
		context: context,
		builder: (c) => SimpleDialog(
			title: const Text('Select meal type'),
			children: [
				for (final t in ['Breakfast', 'Lunch', 'Dinner', 'Snack'])
					SimpleDialogOption(onPressed: () => Navigator.pop(c, t), child: Text(t)),
			],
		),
	);
}