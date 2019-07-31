enum ExerciseTargets { Abs, Back, Biceps, Chest, Legs, Shoulders, Triceps }

abstract class Activity {
  final int id;
  String title;
  double duration;
  int position;

  Activity({this.id, this.title});
}

class Rest implements Activity {
  final int id;
  String title;
  double duration;
  int position;

  Rest({this.id, this.title, this.duration, this.position});

  factory Rest.fromJson(Map<String, dynamic> json) => Rest(
        id: json['id'],
        title: json['title'],
        duration: json['duration'],
        position: json['position'],
      );

  Map<String, dynamic> toMap() => {
        'id': null,
        'title': title,
        'position': position,
        'duration': duration,
      };
}

class Cardio implements Activity {
  final int id;
  String title;
  double duration;
  int position;

  Cardio({this.id, this.title, this.duration, this.position});

  factory Cardio.fromJson(Map<String, dynamic> json) => Cardio(
        id: json['id'],
        title: json['title'],
        duration: json['duration'],
        position: json['position'],
      );

  Map<String, dynamic> toMap() => {
        'id': null,
        'title': title,
        'position': position,
        'duration': duration,
      };
}

class Exercise implements Activity {
  final int id;
  String title;
  int position;
  List<ExerciseTarget> targets;
  List<ExerciseSet> sets;
  double duration;

  Exercise({this.id, this.title, this.targets, this.sets, this.position});

  factory Exercise.initial(int position) => Exercise(
        id: null,
        title: null,
        position: position,
        targets: [],
        sets: [],
      );

  factory Exercise.fromJson(Map<String, dynamic> json) => Exercise(
        id: json['id'],
        title: json['title'],
        position: json['position'],
      );

  Map<String, dynamic> toMap() => {
        'id': null,
        'title': title,
        'position': position,
      };
}

class ExerciseTarget {
  final int id;
  String title;

  ExerciseTarget({this.id, this.title});

  factory ExerciseTarget.fromJson(Map<String, dynamic> json) {
    return ExerciseTarget(
      id: json['id'],
      title: json['title'],
    );
  }

  Map<String, dynamic> toMap(int exerciseId) => {
        'id': null,
        'title': title,
        'exerciseId': exerciseId,
      };

  @override
  bool operator ==(other) {
    return this.title == other.title;
  }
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
