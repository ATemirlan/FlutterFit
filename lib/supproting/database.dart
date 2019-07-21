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
            'training_id INTEGER NOT NULL,'
            'FOREIGN KEY(training_id) REFERENCES Trainings(id)'
            ')');

        db.execute('CREATE TABLE Rests('
            'id INTEGER PRIMARY KEY AUTOINCREMENT NOT NULL,'
            'title TEXT NOT NULL,'
            'duration REAL NOT NULL,'
            'training_id INTEGER NOT NULL,'
            'FOREIGN KEY(training_id) REFERENCES Trainings(id)'
            ')');

        db.execute('CREATE TABLE Stretches('
            'id INTEGER PRIMARY KEY AUTOINCREMENT NOT NULL,'
            'title TEXT NOT NULL,'
            'duration REAL NOT NULL,'
            'training_id INTEGER NOT NULL,'
            'FOREIGN KEY(training_id) REFERENCES Trainings(id)'
            ')');

        db.execute('CREATE TABLE Exercises('
            'id INTEGER PRIMARY KEY AUTOINCREMENT NOT NULL,'
            'title TEXT NOT NULL,'
            'training_id INTEGER NOT NULL,'
            'FOREIGN KEY(training_id) REFERENCES Trainings(id)'
            ')');

        db.execute('CREATE TABLE RepsSets('
            'id INTEGER PRIMARY KEY AUTOINCREMENT NOT NULL,'
            'reps INTEGER NOT NULL,'
            'weight REAL NOT NULL,'
            'exercise_id INTEGER NOT NULL,'
            'FOREIGN KEY(exercise_id) REFERENCES Exercises(id)'
            ')');

        db.execute('CREATE TABLE TimeSets('
            'id INTEGER PRIMARY KEY AUTOINCREMENT NOT NULL,'
            'time REAL NOT NULL,'
            'exercise_id INTEGER NOT NULL,'
            'FOREIGN KEY(exercise_id) REFERENCES Exercises(id)'
            ')');

        db.execute('CREATE TABLE Targets('
            'id INTEGER PRIMARY KEY AUTOINCREMENT NOT NULL,'
            'target TEXT NOT NULL,'
            'exercise_id INTEGER NOT NULL,'
            'FOREIGN KEY(exercise_id) REFERENCES Exercises(id)'
            ')');

        db.execute('CREATE TABLE TrainingPlans('
            'id INTEGER PRIMARY KEY AUTOINCREMENT NOT NULL,'
            'type TEXT NOT NULL,'
            'training_id INTEGER, '
            'cardio_id INTEGER, '
            'rest_id INTEGER, '
            'stretch_id INTEGER, '
            'exercise_id INTEGER, '
            'FOREIGN KEY(training_id) REFERENCES Trainings(id), '
            'FOREIGN KEY(cardio_id) REFERENCES Cardios(id), '
            'FOREIGN KEY(rest_id) REFERENCES Rests(id), '
            'FOREIGN KEY(stretch_id) REFERENCES Stretches(id), '
            'FOREIGN KEY(exercise_id) REFERENCES Exercises(id)'
            ')');
      },
    );
  }

  fetchTrainings() async {
    final db = await database;
    var trainingsRes = await db.query('TrainingPlans');

    if (trainingsRes.isEmpty) {
      return null;
    }

    print(trainingsRes);

    return 1;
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
          key = 'cardio_id';
          break;
        case 'Rest':
          key = 'rest_id';
          break;
        case 'Stretch':
          key = 'stretch_id';
          break;
        case 'Exercise':
          key = 'exercise_id';
          break;
      }

      await db.insert('TrainingPlans', {
        'id': null,
        'type': type,
        'training_id': trainingId,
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

    exercise.targets.map((target) => db.insert('Targets', target.toMap()));

    for (final set in exercise.sets) {
      if (set is RepsSet) {
        await db.insert('RepsSets', set.toMap());
      }
    }
  }
}
