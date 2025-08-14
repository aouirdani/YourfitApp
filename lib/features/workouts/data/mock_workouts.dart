import 'dart:convert';
import 'dart:math';

import 'package:flutter/services.dart' show rootBundle;
import 'package:hive_flutter/hive_flutter.dart';

import '../../../persistence/hive_boxes.dart';
import '../domain/models/exercise.dart';
import '../domain/models/workout.dart';
import '../domain/models/workout_session.dart';
import 'workouts_repository.dart';

class MockWorkoutsRepository implements WorkoutsRepository {
	MockWorkoutsRepository(this._ref);
	final dynamic _ref; // unused placeholder for potential DI
	final Box _workouts = Hive.box(HiveBoxes.workoutsBox);
	final Box _exercises = Hive.box(HiveBoxes.exercisesBox);
	final Box _sessions = Hive.box(HiveBoxes.workoutSessionsBox);

	Future<void> _ensureSeeds() async {
		if (_exercises.isEmpty) {
			final jsonStr = await rootBundle.loadString('lib/features/workouts/data/exercises_seed.json');
			final list = (json.decode(jsonStr) as List).cast<Map<String, dynamic>>();
			_exercises.put('all', list);
		}
	}

	@override
	Future<List<Exercise>> listExercises() async {
		await _ensureSeeds();
		final list = (_exercises.get('all') as List).cast<Map>();
		return list.map((e) => Exercise.fromJson(Map<String, dynamic>.from(e))).toList();
	}

	@override
	Future<List<Workout>> listWorkouts() async {
		final list = (_workouts.get('all', defaultValue: []) as List).cast<Map>();
		return list.map((e) => Workout.fromJson(Map<String, dynamic>.from(e))).toList();
	}

	@override
	Future<Workout> createWorkout(Map<String, dynamic> body) async {
		final id = Random().nextInt(9999999);
		final workout = {...body, 'id': id};
		final list = (_workouts.get('all', defaultValue: []) as List).cast<Map>();
		list.add(workout);
		_workouts.put('all', list);
		return Workout.fromJson(Map<String, dynamic>.from(workout));
	}

	@override
	Future<int> startSession({int? workoutId}) async {
		final id = Random().nextInt(9999999);
		final now = DateTime.now().toIso8601String();
		final list = (_sessions.get('all', defaultValue: []) as List).cast<Map>();
		list.add({'id': id, 'startedAt': now, 'workoutId': workoutId});
		_sessions.put('all', list);
		return id;
	}

	@override
	Future<void> logSet({required int sessionId, required int exerciseId, required int setNumber, required int reps, double? weightKg, double? rpe}) async {
		// store inline in session logs
		final list = (_sessions.get('all', defaultValue: []) as List).cast<Map>();
		final idx = list.indexWhere((e) => e['id'] == sessionId);
		if (idx == -1) return;
		final session = Map<String, dynamic>.from(list[idx]);
		final sets = (session['sets'] as List?)?.cast<Map>() ?? <Map>[];
		sets.add({
			'exerciseId': exerciseId,
			'setNumber': setNumber,
			'reps': reps,
			'weightKg': weightKg,
			'rpe': rpe,
			'loggedAt': DateTime.now().toIso8601String(),
		});
		session['sets'] = sets;
		list[idx] = session;
		_sessions.put('all', list);
	}

	@override
	Future<void> completeSession({required int sessionId, String? notes}) async {
		final list = (_sessions.get('all', defaultValue: []) as List).cast<Map>();
		final idx = list.indexWhere((e) => e['id'] == sessionId);
		if (idx == -1) return;
		final session = Map<String, dynamic>.from(list[idx]);
		session['completedAt'] = DateTime.now().toIso8601String();
		session['notes'] = notes;
		list[idx] = session;
		_sessions.put('all', list);
	}

	@override
	Future<List<WorkoutSession>> recentSessions() async {
		final list = (_sessions.get('all', defaultValue: []) as List).cast<Map>();
		return list.map((e) => WorkoutSession.fromJson(Map<String, dynamic>.from(e))).toList();
	}
}