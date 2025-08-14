import 'dart:math';

import 'package:hive_flutter/hive_flutter.dart';

import '../../../persistence/hive_boxes.dart';
import '../domain/models/body_metric.dart';
import 'progress_repository.dart';

class MockProgressRepository implements ProgressRepository {
	final Box _box = Hive.box(HiveBoxes.progressBox);

	@override
	Future<List<BodyMetric>> query({required DateTime from, required DateTime to}) async {
		final list = (_box.get('all', defaultValue: []) as List).cast<Map>();
		final metrics = list.map((e) => BodyMetric.fromJson(Map<String, dynamic>.from(e))).toList();
		return metrics.where((m) => !m.date.isBefore(from) && !m.date.isAfter(to)).toList();
	}

	@override
	Future<BodyMetric> add(BodyMetric metric) async {
		final list = (_box.get('all', defaultValue: []) as List).cast<Map>();
		final id = Random().nextInt(999999);
		final toSave = metric.copyWith(id: id).toJson();
		list.add(toSave);
		_box.put('all', list);
		return BodyMetric.fromJson(Map<String, dynamic>.from(toSave));
	}
}