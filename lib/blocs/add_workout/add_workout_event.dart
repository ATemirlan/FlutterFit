import 'package:reactive/model/category.dart';
import 'package:reactive/model/model.dart';
import 'package:equatable/equatable.dart';
import 'package:reactive/model/muscle.dart';

abstract class AddWorkoutEvent extends Equatable {
  AddWorkoutEvent([List props = const []]) : super(props);
}

class FetchExercises extends AddWorkoutEvent {}

class ApplyFilter extends AddWorkoutEvent {
  final Category category;
  final List<Muscle> muscles;

  ApplyFilter(this.category, this.muscles);
}

class LoadAdditionalExercises extends AddWorkoutEvent {}

class AddExercise extends AddWorkoutEvent {
  final Exercise activity;
  AddExercise(this.activity) : super([activity]);
}

class RemoveExercise extends AddWorkoutEvent {
  final Exercise activity;
  RemoveExercise(this.activity) : super([activity]);
}
