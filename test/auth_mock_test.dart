import 'package:flutter_test/flutter_test.dart';
import 'package:hive_flutter/hive_flutter.dart';

import 'package:yourfit/persistence/hive_boxes.dart';
import 'package:yourfit/features/auth/data/mock_auth.dart';

void main() {
	setUpAll(() async {
		await Hive.initFlutter();
		await Hive.openBox(HiveBoxes.mockAuthBox);
	});

	test('mock auth login and profile status', () async {
		final repo = MockAuthRepository();
		final res = await repo.login(email: 'a@b.com', password: 'x');
		expect(res.$2.startsWith('mock-'), true);
		final status = await repo.fetchProfileCompleted();
		expect(status, false);
		await repo.submitFitnessProfile({'height': 170, 'heightUnit': 'cm', 'weight': 70, 'weightUnit': 'kg', 'gender': 'Homme', 'primaryGoal': 'Maintien', 'weeklyWorkoutGoal': 3});
		expect(await repo.fetchProfileCompleted(), true);
	});
}