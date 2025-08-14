import 'package:flutter/services.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:hive_flutter/hive_flutter.dart';

import 'package:yourfit/persistence/hive_boxes.dart';
import 'package:yourfit/features/nutrition/data/mock_nutrition.dart';

void main() {
	TestWidgetsFlutterBinding.ensureInitialized();

	setUpAll(() async {
		await Hive.initFlutter();
		await Hive.openBox(HiveBoxes.foodsBox);
		await Hive.openBox(HiveBoxes.nutritionMealsBox);
		// Provide an empty asset bundle if needed
		rootBundle.loadString('lib/features/nutrition/data/foods_seed.json');
	});

	test('mock nutrition create meal and add item', () async {
		final repo = MockNutritionRepository(null);
		final ymd = DateTime.now().toIso8601String().split('T').first;
		await repo.createMeal({'date': ymd, 'type': 'Lunch'});
		final day = await repo.getDay(ymd);
		expect((day['meals'] as List).length, 1);
	});
}