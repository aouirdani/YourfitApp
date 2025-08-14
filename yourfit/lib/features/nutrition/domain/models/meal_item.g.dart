// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'meal_item.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_$MealItemImpl _$$MealItemImplFromJson(Map<String, dynamic> json) =>
    _$MealItemImpl(
      id: (json['id'] as num).toInt(),
      mealId: (json['mealId'] as num).toInt(),
      foodId: (json['foodId'] as num).toInt(),
      name: json['name'] as String?,
      grams: (json['grams'] as num).toDouble(),
    );

Map<String, dynamic> _$$MealItemImplToJson(_$MealItemImpl instance) =>
    <String, dynamic>{
      'id': instance.id,
      'mealId': instance.mealId,
      'foodId': instance.foodId,
      'name': instance.name,
      'grams': instance.grams,
    };
