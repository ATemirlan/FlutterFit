import 'dart:async';
import 'package:bloc/bloc.dart';
import 'package:reactive/database/database.dart';
import 'home_event.dart';
import 'home_state.dart';

class HomeBloc extends Bloc<HomeEvent, HomeState> {

  @override
  get initialState {
    return HomeState(
      date: DateTime.now(),
      workouts: [],
    );
  }

  @override
  Stream<HomeState> mapEventToState(HomeEvent event) async* {
    if (event is FetchWorkouts) {
      final workouts = await DBProvider.db.fetchWorkouts();
      yield currentState.copyWith(workouts: workouts);
    } else if (event is SaveWorkout) {
      print(event.workout);
      print(event.workout.toMap());
      await DBProvider.db.saveWorkout(event.workout);
      FetchWorkouts();
    }
  }

}
