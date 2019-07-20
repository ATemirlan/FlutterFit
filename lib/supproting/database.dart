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
            'title TEXT'
            ')');

        db.execute('CREATE TABLE Cardios('
            'id INTEGER PRIMARY KEY AUTOINCREMENT NOT NULL,'
            'title TEXT,'
            'duration REAL,'
            'training_id INTEGER,'
            'FOREIGN KEY(training_id) REFERENCES Trainings(id)'
            ')');

        db.execute('CREATE TABLE Rests('
            'id INTEGER PRIMARY KEY AUTOINCREMENT NOT NULL,'
            'title TEXT,'
            'duration REAL,'
            'training_id INTEGER,'
            'FOREIGN KEY(training_id) REFERENCES Trainings(id)'
            ')');

        db.execute('CREATE TABLE Stretches('
            'id INTEGER PRIMARY KEY AUTOINCREMENT NOT NULL,'
            'title TEXT,'
            'duration REAL,'
            'training_id INTEGER,'
            'FOREIGN KEY(training_id) REFERENCES Trainings(id)'
            ')');

        db.execute('CREATE TABLE Exercises('
            'id INTEGER PRIMARY KEY AUTOINCREMENT NOT NULL,'
            'tite TEXT,'
            'training_id INTEGER,'
            'FOREIGN KEY(training_id) REFERENCES Trainings(id)'
            ')');

        db.execute('CREATE TABLE RepsSets('
            'id INTEGER PRIMARY KEY AUTOINCREMENT NOT NULL,'
            'reps INTEGER,'
            'weight REAL,'
            'exercise_id INTEGER,'
            'FOREIGN KEY(exercise_id) REFERENCES Exercises(id)'
            ')');

        db.execute('CREATE TABLE TimeSets('
            'id INTEGER PRIMARY KEY AUTOINCREMENT NOT NULL,'
            'time REAL,'
            'exercise_id INTEGER,'
            'FOREIGN KEY(exercise_id) REFERENCES Exercises(id)'
            ')');

        db.execute('CREATE TABLE Targets('
            'id INTEGER PRIMARY KEY AUTOINCREMENT NOT NULL,'
            'target TEXT,'
            'exercise_id INTEGER,'
            'FOREIGN KEY(exercise_id) REFERENCES Exercises(id)'
            ')');
      },
    );
  }

  fetchTrainings() async {
    final db = await database;
    var trainingsRes = await db.query('Trainings');

    if (trainingsRes.isEmpty) {
      print('empty');
      return null;
    }

    List<Training> trainings = [];
    for (final r in trainingsRes) {
      final training = Training.fromJson(r);

//      final exerciseRes = await db.query('Exercise', where: 'training_id = ?', whereArgs: [training.id]);
//      final targets = await db.query('Targets', where: 'Targets.exercise_id');
//      training.activities.add(value)

      trainings.add(training);
       
    }

    return trainings;
  }

  addTraining(Training training) async {
    final db = await database;
    await db.insert('Trainings', training.toMap());

    final activities = training.activities;

    for (final activity in activities) {
      if (activity is Cardio) {
        await addCardio(activity);
      } else if (activity is Stretch) {
        await addStretch(activity);
      } else if (activity is Rest) {
        await addRest(activity);
      } else if (activity is Exercise) {

      }
    }
  }

  addCardio(Cardio cardio) async {
    final db = await database;
    await db.insert('Cardios', cardio.toMap());
  }

  addRest(Rest rest) async {
    final db = await database;
    await db.insert('Rests', rest.toMap());
  }

  addStretch(Stretch stretch) async {
    final db = await database;
    await db.insert('Stretches', stretch.toMap());
  }

  addExercise(Exercise exercise) async {
    final db = await database;
    await db.insert('Exercises', exercise.toMap());

    exercise.targets.map((target) => db.insert('Targets', target.toMap()));
    
    for (final set in exercise.sets) {
      if (set is RepsSet) {
        await db.insert('RepsSets', set.toMap());
      }
    }
  }
}
