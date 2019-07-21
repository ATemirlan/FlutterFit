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
        'training_id': trainingId,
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
        'training_id': trainingId,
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
        'training_id': trainingId,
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
        'training_id': trainingId,
      };
}

class ExerciseTarget {
  String title;

  ExerciseTarget({this.title});

  factory ExerciseTarget.fromJson(Map<String, dynamic> json) => ExerciseTarget(
        title: json['title'],
      );

  Map<String, dynamic> toMap() => {
        'title': title,
      };
}

abstract class ExerciseSet {}

class RepsSet implements ExerciseSet {
  int reps;
  double weight;

  RepsSet({this.reps, this.weight});

  factory RepsSet.fromJson(Map<String, dynamic> json) => RepsSet(
        reps: json['reps'],
        weight: json['weight'],
      );

  Map<String, dynamic> toMap() => {
        'reps': reps,
        'weight': weight,
      };
}

class TimeSet implements ExerciseSet {
  double time;

  TimeSet(this.time);
}
