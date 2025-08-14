import 'package:freezed_annotation/freezed_annotation.dart';

part 'meal_item.freezed.dart';
part 'meal_item.g.dart';

@freezed
class MealItem with _$MealItem {
	const factory MealItem({
		required int id,
		required int mealId,
		required int foodId,
		String? name,
		required int grams,
	}) = _MealItem;

	factory MealItem.fromJson(Map<String, dynamic> json) => _$MealItemFromJson(json);
}