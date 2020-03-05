import 'dart:async';

import 'package:bloc/bloc.dart';
import 'package:equatable/equatable.dart';

part 'create_workout_event.dart';
part 'create_workout_state.dart';

class CreateWorkoutBloc extends Bloc<CreateWorkoutEvent, CreateWorkoutState> {
  @override
  CreateWorkoutState get initialState => CreateWorkoutInitial();

  @override
  Stream<CreateWorkoutState> mapEventToState(
    CreateWorkoutEvent event,
  ) async* {
    // TODO: implement mapEventToState
  }
}
