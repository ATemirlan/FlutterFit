import 'dart:async';
import 'package:bloc/bloc.dart';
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
      yield currentState.copyWith(workouts: []);
    } else if (event is SaveWorkout) {
      print(event.workout);
      print(event.workout.toMap());
      FetchWorkouts();
    }
  }

}
