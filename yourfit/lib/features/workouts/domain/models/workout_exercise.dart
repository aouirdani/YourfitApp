import 'package:freezed_annotation/freezed_annotation.dart';

part 'workout_exercise.freezed.dart';
part 'workout_exercise.g.dart';

@freezed
class WorkoutExercise with _$WorkoutExercise {
  const factory WorkoutExercise({
    required int id,
    required int workoutId,
    required int exerciseId,
    required int position,
    required int sets,
    required int reps,
    required int restSeconds,
    double? targetWeightKg,
  }) = _WorkoutExercise;

  factory WorkoutExercise.fromJson(Map<String, dynamic> json) => 
      _$WorkoutExerciseFromJson(json);
}