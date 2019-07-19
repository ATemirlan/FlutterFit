import 'dart:async';
import 'package:bloc/bloc.dart';
import './bloc.dart';
import 'package:reactive/model/model.dart';

class TrainingSessionBloc
    extends Bloc<TrainingSessionEvent, TrainingSessionState> {
  @override
  TrainingSessionState get initialState => BasicTrainingSessionState(training: Training.initial());

  @override
  Stream<TrainingSessionState> mapEventToState(
    TrainingSessionEvent event,
  ) async* {
    if (event is AddActivityEvent) {
      final training = currentState.training;
      training.activities.add(event.activity);
      yield TrainingSessionActivityAdded(training: training);
    } else if (event is RemoveActivityEvent) {
      final training = currentState.training;
      training.activities.remove(event.activity);
      yield TrainingSessionActivityRemoved(training: training);
    } else if (event is ReplaceActivityEvent) {
      final training = currentState.training;
      final index = training.activities.indexOf(event.activity);
      training.activities.remove(event.activity);
      training.activities.insert(index, event.activity);
      yield TrainingSessionActivityReplaced(training: training);
    }
  }
}
