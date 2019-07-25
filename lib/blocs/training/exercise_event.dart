import 'package:meta/meta.dart';
import 'package:reactive/model/model.dart';

@immutable
abstract class ExerciseEvent {}

class InitWithExercise implements ExerciseEvent {
  final Exercise exercise;
  InitWithExercise(this.exercise);
}

class TitleChangedEvent implements ExerciseEvent {
  final String newTitle;
  TitleChangedEvent(this.newTitle);
}

class TargetTapEvent implements ExerciseEvent {
  final ExerciseTarget target;
  TargetTapEvent(this.target);
}

class SetAddedEvent implements ExerciseEvent {
  final ExerciseSet set;
  SetAddedEvent(this.set);
}

class SetRemovedEvent implements ExerciseEvent {
  final ExerciseSet set;
  SetRemovedEvent(this.set);
}

class RepsChanged implements ExerciseEvent {
  final ExerciseSet set;
  final int step;
  RepsChanged(this.set, this.step);
}

class WeightChanged implements ExerciseEvent {
  final ExerciseSet set;
  final double step;
  WeightChanged(this.set, this.step);
}


//class NumberOfRepsDecremented implements ExerciseEvent {
//  final Exercise exercise;
//  final double step;
//}
//
//class WeightIncremented implements ExerciseEvent {
//  final Exercise exercise;
//  final double step;
//}
//
//class WeightDecremented implements ExerciseEvent {
//
//}