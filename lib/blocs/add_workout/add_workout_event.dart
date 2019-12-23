import 'package:reactive/model/category.dart';
import 'package:reactive/model/model.dart';
import 'package:equatable/equatable.dart';
import 'package:reactive/model/muscle.dart';

abstract class AddWorkoutEvent extends Equatable {
  AddWorkoutEvent([List props = const []]) : super(props);
}

class InitAddWorkoutEvent extends AddWorkoutEvent {
  final Workout workout;
  InitAddWorkoutEvent(this.workout) : super([workout]);
}

class FetchActivities extends AddWorkoutEvent {}

class ApplyFilter extends AddWorkoutEvent {
  final Category category;
  final List<Muscle> muscles;
  
  ApplyFilter(this.category, this.muscles);
}

class WorkoutTitleChanged extends AddWorkoutEvent {
  final String title;
  WorkoutTitleChanged(this.title) : super([title]);
}

class AddActivity extends AddWorkoutEvent {
  final Exercise activity;
  AddActivity(this.activity) : super([activity]);
}

class ReplaceActivity extends AddWorkoutEvent {
  final Exercise activity;
  ReplaceActivity(this.activity) : super([activity]);
}

class RemoveActivity extends AddWorkoutEvent {
  final Exercise activity;
  RemoveActivity(this.activity) : super([activity]);
}
