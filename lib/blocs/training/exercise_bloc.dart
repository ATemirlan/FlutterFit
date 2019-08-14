import 'dart:async';
import 'package:reactive/blocs/bloc.dart';
import 'package:reactive/model/model.dart';

class ExerciseBloc extends Bloc<ExerciseEvent, ExerciseState> {
  @override
  ExerciseState get initialState => ExerciseState.initial();

  @override
  Stream<ExerciseState> mapEventToState(
    ExerciseEvent event,
  ) async* {
    if (event is InitWithExercise) {
      yield currentState.copyWith(
        exercise: event.exercise,
        isNewExercise: event.exercise == null,
      );
    } else if (event is TitleChangedEvent) {
      Activity exercise = currentState.exercise;
      exercise.title = event.newTitle;
      yield currentState.copyWith(exercise: exercise);
    } else if (event is TargetTapEvent) {
      Activity exercise = currentState.exercise;

      if (exercise.targets.contains(event.target)) {
        exercise.targets.remove(event.target);
      } else {
        exercise.targets.add(event.target);
      }

      yield currentState.copyWith(exercise: exercise);
    } else if (event is AddSetEvent) {
      Activity exercise = currentState.exercise;
      exercise.sets.add(ExerciseSet.initial(currentState.lastReps, currentState.lastWeight));
      yield currentState.copyWith(exercise: exercise);
    } else if (event is RemoveSetEvent) {
      Activity exercise = currentState.exercise;
      exercise.sets.remove(event.set);
      yield currentState.copyWith(exercise: exercise);
    } else if (event is RepsChanged) {
      Activity exercise = currentState.exercise;
      final index = exercise.sets.indexOf(event.set);
      exercise.sets[index].reps = event.value;
      final lastReps = event.value;
      yield currentState.copyWith(exercise: exercise, lastReps: lastReps);
    } else if (event is WeightChanged) {
      Activity exercise = currentState.exercise;
      final index = exercise.sets.indexOf(event.set);
      exercise.sets[index].weight = event.value;
      final lastWeight = event.value;
      yield currentState.copyWith(exercise: exercise, lastWeight: lastWeight);
    }
  }
}
