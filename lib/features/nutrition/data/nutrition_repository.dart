import '../domain/models/food.dart';
import '../domain/models/meal.dart';

abstract class NutritionRepository {
	Future<List<Food>> searchFoods(String query);
	Future<Food> createCustomFood(Map<String, dynamic> body);
	Future<Map<String, dynamic>> getDay(String ymd);
	Future<Map<String, dynamic>> createMeal(Map<String, dynamic> body);
	Future<Map<String, dynamic>> addMealItem({required int mealId, required int foodId, required int grams});
	Future<void> deleteMeal(int mealId);
	Future<void> deleteMealItem(int id);
}