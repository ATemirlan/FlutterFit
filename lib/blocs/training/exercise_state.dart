import 'package:reactive/model/model.dart';

class ExerciseState {
  final Activity exercise;
  final bool isNewExercise;

  final String lastWeight;
  final String lastReps;

  ExerciseState(
      {this.exercise, this.isNewExercise, this.lastReps, this.lastWeight});

  factory ExerciseState.initial() {
    return ExerciseState(
      exercise: Activity(
        id: null,
        title: '',
        sets: [ExerciseSet.initial('', '')],
        targets: [],
      ),
      isNewExercise: false,
      lastReps: '',
      lastWeight: '',
    );
  }

  ExerciseState copyWith({
    Activity exercise,
    bool isNewExercise,
    String lastWeight,
    String lastReps,
  }) {
    return ExerciseState(
      exercise: exercise ?? this.exercise,
      isNewExercise: isNewExercise ?? this.isNewExercise,
      lastWeight: lastWeight ?? this.lastWeight,
      lastReps: lastReps ?? this.lastReps,
    );
  }
}
