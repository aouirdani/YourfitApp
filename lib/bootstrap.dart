import 'dart:async';

import 'package:flutter/widgets.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:hive_flutter/hive_flutter.dart';

import 'env/app_env.dart';
import 'persistence/hive_boxes.dart';
import 'services/notifications/local_notifications.dart';
import 'dio/dio_client.dart';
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

final useMockProvider = Provider<bool>((ref) => AppEnv.useMock);

class Repositories {
	final AuthRepository auth;
	final HydrationRepository hydration;
	final NutritionRepository nutrition;
	final WorkoutsRepository workouts;
	final ProgressRepository progress;
	Repositories({
		required this.auth,
		required this.hydration,
		required this.nutrition,
		required this.workouts,
		required this.progress,
	});
}

final repositoriesProvider = Provider<Repositories>((ref) {
	final isMock = ref.watch(useMockProvider);
	if (isMock) {
		return Repositories(
			auth: MockAuthRepository(),
			hydration: MockHydrationRepository(),
			nutrition: MockNutritionRepository(ref),
			workouts: MockWorkoutsRepository(ref),
			progress: MockProgressRepository(),
		);
	}
	final dio = ref.watch(dioProvider);
	return Repositories(
		auth: RestAuthRepository(dio),
		hydration: RestHydrationRepository(dio),
		nutrition: RestNutritionRepository(dio),
		workouts: RestWorkoutsRepository(dio),
		progress: RestProgressRepository(dio),
	);
});

Future<ProviderContainer> bootstrap() async {
	WidgetsFlutterBinding.ensureInitialized();
	await Hive.initFlutter();
	await openCoreBoxes();
	await LocalNotificationsService.instance.initialize();
	return ProviderContainer();
}