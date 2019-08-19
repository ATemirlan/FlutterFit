import 'package:reactive/model/model.dart';

class AddWorkoutState {
  final WorkoutTemplate training;
  AddWorkoutState(this.training);
}

class ActivityAdded implements AddWorkoutState {
  final WorkoutTemplate training;
  ActivityAdded({this.training});
}

class ActivityRemoved implements AddWorkoutState {
  final WorkoutTemplate training;
  ActivityRemoved({this.training});
}

class ActivityReplaced implements AddWorkoutState {
  final WorkoutTemplate training;
  ActivityReplaced({this.training});
}