import 'package:reactive/model/model.dart';

abstract class AddTrainingSessionEvent {}

class TrainingSessionTitleChangedEvent implements AddTrainingSessionEvent {
  String title;
  TrainingSessionTitleChangedEvent(this.title);
}

class AddActivityEvent implements AddTrainingSessionEvent {
  final Activity activity;
  AddActivityEvent(this.activity);
}

class ReplaceActivityEvent implements AddTrainingSessionEvent {
  final Activity activity;
  ReplaceActivityEvent(this.activity);
}

class RemoveActivityEvent implements AddTrainingSessionEvent {
  final Activity activity;
  RemoveActivityEvent(this.activity);
}
