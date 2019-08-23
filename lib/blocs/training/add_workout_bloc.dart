import 'dart:async';

import 'package:reactive/blocs/bloc.dart';
import 'package:reactive/database/database.dart';
import 'package:reactive/model/model.dart';

class AddWorkoutBloc extends Bloc<AddWorkoutEvent, AddWorkoutState> {
  @override
  AddWorkoutState get initialState => InitialAddWorkoutState();

  @override
  Stream<AddWorkoutState> mapEventToState(
    AddWorkoutEvent event,
  ) async* {
    if (event is FetchActivities) {
      final activities = await DBProvider.db.fetchActivities();
      print(activities);
      yield ActivitiesFetched(activities);
    } else if (event is InitAddWorkoutEvent) {
      yield ActivityChangedState(event.workout);
    } else if (event is AddActivity) {
      final workout = (currentState as ActivityChangedState).workout;
      final activities = workout.activities;
      activities.add(event.activity);
      yield ActivityChangedState(workout.copyWith(activities: activities));
    } else if (event is RemoveActivity) {
//      final workout = (currentState as ActivityChangedState).workout.activities.remove(event.activity);
//      final activities = workout.activities;
//      activities.remove(event.activity);
      (currentState as ActivityChangedState).workout.activities.remove(event.activity);
      yield ActivityChangedState((currentState as ActivityChangedState).workout);
    } else if (event is ReplaceActivity) {
      Workout workout = (currentState as ActivityChangedState).workout;

      int index = 0;

      for (final w in workout.activities) {
        if (w.id == event.activity.id) {
          final i = workout.activities.indexOf(w);
          index = i;
          workout.activities.remove(w);
          workout.activities.insert(index, event.activity);
        }
      }

      yield ActivityChangedState((currentState as ActivityChangedState).workout.copyWith(activities: workout.activities));
    } else if (event is WorkoutTitleChanged) {
      Workout workout = (currentState as ActivityChangedState).workout;
      yield ActivityChangedState(workout.copyWith(title: event.title));
    }
  }
}
