enum Target { fullBody, biceps, triceps }

enum Type { basic, isolation, cardio, stretch, hitch }

class Exercise {
  final String title;
  final Type type;
  final Target target;
  final double time;

  final List<Set> sets;

  Exercise({this.title, this.type, this.target, this.time, this.sets});

  factory Exercise.asCardio(String title, double time) {
    return Exercise(
      title: title,
      time: time,
      type: Type.cardio,
      target: Target.fullBody,
    );
  }

  factory Exercise.asStrengthExercise(
      String title, Type type, Target target, List<Set> sets) {
    return Exercise(
      title: title,
      type: type,
      target: target,
      sets: sets,
    );
  }
}

class Set {
  final int reps;
  final double weight;

  Set({this.reps, this.weight});
}
