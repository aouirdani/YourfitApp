import 'package:hive_flutter/hive_flutter.dart';

/// Manages Hive boxes for local storage
class HiveBoxes {
  HiveBoxes._();

  // Box names
  static const String userBox = 'user_box';
  static const String profileBox = 'profile_box';
  static const String hydrationBox = 'hydration_box';
  static const String nutritionBox = 'nutrition_box';
  static const String foodsBox = 'foods_box';
  static const String workoutsBox = 'workouts_box';
  static const String exercisesBox = 'exercises_box';
  static const String sessionsBox = 'sessions_box';
  static const String progressBox = 'progress_box';
  static const String settingsBox = 'settings_box';
  static const String cacheBox = 'cache_box';

  // Initialize Hive
  static Future<void> init() async {
    await Hive.initFlutter();
    
    // Open all boxes
    await Future.wait([
      Hive.openBox<Map<dynamic, dynamic>>(userBox),
      Hive.openBox<Map<dynamic, dynamic>>(profileBox),
      Hive.openBox<Map<dynamic, dynamic>>(hydrationBox),
      Hive.openBox<Map<dynamic, dynamic>>(nutritionBox),
      Hive.openBox<Map<dynamic, dynamic>>(foodsBox),
      Hive.openBox<Map<dynamic, dynamic>>(workoutsBox),
      Hive.openBox<Map<dynamic, dynamic>>(exercisesBox),
      Hive.openBox<Map<dynamic, dynamic>>(sessionsBox),
      Hive.openBox<Map<dynamic, dynamic>>(progressBox),
      Hive.openBox<Map<dynamic, dynamic>>(settingsBox),
      Hive.openBox<Map<dynamic, dynamic>>(cacheBox),
    ]);
  }

  // Get boxes
  static Box<Map<dynamic, dynamic>> get user => Hive.box<Map<dynamic, dynamic>>(userBox);
  static Box<Map<dynamic, dynamic>> get profile => Hive.box<Map<dynamic, dynamic>>(profileBox);
  static Box<Map<dynamic, dynamic>> get hydration => Hive.box<Map<dynamic, dynamic>>(hydrationBox);
  static Box<Map<dynamic, dynamic>> get nutrition => Hive.box<Map<dynamic, dynamic>>(nutritionBox);
  static Box<Map<dynamic, dynamic>> get foods => Hive.box<Map<dynamic, dynamic>>(foodsBox);
  static Box<Map<dynamic, dynamic>> get workouts => Hive.box<Map<dynamic, dynamic>>(workoutsBox);
  static Box<Map<dynamic, dynamic>> get exercises => Hive.box<Map<dynamic, dynamic>>(exercisesBox);
  static Box<Map<dynamic, dynamic>> get sessions => Hive.box<Map<dynamic, dynamic>>(sessionsBox);
  static Box<Map<dynamic, dynamic>> get progress => Hive.box<Map<dynamic, dynamic>>(progressBox);
  static Box<Map<dynamic, dynamic>> get settings => Hive.box<Map<dynamic, dynamic>>(settingsBox);
  static Box<Map<dynamic, dynamic>> get cache => Hive.box<Map<dynamic, dynamic>>(cacheBox);

  // Clear all data
  static Future<void> clearAll() async {
    await Future.wait([
      user.clear(),
      profile.clear(),
      hydration.clear(),
      nutrition.clear(),
      foods.clear(),
      workouts.clear(),
      exercises.clear(),
      sessions.clear(),
      progress.clear(),
      settings.clear(),
      cache.clear(),
    ]);
  }

  // Clear cache only
  static Future<void> clearCache() async {
    await cache.clear();
  }

  // Close all boxes
  static Future<void> closeAll() async {
    await Hive.close();
  }
}