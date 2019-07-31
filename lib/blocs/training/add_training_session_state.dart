import 'package:reactive/model/model.dart';

class AddTrainingSessionState {
  final TrainingTemplate training;
  AddTrainingSessionState(this.training);
}

class ActivityAdded implements AddTrainingSessionState {
  final TrainingTemplate training;
  ActivityAdded({this.training});
}

class ActivityRemoved implements AddTrainingSessionState {
  final TrainingTemplate training;
  ActivityRemoved({this.training});
}

class ActivityReplaced implements AddTrainingSessionState {
  final TrainingTemplate training;
  ActivityReplaced({this.training});
}