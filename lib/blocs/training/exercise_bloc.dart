import 'dart:async';
import 'package:reactive/blocs/bloc.dart';
import 'package:reactive/model/model.dart';
import 'package:reactive/supproting/utils.dart';

class ExerciseBloc extends Bloc<ExerciseEvent, ExerciseState> {
  @override
  ExerciseState get initialState => ExerciseState.initial();

  @override
  Stream<ExerciseState> mapEventToState(
    ExerciseEvent event,
  ) async* {
//    if (event is InitWithExercise) {
//      yield currentState.copyWith(
//        activity: event.exercise,
//        isNewExercise: event.exercise == null,
//        typeIndex: event.exercise.type ==
//                Utils.enumToString(ActivityType.Exercise.toString())
//            ? 0
//            : 1,
//      );
//    } else if (event is TitleChangedEvent) {
//      Activity exercise = currentState.activity;
//      exercise.title = event.newTitle;
//      yield currentState.copyWith(activity: exercise);
//    } else if (event is TargetTapEvent) {
//      Activity exercise = currentState.activity;
//
//      if (exercise.targets.contains(event.target)) {
//        exercise.targets.remove(event.target);
//      } else {
//        exercise.targets.add(event.target);
//      }
//
//      yield currentState.copyWith(activity: exercise);
//    } else if (event is AddSetEvent) {
//      Activity exercise = currentState.activity;
//      exercise.sets.add(
//          ExerciseSet.initial(currentState.lastReps, currentState.lastWeight));
//      yield currentState.copyWith(activity: exercise, setAdded: true);
//    } else if (event is RemoveSetEvent) {
//      Activity exercise = currentState.activity;
//      exercise.sets.remove(event.set);
//      yield currentState.copyWith(activity: exercise);
//    } else if (event is SetValuesChangedEvent) {
//      Activity exercise = currentState.activity;
//      final index = exercise.sets.indexOf(event.set);
//      exercise.sets[index].reps = event.reps;
//      exercise.sets[index].weight = event.weight;
//      yield currentState.copyWith(
//          activity: exercise, lastReps: event.reps, lastWeight: event.weight);
//    } else if (event is DurationChangedEvent) {
//      Activity exercise = currentState.activity;
//      exercise.duration = event.duration;
//      yield currentState.copyWith(activity: exercise);
//    } else if (event is TypeChangedEvent) {
//      Activity exercise = currentState.activity;
//      exercise.type = event.typeIndex == 0
//          ? Utils.enumToString(ActivityType.Exercise.toString())
//          : Utils.enumToString(ActivityType.TimeBased.toString());
//      yield currentState.copyWith(activity: exercise, typeIndex: event.typeIndex);
//    }
  }
}
