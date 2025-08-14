// coverage:ignore-file
// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'fitness_profile.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

T _$identity<T>(T value) => value;

final _privateConstructorUsedError = UnsupportedError(
    'It seems like you constructed your class using `MyClass._()`. This constructor is only meant to be used by freezed and you are not supposed to need it nor use it.\nPlease check the documentation here for more information: https://github.com/rrousselGit/freezed#adding-getters-and-methods-to-our-models');

FitnessProfile _$FitnessProfileFromJson(Map<String, dynamic> json) {
  return _FitnessProfile.fromJson(json);
}

/// @nodoc
mixin _$FitnessProfile {
  int get userId => throw _privateConstructorUsedError;
  double get height => throw _privateConstructorUsedError;
  HeightUnit get heightUnit => throw _privateConstructorUsedError;
  double get weight => throw _privateConstructorUsedError;
  WeightUnit get weightUnit => throw _privateConstructorUsedError;
  Gender get gender => throw _privateConstructorUsedError;
  ActivityLevel get activityLevel => throw _privateConstructorUsedError;
  PrimaryGoal get primaryGoal => throw _privateConstructorUsedError;
  double? get targetWeight => throw _privateConstructorUsedError;
  WeightUnit? get targetWeightUnit => throw _privateConstructorUsedError;
  int get weeklyWorkoutGoal => throw _privateConstructorUsedError;
  String? get injuries => throw _privateConstructorUsedError;
  String? get medicalConditions => throw _privateConstructorUsedError;
  String? get dietaryRestrictions => throw _privateConstructorUsedError;
  PreferredWorkoutTime get preferredWorkoutTime =>
      throw _privateConstructorUsedError;
  WorkoutLocation get workoutLocation => throw _privateConstructorUsedError;
  FitnessExperience get fitnessExperience => throw _privateConstructorUsedError;
  DateTime get createdAt => throw _privateConstructorUsedError;
  DateTime get updatedAt => throw _privateConstructorUsedError;

  /// Serializes this FitnessProfile to a JSON map.
  Map<String, dynamic> toJson() => throw _privateConstructorUsedError;

  /// Create a copy of FitnessProfile
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  $FitnessProfileCopyWith<FitnessProfile> get copyWith =>
      throw _privateConstructorUsedError;
}

/// @nodoc
abstract class $FitnessProfileCopyWith<$Res> {
  factory $FitnessProfileCopyWith(
          FitnessProfile value, $Res Function(FitnessProfile) then) =
      _$FitnessProfileCopyWithImpl<$Res, FitnessProfile>;
  @useResult
  $Res call(
      {int userId,
      double height,
      HeightUnit heightUnit,
      double weight,
      WeightUnit weightUnit,
      Gender gender,
      ActivityLevel activityLevel,
      PrimaryGoal primaryGoal,
      double? targetWeight,
      WeightUnit? targetWeightUnit,
      int weeklyWorkoutGoal,
      String? injuries,
      String? medicalConditions,
      String? dietaryRestrictions,
      PreferredWorkoutTime preferredWorkoutTime,
      WorkoutLocation workoutLocation,
      FitnessExperience fitnessExperience,
      DateTime createdAt,
      DateTime updatedAt});
}

/// @nodoc
class _$FitnessProfileCopyWithImpl<$Res, $Val extends FitnessProfile>
    implements $FitnessProfileCopyWith<$Res> {
  _$FitnessProfileCopyWithImpl(this._value, this._then);

  // ignore: unused_field
  final $Val _value;
  // ignore: unused_field
  final $Res Function($Val) _then;

  /// Create a copy of FitnessProfile
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? userId = null,
    Object? height = null,
    Object? heightUnit = null,
    Object? weight = null,
    Object? weightUnit = null,
    Object? gender = null,
    Object? activityLevel = null,
    Object? primaryGoal = null,
    Object? targetWeight = freezed,
    Object? targetWeightUnit = freezed,
    Object? weeklyWorkoutGoal = null,
    Object? injuries = freezed,
    Object? medicalConditions = freezed,
    Object? dietaryRestrictions = freezed,
    Object? preferredWorkoutTime = null,
    Object? workoutLocation = null,
    Object? fitnessExperience = null,
    Object? createdAt = null,
    Object? updatedAt = null,
  }) {
    return _then(_value.copyWith(
      userId: null == userId
          ? _value.userId
          : userId // ignore: cast_nullable_to_non_nullable
              as int,
      height: null == height
          ? _value.height
          : height // ignore: cast_nullable_to_non_nullable
              as double,
      heightUnit: null == heightUnit
          ? _value.heightUnit
          : heightUnit // ignore: cast_nullable_to_non_nullable
              as HeightUnit,
      weight: null == weight
          ? _value.weight
          : weight // ignore: cast_nullable_to_non_nullable
              as double,
      weightUnit: null == weightUnit
          ? _value.weightUnit
          : weightUnit // ignore: cast_nullable_to_non_nullable
              as WeightUnit,
      gender: null == gender
          ? _value.gender
          : gender // ignore: cast_nullable_to_non_nullable
              as Gender,
      activityLevel: null == activityLevel
          ? _value.activityLevel
          : activityLevel // ignore: cast_nullable_to_non_nullable
              as ActivityLevel,
      primaryGoal: null == primaryGoal
          ? _value.primaryGoal
          : primaryGoal // ignore: cast_nullable_to_non_nullable
              as PrimaryGoal,
      targetWeight: freezed == targetWeight
          ? _value.targetWeight
          : targetWeight // ignore: cast_nullable_to_non_nullable
              as double?,
      targetWeightUnit: freezed == targetWeightUnit
          ? _value.targetWeightUnit
          : targetWeightUnit // ignore: cast_nullable_to_non_nullable
              as WeightUnit?,
      weeklyWorkoutGoal: null == weeklyWorkoutGoal
          ? _value.weeklyWorkoutGoal
          : weeklyWorkoutGoal // ignore: cast_nullable_to_non_nullable
              as int,
      injuries: freezed == injuries
          ? _value.injuries
          : injuries // ignore: cast_nullable_to_non_nullable
              as String?,
      medicalConditions: freezed == medicalConditions
          ? _value.medicalConditions
          : medicalConditions // ignore: cast_nullable_to_non_nullable
              as String?,
      dietaryRestrictions: freezed == dietaryRestrictions
          ? _value.dietaryRestrictions
          : dietaryRestrictions // ignore: cast_nullable_to_non_nullable
              as String?,
      preferredWorkoutTime: null == preferredWorkoutTime
          ? _value.preferredWorkoutTime
          : preferredWorkoutTime // ignore: cast_nullable_to_non_nullable
              as PreferredWorkoutTime,
      workoutLocation: null == workoutLocation
          ? _value.workoutLocation
          : workoutLocation // ignore: cast_nullable_to_non_nullable
              as WorkoutLocation,
      fitnessExperience: null == fitnessExperience
          ? _value.fitnessExperience
          : fitnessExperience // ignore: cast_nullable_to_non_nullable
              as FitnessExperience,
      createdAt: null == createdAt
          ? _value.createdAt
          : createdAt // ignore: cast_nullable_to_non_nullable
              as DateTime,
      updatedAt: null == updatedAt
          ? _value.updatedAt
          : updatedAt // ignore: cast_nullable_to_non_nullable
              as DateTime,
    ) as $Val);
  }
}

/// @nodoc
abstract class _$$FitnessProfileImplCopyWith<$Res>
    implements $FitnessProfileCopyWith<$Res> {
  factory _$$FitnessProfileImplCopyWith(_$FitnessProfileImpl value,
          $Res Function(_$FitnessProfileImpl) then) =
      __$$FitnessProfileImplCopyWithImpl<$Res>;
  @override
  @useResult
  $Res call(
      {int userId,
      double height,
      HeightUnit heightUnit,
      double weight,
      WeightUnit weightUnit,
      Gender gender,
      ActivityLevel activityLevel,
      PrimaryGoal primaryGoal,
      double? targetWeight,
      WeightUnit? targetWeightUnit,
      int weeklyWorkoutGoal,
      String? injuries,
      String? medicalConditions,
      String? dietaryRestrictions,
      PreferredWorkoutTime preferredWorkoutTime,
      WorkoutLocation workoutLocation,
      FitnessExperience fitnessExperience,
      DateTime createdAt,
      DateTime updatedAt});
}

/// @nodoc
class __$$FitnessProfileImplCopyWithImpl<$Res>
    extends _$FitnessProfileCopyWithImpl<$Res, _$FitnessProfileImpl>
    implements _$$FitnessProfileImplCopyWith<$Res> {
  __$$FitnessProfileImplCopyWithImpl(
      _$FitnessProfileImpl _value, $Res Function(_$FitnessProfileImpl) _then)
      : super(_value, _then);

  /// Create a copy of FitnessProfile
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? userId = null,
    Object? height = null,
    Object? heightUnit = null,
    Object? weight = null,
    Object? weightUnit = null,
    Object? gender = null,
    Object? activityLevel = null,
    Object? primaryGoal = null,
    Object? targetWeight = freezed,
    Object? targetWeightUnit = freezed,
    Object? weeklyWorkoutGoal = null,
    Object? injuries = freezed,
    Object? medicalConditions = freezed,
    Object? dietaryRestrictions = freezed,
    Object? preferredWorkoutTime = null,
    Object? workoutLocation = null,
    Object? fitnessExperience = null,
    Object? createdAt = null,
    Object? updatedAt = null,
  }) {
    return _then(_$FitnessProfileImpl(
      userId: null == userId
          ? _value.userId
          : userId // ignore: cast_nullable_to_non_nullable
              as int,
      height: null == height
          ? _value.height
          : height // ignore: cast_nullable_to_non_nullable
              as double,
      heightUnit: null == heightUnit
          ? _value.heightUnit
          : heightUnit // ignore: cast_nullable_to_non_nullable
              as HeightUnit,
      weight: null == weight
          ? _value.weight
          : weight // ignore: cast_nullable_to_non_nullable
              as double,
      weightUnit: null == weightUnit
          ? _value.weightUnit
          : weightUnit // ignore: cast_nullable_to_non_nullable
              as WeightUnit,
      gender: null == gender
          ? _value.gender
          : gender // ignore: cast_nullable_to_non_nullable
              as Gender,
      activityLevel: null == activityLevel
          ? _value.activityLevel
          : activityLevel // ignore: cast_nullable_to_non_nullable
              as ActivityLevel,
      primaryGoal: null == primaryGoal
          ? _value.primaryGoal
          : primaryGoal // ignore: cast_nullable_to_non_nullable
              as PrimaryGoal,
      targetWeight: freezed == targetWeight
          ? _value.targetWeight
          : targetWeight // ignore: cast_nullable_to_non_nullable
              as double?,
      targetWeightUnit: freezed == targetWeightUnit
          ? _value.targetWeightUnit
          : targetWeightUnit // ignore: cast_nullable_to_non_nullable
              as WeightUnit?,
      weeklyWorkoutGoal: null == weeklyWorkoutGoal
          ? _value.weeklyWorkoutGoal
          : weeklyWorkoutGoal // ignore: cast_nullable_to_non_nullable
              as int,
      injuries: freezed == injuries
          ? _value.injuries
          : injuries // ignore: cast_nullable_to_non_nullable
              as String?,
      medicalConditions: freezed == medicalConditions
          ? _value.medicalConditions
          : medicalConditions // ignore: cast_nullable_to_non_nullable
              as String?,
      dietaryRestrictions: freezed == dietaryRestrictions
          ? _value.dietaryRestrictions
          : dietaryRestrictions // ignore: cast_nullable_to_non_nullable
              as String?,
      preferredWorkoutTime: null == preferredWorkoutTime
          ? _value.preferredWorkoutTime
          : preferredWorkoutTime // ignore: cast_nullable_to_non_nullable
              as PreferredWorkoutTime,
      workoutLocation: null == workoutLocation
          ? _value.workoutLocation
          : workoutLocation // ignore: cast_nullable_to_non_nullable
              as WorkoutLocation,
      fitnessExperience: null == fitnessExperience
          ? _value.fitnessExperience
          : fitnessExperience // ignore: cast_nullable_to_non_nullable
              as FitnessExperience,
      createdAt: null == createdAt
          ? _value.createdAt
          : createdAt // ignore: cast_nullable_to_non_nullable
              as DateTime,
      updatedAt: null == updatedAt
          ? _value.updatedAt
          : updatedAt // ignore: cast_nullable_to_non_nullable
              as DateTime,
    ));
  }
}

/// @nodoc
@JsonSerializable()
class _$FitnessProfileImpl implements _FitnessProfile {
  const _$FitnessProfileImpl(
      {required this.userId,
      required this.height,
      required this.heightUnit,
      required this.weight,
      required this.weightUnit,
      required this.gender,
      required this.activityLevel,
      required this.primaryGoal,
      this.targetWeight,
      this.targetWeightUnit,
      required this.weeklyWorkoutGoal,
      this.injuries,
      this.medicalConditions,
      this.dietaryRestrictions,
      required this.preferredWorkoutTime,
      required this.workoutLocation,
      required this.fitnessExperience,
      required this.createdAt,
      required this.updatedAt});

  factory _$FitnessProfileImpl.fromJson(Map<String, dynamic> json) =>
      _$$FitnessProfileImplFromJson(json);

  @override
  final int userId;
  @override
  final double height;
  @override
  final HeightUnit heightUnit;
  @override
  final double weight;
  @override
  final WeightUnit weightUnit;
  @override
  final Gender gender;
  @override
  final ActivityLevel activityLevel;
  @override
  final PrimaryGoal primaryGoal;
  @override
  final double? targetWeight;
  @override
  final WeightUnit? targetWeightUnit;
  @override
  final int weeklyWorkoutGoal;
  @override
  final String? injuries;
  @override
  final String? medicalConditions;
  @override
  final String? dietaryRestrictions;
  @override
  final PreferredWorkoutTime preferredWorkoutTime;
  @override
  final WorkoutLocation workoutLocation;
  @override
  final FitnessExperience fitnessExperience;
  @override
  final DateTime createdAt;
  @override
  final DateTime updatedAt;

  @override
  String toString() {
    return 'FitnessProfile(userId: $userId, height: $height, heightUnit: $heightUnit, weight: $weight, weightUnit: $weightUnit, gender: $gender, activityLevel: $activityLevel, primaryGoal: $primaryGoal, targetWeight: $targetWeight, targetWeightUnit: $targetWeightUnit, weeklyWorkoutGoal: $weeklyWorkoutGoal, injuries: $injuries, medicalConditions: $medicalConditions, dietaryRestrictions: $dietaryRestrictions, preferredWorkoutTime: $preferredWorkoutTime, workoutLocation: $workoutLocation, fitnessExperience: $fitnessExperience, createdAt: $createdAt, updatedAt: $updatedAt)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$FitnessProfileImpl &&
            (identical(other.userId, userId) || other.userId == userId) &&
            (identical(other.height, height) || other.height == height) &&
            (identical(other.heightUnit, heightUnit) ||
                other.heightUnit == heightUnit) &&
            (identical(other.weight, weight) || other.weight == weight) &&
            (identical(other.weightUnit, weightUnit) ||
                other.weightUnit == weightUnit) &&
            (identical(other.gender, gender) || other.gender == gender) &&
            (identical(other.activityLevel, activityLevel) ||
                other.activityLevel == activityLevel) &&
            (identical(other.primaryGoal, primaryGoal) ||
                other.primaryGoal == primaryGoal) &&
            (identical(other.targetWeight, targetWeight) ||
                other.targetWeight == targetWeight) &&
            (identical(other.targetWeightUnit, targetWeightUnit) ||
                other.targetWeightUnit == targetWeightUnit) &&
            (identical(other.weeklyWorkoutGoal, weeklyWorkoutGoal) ||
                other.weeklyWorkoutGoal == weeklyWorkoutGoal) &&
            (identical(other.injuries, injuries) ||
                other.injuries == injuries) &&
            (identical(other.medicalConditions, medicalConditions) ||
                other.medicalConditions == medicalConditions) &&
            (identical(other.dietaryRestrictions, dietaryRestrictions) ||
                other.dietaryRestrictions == dietaryRestrictions) &&
            (identical(other.preferredWorkoutTime, preferredWorkoutTime) ||
                other.preferredWorkoutTime == preferredWorkoutTime) &&
            (identical(other.workoutLocation, workoutLocation) ||
                other.workoutLocation == workoutLocation) &&
            (identical(other.fitnessExperience, fitnessExperience) ||
                other.fitnessExperience == fitnessExperience) &&
            (identical(other.createdAt, createdAt) ||
                other.createdAt == createdAt) &&
            (identical(other.updatedAt, updatedAt) ||
                other.updatedAt == updatedAt));
  }

  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  int get hashCode => Object.hashAll([
        runtimeType,
        userId,
        height,
        heightUnit,
        weight,
        weightUnit,
        gender,
        activityLevel,
        primaryGoal,
        targetWeight,
        targetWeightUnit,
        weeklyWorkoutGoal,
        injuries,
        medicalConditions,
        dietaryRestrictions,
        preferredWorkoutTime,
        workoutLocation,
        fitnessExperience,
        createdAt,
        updatedAt
      ]);

  /// Create a copy of FitnessProfile
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  @pragma('vm:prefer-inline')
  _$$FitnessProfileImplCopyWith<_$FitnessProfileImpl> get copyWith =>
      __$$FitnessProfileImplCopyWithImpl<_$FitnessProfileImpl>(
          this, _$identity);

  @override
  Map<String, dynamic> toJson() {
    return _$$FitnessProfileImplToJson(
      this,
    );
  }
}

abstract class _FitnessProfile implements FitnessProfile {
  const factory _FitnessProfile(
      {required final int userId,
      required final double height,
      required final HeightUnit heightUnit,
      required final double weight,
      required final WeightUnit weightUnit,
      required final Gender gender,
      required final ActivityLevel activityLevel,
      required final PrimaryGoal primaryGoal,
      final double? targetWeight,
      final WeightUnit? targetWeightUnit,
      required final int weeklyWorkoutGoal,
      final String? injuries,
      final String? medicalConditions,
      final String? dietaryRestrictions,
      required final PreferredWorkoutTime preferredWorkoutTime,
      required final WorkoutLocation workoutLocation,
      required final FitnessExperience fitnessExperience,
      required final DateTime createdAt,
      required final DateTime updatedAt}) = _$FitnessProfileImpl;

  factory _FitnessProfile.fromJson(Map<String, dynamic> json) =
      _$FitnessProfileImpl.fromJson;

  @override
  int get userId;
  @override
  double get height;
  @override
  HeightUnit get heightUnit;
  @override
  double get weight;
  @override
  WeightUnit get weightUnit;
  @override
  Gender get gender;
  @override
  ActivityLevel get activityLevel;
  @override
  PrimaryGoal get primaryGoal;
  @override
  double? get targetWeight;
  @override
  WeightUnit? get targetWeightUnit;
  @override
  int get weeklyWorkoutGoal;
  @override
  String? get injuries;
  @override
  String? get medicalConditions;
  @override
  String? get dietaryRestrictions;
  @override
  PreferredWorkoutTime get preferredWorkoutTime;
  @override
  WorkoutLocation get workoutLocation;
  @override
  FitnessExperience get fitnessExperience;
  @override
  DateTime get createdAt;
  @override
  DateTime get updatedAt;

  /// Create a copy of FitnessProfile
  /// with the given fields replaced by the non-null parameter values.
  @override
  @JsonKey(includeFromJson: false, includeToJson: false)
  _$$FitnessProfileImplCopyWith<_$FitnessProfileImpl> get copyWith =>
      throw _privateConstructorUsedError;
}
