import 'package:reactive/model/model.dart';
import 'package:equatable/equatable.dart';

abstract class AddWorkoutState extends Equatable {
  AddWorkoutState([List props = const []]) : super(props);
}

class InitialAddWorkoutState extends AddWorkoutState {}

class ActivitiesFetched extends AddWorkoutState {
  final List<Activity> allActivities;
  ActivitiesFetched(this.allActivities) : super([allActivities]);
}

class ActivityChangedState extends AddWorkoutState {
  final Workout workout;
  ActivityChangedState(this.workout) : super([workout]);
}
