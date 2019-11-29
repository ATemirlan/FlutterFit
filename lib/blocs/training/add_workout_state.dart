import 'package:reactive/model/exercise.dart';
import 'package:reactive/model/model.dart';

class AddWorkoutState {
  final Workout workout;
  final List<Exercise> allExercises;

  AddWorkoutState({this.allExercises, this.workout});

  factory AddWorkoutState.initial() {
    return AddWorkoutState(
      workout: Workout.initial(),
      allExercises: [],
    );
  }

  AddWorkoutState copyWith({List<Exercise> allExercises, Workout workout}) {
    return AddWorkoutState(
      allExercises: allExercises ?? this.allExercises,
      workout: workout ?? this.workout,
    );
  }
}