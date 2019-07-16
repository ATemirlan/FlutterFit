enum ExerciseTarget { fullBody, biceps, triceps, neck, back, shoulder, finger }
enum ExerciseType { basic, isolation }

abstract class Activity {
  final String title;
  Activity(this.title);
}

class Stretch implements Activity {
  final String title;
  final double duration;
  Stretch(this.title, this.duration);
}

class Rest implements Activity {
  final String title;
  final double duration;
  Rest(this.title, this.duration);
}

class Cardio implements Activity {
  final String title;
  final double duration;
  Cardio(this.title, this.duration);
}

class Exercise implements Activity {
  final String title;
  final ExerciseType type;
  final List<ExerciseTarget> target;

  final List<ExerciseSet> sets;

  Exercise({this.title, this.type, this.target, this.sets});
}

abstract class ExerciseSet {}

class RepsSet implements ExerciseSet {
  final int reps;
  final double weight;

  RepsSet({this.reps, this.weight});
}

class TimeSet implements ExerciseSet {
  final double time;
  TimeSet(this.time);
}
