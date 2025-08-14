import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_secure_storage/flutter_secure_storage.dart';
import 'dio/dio_client.dart';
import 'env/app_env.dart';
import 'services/notifications/local_notifications.dart';
import 'services/persistence/hive_boxes.dart';

// Repository interfaces and implementations
import 'features/auth/data/auth_repository.dart';
import 'features/auth/data/auth_api.dart';
import 'features/auth/data/mock_auth.dart';
import 'features/hydration/data/hydration_repository.dart';
import 'features/hydration/data/hydration_api.dart';
import 'features/hydration/data/mock_hydration.dart';
import 'features/nutrition/data/nutrition_repository.dart';
import 'features/nutrition/data/nutrition_api.dart';
import 'features/nutrition/data/mock_nutrition.dart';
import 'features/workouts/data/workouts_repository.dart';
import 'features/workouts/data/workouts_api.dart';
import 'features/workouts/data/mock_workouts.dart';
import 'features/progress/data/progress_repository.dart';
import 'features/progress/data/progress_api.dart';
import 'features/progress/data/mock_progress.dart';

// Global providers
final flutterSecureStorageProvider = Provider<FlutterSecureStorage>((ref) {
  return const FlutterSecureStorage();
});

final dioClientProvider = Provider<DioClient>((ref) {
  final storage = ref.watch(flutterSecureStorageProvider);
  return DioClient(
    storage: storage,
    onUnauthorized: () {
      // Handle global unauthorized access
      // Note: We can't directly access authRepository here to avoid circular dependency
      // The sign out will be handled by the error interceptor
    },
  );
});

// Repository providers
final authRepositoryProvider = Provider<AuthRepository>((ref) {
  if (AppEnv.useMock) {
    return MockAuthRepository();
  } else {
    final dio = ref.watch(dioClientProvider);
    final storage = ref.watch(flutterSecureStorageProvider);
    return AuthApiRepository(dio: dio, storage: storage);
  }
});

final hydrationRepositoryProvider = Provider<HydrationRepository>((ref) {
  if (AppEnv.useMock) {
    return MockHydrationRepository();
  } else {
    final dio = ref.watch(dioClientProvider);
    return HydrationApiRepository(dio: dio);
  }
});

final nutritionRepositoryProvider = Provider<NutritionRepository>((ref) {
  if (AppEnv.useMock) {
    return MockNutritionRepository();
  } else {
    final dio = ref.watch(dioClientProvider);
    return NutritionApiRepository(dio: dio);
  }
});

final workoutsRepositoryProvider = Provider<WorkoutsRepository>((ref) {
  if (AppEnv.useMock) {
    return MockWorkoutsRepository();
  } else {
    final dio = ref.watch(dioClientProvider);
    return WorkoutsApiRepository(dio: dio);
  }
});

final progressRepositoryProvider = Provider<ProgressRepository>((ref) {
  if (AppEnv.useMock) {
    return MockProgressRepository();
  } else {
    final dio = ref.watch(dioClientProvider);
    return ProgressApiRepository(dio: dio);
  }
});

/// Bootstrap the application
class Bootstrap {
  static Future<void> init() async {
    WidgetsFlutterBinding.ensureInitialized();
    
    // Print environment configuration
    AppEnv.printConfig();
    
    // Initialize Hive for local storage
    await HiveBoxes.init();
    
    // Initialize local notifications
    await LocalNotifications.init();
    
    // Load mock data if in mock mode
    if (AppEnv.useMock) {
      await _loadMockData();
    }
  }
  
  static Future<void> _loadMockData() async {
    // Initialize mock data in Hive boxes
    // This will be populated with seed data
    debugPrint('Loading mock data...');
    
    // You can pre-populate Hive boxes here with sample data
    // For example:
    // HiveBoxes.exercises.put('exercises', mockExercisesData);
    // HiveBoxes.foods.put('foods', mockFoodsData);
  }
}