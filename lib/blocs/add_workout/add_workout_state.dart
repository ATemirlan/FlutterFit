import 'package:reactive/model/exercise.dart';
import 'package:reactive/model/model.dart';

abstract class AddWorkoutState {}

class InitialAddWorkoutState extends AddWorkoutState {}

class FetchedExercisesState extends AddWorkoutState {
  final List<Exercise> exercises;
  FetchedExercisesState(this.exercises);
}

class SelectedExercisesChangedState extends AddWorkoutState {
  final List<Exercise> selectedExercises;
  SelectedExercisesChangedState(this.selectedExercises);
}
