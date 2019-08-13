import 'package:meta/meta.dart';
import 'package:reactive/model/model.dart';

@immutable
abstract class ExerciseEvent {}

class InitWithExercise implements ExerciseEvent {
  final Activity exercise;
  InitWithExercise(this.exercise);
}

class TitleChangedEvent implements ExerciseEvent {
  final String newTitle;
  TitleChangedEvent(this.newTitle);
}

class TargetTapEvent implements ExerciseEvent {
  final Target target;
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
  final int value;
  RepsChanged(this.set, this.value);
}

class WeightChanged implements ExerciseEvent {
  final ExerciseSet set;
  final double value;
  WeightChanged(this.set, this.value);
}
