import 'package:meta/meta.dart';
import 'package:reactive/model/model.dart';

@immutable
abstract class TrainingSessionEvent {}

class FetchTrainingsFromDatabase implements TrainingSessionEvent {}

class CreateNewTrainingEvent implements TrainingSessionEvent {
  final Workout training;
  CreateNewTrainingEvent(this.training);
}

class SaveTrainingSessionEvent implements TrainingSessionEvent {
  final Workout training;
  SaveTrainingSessionEvent(this.training);
}

class DeleteTrainingEvent implements TrainingSessionEvent {
  final Workout training;
  DeleteTrainingEvent(this.training);
}

class UpdateTrainingEvent implements TrainingSessionEvent {
  final Workout training;
  UpdateTrainingEvent(this.training);
}
