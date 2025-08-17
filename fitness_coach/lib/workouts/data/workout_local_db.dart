import 'dart:convert';

import 'package:path/path.dart';
import 'package:sqflite/sqflite.dart';

import '../domain/workout.dart';

/// Local database for workouts using sqflite
class WorkoutLocalDb {
  static const String _dbName = 'fitness_coach.db';
  static const int _dbVersion = 1;
  
  // Table names
  static const String _workoutsTable = 'workouts';
  static const String _exercisesTable = 'exercises';
  static const String _workoutLogsTable = 'workout_logs';
  static const String _plansTable = 'plans';
  static const String _planDaysTable = 'plan_days';
  
  Database? _database;
  
  /// Get database instance
  Future<Database> get database async {
    _database ??= await _initDatabase();
    return _database!;
  }
  
  /// Initialize database
  Future<Database> _initDatabase() async {
    final dbPath = await getDatabasesPath();
    final path = join(dbPath, _dbName);
    
    return await openDatabase(
      path,
      version: _dbVersion,
      onCreate: _onCreate,
      onUpgrade: _onUpgrade,
    );
  }
  
  /// Create database tables
  Future<void> _onCreate(Database db, int version) async {
    // Workouts table
    await db.execute('''
      CREATE TABLE $_workoutsTable (
        id TEXT PRIMARY KEY,
        name TEXT NOT NULL,
        type TEXT NOT NULL,
        duration_min INTEGER NOT NULL,
        description TEXT,
        image_url TEXT,
        created_at INTEGER,
        updated_at INTEGER,
        data TEXT NOT NULL
      )
    ''');
    
    // Exercises table
    await db.execute('''
      CREATE TABLE $_exercisesTable (
        id TEXT PRIMARY KEY,
        workout_id TEXT NOT NULL,
        name TEXT NOT NULL,
        sets INTEGER NOT NULL,
        reps INTEGER NOT NULL,
        rest_sec INTEGER NOT NULL,
        notes TEXT,
        image_url TEXT,
        FOREIGN KEY (workout_id) REFERENCES $_workoutsTable (id) ON DELETE CASCADE
      )
    ''');
    
    // Workout logs table
    await db.execute('''
      CREATE TABLE $_workoutLogsTable (
        id TEXT PRIMARY KEY,
        workout_id TEXT NOT NULL,
        duration_sec INTEGER NOT NULL,
        timestamp INTEGER NOT NULL,
        notes TEXT,
        exercise_data TEXT,
        synced INTEGER DEFAULT 0,
        FOREIGN KEY (workout_id) REFERENCES $_workoutsTable (id)
      )
    ''');
    
    // Plans table
    await db.execute('''
      CREATE TABLE $_plansTable (
        id TEXT PRIMARY KEY,
        name TEXT NOT NULL,
        description TEXT,
        created_at INTEGER,
        updated_at INTEGER,
        is_active INTEGER DEFAULT 0
      )
    ''');
    
    // Plan days table
    await db.execute('''
      CREATE TABLE $_planDaysTable (
        id INTEGER PRIMARY KEY AUTOINCREMENT,
        plan_id TEXT NOT NULL,
        weekday INTEGER NOT NULL,
        workout_id TEXT,
        FOREIGN KEY (plan_id) REFERENCES $_plansTable (id) ON DELETE CASCADE,
        FOREIGN KEY (workout_id) REFERENCES $_workoutsTable (id)
      )
    ''');
    
    // Create indexes
    await db.execute(
      'CREATE INDEX idx_exercises_workout ON $_exercisesTable (workout_id)',
    );
    await db.execute(
      'CREATE INDEX idx_logs_workout ON $_workoutLogsTable (workout_id)',
    );
    await db.execute(
      'CREATE INDEX idx_logs_synced ON $_workoutLogsTable (synced)',
    );
    await db.execute(
      'CREATE INDEX idx_plan_days ON $_planDaysTable (plan_id)',
    );
  }
  
  /// Handle database upgrades
  Future<void> _onUpgrade(Database db, int oldVersion, int newVersion) async {
    // Handle future migrations
  }
  
  /// Save workouts to cache
  Future<void> saveWorkouts(List<Workout> workouts) async {
    final db = await database;
    final batch = db.batch();
    
    // Clear existing workouts
    batch.delete(_workoutsTable);
    batch.delete(_exercisesTable);
    
    // Insert new workouts
    for (final workout in workouts) {
      batch.insert(
        _workoutsTable,
        {
          'id': workout.id,
          'name': workout.name,
          'type': workout.type,
          'duration_min': workout.durationMin,
          'description': workout.description,
          'image_url': workout.imageUrl,
          'created_at': workout.createdAt?.millisecondsSinceEpoch,
          'updated_at': workout.updatedAt?.millisecondsSinceEpoch,
          'data': jsonEncode(workout.toJson()),
        },
      );
      
      // Insert exercises
      for (final exercise in workout.exercises) {
        batch.insert(
          _exercisesTable,
          {
            'id': exercise.id,
            'workout_id': workout.id,
            'name': exercise.name,
            'sets': exercise.sets,
            'reps': exercise.reps,
            'rest_sec': exercise.restSec,
            'notes': exercise.notes,
            'image_url': exercise.imageUrl,
          },
        );
      }
    }
    
    await batch.commit(noResult: true);
  }
  
  /// Get all cached workouts
  Future<List<Workout>> getWorkouts() async {
    final db = await database;
    final results = await db.query(_workoutsTable);
    
    return results.map((row) {
      final data = jsonDecode(row['data'] as String) as Map<String, dynamic>;
      return Workout.fromJson(data);
    }).toList();
  }
  
  /// Get workout by ID
  Future<Workout?> getWorkoutById(String id) async {
    final db = await database;
    final results = await db.query(
      _workoutsTable,
      where: 'id = ?',
      whereArgs: [id],
    );
    
    if (results.isEmpty) return null;
    
    final data = jsonDecode(results.first['data'] as String) as Map<String, dynamic>;
    return Workout.fromJson(data);
  }
  
  /// Save workout log
  Future<void> saveWorkoutLog(WorkoutLog log) async {
    final db = await database;
    await db.insert(
      _workoutLogsTable,
      {
        'id': log.id,
        'workout_id': log.workoutId,
        'duration_sec': log.durationSec,
        'timestamp': log.timestamp.millisecondsSinceEpoch,
        'notes': log.notes,
        'exercise_data': log.exerciseData != null 
            ? jsonEncode(log.exerciseData) 
            : null,
        'synced': (log.synced ?? false) ? 1 : 0,
      },
      conflictAlgorithm: ConflictAlgorithm.replace,
    );
  }
  
  /// Get unsynced workout logs
  Future<List<WorkoutLog>> getUnsyncedLogs() async {
    final db = await database;
    final results = await db.query(
      _workoutLogsTable,
      where: 'synced = 0',
      orderBy: 'timestamp ASC',
    );
    
    return results.map((row) => WorkoutLog(
      id: row['id'] as String,
      workoutId: row['workout_id'] as String,
      durationSec: row['duration_sec'] as int,
      timestamp: DateTime.fromMillisecondsSinceEpoch(
        row['timestamp'] as int,
      ),
      notes: row['notes'] as String?,
      exerciseData: row['exercise_data'] != null
          ? jsonDecode(row['exercise_data'] as String) as Map<String, dynamic>
          : null,
      synced: false,
    )).toList();
  }
  
  /// Mark logs as synced
  Future<void> markLogsAsSynced(List<String> logIds) async {
    if (logIds.isEmpty) return;
    
    final db = await database;
    await db.update(
      _workoutLogsTable,
      {'synced': 1},
      where: 'id IN (${logIds.map((_) => '?').join(',')})',
      whereArgs: logIds,
    );
  }
  
  /// Get workout logs for a specific workout
  Future<List<WorkoutLog>> getWorkoutLogs(String workoutId) async {
    final db = await database;
    final results = await db.query(
      _workoutLogsTable,
      where: 'workout_id = ?',
      whereArgs: [workoutId],
      orderBy: 'timestamp DESC',
    );
    
    return results.map((row) => WorkoutLog(
      id: row['id'] as String,
      workoutId: row['workout_id'] as String,
      durationSec: row['duration_sec'] as int,
      timestamp: DateTime.fromMillisecondsSinceEpoch(
        row['timestamp'] as int,
      ),
      notes: row['notes'] as String?,
      exerciseData: row['exercise_data'] != null
          ? jsonDecode(row['exercise_data'] as String) as Map<String, dynamic>
          : null,
      synced: row['synced'] == 1,
    )).toList();
  }
  
  /// Clear all data
  Future<void> clearAll() async {
    final db = await database;
    await db.delete(_workoutsTable);
    await db.delete(_exercisesTable);
    await db.delete(_workoutLogsTable);
    await db.delete(_plansTable);
    await db.delete(_planDaysTable);
  }
  
  /// Close database
  Future<void> close() async {
    final db = await database;
    await db.close();
    _database = null;
  }
}