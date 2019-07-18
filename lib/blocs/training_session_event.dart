import 'package:meta/meta.dart';
import 'package:reactive/model/model.dart';

@immutable
abstract class TrainingSessionEvent {}

class CreateNewTrainingEvent implements TrainingSessionEvent {}

class AddActivityEvent implements TrainingSessionEvent {
  final Activity activity;
  AddActivityEvent(this.activity);
}

class ReplaceActivityEvent implements TrainingSessionEvent {
  final Activity activity;
  ReplaceActivityEvent(this.activity);
}

class RemoveActivityEvent implements TrainingSessionEvent {
  final Activity activity;
  RemoveActivityEvent(this.activity);
}
