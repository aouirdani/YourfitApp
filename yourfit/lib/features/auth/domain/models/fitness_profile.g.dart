// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'fitness_profile.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_$FitnessProfileImpl _$$FitnessProfileImplFromJson(Map<String, dynamic> json) =>
    _$FitnessProfileImpl(
      userId: (json['userId'] as num).toInt(),
      height: (json['height'] as num).toDouble(),
      heightUnit: $enumDecode(_$HeightUnitEnumMap, json['heightUnit']),
      weight: (json['weight'] as num).toDouble(),
      weightUnit: $enumDecode(_$WeightUnitEnumMap, json['weightUnit']),
      gender: $enumDecode(_$GenderEnumMap, json['gender']),
      activityLevel: $enumDecode(_$ActivityLevelEnumMap, json['activityLevel']),
      primaryGoal: $enumDecode(_$PrimaryGoalEnumMap, json['primaryGoal']),
      targetWeight: (json['targetWeight'] as num?)?.toDouble(),
      targetWeightUnit:
          $enumDecodeNullable(_$WeightUnitEnumMap, json['targetWeightUnit']),
      weeklyWorkoutGoal: (json['weeklyWorkoutGoal'] as num).toInt(),
      injuries: json['injuries'] as String?,
      medicalConditions: json['medicalConditions'] as String?,
      dietaryRestrictions: json['dietaryRestrictions'] as String?,
      preferredWorkoutTime: $enumDecode(
          _$PreferredWorkoutTimeEnumMap, json['preferredWorkoutTime']),
      workoutLocation:
          $enumDecode(_$WorkoutLocationEnumMap, json['workoutLocation']),
      fitnessExperience:
          $enumDecode(_$FitnessExperienceEnumMap, json['fitnessExperience']),
      createdAt: DateTime.parse(json['createdAt'] as String),
      updatedAt: DateTime.parse(json['updatedAt'] as String),
    );

Map<String, dynamic> _$$FitnessProfileImplToJson(
        _$FitnessProfileImpl instance) =>
    <String, dynamic>{
      'userId': instance.userId,
      'height': instance.height,
      'heightUnit': _$HeightUnitEnumMap[instance.heightUnit]!,
      'weight': instance.weight,
      'weightUnit': _$WeightUnitEnumMap[instance.weightUnit]!,
      'gender': _$GenderEnumMap[instance.gender]!,
      'activityLevel': _$ActivityLevelEnumMap[instance.activityLevel]!,
      'primaryGoal': _$PrimaryGoalEnumMap[instance.primaryGoal]!,
      'targetWeight': instance.targetWeight,
      'targetWeightUnit': _$WeightUnitEnumMap[instance.targetWeightUnit],
      'weeklyWorkoutGoal': instance.weeklyWorkoutGoal,
      'injuries': instance.injuries,
      'medicalConditions': instance.medicalConditions,
      'dietaryRestrictions': instance.dietaryRestrictions,
      'preferredWorkoutTime':
          _$PreferredWorkoutTimeEnumMap[instance.preferredWorkoutTime]!,
      'workoutLocation': _$WorkoutLocationEnumMap[instance.workoutLocation]!,
      'fitnessExperience':
          _$FitnessExperienceEnumMap[instance.fitnessExperience]!,
      'createdAt': instance.createdAt.toIso8601String(),
      'updatedAt': instance.updatedAt.toIso8601String(),
    };

const _$HeightUnitEnumMap = {
  HeightUnit.cm: 'cm',
  HeightUnit.inch: 'inch',
};

const _$WeightUnitEnumMap = {
  WeightUnit.kg: 'kg',
  WeightUnit.lb: 'lb',
};

const _$GenderEnumMap = {
  Gender.homme: 'homme',
  Gender.femme: 'femme',
  Gender.autre: 'autre',
};

const _$ActivityLevelEnumMap = {
  ActivityLevel.sedentaire: 'sedentaire',
  ActivityLevel.peuActif: 'peuActif',
  ActivityLevel.moderementActif: 'moderementActif',
  ActivityLevel.tresActif: 'tresActif',
  ActivityLevel.extremementActif: 'extremementActif',
};

const _$PrimaryGoalEnumMap = {
  PrimaryGoal.perteDePoids: 'perteDePoids',
  PrimaryGoal.priseDeMuslce: 'priseDeMuslce',
  PrimaryGoal.endurance: 'endurance',
  PrimaryGoal.maintien: 'maintien',
  PrimaryGoal.force: 'force',
};

const _$PreferredWorkoutTimeEnumMap = {
  PreferredWorkoutTime.morning: 'morning',
  PreferredWorkoutTime.afternoon: 'afternoon',
  PreferredWorkoutTime.evening: 'evening',
  PreferredWorkoutTime.any: 'any',
};

const _$WorkoutLocationEnumMap = {
  WorkoutLocation.gym: 'gym',
  WorkoutLocation.home: 'home',
  WorkoutLocation.outdoor: 'outdoor',
};

const _$FitnessExperienceEnumMap = {
  FitnessExperience.debutant: 'debutant',
  FitnessExperience.intermediaire: 'intermediaire',
  FitnessExperience.avance: 'avance',
  FitnessExperience.expert: 'expert',
};
