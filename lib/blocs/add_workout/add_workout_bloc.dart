import 'dart:async';
import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:reactive/api_client/api_client.dart';
import 'package:reactive/api_client/parser.dart';
import 'package:reactive/blocs/bloc.dart';
import 'package:reactive/model/category.dart';
import 'package:reactive/model/model.dart';
import 'package:reactive/model/muscle.dart';
import 'package:tuple/tuple.dart';

class AddWorkoutBloc extends Bloc<AddWorkoutEvent, AddWorkoutState> {
  fetchActivities() => dispatch(FetchActivities());
  applyFilter(Category category, List<Muscle> muscles) =>
      dispatch(ApplyFilter(category, muscles));

  @override
  AddWorkoutState get initialState => AddWorkoutState.initial();

  @override
  Stream<AddWorkoutState> mapEventToState(
    AddWorkoutEvent event,
  ) async* {
    if (event is FetchActivities) {
      yield await _stateFromFetchExercises();
    } else if (event is ApplyFilter) {
      yield await _stateFromFetchExercisesWithFilter(
          event.category, event.muscles);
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
//        if (w.id == event.activity.id) {
//          final i = workout.activities.indexOf(w);
//          index = i;
//          workout.activities.remove(w);
//          workout.activities.insert(index, event.activity);
//        }
      }

      yield currentState.copyWith(workout: workout);
    } else if (event is WorkoutTitleChanged) {
      Workout workout = currentState.workout;
      yield currentState.copyWith(
          workout: workout.copyWith(title: event.title));
    }
  }

  Future<AddWorkoutState> _stateFromFetchExercises() async {
    final docs =
        await ApiClient.getLastExerciseSnapshot(currentState.lastSnapshot);
    return currentState.copyWith(
        allExercises: _parseDocs(docs).item1,
        lastSnapshot: _parseDocs(docs).item2,
        lastCategorySnapshot: null,
        lastMusclesSnapshot: null,
      );
  }

  Future<AddWorkoutState> _stateFromFetchExercisesWithFilter(
    Category category,
    List<Muscle> muscles,
  ) async {
    if (category != null) {
      final docs = await ApiClient.getLastExerciseWithCategorySnapshot(
          category, currentState.lastSnapshot);
          
      return currentState.copyWith(
        allExercises: _parseDocs(docs).item1,
        lastSnapshot: null,
        lastCategorySnapshot: _parseDocs(docs).item2,
        lastMusclesSnapshot: null,
      );
    }

    if (muscles != null && muscles.length > 0) {
      final docs = await ApiClient.getLastExerciseWithMusclesSnapshot(
          muscles, currentState.lastSnapshot);

      return currentState.copyWith(
        allExercises: _parseDocs(docs).item1,
        lastSnapshot: null,
        lastCategorySnapshot: null,
        lastMusclesSnapshot: _parseDocs(docs).item2,
      );
    }

    return _stateFromFetchExercises();
  }

  Tuple2<List<Exercise>, DocumentSnapshot> _parseDocs(
      QuerySnapshot docs) {
    final exercises =
        docs.documents.map((d) => Parser.parseExercise(d)).toList();

    final lastSnapshot = (docs.documents != null && docs.documents.length > 0)
        ? docs.documents.last
        : null;

    return Tuple2(exercises, lastSnapshot);
  }
}
