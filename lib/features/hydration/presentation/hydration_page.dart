import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../controllers/hydration_controller.dart';

class HydrationPage extends ConsumerWidget {
	const HydrationPage({super.key});

	@override
	Widget build(BuildContext context, WidgetRef ref) {
		final state = ref.watch(hydrationControllerProvider);
		return Scaffold(
			appBar: AppBar(title: const Text('Hydration')),
			body: RefreshIndicator(
				onRefresh: () => ref.read(hydrationControllerProvider.notifier).fetchToday(),
				child: ListView(
					padding: const EdgeInsets.all(16),
					children: [
						Text('Today total: ' + state.totalMl.toString() + ' ml', style: Theme.of(context).textTheme.titleLarge),
						const SizedBox(height: 12),
						Wrap(
							spacing: 8,
							children: [200, 300, 500].map((ml) => FilledButton.tonal(
								onPressed: () => ref.read(hydrationControllerProvider.notifier).quickAdd(ml),
								child: Text('+' + ml.toString() + ' ml'),
							)).toList(),
						),
						const SizedBox(height: 16),
						if (state.loading) const Center(child: CircularProgressIndicator()),
						for (final item in state.items)
							ListTile(
								title: Text(item.amountMl.toString() + ' ml'),
								subtitle: Text(item.loggedAt.toLocal().toString()),
								trailing: IconButton(
									icon: const Icon(Icons.undo),
									onPressed: () => ref.read(hydrationControllerProvider.notifier).delete(item.id, item.amountMl),
								),
							),
					],
				),
			),
			floatingActionButton: FloatingActionButton(
				onPressed: () async {
					final ml = await _promptMl(context);
					if (ml != null) {
						ref.read(hydrationControllerProvider.notifier).quickAdd(ml);
					}
				},
				child: const Icon(Icons.add),
			),
		);
	}

	Future<int?> _promptMl(BuildContext context) async {
		final controller = TextEditingController();
		return showDialog<int>(
			context: context,
			builder: (c) => AlertDialog(
				title: const Text('Add Intake'),
				content: TextField(controller: controller, keyboardType: TextInputType.number, decoration: const InputDecoration(hintText: 'Amount in ml')),
				actions: [
					TextButton(onPressed: () => Navigator.pop(c), child: const Text('Cancel')),
					TextButton(onPressed: () => Navigator.pop(c, int.tryParse(controller.text)), child: const Text('Add')),
				],
			),
		);
	}
}