part of 'selected_exercise_bloc.dart';

abstract class SelectedExerciseState extends Equatable {
  @override
  List<Object> get props => [];
}

class SelectedExerciseInitial extends SelectedExerciseState {}

class SelectedExercisesUpdated extends SelectedExerciseState {
  final List<Exercise> selectedExercises;

  SelectedExercisesUpdated(this.selectedExercises);

  @override
  List<Object> get props => [selectedExercises];
}
