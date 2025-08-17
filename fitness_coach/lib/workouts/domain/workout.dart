import 'package:freezed_annotation/freezed_annotation.dart';

part 'workout.freezed.dart';
part 'workout.g.dart';

/// Exercise model
@freezed
class Exercise with _$Exercise {
  const factory Exercise({
    required String id,
    required String name,
    required int sets,
    required int reps,
    required int restSec,
    String? notes,
    String? imageUrl,
  }) = _Exercise;
  
  factory Exercise.fromJson(Map<String, dynamic> json) => 
      _$ExerciseFromJson(json);
}

/// Workout model
@freezed
class Workout with _$Workout {
  const factory Workout({
    required String id,
    required String name,
    required String type,
    required int durationMin,
    required List<Exercise> exercises,
    String? description,
    String? imageUrl,
    DateTime? createdAt,
    DateTime? updatedAt,
  }) = _Workout;
  
  factory Workout.fromJson(Map<String, dynamic> json) => 
      _$WorkoutFromJson(json);
}

/// Workout log model
@freezed
class WorkoutLog with _$WorkoutLog {
  const factory WorkoutLog({
    required String id,
    required String workoutId,
    required int durationSec,
    required DateTime timestamp,
    String? notes,
    Map<String, dynamic>? exerciseData,
    bool? synced,
  }) = _WorkoutLog;
  
  factory WorkoutLog.fromJson(Map<String, dynamic> json) => 
      _$WorkoutLogFromJson(json);
}

/// Workout types enum
enum WorkoutType {
  all('All'),
  strength('Strength'),
  cardio('Cardio'),
  flexibility('Flexibility'),
  sports('Sports');
  
  final String displayName;
  const WorkoutType(this.displayName);
}