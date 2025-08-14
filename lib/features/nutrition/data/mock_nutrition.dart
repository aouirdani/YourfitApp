import 'dart:convert';
import 'dart:math';

import 'package:flutter/services.dart' show rootBundle;
import 'package:hive_flutter/hive_flutter.dart';

import '../../../persistence/hive_boxes.dart';
import '../domain/models/food.dart';
import 'nutrition_repository.dart';

class MockNutritionRepository implements NutritionRepository {
	MockNutritionRepository(this._ref);
	final dynamic _ref;
	final Box _foods = Hive.box(HiveBoxes.foodsBox);
	final Box _meals = Hive.box(HiveBoxes.nutritionMealsBox);

	Future<void> _ensureFoodsSeed() async {
		if (_foods.isEmpty) {
			final jsonStr = await rootBundle.loadString('lib/features/nutrition/data/foods_seed.json');
			final list = (json.decode(jsonStr) as List).cast<Map<String, dynamic>>();
			_foods.put('all', list);
		}
	}

	@override
	Future<List<Food>> searchFoods(String query) async {
		await _ensureFoodsSeed();
		final list = (_foods.get('all') as List).cast<Map>();
		return list
			.map((e) => Food.fromJson(Map<String, dynamic>.from(e)))
			.where((f) => f.name.toLowerCase().contains(query.toLowerCase()))
			.toList();
	}

	@override
	Future<Food> createCustomFood(Map<String, dynamic> body) async {
		await _ensureFoodsSeed();
		final list = (_foods.get('all') as List).cast<Map>();
		final id = Random().nextInt(9999999);
		final item = {...body, 'id': id};
		list.add(item);
		_foods.put('all', list);
		return Food.fromJson(Map<String, dynamic>.from(item));
	}

	@override
	Future<Map<String, dynamic>> getDay(String ymd) async {
		return Map<String, dynamic>.from(_meals.get(ymd, defaultValue: {'meals': []}) as Map);
	}

	@override
	Future<Map<String, dynamic>> createMeal(Map<String, dynamic> body) async {
		final date = body['date'] as String;
		final meal = {'id': Random().nextInt(9999999), ...body, 'items': <Map<String, dynamic>>[], 'totals': {'kcal': 0, 'p': 0, 'c': 0, 'f': 0}};
		final day = Map<String, dynamic>.from(_meals.get(date, defaultValue: {'meals': []}) as Map);
		final meals = (day['meals'] as List).cast<Map>();
		meals.add(meal);
		_meals.put(date, {'meals': meals});
		return meal;
	}

	@override
	Future<Map<String, dynamic>> addMealItem({required int mealId, required int foodId, required int grams}) async {
		final ymd = (_meals.keys.cast<String>()).firstWhere((k) {
			final day = Map<String, dynamic>.from(_meals.get(k) as Map);
			return (day['meals'] as List).any((m) => (m as Map)['id'] == mealId);
		});
		final day = Map<String, dynamic>.from(_meals.get(ymd) as Map);
		final meals = (day['meals'] as List).cast<Map<String, dynamic>>();
		final idx = meals.indexWhere((m) => m['id'] == mealId);
		final meal = Map<String, dynamic>.from(meals[idx]);
		final foods = (_foods.get('all') as List).cast<Map>();
		final food = Map<String, dynamic>.from(foods.firstWhere((f) => (f as Map)['id'] == foodId));
		final id = Random().nextInt(9999999);
		final item = {'id': id, 'food_id': foodId, 'grams': grams, 'name': food['name'], 'macros': _calcMacros(food, grams)};
		final items = (meal['items'] as List).cast<Map<String, dynamic>>();
		items.add(item);
		meal['items'] = items;
		meal['totals'] = _sumTotals(items);
		meals[idx] = meal;
		_meals.put(ymd, {'meals': meals});
		return item;
	}

	@override
	Future<void> deleteMeal(int mealId) async {
		final ymd = (_meals.keys.cast<String>()).firstWhere((k) {
			final day = Map<String, dynamic>.from(_meals.get(k) as Map);
			return (day['meals'] as List).any((m) => (m as Map)['id'] == mealId);
		});
		final day = Map<String, dynamic>.from(_meals.get(ymd) as Map);
		final meals = (day['meals'] as List).cast<Map<String, dynamic>>();
		meals.removeWhere((m) => m['id'] == mealId);
		_meals.put(ymd, {'meals': meals});
	}

	@override
	Future<void> deleteMealItem(int id) async {
		for (final k in _meals.keys) {
			final day = Map<String, dynamic>.from(_meals.get(k) as Map);
			final meals = (day['meals'] as List).cast<Map<String, dynamic>>();
			for (int i = 0; i < meals.length; i += 1) {
				final meal = Map<String, dynamic>.from(meals[i]);
				final items = (meal['items'] as List).cast<Map<String, dynamic>>();
				final removed = items.removeWhere((it) => it['id'] == id);
				meal['items'] = items;
				meal['totals'] = _sumTotals(items);
				meals[i] = meal;
			}
			_meals.put(k as String, {'meals': meals});
		}
	}

	Map<String, dynamic> _calcMacros(Map<String, dynamic> food, int grams) {
		final factor = grams / 100.0;
		return {
			'kcal': (food['kcal_per_100g'] as num).toDouble() * factor,
			'p': (food['protein_g_per_100g'] as num).toDouble() * factor,
			'c': (food['carbs_g_per_100g'] as num).toDouble() * factor,
			'f': (food['fat_g_per_100g'] as num).toDouble() * factor,
		};
	}

	Map<String, dynamic> _sumTotals(List<Map<String, dynamic>> items) {
		double kcal = 0, p = 0, c = 0, f = 0;
		for (final it in items) {
			final m = it['macros'] as Map<String, dynamic>;
			kcal += (m['kcal'] as num).toDouble();
			p += (m['p'] as num).toDouble();
			c += (m['c'] as num).toDouble();
			f += (m['f'] as num).toDouble();
		}
		return {'kcal': kcal, 'p': p, 'c': c, 'f': f};
	}
}