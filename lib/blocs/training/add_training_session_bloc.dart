import 'dart:async';

import 'package:reactive/blocs/bloc.dart';
import 'package:reactive/model/model.dart';
import 'package:reactive/supproting/database.dart';

class AddTrainingSessionBloc
    extends Bloc<AddTrainingSessionEvent, AddTrainingSessionState> {
  @override
  AddTrainingSessionState get initialState =>
      AddTrainingSessionState(Training.initial());

  @override
  Stream<AddTrainingSessionState> mapEventToState(
    AddTrainingSessionEvent event,
  ) async* {
    if (event is InitAddTrainingSessionEvent) {
      yield AddTrainingSessionState(event.training);
    } else if (event is AddActivityEvent) {
      final training = currentState.training;
      training.activities.add(event.activity);
      print(training.activities);
      yield ActivityAdded(training: training);
    } else if (event is RemoveActivityEvent) {
      final training = currentState.training;
      training.activities.remove(event.activity);
      yield ActivityRemoved(training: training);
    } else if (event is ReplaceActivityEvent) {
      final training = currentState.training;
      final index = training.activities.indexOf(event.activity);
      training.activities.remove(event.activity);
      training.activities.insert(index, event.activity);
      yield ActivityReplaced(training: training);
    } else if (event is TrainingSessionTitleChangedEvent) {
      currentState.training.title = event.title;
      yield AddTrainingSessionState(currentState.training);
    }
  }
}
