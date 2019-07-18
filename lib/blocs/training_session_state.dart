import 'package:reactive/model/model.dart';

class TrainingSessionState {
  final Training training;
  TrainingSessionState(this.training);
}

class BasicTrainingSessionState implements TrainingSessionState {
  final Training training;
  BasicTrainingSessionState({this.training});
}

class TrainingSessionActivityAdded implements TrainingSessionState {
  final Training training;
  TrainingSessionActivityAdded({this.training});
}

class TrainingSessionActivityRemoved implements TrainingSessionState {
  final Training training;
  TrainingSessionActivityRemoved({this.training});
}

class TrainingSessionActivityReplaced implements TrainingSessionState {
  final Training training;
  TrainingSessionActivityReplaced({this.training});
}
