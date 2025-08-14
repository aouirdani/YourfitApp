import 'package:freezed_annotation/freezed_annotation.dart';
import 'meal_item.dart';

part 'meal.freezed.dart';
part 'meal.g.dart';

enum MealType { breakfast, lunch, dinner, snack }

@freezed
class Meal with _$Meal {
  const factory Meal({
    required int id,
    required int userId,
    required DateTime date,
    required MealType type,
    @Default([]) List<MealItem> items,
    required MacroTotals totals,
  }) = _Meal;

  factory Meal.fromJson(Map<String, dynamic> json) => _$MealFromJson(json);
}

@freezed
class MacroTotals with _$MacroTotals {
  const factory MacroTotals({
    required double kcal,
    required double protein,
    required double carbs,
    required double fat,
  }) = _MacroTotals;

  factory MacroTotals.fromJson(Map<String, dynamic> json) => 
      _$MacroTotalsFromJson(json);
}