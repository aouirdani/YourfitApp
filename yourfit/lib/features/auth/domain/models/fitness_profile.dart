import 'package:freezed_annotation/freezed_annotation.dart';

part 'fitness_profile.freezed.dart';
part 'fitness_profile.g.dart';

enum HeightUnit { cm, inch }
enum WeightUnit { kg, lb }
enum Gender { homme, femme, autre }
enum ActivityLevel { sedentaire, peuActif, moderementActif, tresActif, extremementActif }
enum PrimaryGoal { perteDePoids, priseDeMuslce, endurance, maintien, force }
enum PreferredWorkoutTime { morning, afternoon, evening, any }
enum WorkoutLocation { gym, home, outdoor }
enum FitnessExperience { debutant, intermediaire, avance, expert }

@freezed
class FitnessProfile with _$FitnessProfile {
  const factory FitnessProfile({
    required int userId,
    required double height,
    required HeightUnit heightUnit,
    required double weight,
    required WeightUnit weightUnit,
    required Gender gender,
    required ActivityLevel activityLevel,
    required PrimaryGoal primaryGoal,
    double? targetWeight,
    WeightUnit? targetWeightUnit,
    required int weeklyWorkoutGoal,
    String? injuries,
    String? medicalConditions,
    String? dietaryRestrictions,
    required PreferredWorkoutTime preferredWorkoutTime,
    required WorkoutLocation workoutLocation,
    required FitnessExperience fitnessExperience,
    required DateTime createdAt,
    required DateTime updatedAt,
  }) = _FitnessProfile;

  factory FitnessProfile.fromJson(Map<String, dynamic> json) => 
      _$FitnessProfileFromJson(json);
}