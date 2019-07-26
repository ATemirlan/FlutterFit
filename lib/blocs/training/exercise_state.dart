import 'package:reactive/model/model.dart';

class ExerciseState {
  final Exercise exercise;
  final bool isNewExercise;

  final double lastWeight;
  final int lastReps;

  ExerciseState(
      {this.exercise, this.isNewExercise, this.lastReps, this.lastWeight});

  factory ExerciseState.initial() {
    return ExerciseState(
      exercise: Exercise(
        id: null,
        title: 'title',
        sets: [],
        targets: [],
      ),
      isNewExercise: false,
      lastReps: 8,
      lastWeight: 50,
    );
  }

  ExerciseState copyWith(
      {Exercise exercise,
      bool isNewExercise,
      double lastWeight,
      int lastReps}) {
    return ExerciseState(
      exercise: exercise ?? this.exercise,
      isNewExercise: isNewExercise ?? this.isNewExercise,
      lastWeight: lastWeight ?? this.lastWeight,
      lastReps: lastReps ?? this.lastReps,
    );
  }
}
