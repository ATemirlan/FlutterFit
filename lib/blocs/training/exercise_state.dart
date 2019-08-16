import 'package:reactive/model/model.dart';

class ExerciseState {
  final Activity exercise;
  final bool isNewExercise;
  final bool setAdded;

  final double lastWeight;
  final int lastReps;

  ExerciseState(
      {this.exercise, this.isNewExercise, this.setAdded, this.lastReps, this.lastWeight});

  factory ExerciseState.initial() {
    return ExerciseState(
      exercise: Activity(
        id: null,
        title: '',
        sets: [ExerciseSet.initial(10, 10.0)],
        targets: [],
        duration: 0.0,
      ),
      isNewExercise: false,
      lastReps: 10,
      lastWeight: 10.0,
      setAdded: false,
    );
  }

  ExerciseState copyWith({
    Activity exercise,
    bool isNewExercise,
    double lastWeight,
    int lastReps,
    bool setAdded,
  }) {
    return ExerciseState(
      exercise: exercise ?? this.exercise,
      isNewExercise: isNewExercise ?? this.isNewExercise,
      lastWeight: lastWeight ?? this.lastWeight,
      lastReps: lastReps ?? this.lastReps,
      setAdded: setAdded ?? false,
    );
  }
}
