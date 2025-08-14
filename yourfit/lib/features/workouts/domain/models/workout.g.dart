// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'workout.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_$WorkoutImpl _$$WorkoutImplFromJson(Map<String, dynamic> json) =>
    _$WorkoutImpl(
      id: (json['id'] as num).toInt(),
      userId: (json['userId'] as num).toInt(),
      name: json['name'] as String,
      goal: $enumDecodeNullable(_$WorkoutGoalEnumMap, json['goal']),
      createdAt: DateTime.parse(json['createdAt'] as String),
      exercises: (json['exercises'] as List<dynamic>?)
              ?.map((e) => WorkoutExercise.fromJson(e as Map<String, dynamic>))
              .toList() ??
          const [],
    );

Map<String, dynamic> _$$WorkoutImplToJson(_$WorkoutImpl instance) =>
    <String, dynamic>{
      'id': instance.id,
      'userId': instance.userId,
      'name': instance.name,
      'goal': _$WorkoutGoalEnumMap[instance.goal],
      'createdAt': instance.createdAt.toIso8601String(),
      'exercises': instance.exercises,
    };

const _$WorkoutGoalEnumMap = {
  WorkoutGoal.strength: 'strength',
  WorkoutGoal.hypertrophy: 'hypertrophy',
  WorkoutGoal.endurance: 'endurance',
  WorkoutGoal.powerlifting: 'powerlifting',
  WorkoutGoal.general: 'general',
};
