// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'hydration_intake.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_$HydrationIntakeImpl _$$HydrationIntakeImplFromJson(
        Map<String, dynamic> json) =>
    _$HydrationIntakeImpl(
      id: (json['id'] as num).toInt(),
      amountMl: (json['amountMl'] as num).toInt(),
      loggedAt: DateTime.parse(json['loggedAt'] as String),
    );

Map<String, dynamic> _$$HydrationIntakeImplToJson(
        _$HydrationIntakeImpl instance) =>
    <String, dynamic>{
      'id': instance.id,
      'amountMl': instance.amountMl,
      'loggedAt': instance.loggedAt.toIso8601String(),
    };
