import 'package:freezed_annotation/freezed_annotation.dart';
import 'workout_exercise.dart';

part 'workout.freezed.dart';
part 'workout.g.dart';

enum WorkoutGoal { strength, hypertrophy, endurance, powerlifting, general }

@freezed
class Workout with _$Workout {
  const factory Workout({
    required int id,
    required int userId,
    required String name,
    WorkoutGoal? goal,
    required DateTime createdAt,
    @Default([]) List<WorkoutExercise> exercises,
  }) = _Workout;

  factory Workout.fromJson(Map<String, dynamic> json) => _$WorkoutFromJson(json);
}