enum ExerciseTargets { Abs, Back, Biceps, Chest, Legs, Shoulders, Triceps }
enum ActivityType { Exercise, TimeBased }

class Activity {
  final int id;
  String title;
  String type;

  Activity({
    this.id,
    this.title,
    this.type,
  });

  factory Activity.fromJson(Map<String, dynamic> json) => Activity(
        id: json['id'],
        title: json['title'],
        type: json['type'],
      );

  factory Activity.initialExercise(int position) => Activity(
        id: null,
        title: null,
        type: 'Exercise',
      );

  Map<String, dynamic> toMap() => {
        'id': null,
        'title': title,
        'type': type,
      };
}

class Target {
  final int id;
  String title;

  Target({this.id, this.title});

  factory Target.fromJson(Map<String, dynamic> json) {
    return Target(
      id: json['id'],
      title: json['title'],
    );
  }

  Map<String, dynamic> toMap() => {
        'id': null,
        'title': title,
      };

  @override
  bool operator ==(other) {
    return this.title == other.title;
  }
}

class ExerciseSet {
  final int id;
  int reps;
  double weight;

  ExerciseSet({this.id, this.reps, this.weight});

  factory ExerciseSet.initial(int reps, double weight) {
    return ExerciseSet(
      id: null,
      weight: weight ?? 10.0,
      reps: reps ?? 10,
    );
  }

  factory ExerciseSet.fromJson(Map<String, dynamic> json) => ExerciseSet(
        id: json['id'],
        reps: json['reps'],
        weight: json['weight'],
      );

  Map<String, dynamic> toMap(int activityId) => {
        'id': null,
        'reps': reps,
        'weight': weight,
        'activityId': activityId,
      };
}
