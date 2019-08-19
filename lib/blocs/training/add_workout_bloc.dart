import 'dart:async';

import 'package:reactive/blocs/bloc.dart';
import 'package:reactive/model/model.dart';

class AddWorkoutBloc
    extends Bloc<AddWorkoutEvent, AddWorkoutState> {
  @override
  AddWorkoutState get initialState =>
      AddWorkoutState(WorkoutTemplate.initial());

  @override
  Stream<AddWorkoutState> mapEventToState(
    AddWorkoutEvent event,
  ) async* {
    if (event is InitAddWorkoutEvent) {
      yield AddWorkoutState(event.training);
    } else if (event is AddActivityEvent) {
      final training = currentState.training;
      training.activities.add(event.activity);
      yield ActivityAdded(training: training);
    } else if (event is RemoveActivityEvent) {
      final training = currentState.training;
      training.activities.remove(event.activity);
      yield ActivityRemoved(training: training);
    } else if (event is ReplaceActivityEvent) {
      final training = currentState.training;

      int index = 0;

      for (final e in training.activities) {
        if (e.id == event.activity.id) {
          final i = training.activities.indexOf(e);
          index = i;
          training.activities.remove(e);
          training.activities.insert(index, event.activity);
        }
      }

      yield ActivityReplaced(training: training);
    } else if (event is WorkoutTitleChangedEvent) {
      currentState.training.title = event.title;
      yield AddWorkoutState(currentState.training);
    }
  }
}
