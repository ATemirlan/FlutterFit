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
        db.execute('CREATE TABLE Trainings('
            'id INTEGER PRIMARY KEY AUTOINCREMENT NOT NULL,'
            'title TEXT NOT NULL'
            ')');

        db.execute('CREATE TABLE Cardios('
            'id INTEGER PRIMARY KEY AUTOINCREMENT NOT NULL,'
            'title TEXT NOT NULL,'
            'duration REAL NOT NULL,'
            'trainingId INTEGER NOT NULL,'
            'FOREIGN KEY(trainingId) REFERENCES Trainings(id)'
            ')');

        db.execute('CREATE TABLE Rests('
            'id INTEGER PRIMARY KEY AUTOINCREMENT NOT NULL,'
            'title TEXT NOT NULL,'
            'duration REAL NOT NULL,'
            'trainingId INTEGER NOT NULL,'
            'FOREIGN KEY(trainingId) REFERENCES Trainings(id)'
            ')');

        db.execute('CREATE TABLE Stretches('
            'id INTEGER PRIMARY KEY AUTOINCREMENT NOT NULL,'
            'title TEXT NOT NULL,'
            'duration REAL NOT NULL,'
            'trainingId INTEGER NOT NULL,'
            'FOREIGN KEY(trainingId) REFERENCES Trainings(id)'
            ')');

        db.execute('CREATE TABLE Exercises('
            'id INTEGER PRIMARY KEY AUTOINCREMENT NOT NULL,'
            'title TEXT NOT NULL,'
            'trainingId INTEGER NOT NULL,'
            'FOREIGN KEY(trainingId) REFERENCES Trainings(id)'
            ')');

        db.execute('CREATE TABLE RepsSets('
            'id INTEGER PRIMARY KEY AUTOINCREMENT NOT NULL,'
            'reps INTEGER NOT NULL,'
            'weight REAL NOT NULL,'
            'exerciseId INTEGER NOT NULL,'
            'FOREIGN KEY(exerciseId) REFERENCES Exercises(id)'
            ')');

        db.execute('CREATE TABLE TimeSets('
            'id INTEGER PRIMARY KEY AUTOINCREMENT NOT NULL,'
            'time REAL NOT NULL,'
            'exerciseId INTEGER NOT NULL,'
            'FOREIGN KEY(exerciseId) REFERENCES Exercises(id)'
            ')');

        db.execute('CREATE TABLE Targets('
            'id INTEGER PRIMARY KEY AUTOINCREMENT NOT NULL,'
            'target TEXT NOT NULL,'
            'exerciseId INTEGER NOT NULL,'
            'FOREIGN KEY(exerciseId) REFERENCES Exercises(id)'
            ')');

        db.execute('CREATE TABLE TrainingPlans('
            'id INTEGER PRIMARY KEY AUTOINCREMENT NOT NULL,'
            'type TEXT NOT NULL,'
            'trainingId INTEGER, '
            'cardioId INTEGER, '
            'restId INTEGER, '
            'stretchId INTEGER, '
            'exerciseId INTEGER, '
            'FOREIGN KEY(trainingId) REFERENCES Trainings(id), '
            'FOREIGN KEY(cardioId) REFERENCES Cardios(id), '
            'FOREIGN KEY(restId) REFERENCES Rests(id), '
            'FOREIGN KEY(stretchId) REFERENCES Stretches(id), '
            'FOREIGN KEY(exerciseId) REFERENCES Exercises(id)'
            ')');
      },
    );
  }

  Future<List<Training>> fetchTrainings() async {
    final db = await database;

    var idsRes = await db.rawQuery('SELECT DISTINCT trainingId FROM TrainingPlans');
    var ids = idsRes.map((idRes) => idRes['trainingId']).toList();

    var trainingPlans = await db.query('TrainingPlans');

    if (trainingPlans.isEmpty) {
      return null;
    }

    for (final plan in trainingPlans) {
      final trainingId = plan['trainingId'];

    }

    return null;
  }

  addTraining(Training training) async {
    final db = await database;
    await db.insert('Trainings', training.toMap());
    final res = await db.rawQuery('SELECT last_insert_rowid()');
    final trainingId = res.first['last_insert_rowid()'];
    final activities = training.activities;

    var type = '';
    for (final activity in activities) {
      if (activity is Cardio) {
        type = 'Cardio';
        await addCardio(activity, trainingId);
      } else if (activity is Stretch) {
        type = 'Stretch';
        await addStretch(activity, trainingId);
      } else if (activity is Rest) {
        type = 'Rest';
        await addRest(activity, trainingId);
      } else if (activity is Exercise) {
        type = 'Exercise';
        await addExercise(activity, trainingId);
      }

      var key = '';
      final res = await db.rawQuery('SELECT last_insert_rowid()');
      final value = res.first['last_insert_rowid()'];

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

      await db.insert('TrainingPlans', {
        'id': null,
        'type': type,
        'trainingId': trainingId,
        key: value,
      });
    }
  }

  addCardio(Cardio cardio, int id) async {
    final db = await database;
    print(cardio.toMap(id));
    await db.insert('Cardios', cardio.toMap(id));
  }

  addRest(Rest rest, int id) async {
    final db = await database;
    await db.insert('Rests', rest.toMap(id));
  }

  addStretch(Stretch stretch, int id) async {
    final db = await database;
    await db.insert('Stretches', stretch.toMap(id));
  }

  addExercise(Exercise exercise, int id) async {
    final db = await database;
    await db.insert('Exercises', exercise.toMap(id));

    final res = await db.rawQuery('SELECT last_insert_rowid()');
    final exerciseId = res.first['last_insert_rowid()'];

    exercise.targets.map((target) async {
      await db.insert('Targets', target.toMap(exerciseId));
    });

    exercise.sets.forEach((set) async {
      if (set is RepsSet) {
        await db.insert('RepsSets', set.toMap(exerciseId));
      }
    });
  }
}
