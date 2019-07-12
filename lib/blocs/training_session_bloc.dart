import 'dart:async';
import 'package:bloc/bloc.dart';
import './bloc.dart';
import 'package:reactive/model/model.dart';

class TrainingSessionBloc
    extends Bloc<TrainingSessionEvent, TrainingSessionState> {
  @override
  TrainingSessionState get initialState => BasicTrainingSessionState(training: Training([]));

  @override
  Stream<TrainingSessionState> mapEventToState(
    TrainingSessionEvent event,
  ) async* {
    if (event is AddActivityEvent) {
      final training = (currentState as BasicTrainingSessionState).training;
      training.activities.add(event.activity);
      yield BasicTrainingSessionState(training: training);
    } else if (event is RemoveActivityEvent) {
      final training = (currentState as BasicTrainingSessionState).training;
      training.activities.remove(event.activity);
      yield BasicTrainingSessionState(training: training);
    } else if (event is )
  }
}
