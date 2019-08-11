import 'dart:io';
import 'dart:async';
import 'package:path_provider/path_provider.dart';
import 'package:path/path.dart';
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
        await _createWorkoutTemplate(db);
        await _createWorkout(db);
        await db.execute('CREATE TABLE WorkoutRecord('
            'id INTEGER PRIMARY KEY AUTOINCREMENT NOT NULL,'
            'date TEXT NOT NULL,'
            'templateId INTEGER NOT NULL,'
            'workoutId INTEGER NOT NULL,'
            'FOREIGN KEY(templateId) REFERENCES WorkoutTemplate(id),'
            'FOREIGN KEY(workoutId) REFERENCES Workout(id)'
            ')');
      },
    );
  }

  Future _createWorkoutTemplate(Database db) async {
    await db.execute('CREATE TABLE WorkoutTemplate('
        'id INTEGER PRIMARY KEY AUTOINCREMENT NOT NULL,'
        'title TEXT NOT NULL'
        ')');

    await db.execute('CREATE TABLE ActivityTemplate('
        'id INTEGER PRIMARY KEY AUTOINCREMENT NOT NULL,'
        'title TEXT NOT NULL, '
        'type TEXT NOT NULL, '
        'position INTEGER NOT NULL, '
        'duration REAL, '
        'workoutId INTEGER NOT NULL, '
        'FOREIGN KEY(workoutId) REFERENCES WorkoutTemplate(id)'
        ')');

    await db.execute('CREATE TABLE ExerciseSetTemplate('
        'id INTEGER PRIMARY KEY AUTOINCREMENT NOT NULL,'
        'reps INTEGER NOT NULL,'
        'weight REAL NOT NULL, '
        'activityId INTEGER NOT NULL,'
        'FOREIGN KEY(activityId) REFERENCES ActivityTemplate(id)'
        ')');

    await db.execute('CREATE TABLE TargetTemplate('
        'id INTEGER PRIMARY KEY AUTOINCREMENT NOT NULL,'
        'title TEXT NOT NULL,'
        'activityId INTEGER NOT NULL,'
        'FOREIGN KEY(activityId) REFERENCES ActivityTemplate(id)'
        ')');
  }

  Future _createWorkout(Database db) async {
    await db.execute('CREATE TABLE Workout('
        'id INTEGER PRIMARY KEY AUTOINCREMENT NOT NULL,'
        'title TEXT NOT NULL'
        ')');

    await db.execute('CREATE TABLE Activity('
        'id INTEGER PRIMARY KEY AUTOINCREMENT NOT NULL,'
        'title TEXT NOT NULL, '
        'type TEXT NOT NULL, '
        'position INTEGER NOT NULL, '
        'duration REAL, '
        'workoutId INTEGER NOT NULL, '
        'FOREIGN KEY(workoutId) REFERENCES Workout(id)'
        ')');

    await db.execute('CREATE TABLE ExerciseSet('
        'id INTEGER PRIMARY KEY AUTOINCREMENT NOT NULL,'
        'reps INTEGER NOT NULL,'
        'weight REAL NOT NULL, '
        'activityId INTEGER NOT NULL,'
        'FOREIGN KEY(activityId) REFERENCES ActivityTemplate(id)'
        ')');

    await db.execute('CREATE TABLE Target('
        'id INTEGER PRIMARY KEY AUTOINCREMENT NOT NULL,'
        'title TEXT NOT NULL,'
        'activityId INTEGER NOT NULL,'
        'FOREIGN KEY(activityId) REFERENCES ActivityTemplate(id)'
        ')');
  }

  Future<List<TrainingTemplate>> fetchTrainingTemplates() async {
    final db = await database;

    final tjson = await db.rawQuery('SELECT * from TrainingTemplate');
    final trainingTemplates =
        tjson.map((json) => TrainingTemplate.fromJson(json)).toList();

    for (final template in trainingTemplates) {
      final activities = await fetchActivities(template.id);
      template.activities = activities;
    }

    return trainingTemplates;
  }
  
  deleteTrainingTemplate(TrainingTemplate template) async {
    final db = await database;
    
    await db.rawDelete('DELETE FROM TrainingTemplate WHERE id = ${template.id}');
    await db.rawDelete('DELETE FROM Activity WHERE templateId = ${template.id}');
  }

  updateTrainingTemplate(TrainingTemplate template) async {
    await deleteTrainingTemplate(template);
    await addTrainingTemplate(template);
  }

  Future<List<Activity>> fetchActivities(int templateId) async {
    final db = await database;
    final exercisesJson = (await db.rawQuery(
            'SELECT * FROM Activity '
            'WHERE templateId = $templateId'))
        .toList();
    
    final exercises =
        exercisesJson.map((json) => Activity.fromJson(json)).toList();
    
    for (final exercise in exercises) {
      final repsSetJson = await db
          .rawQuery('SELECT * FROM ExerciseSet WHERE activityId = ${exercise.id}');
      final sets = repsSetJson.map((json) => ExerciseSet.fromJson(json)).toList();
      exercise.sets = sets;

      final targetJson = await db
          .rawQuery('SELECT * FROM Target WHERE activityId = ${exercise.id}');

      List<Target> targets = [];
      targetJson.forEach((json) {
        targets.add(Target.fromJson(json));
      });

      exercise.targets = targets;
    }

    return exercises;
  }

  addTrainingTemplate(TrainingTemplate template) async {
    final db = await database;

    await db.insert('TrainingTemplate', template.toMap());

    final res = await db.rawQuery('SELECT last_insert_rowid()');
    final templateId = res.first['last_insert_rowid()'];

    for (final activity in template.activities) {
      await db.insert('Activity', activity.toMap(templateId));

      if (activity.type == 'Exercise') {
        final res = await db.rawQuery('SELECT last_insert_rowid()');
        final activityId = res.first['last_insert_rowid()'];

        for (final target in activity.targets) {
          await db.insert('Target', target.toMap(activityId));
        }

        for (final set in activity.sets) {
          await db.insert('ExerciseSet', set.toMap(activityId));
        }
      }
    }
  }
}
