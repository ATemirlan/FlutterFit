import 'dart:async';

import 'package:reactive/blocs/bloc.dart';
import 'package:reactive/database/database.dart';
import 'package:reactive/model/model.dart';

class AddWorkoutBloc extends Bloc<AddWorkoutEvent, AddWorkoutState> {
  @override
  AddWorkoutState get initialState => AddWorkoutState.initial();

  @override
  Stream<AddWorkoutState> mapEventToState(
    AddWorkoutEvent event,
  ) async* {
    if (event is FetchActivities) {
      final activities = await DBProvider.db.fetchActivities();
      yield currentState.copyWith(allActivities: activities);
    } else if (event is InitAddWorkoutEvent) {
      yield currentState.copyWith(workout: event.workout);
    } else if (event is AddActivity) {
      final workout = currentState.workout;
      workout.activities.add(event.activity);
      yield currentState.copyWith(workout: workout);
    } else if (event is RemoveActivity) {
      final workout = currentState.workout;
      workout.activities.remove(event.activity);
      yield currentState.copyWith(workout: workout);
    } else if (event is ReplaceActivity) {
      Workout workout = currentState.workout;

      int index = 0;

      for (final w in workout.activities) {
        if (w.id == event.activity.id) {
          final i = workout.activities.indexOf(w);
          index = i;
          workout.activities.remove(w);
          workout.activities.insert(index, event.activity);
        }
      }

      yield currentState.copyWith(workout: workout);
    } else if (event is WorkoutTitleChanged) {
      Workout workout = currentState.workout;
      yield currentState.copyWith(workout: workout.copyWith(title: event.title));
    }
  }
}
