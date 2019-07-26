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
      Exercise exercise = currentState.exercise;
      exercise.title = event.newTitle;
      yield currentState.copyWith(exercise: exercise);
    } else if (event is TargetTapEvent) {
      Exercise exercise = currentState.exercise;

      if (exercise.targets.contains(event.target)) {
        exercise.targets.remove(event.target);
      } else {
        exercise.targets.add(event.target);
      }

      yield currentState.copyWith(exercise: exercise);
    } else if (event is SetAddedEvent) {
      Exercise exercise = currentState.exercise;
      exercise.sets.add(event.set);
      yield currentState.copyWith(exercise: exercise);
    } else if (event is SetRemovedEvent) {
      Exercise exercise = currentState.exercise;
      exercise.sets.remove(event.set);
      yield currentState.copyWith(exercise: exercise);
    } else if (event is RepsChanged) {
      Exercise exercise = currentState.exercise;
      final index = exercise.sets.indexOf(event.set);
      (exercise.sets[index] as RepsSet).reps += event.step;
      final lastReps = (exercise.sets[index] as RepsSet).reps;
      yield currentState.copyWith(exercise: exercise, lastReps: lastReps);
    } else if (event is WeightChanged) {
      Exercise exercise = currentState.exercise;
      final index = exercise.sets.indexOf(event.set);
      (exercise.sets[index] as RepsSet).weight += event.step;
      final lastWeight = (exercise.sets[index] as RepsSet).weight;
      yield currentState.copyWith(exercise: exercise, lastWeight: lastWeight);
    }
  }
}
