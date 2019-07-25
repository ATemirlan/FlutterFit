import 'package:meta/meta.dart';
import 'package:reactive/model/model.dart';


class ExerciseState {
  final Exercise exercise;
  final bool isNewExercise;

  ExerciseState({this.exercise, this.isNewExercise});

  factory ExerciseState.initial() {
    return ExerciseState(
      exercise: Exercise(
        id: null,
        title: 'title',
        sets: [],
        targets: [],
      ),
      isNewExercise: false,
    );
  }

  ExerciseState copyWith({Exercise exercise, bool isNewExercise}) {
    return ExerciseState(
      exercise: exercise ?? this.exercise,
      isNewExercise: isNewExercise ?? this.isNewExercise,
    );
  }
}
