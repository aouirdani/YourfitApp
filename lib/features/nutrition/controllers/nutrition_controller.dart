import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../bootstrap.dart';

class NutritionDayState {
	final bool loading;
	final Map<String, dynamic>? day; // { meals: [...], totals: {...} }
	final String? error;
	const NutritionDayState({this.loading = false, this.day, this.error});

	NutritionDayState copyWith({bool? loading, Map<String, dynamic>? day, String? error}) {
		return NutritionDayState(loading: loading ?? this.loading, day: day ?? this.day, error: error);
	}
}

class NutritionController extends StateNotifier<NutritionDayState> {
	NutritionController(this._ref) : super(const NutritionDayState());
	final Ref _ref;

	Future<void> loadDay(String ymd) async {
		state = state.copyWith(loading: true, error: null);
		try {
			final repos = _ref.read(repositoriesProvider);
			final day = await repos.nutrition.getDay(ymd);
			state = state.copyWith(loading: false, day: day);
		} catch (e) {
			state = state.copyWith(loading: false, error: e.toString());
		}
	}

	Future<void> createMeal({required String date, required String type}) async {
		final repos = _ref.read(repositoriesProvider);
		final meal = await repos.nutrition.createMeal({'date': date, 'type': type});
		final current = Map<String, dynamic>.from(state.day ?? {'meals': []});
		final meals = (current['meals'] as List?)?.cast<Map<String, dynamic>>() ?? <Map<String, dynamic>>[];
		meals.add(Map<String, dynamic>.from(meal));
		current['meals'] = meals;
		state = state.copyWith(day: current);
	}

	Future<void> addItem({required int mealId, required int foodId, required int grams}) async {
		final repos = _ref.read(repositoriesProvider);
		final item = await repos.nutrition.addMealItem(mealId: mealId, foodId: foodId, grams: grams);
		final current = Map<String, dynamic>.from(state.day ?? {'meals': []});
		final meals = (current['meals'] as List).cast<Map<String, dynamic>>();
		final idx = meals.indexWhere((m) => m['id'] == mealId);
		final meal = Map<String, dynamic>.from(meals[idx]);
		final items = (meal['items'] as List?)?.cast<Map<String, dynamic>>() ?? <Map<String, dynamic>>[];
		items.add(Map<String, dynamic>.from(item));
		meal['items'] = items;
		// server or mock sets totals; but in case of mock we update from repo result not returned; keep meal totals
		meals[idx] = meal;
		current['meals'] = meals;
		state = state.copyWith(day: current);
	}

	Future<void> deleteMeal(int mealId) async {
		final repos = _ref.read(repositoriesProvider);
		await repos.nutrition.deleteMeal(mealId);
		final current = Map<String, dynamic>.from(state.day ?? {'meals': []});
		final meals = (current['meals'] as List).cast<Map<String, dynamic>>();
		meals.removeWhere((m) => m['id'] == mealId);
		current['meals'] = meals;
		state = state.copyWith(day: current);
	}

	Future<void> deleteItem(int id) async {
		final repos = _ref.read(repositoriesProvider);
		await repos.nutrition.deleteMealItem(id);
		await loadDay(DateTime.now().toIso8601String().split('T').first);
	}
}

final nutritionControllerProvider = StateNotifierProvider<NutritionController, NutritionDayState>((ref) => NutritionController(ref));