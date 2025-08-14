import 'package:dio/dio.dart';

import '../domain/models/food.dart';
import 'nutrition_repository.dart';

class RestNutritionRepository implements NutritionRepository {
	RestNutritionRepository(this._dio);
	final Dio _dio;

	@override
	Future<List<Food>> searchFoods(String query) async {
		final resp = await _dio.get('/api/foods', queryParameters: {'query': query});
		return (resp.data as List).map((e) => Food.fromJson(e as Map<String, dynamic>)).toList();
	}

	@override
	Future<Food> createCustomFood(Map<String, dynamic> body) async {
		final resp = await _dio.post('/api/foods', data: body);
		return Food.fromJson(resp.data as Map<String, dynamic>);
	}

	@override
	Future<Map<String, dynamic>> getDay(String ymd) async {
		final resp = await _dio.get('/api/nutrition/day', queryParameters: {'date': ymd});
		return (resp.data as Map<String, dynamic>);
	}

	@override
	Future<Map<String, dynamic>> createMeal(Map<String, dynamic> body) async {
		final resp = await _dio.post('/api/nutrition/meal', data: body);
		return (resp.data as Map<String, dynamic>);
	}

	@override
	Future<Map<String, dynamic>> addMealItem({required int mealId, required int foodId, required int grams}) async {
		final resp = await _dio.post('/api/nutrition/meal/' + mealId.toString() + '/item', data: {'food_id': foodId, 'grams': grams});
		return (resp.data as Map<String, dynamic>);
	}

	@override
	Future<void> deleteMeal(int mealId) async {
		await _dio.delete('/api/nutrition/meal/' + mealId.toString());
	}

	@override
	Future<void> deleteMealItem(int id) async {
		await _dio.delete('/api/nutrition/meal-item/' + id.toString());
	}
}