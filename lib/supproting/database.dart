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
      onCreate: (db, version) {
        db.execute('CREATE TABLE Training('
            'id INTEGER PRIMARY KEY AUTOINCREMENT NOT NULL,'
            'title TEXT NOT NULL'
            ')');

        db.execute('CREATE TABLE Cardio('
            'id INTEGER PRIMARY KEY AUTOINCREMENT NOT NULL,'
            'title TEXT NOT NULL,'
            'duration REAL NOT NULL'
            ')');

        db.execute('CREATE TABLE Rest('
            'id INTEGER PRIMARY KEY AUTOINCREMENT NOT NULL,'
            'title TEXT NOT NULL,'
            'duration REAL NOT NULL'
            ')');

        db.execute('CREATE TABLE Stretch('
            'id INTEGER PRIMARY KEY AUTOINCREMENT NOT NULL,'
            'title TEXT NOT NULL,'
            'duration REAL NOT NULL'
            ')');

        db.execute('CREATE TABLE Exercise('
            'id INTEGER PRIMARY KEY AUTOINCREMENT NOT NULL,'
            'title TEXT NOT NULL'
            ')');

        db.execute('CREATE TABLE RepsSet('
            'id INTEGER PRIMARY KEY AUTOINCREMENT NOT NULL,'
            'reps INTEGER NOT NULL,'
            'weight REAL NOT NULL,'
            'exerciseId INTEGER NOT NULL,'
            'FOREIGN KEY(exerciseId) REFERENCES Exercise(id)'
            ')');

        db.execute('CREATE TABLE TimeSet('
            'id INTEGER PRIMARY KEY AUTOINCREMENT NOT NULL,'
            'time REAL NOT NULL,'
            'exerciseId INTEGER NOT NULL,'
            'FOREIGN KEY(exerciseId) REFERENCES Exercise(id)'
            ')');

        db.execute('CREATE TABLE Target('
            'id INTEGER PRIMARY KEY AUTOINCREMENT NOT NULL,'
            'target TEXT NOT NULL,'
            'exerciseId INTEGER NOT NULL,'
            'FOREIGN KEY(exerciseId) REFERENCES Exercise(id)'
            ')');

        db.execute('CREATE TABLE Activity('
            'id INTEGER PRIMARY KEY AUTOINCREMENT NOT NULL,'
            'type TEXT NOT NULL,'
            'cardioId INTEGER, '
            'restId INTEGER, '
            'stretchId INTEGER, '
            'exerciseId INTEGER, '
            'FOREIGN KEY(cardioId) REFERENCES Cardio(id), '
            'FOREIGN KEY(restId) REFERENCES Rest(id), '
            'FOREIGN KEY(stretchId) REFERENCES Stretch(id), '
            'FOREIGN KEY(exerciseId) REFERENCES Exercise(id)'
            ')');

        db.execute('CREATE TABLE TrainingPlans('
            'id INTEGER PRIMARY KEY AUTOINCREMENT NOT NULL,'
            'type TEXT NOT NULL,'
            'trainingId INTEGER, '
            'activityId INTEGER, '
            'FOREIGN KEY(trainingId) REFERENCES Training(id), '
            'FOREIGN KEY(activityId) REFERENCES Activity(id)'
            ')');
      },
    );
  }

  Future<List<Training>> fetchTrainings() async {
    final db = await database;

    final trainingsJson = await db.rawQuery('SELECT * from Training');
    final trainings =
        trainingsJson.map((json) => Training.fromJson(json)).toList();

    for (final training in trainings) {
      final cardios = await fetchCardio(training.id);
      final stretches = await fetchStretch(training.id);
      final rests = await fetchRest(training.id);
      final exercises = await fetchExercise(training.id);
      List<Activity> allActivities = [];

      allActivities.addAll(cardios);
      allActivities.addAll(stretches);
      allActivities.addAll(rests);
      allActivities.addAll(exercises);
      training.activities = allActivities;
    }

    return trainings;
  }

  Future<bool> _canFetchActivity(String activity) async {
    final db = await database;
    final count = (await db
        .rawQuery('SELECT COUNT(*) FROM Activity WHERE type LIKE \'$activity\'')).toList();

    final counter = count.first['COUNT(*)'];
    print(activity);
    print(counter);

    return counter > 0;
  }

  Future<List<Cardio>> fetchCardio(int trainingId) async {
    final canFetch = await _canFetchActivity('Cardio');

    if (canFetch) {
      final db = await database;
      final cardiosJson = (await db.rawQuery(
          'SELECT c.id, t.type, c.title, c.duration FROM TrainingPlans AS t '
              'INNER JOIN Activity AS a ON activityId = a.id '
              'INNER JOIN Cardio AS c ON a.cardioId = c.id '
              'WHERE t.trainingId = $trainingId AND t.type LIKE \'Cardio\''))
          .toList();
      return cardiosJson.map((json) => Cardio.fromJson(json)).toList();
    } else {
      return [];
    }
  }

  Future<List<Stretch>> fetchStretch(int trainingId) async {
    final canFetch = await _canFetchActivity('Stretch');

    if (canFetch) {
      final db = await database;
      final stretchesJson = (await db.rawQuery(
          'SELECT s.id, t.type, s.title, s.duration FROM TrainingPlans AS t'
              'INNER JOIN Activity AS a ON activityId = a.id '
              'INNER JOIN Stretch AS s ON a.stretchId = s.id '
              'WHERE t.trainingId = $trainingId AND t.type LIKE \'Stretch\''))
          .toList();
      return stretchesJson.map((json) => Stretch.fromJson(json)).toList();
    } else {
      return [];
    }
  }

  Future<List<Rest>> fetchRest(int trainingId) async {
    final canFetch = await _canFetchActivity('Rest');

    if (canFetch) {
      final db = await database;
      final restsJson = (await db.rawQuery('select Rest.id, Rest.title, Rest.duration from TrainingPlans '
          'INNER JOIN Activity ON TrainingPlans.activityId = Activity.id '
          'INNER JOIN Rest ON restId = Rest.id '
          'WHERE trainingId = $trainingId AND TrainingPlans.type LIKE \'Rest\''))
          .toList();
      print(restsJson);
      return restsJson.map((json) => Rest.fromJson(json)).toList();
    } else {
      return [];
    }
  }

  Future<List<Exercise>> fetchExercise(int trainingId) async {
    final canFetch = await _canFetchActivity('Exercise');
    if (canFetch) {
      final db = await database;
      final exercisesJson = (await db.rawQuery(
          'SELECT e.id, t.type, e.title FROM TrainingPlans AS t '
              'INNER JOIN Activity AS a ON activityId = a.id '
              'INNER JOIN Exercise AS e ON a.exerciseId = e.id '
              'WHERE t.trainingId = $trainingId AND t.type LIKE \'Exercise\''))
          .toList();
      final exercises = exercisesJson.map((json) => Exercise.fromJson(json)).toList();

      for (var exercise in exercises) {
        final repsSetJson = await db.rawQuery(
            'SELECT * FROM RepsSet WHERE exerciseId = ${exercise.id}');
        final sets = repsSetJson.map((json) => RepsSet.fromJson(json)).toList();
        exercise.sets = sets;

        final targetJson = await db
            .rawQuery('SELECT * FROM Target WHERE exerciseId = ${exercise.id}');
        final targets = targetJson.map((json) => ExerciseTarget.fromJson(json));
        exercise.targets = targets;
      }

      return exercises;
    } else {
      return [];
    }
  }

  addTraining(Training training) async {
    final db = await database;
    await db.insert('Training', training.toMap());
    final res = await db.rawQuery('SELECT last_insert_rowid()');
    final trainingId = res.first['last_insert_rowid()'];
    final activities = training.activities;

    for (final activity in activities) {
      final type = await addActivity(db, activity, trainingId);
      final res = await db.rawQuery('SELECT last_insert_rowid()');
      final activityId = res.first['last_insert_rowid()'];
      await db.insert('TrainingPlans', {
        'id': null,
        'type': type,
        'activityId': activityId,
        'trainingId': trainingId,
      });
    }
  }

  Future<String> addActivity(
      Database db, Activity activity, int trainingId) async {
    var type = '';
    var lastId;

    if (activity is Cardio) {
      type = 'Cardio';
      await addCardio(activity);
    } else if (activity is Stretch) {
      type = 'Stretch';
      await addStretch(activity);
    } else if (activity is Rest) {
      type = 'Rest';
      await addRest(activity);
    } else {
      type = 'Exercise';
      lastId = await addExercise(activity);
    }

    final res = await db.rawQuery('SELECT last_insert_rowid()');
    final value = lastId ?? res.first['last_insert_rowid()'];

    await db.insert('Activity', activityParams(type, value));
    return type;
  }

  Map<String, dynamic> activityParams(String type, int value) {
    var key = '';

    switch (type) {
      case 'Cardio':
        key = 'cardioId';
        break;
      case 'Rest':
        key = 'restId';
        break;
      case 'Stretch':
        key = 'stretchId';
        break;
      case 'Exercise':
        key = 'exerciseId';
        break;
    }

    return {'id': null, 'type': type, key: value};
  }

  addCardio(Cardio cardio) async {
    final db = await database;
    await db.insert('Cardio', cardio.toMap());
  }

  addRest(Rest rest) async {
    final db = await database;
    await db.insert('Rest', rest.toMap());
  }

  addStretch(Stretch stretch) async {
    final db = await database;
    await db.insert('Stretch', stretch.toMap());
  }

  Future<int> addExercise(Exercise exercise) async {
    final db = await database;
    await db.insert('Exercise', exercise.toMap());

    final res = await db.rawQuery('SELECT last_insert_rowid()');
    final exerciseId = res.first['last_insert_rowid()'];

    exercise.targets.map((target) async {
      await db.insert('Target', target.toMap(exerciseId));
    });

    exercise.sets.forEach((set) async {
      if (set is RepsSet) {
        await db.insert('RepsSet', set.toMap(exerciseId));
      }
    });

    return exerciseId;
  }
}
