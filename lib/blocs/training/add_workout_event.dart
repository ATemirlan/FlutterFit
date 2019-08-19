import 'package:reactive/model/model.dart';

abstract class AddWorkoutEvent {}

class InitAddWorkoutEvent implements AddWorkoutEvent {
  final WorkoutTemplate training;
  InitAddWorkoutEvent(this.training);
}

class WorkoutTitleChangedEvent implements AddWorkoutEvent {
  String title;
  WorkoutTitleChangedEvent(this.title);
}

class AddActivityEvent implements AddWorkoutEvent {
  final Activity activity;
  AddActivityEvent(this.activity);
}

class ReplaceActivityEvent implements AddWorkoutEvent {
  final Activity activity;
  ReplaceActivityEvent(this.activity);
}

class RemoveActivityEvent implements AddWorkoutEvent {
  final Activity activity;
  RemoveActivityEvent(this.activity);
}
