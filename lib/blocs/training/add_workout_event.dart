import 'package:reactive/model/model.dart';
import 'package:equatable/equatable.dart';

abstract class AddWorkoutEvent extends Equatable {
  AddWorkoutEvent([List props = const []]) : super(props);
}

class InitAddWorkoutEvent extends AddWorkoutEvent {
  final Workout workout;
  InitAddWorkoutEvent(this.workout) : super([workout]);
}

class FetchActivities extends AddWorkoutEvent {}

class WorkoutTitleChanged extends AddWorkoutEvent {
  final String title;
  WorkoutTitleChanged(this.title) : super([title]);
}

class AddActivity extends AddWorkoutEvent {
  final Activity activity;
  AddActivity(this.activity) : super([activity]);
}

class ReplaceActivity extends AddWorkoutEvent {
  final Activity activity;
  ReplaceActivity(this.activity) : super([activity]);
}

class RemoveActivity extends AddWorkoutEvent {
  final Activity activity;
  RemoveActivity(this.activity) : super([activity]);
}
