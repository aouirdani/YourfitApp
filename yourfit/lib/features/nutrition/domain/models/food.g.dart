// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'food.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_$FoodImpl _$$FoodImplFromJson(Map<String, dynamic> json) => _$FoodImpl(
      id: (json['id'] as num).toInt(),
      name: json['name'] as String,
      kcalPer100g: (json['kcalPer100g'] as num).toDouble(),
      proteinGPer100g: (json['proteinGPer100g'] as num).toDouble(),
      carbsGPer100g: (json['carbsGPer100g'] as num).toDouble(),
      fatGPer100g: (json['fatGPer100g'] as num).toDouble(),
      barcode: json['barcode'] as String?,
    );

Map<String, dynamic> _$$FoodImplToJson(_$FoodImpl instance) =>
    <String, dynamic>{
      'id': instance.id,
      'name': instance.name,
      'kcalPer100g': instance.kcalPer100g,
      'proteinGPer100g': instance.proteinGPer100g,
      'carbsGPer100g': instance.carbsGPer100g,
      'fatGPer100g': instance.fatGPer100g,
      'barcode': instance.barcode,
    };
