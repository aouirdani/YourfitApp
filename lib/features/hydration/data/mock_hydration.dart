import 'dart:math';

import 'package:hive_flutter/hive_flutter.dart';

import '../../../persistence/hive_boxes.dart';
import '../domain/models/hydration_intake.dart';
import 'hydration_repository.dart';

class MockHydrationRepository implements HydrationRepository {
	final Box _box = Hive.box(HiveBoxes.hydrationBox);

	@override
	Future<(int totalMl, List<HydrationIntake> items)> getToday() async {
		final todayKey = _dayKey(DateTime.now());
		final list = (_box.get(todayKey, defaultValue: []) as List)
			.map((e) => HydrationIntake.fromJson(Map<String, dynamic>.from(e as Map)))
			.toList();
		final total = list.fold<int>(0, (acc, e) => acc + e.amountMl);
		return (total, list);
	}

	@override
	Future<HydrationIntake> addIntake({required int amountMl, DateTime? loggedAt}) async {
		final todayKey = _dayKey(DateTime.now());
		final list = (_box.get(todayKey, defaultValue: []) as List).cast<Map>();
		final intake = HydrationIntake(id: Random().nextInt(9999999), amountMl: amountMl, loggedAt: loggedAt ?? DateTime.now());
		list.add(intake.toJson());
		_box.put(todayKey, list);
		return intake;
	}

	@override
	Future<void> deleteIntake(int id) async {
		final todayKey = _dayKey(DateTime.now());
		final list = (_box.get(todayKey, defaultValue: []) as List).cast<Map>();
		list.removeWhere((e) => e['id'] == id);
		_box.put(todayKey, list);
	}

	String _dayKey(DateTime d) => d.toIso8601String().split('T').first;
}