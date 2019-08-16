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
      yield currentState.copyWith(exercise: exercise, setAdded: true);
    } else if (event is RemoveSetEvent) {
      Activity exercise = currentState.exercise;
      exercise.sets.remove(event.set);
      yield currentState.copyWith(exercise: exercise);
    } else if (event is SetValuesChangedEvent) {
      Activity exercise = currentState.exercise;
      final index = exercise.sets.indexOf(event.set);
      exercise.sets[index].reps = event.reps;
      exercise.sets[index].weight = event.weight;
      yield currentState.copyWith(exercise: exercise, lastReps: event.reps, lastWeight: event.weight);
    } else if (event is DurationChangedEvent) {
      Activity exercise = currentState.exercise;
      exercise.duration = event.duration;
      yield currentState.copyWith(exercise: exercise);
    }
  }
}
