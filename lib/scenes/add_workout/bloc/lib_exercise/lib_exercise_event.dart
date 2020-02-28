part of 'lib_exercise_bloc.dart';

abstract class LibExerciseEvent extends Equatable {
  @override
  List<Object> get props => [];
}

class FetchExercises extends LibExerciseEvent {
  final Category category;
  final List<Muscle> muscles;

  FetchExercises({this.category, this.muscles});

  @override
  List<Object> get props => [category, muscles];
}

class FetchNextExercises extends LibExerciseEvent {
  final Category category;
  final List<Muscle> muscles;

  FetchNextExercises({this.category, this.muscles});

  @override
  List<Object> get props => [category, muscles];
}

class UpdateFilter extends LibExerciseEvent {
  final Category category;
  final List<Muscle> muscles;

  UpdateFilter(this.category, this.muscles);

  @override
  List<Object> get props => [category, muscles];
}
