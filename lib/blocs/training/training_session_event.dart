import 'package:meta/meta.dart';
import 'package:reactive/model/model.dart';

@immutable
abstract class TrainingSessionEvent {}

class FetchTrainingsFromDatabase implements TrainingSessionEvent {}

class CreateNewTrainingEvent implements TrainingSessionEvent {
  final WorkoutTemplate training;
  CreateNewTrainingEvent(this.training);
}

class SaveTrainingSessionEvent implements TrainingSessionEvent {
  final WorkoutTemplate training;
  SaveTrainingSessionEvent(this.training);
}

class DeleteTrainingEvent implements TrainingSessionEvent {
  final WorkoutTemplate training;
  DeleteTrainingEvent(this.training);
}

class UpdateTrainingEvent implements TrainingSessionEvent {
  final WorkoutTemplate training;
  UpdateTrainingEvent(this.training);
}
