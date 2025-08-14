import '../domain/models/exercise.dart';
import '../domain/models/workout.dart';
import '../domain/models/workout_session.dart';
import '../domain/models/set_log.dart';

abstract class WorkoutsRepository {
	Future<List<Exercise>> listExercises();
	Future<List<Workout>> listWorkouts();
	Future<Workout> createWorkout(Map<String, dynamic> body);
	Future<int> startSession({int? workoutId});
	Future<void> logSet({required int sessionId, required int exerciseId, required int setNumber, required int reps, double? weightKg, double? rpe});
	Future<void> completeSession({required int sessionId, String? notes});
	Future<List<WorkoutSession>> recentSessions();
}