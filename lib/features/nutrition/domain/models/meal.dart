import 'package:freezed_annotation/freezed_annotation.dart';

import 'meal_item.dart';

part 'meal.freezed.dart';
part 'meal.g.dart';

@JsonSerializable(explicitToJson: true)
class Macros {
	final double kcal;
	final double protein;
	final double carbs;
	final double fat;
	const Macros({required this.kcal, required this.protein, required this.carbs, required this.fat});
	factory Macros.fromJson(Map<String, dynamic> json) => _$MacrosFromJson(json);
	Map<String, dynamic> toJson() => _$MacrosToJson(this);
}

@freezed
class Meal with _$Meal {
	const factory Meal({
		required int id,
		required int userId,
		required DateTime date,
		required String type,
		required List<MealItem> items,
		required Macros totals,
	}) = _Meal;

	factory Meal.fromJson(Map<String, dynamic> json) => _$MealFromJson(json);
}