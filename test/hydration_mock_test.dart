import 'package:flutter_test/flutter_test.dart';
import 'package:hive_flutter/hive_flutter.dart';

import 'package:yourfit/persistence/hive_boxes.dart';
import 'package:yourfit/features/hydration/data/mock_hydration.dart';

void main() {
	setUpAll(() async {
		await Hive.initFlutter();
		await Hive.openBox(HiveBoxes.hydrationBox);
	});

	test('mock hydration add and getToday', () async {
		final repo = MockHydrationRepository();
		final before = await repo.getToday();
		expect(before.$1, 0);
		await repo.addIntake(amountMl: 300);
		final after = await repo.getToday();
		expect(after.$1, 300);
	});
}