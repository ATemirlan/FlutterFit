import 'package:meta/meta.dart';
import 'package:reactive/model/model.dart';

@immutable
abstract class TrainingSessionEvent {}

class FetchTrainingsFromDatabase implements TrainingSessionEvent {}

class CreateNewTrainingEvent implements TrainingSessionEvent {
  final Training training;
  CreateNewTrainingEvent(this.training);
}

class SaveTrainingSessionEvent implements TrainingSessionEvent {
  final Training training;
  SaveTrainingSessionEvent(this.training);
}

class DeleteTrainingEvent implements TrainingSessionEvent {
  final Training training;
  DeleteTrainingEvent(this.training);
}

class UpdateTrainingEvent implements TrainingSessionEvent {
  final Training training;
  UpdateTrainingEvent(this.training);
}
