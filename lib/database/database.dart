import 'dart:io';
import 'dart:async';
import 'package:path_provider/path_provider.dart';
import 'package:path/path.dart';
import 'package:reactive/supproting/utils.dart';
import 'package:sqflite/sqflite.dart';
import 'package:reactive/model/model.dart';

class DBProvider {
  DBProvider._();

  static final DBProvider db = DBProvider._();

  Database _database;

  Future<Database> get database async {
    if (_database != null) return _database;

    _database = await initDB();
    return _database;
  }

  initDB() async {
    Directory directory = await getApplicationDocumentsDirectory();
    String path = join(directory.path, 'AppDB.db');

    return await openDatabase(
      path,
      version: 1,
      onCreate: (db, version) async {
        await _createTables(db);
        await _insertData(db);
      },
    );
  }

  Future _createTables(Database db) async {
    await db.execute('CREATE TABLE Workout('
        'id INTEGER PRIMARY KEY AUTOINCREMENT NOT NULL,'
        'title TEXT NOT NULL'
        ')');

    await db.execute('CREATE TABLE Activity('
        'id INTEGER PRIMARY KEY AUTOINCREMENT NOT NULL,'
        'title TEXT NOT NULL,'
        'type TEXT NOT NULL'
        ')');

    await db.execute('CREATE TABLE WorkoutActivity('
        'id INTEGER PRIMARY KEY AUTOINCREMENT NOT NULL,'
        'workoutId INTEGER NOT NULL,'
        'activityId INTEGER NOT NULL,'
        'FOREIGN KEY(workoutId) REFERENCES Workout(id)'
        'FOREIGN KEY(activityId) REFERENCES Activity(id)'
        ')');

    await db.execute('CREATE TABLE WorkoutRecord('
        'id INTEGER PRIMARY KEY AUTOINCREMENT NOT NULL,'
        'workoutActivityId INTEGER NOT NULL,'
        'date TEXT NOT NULL,'
        'setNumber integer,'
        'reps INTEGER,'
        'weight REAL,'
        'duration REAL,'
        'FOREIGN KEY(workoutActivityId) REFERENCES WorkoutActivity(id)'
        ')');
  }

  Future _insertData(Database db) async {
    final activities = [
      Activity(id: null, title: 'Жим лежа', type: 'Exercise'),
      Activity(id: null, title: 'Жим на наклонной скамье', type: 'Exercise'),
      Activity(id: null, title: 'Жим штанги над головой', type: 'Exercise'),
      Activity(id: null, title: 'Становая тяга', type: 'Exercise'),
      Activity(id: null, title: 'Мертвая тяга', type: 'Exercise'),
      Activity(id: null, title: 'Приседания', type: 'Exercise'),
    ];

    activities.forEach((activity) async {
      await db.insert('Activity', activity.toMap());
    });
  }

  Future<List<Workout>> fetchWorkouts() async {
    final db = await database;

    final json = await db.rawQuery('SELECT * from Workout');
    final workouts = json.map((j) => Workout.fromJson(j)).toList();

    return workouts;
  }

  saveWorkout(Workout workout) async {
    final db = await database;
    await db.insert('Workout', workout.toMap());
  }

  deleteWorkout(Workout workout) async {
    final db = await database;
    await db.rawDelete('DELETE FROM TrainingTemplate '
        'WHERE id = ${workout.id}');
  }

  updateWorkout(Workout workout) async {
    final db = await database;
    await db.rawUpdate('UPDATE Workout'
        'SET title = ${workout.title}'
        'WHERE id = ${workout.id}');
  }

  Future<List<Activity>> fetchActivities() async {
    final db = await database;
    final activitiesJson =
        (await db.rawQuery('SELECT * FROM Activity ORDER BY title DESC'))
            .toList();
    return activitiesJson.map((json) => Activity.fromJson(json)).toList();
  }

  deleteActivity(Activity activity) async {
    final db = await database;
    await db.rawDelete('DELETE FROM Activity WHERE id = ${activity.id}');
  }

  addActivity(Activity activity) async {
    final db = await database;
    await db.insert('Activity', activity.toMap());
  }

  updateActivity(Activity activity) async {
    final db = await database;
    await db.rawUpdate('UPDATE Activity '
        'SET title = ${activity.title}, '
        'type = ${activity.type} '
        'WHERE id = ${activity.id}');
  }
}
