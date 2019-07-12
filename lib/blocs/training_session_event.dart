import 'package:meta/meta.dart';
import 'package:reactive/model/model.dart';

@immutable
abstract class TrainingSessionEvent {}

class CreateNewTrainingEvent implements TrainingSessionEvent {}

class AddActivityEvent implements TrainingSessionEvent {
  final Activity activity;
  AddActivityEvent(this.activity);
}

class RemoveActivityEvent implements TrainingSessionEvent {
  final Activity activity;
  RemoveActivityEvent(this.activity);
}

class AddCardioEvent implements TrainingSessionEvent {
  final Cardio cardio;
  AddCardioEvent(this.cardio);
}

class AddStretchEvent implements TrainingSessionEvent {
  final Stretch stretch;
  AddStretchEvent(this.stretch);
}

class AddExerciseEvent implements TrainingSessionEvent {
  final Exercise exercise;
  AddExerciseEvent(this.exercise);
}

class AddRestEvent implements TrainingSessionEvent {
  final Rest rest;
  AddRestEvent(this.rest);
}
