import 'package:freezed_annotation/freezed_annotation.dart';

import 'workout_exercise.dart';

part 'workout.freezed.dart';
part 'workout.g.dart';

@freezed
class Workout with _$Workout {
	const factory Workout({
		required int id,
		required int userId,
		required String name,
		String? goal,
		required DateTime createdAt,
		required List<WorkoutExercise> exercises,
	}) = _Workout;

	factory Workout.fromJson(Map<String, dynamic> json) => _$WorkoutFromJson(json);
}