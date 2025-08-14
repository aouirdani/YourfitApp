import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../services/notifications/local_notifications.dart';
import '../../../persistence/hive_boxes.dart';
import '../../../bootstrap.dart';
import '../../../services/token_storage.dart';

class SettingsPage extends ConsumerStatefulWidget {
	const SettingsPage({super.key});

	@override
	ConsumerState<SettingsPage> createState() => _SettingsPageState();
}

class _SettingsPageState extends ConsumerState<SettingsPage> {
	bool _hydrationReminders = false;
	int _intervalMinutes = 120;

	@override
	Widget build(BuildContext context) {
		return Scaffold(
			appBar: AppBar(title: const Text('Settings')),
			body: ListView(
				children: [
					SwitchListTile(
						title: const Text('Hydration reminders'),
						value: _hydrationReminders,
						onChanged: (v) async {
							setState(() => _hydrationReminders = v);
							if (v) {
								await LocalNotificationsService.instance.scheduleHydrationReminder(id: 1, interval: Duration(minutes: _intervalMinutes));
							} else {
								await LocalNotificationsService.instance.cancel(1);
							}
						},
					),
					ListTile(
						title: const Text('Reminder interval (minutes)'),
						subtitle: Text(_intervalMinutes.toString()),
						onTap: () async {
							final value = await _promptInterval(context, _intervalMinutes);
							if (value != null) setState(() => _intervalMinutes = value);
						},
					),
					ListTile(
						title: const Text('Clear local cache'),
						onTap: () async {
							await _clearHive();
							if (mounted) ScaffoldMessenger.of(context).showSnackBar(const SnackBar(content: Text('Cache cleared')));
						},
					),
					ListTile(
						title: const Text('Sign out'),
						onTap: () async {
							await ref.read(tokenStorageProvider).clearToken();
							if (mounted) Navigator.of(context).pushNamedAndRemoveUntil('/login', (_) => false);
						},
					),
				],
			),
		);
	}

	Future<void> _clearHive() async {
		await Future.wait([
			Hive.box(HiveBoxes.mockAuthBox).clear(),
			Hive.box(HiveBoxes.hydrationBox).clear(),
			Hive.box(HiveBoxes.nutritionMealsBox).clear(),
			Hive.box(HiveBoxes.foodsBox).clear(),
			Hive.box(HiveBoxes.workoutsBox).clear(),
			Hive.box(HiveBoxes.exercisesBox).clear(),
			Hive.box(HiveBoxes.workoutSessionsBox).clear(),
			Hive.box(HiveBoxes.progressBox).clear(),
			Hive.box(HiveBoxes.settingsBox).clear(),
		]);
	}

	Future<int?> _promptInterval(BuildContext context, int current) async {
		final ctrl = TextEditingController(text: current.toString());
		return showDialog<int>(
			context: context,
			builder: (c) => AlertDialog(
				title: const Text('Reminder interval'),
				content: TextField(controller: ctrl, keyboardType: TextInputType.number),
				actions: [
					TextButton(onPressed: () => Navigator.pop(c), child: const Text('Cancel')),
					TextButton(onPressed: () => Navigator.pop(c, int.tryParse(ctrl.text)), child: const Text('Save')),
				],
			),
		);
	}
}