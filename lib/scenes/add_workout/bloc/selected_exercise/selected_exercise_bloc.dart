import 'dart:async';

import 'package:bloc/bloc.dart';
import 'package:equatable/equatable.dart';
import 'package:reactive/core/model/model.dart';

part 'selected_exercise_event.dart';
part 'selected_exercise_state.dart';

class SelectedExerciseBloc
    extends Bloc<SelectedExerciseEvent, SelectedExerciseState> {
  addExercise(Exercise exercise) => add(AddExercise(exercise));
  removeExercise(Exercise exercise) => add(RemoveExercise(exercise));

  @override
  SelectedExerciseState get initialState => SelectedExerciseInitial();

  @override
  Stream<SelectedExerciseState> mapEventToState(
    SelectedExerciseEvent event,
  ) async* {
    if (event is AddExercise) {
      yield* stateFromAddExercise(event.exercise);
    } else if (event is RemoveExercise) {
      yield* stateFromRemoveExercise(event.exercise);
    }
  }

  Stream<SelectedExercisesUpdated> stateFromAddExercise(
      Exercise exercise) async* {
    if (state is SelectedExercisesUpdated) {
      List<Exercise> selectedExercises =
          List.from((state as SelectedExercisesUpdated).selectedExercises);

      yield SelectedExercisesUpdated(selectedExercises..add(exercise));
    } else {
      yield SelectedExercisesUpdated([exercise]);
    }
  }

  Stream<SelectedExercisesUpdated> stateFromRemoveExercise(
      Exercise exercise) async* {
    final currentState = state;

    if (currentState is SelectedExercisesUpdated) {
      List<Exercise> selectedExercises =
          List.from(currentState.selectedExercises);

      yield SelectedExercisesUpdated(selectedExercises..remove(exercise));
    }
  }
}
