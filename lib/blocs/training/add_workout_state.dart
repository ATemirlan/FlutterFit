import 'package:reactive/model/model.dart';

class AddWorkoutState {
  final Workout workout;
  final List<Activity> allActivities;

  AddWorkoutState({this.allActivities, this.workout});

  factory AddWorkoutState.initial() {
    return AddWorkoutState(
      workout: Workout.initial(),
      allActivities: [],
    );
  }

  AddWorkoutState copyWith({List<Activity> allActivities, Workout workout}) {
    return AddWorkoutState(
      allActivities: allActivities ?? this.allActivities,
      workout: workout ?? this.workout,
    );
  }
}