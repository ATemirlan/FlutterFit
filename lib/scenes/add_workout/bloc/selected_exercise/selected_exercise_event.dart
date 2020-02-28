part of 'selected_exercise_bloc.dart';

abstract class SelectedExerciseEvent extends Equatable {
  const SelectedExerciseEvent();
}

class AddExercise extends SelectedExerciseEvent {
  final Exercise exercise;

  AddExercise(this.exercise);

  @override
  List<Object> get props => [exercise];
}

class RemoveExercise extends SelectedExerciseEvent {
  final Exercise exercise;

  RemoveExercise(this.exercise);

  @override
  List<Object> get props => [exercise];
}