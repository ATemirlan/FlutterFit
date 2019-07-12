import 'package:reactive/model/model.dart';

abstract class TrainingSessionState {
  TrainingSessionState([List props = const []]) : super(props);
}

class BasicTrainingSessionState implements TrainingSessionState {
  final Training training;
  BasicTrainingSessionState({this.training});
}

class TrainingSessionActivityAdded implements TrainingSessionState {}
