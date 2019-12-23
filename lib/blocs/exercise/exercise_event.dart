import 'package:reactive/model/model.dart';

abstract class ExerciseEvent {}

class InitWithExercise implements ExerciseEvent {
  final Exercise exercise;
  InitWithExercise(this.exercise);
}

class TitleChangedEvent implements ExerciseEvent {
  final String newTitle;
  TitleChangedEvent(this.newTitle);
}

//class TargetTapEvent implements ExerciseEvent {
//  final Target target;
//  TargetTapEvent(this.target);
//}
//
//class AddSetEvent implements ExerciseEvent {}
//
//class RemoveSetEvent implements ExerciseEvent {
//  final ExerciseSet set;
//  RemoveSetEvent(this.set);
//}
//
//class SetValuesChangedEvent implements ExerciseEvent {
//  final ExerciseSet set;
//  final int reps;
//  final double weight;
//
//  SetValuesChangedEvent(this.set, this.reps, this.weight);
//}

class DurationChangedEvent implements ExerciseEvent {
  final double duration;
  DurationChangedEvent(this.duration);
}

class TypeChangedEvent implements ExerciseEvent {
  final int typeIndex;
  TypeChangedEvent(this.typeIndex);
}