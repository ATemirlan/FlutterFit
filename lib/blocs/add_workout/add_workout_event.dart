import 'package:reactive/model/category.dart';
import 'package:reactive/model/model.dart';
import 'package:equatable/equatable.dart';
import 'package:reactive/model/muscle.dart';

abstract class AddWorkoutEvent extends Equatable {
  AddWorkoutEvent([List props = const []]) : super(props);
}

class FetchExercises extends AddWorkoutEvent {}

class FetchNextExercises extends AddWorkoutEvent {}

class ApplyFilter extends AddWorkoutEvent {
  final Category category;
  final List<Muscle> muscles;
  ApplyFilter(this.category, this.muscles);
}

class AddExercise extends AddWorkoutEvent {
  final Exercise exercise;
  AddExercise(this.exercise) : super([exercise]);
}

class RemoveExercise extends AddWorkoutEvent {
  final Exercise exercise;
  RemoveExercise(this.exercise) : super([exercise]);
}
