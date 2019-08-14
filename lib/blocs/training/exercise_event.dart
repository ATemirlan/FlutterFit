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

class AddSetEvent implements ExerciseEvent {

}

class RemoveSetEvent implements ExerciseEvent {
  final ExerciseSet set;
  RemoveSetEvent(this.set);
}

class RepsChanged implements ExerciseEvent {
  final ExerciseSet set;
  final String value;
  RepsChanged(this.set, this.value);
}

class WeightChanged implements ExerciseEvent {
  final ExerciseSet set;
  final String value;
  WeightChanged(this.set, this.value);
}
