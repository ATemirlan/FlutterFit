import 'package:reactive/model/model.dart';


class AddTrainingSessionState {
  final Training training;
  AddTrainingSessionState(this.training);
}

class ActivityAdded implements AddTrainingSessionState {
  final Training training;
  ActivityAdded({this.training});
}

class ActivityRemoved implements AddTrainingSessionState {
  final Training training;
  ActivityRemoved({this.training});
}

class ActivityReplaced implements AddTrainingSessionState {
  final Training training;
  ActivityReplaced({this.training});
}