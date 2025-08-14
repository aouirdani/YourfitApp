import 'package:dio/dio.dart';

import '../domain/models/exercise.dart';
import '../domain/models/workout.dart';
import '../domain/models/workout_session.dart';
import 'workouts_repository.dart';

class RestWorkoutsRepository implements WorkoutsRepository {
	RestWorkoutsRepository(this._dio);
	final Dio _dio;

	@override
	Future<List<Exercise>> listExercises() async {
		final resp = await _dio.get('/api/exercises');
		return (resp.data as List).map((e) => Exercise.fromJson(e as Map<String, dynamic>)).toList();
	}

	@override
	Future<List<Workout>> listWorkouts() async {
		final resp = await _dio.get('/api/workouts');
		return (resp.data as List).map((e) => Workout.fromJson(e as Map<String, dynamic>)).toList();
	}

	@override
	Future<Workout> createWorkout(Map<String, dynamic> body) async {
		final resp = await _dio.post('/api/workouts', data: body);
		return Workout.fromJson(resp.data as Map<String, dynamic>);
	}

	@override
	Future<int> startSession({int? workoutId}) async {
		final resp = await _dio.post('/api/workout-sessions', data: {'workout_id': workoutId});
		return ((resp.data as Map<String, dynamic>)['session_id'] as num).toInt();
	}

	@override
	Future<void> logSet({required int sessionId, required int exerciseId, required int setNumber, required int reps, double? weightKg, double? rpe}) async {
		await _dio.post('/api/workout-sessions/' + sessionId.toString() + '/set-log', data: {
			'exercise_id': exerciseId,
			'set_number': setNumber,
			'reps': reps,
			'weight_kg': weightKg,
			'rpe': rpe,
		});
	}

	@override
	Future<void> completeSession({required int sessionId, String? notes}) async {
		await _dio.post('/api/workout-sessions/' + sessionId.toString() + '/complete', data: {'notes': notes});
	}

	@override
	Future<List<WorkoutSession>> recentSessions() async {
		final resp = await _dio.get('/api/workout-sessions/recent');
		return (resp.data as List).map((e) => WorkoutSession.fromJson(e as Map<String, dynamic>)).toList();
	}
}