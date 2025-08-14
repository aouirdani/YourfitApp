import 'package:hive_flutter/hive_flutter.dart';

class HiveBoxes {
	static const String secureBox = 'secure_box'; // Non-secure in Hive; JWT stored in secure storage
	static const String mockAuthBox = 'mock_auth_box';
	static const String hydrationBox = 'hydration_box';
	static const String nutritionMealsBox = 'nutrition_meals_box';
	static const String foodsBox = 'foods_box';
	static const String workoutsBox = 'workouts_box';
	static const String exercisesBox = 'exercises_box';
	static const String workoutSessionsBox = 'workout_sessions_box';
	static const String progressBox = 'progress_box';
	static const String settingsBox = 'settings_box';
}

Future<void> openCoreBoxes() async {
	await Future.wait([
		Hive.openBox(HiveBoxes.mockAuthBox),
		Hive.openBox(HiveBoxes.hydrationBox),
		Hive.openBox(HiveBoxes.nutritionMealsBox),
		Hive.openBox(HiveBoxes.foodsBox),
		Hive.openBox(HiveBoxes.workoutsBox),
		Hive.openBox(HiveBoxes.exercisesBox),
		Hive.openBox(HiveBoxes.workoutSessionsBox),
		Hive.openBox(HiveBoxes.progressBox),
		Hive.openBox(HiveBoxes.settingsBox),
	]);
}