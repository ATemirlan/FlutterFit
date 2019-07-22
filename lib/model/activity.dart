enum ExerciseTargets { Abs, Back, Biceps, Chest, Legs, Shoulders, Triceps }

abstract class Activity {
  final int id;
  String title;

  Activity(this.id, this.title);
}

class Stretch implements Activity {
  final int id;
  String title;
  double duration;

  Stretch({this.id, this.title, this.duration});

  factory Stretch.fromJson(Map<String, dynamic> json) => Stretch(
        title: json['title'],
        duration: json['duration'],
      );

  Map<String, dynamic> toMap(int trainingId) => {
        'id': null,
        'title': title,
        'duration': duration,
        'trainingId': trainingId,
      };
}

class Rest implements Activity {
  final int id;
  String title;
  double duration;

  Rest({this.id, this.title, this.duration});

  factory Rest.fromJson(Map<String, dynamic> json) => Rest(
        title: json['title'],
        duration: json['duration'],
      );

  Map<String, dynamic> toMap(int trainingId) => {
        'id': null,
        'title': title,
        'duration': duration,
        'trainingId': trainingId,
      };
}

class Cardio implements Activity {
  final int id;
  String title;
  double duration;

  Cardio({this.id, this.title, this.duration});

  factory Cardio.fromJson(Map<String, dynamic> json) => Cardio(
        title: json['title'],
        duration: json['duration'],
      );

  Map<String, dynamic> toMap(int trainingId) => {
        'id': null,
        'title': title,
        'duration': duration,
        'trainingId': trainingId,
      };
}

class Exercise implements Activity {
  final int id;
  String title;
  List<ExerciseTarget> targets;
  List<ExerciseSet> sets;

  Exercise({this.id, this.title, this.targets, this.sets});

  factory Exercise.fromJson(Map<String, dynamic> json) => Exercise(
        title: json['title'],
      );

  Map<String, dynamic> toMap(int trainingId) => {
        'id': null,
        'title': title,
        'trainingId': trainingId,
      };
}

class ExerciseTarget {
  final int id;
  String title;

  ExerciseTarget({this.id, this.title});

  factory ExerciseTarget.fromJson(Map<String, dynamic> json) => ExerciseTarget(
        title: json['title'],
      );

  Map<String, dynamic> toMap(int exerciseId) => {
        'id': null,
        'title': title,
        'exerciseId': exerciseId,
      };
}

abstract class ExerciseSet {}

class RepsSet implements ExerciseSet {
  final int id;
  int reps;
  double weight;

  RepsSet({this.id, this.reps, this.weight});

  factory RepsSet.fromJson(Map<String, dynamic> json) => RepsSet(
        id: json['id'],
        reps: json['reps'],
        weight: json['weight'],
      );

  Map<String, dynamic> toMap(int exerciseId) => {
        'id': null,
        'reps': reps,
        'weight': weight,
        'exerciseId': exerciseId,
      };
}

class TimeSet implements ExerciseSet {
  double time;
  TimeSet(this.time);
}
