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
  fetchActivities() => dispatch(FetchExercises());
  applyFilter(Category category, List<Muscle> muscles) =>
      dispatch(ApplyFilter(category, muscles));
  fetchAdditionalExercises() => dispatch(LoadAdditionalExercises());
  addExercise(Exercise exercise) => dispatch(AddExercise(exercise));
  removeExercise(Exercise exercise) => dispatch(RemoveExercise(exercise));

  @override
  AddWorkoutState get initialState => AddWorkoutState.initial();

  @override
  Stream<AddWorkoutState> mapEventToState(
    AddWorkoutEvent event,
  ) async* {
    if (event is FetchExercises) {
      yield await _stateFromFetchExercises();
    } else if (event is ApplyFilter) {
      yield await _stateFromFetchExercisesWithFilter(
          event.category, event.muscles);
    } else if (event is LoadAdditionalExercises) {
      yield await _stateFromFetchAdditionalExercises();
    } else if (event is AddExercise) {
      final workout = currentState.workout;
      workout.activities.add(event.activity);
      yield currentState.copyWith(workout: workout);
    } else if (event is RemoveExercise) {
      final workout = currentState.workout;
      workout.activities.remove(event.activity);
      yield currentState.copyWith(workout: workout);
    }
  }

  Future<AddWorkoutState> _stateFromFetchExercises() async {
    final snapshot = await ApiClient.getExercisesSnapshot();
    return currentState.copyWith(
      allExercises: _parseSnapshot(snapshot).item1,
      lastSnapshot: _parseSnapshot(snapshot).item2,
      lastCategorySnapshot: null,
      lastMusclesSnapshot: null,
    );
  }

  Future<AddWorkoutState> _stateFromFetchExercisesWithFilter(
    Category category,
    List<Muscle> muscles,
  ) async {
    if (category != null) {
      final snapshot = await ApiClient.getExercisesWithCategory(category);

      return currentState.copyWith(
        allExercises: _parseSnapshot(snapshot).item1,
        lastSnapshot: null,
        filterCategory: category,
        lastCategorySnapshot: _parseSnapshot(snapshot).item2,
        lastMusclesSnapshot: null,
      );
    } else if (muscles != null && muscles.length > 0) {
      final snapshot = await ApiClient.getExercisesWithMuscles(muscles);

      return currentState.copyWith(
        allExercises: _parseSnapshot(snapshot).item1,
        filterMuscles: muscles,
        lastSnapshot: null,
        lastCategorySnapshot: null,
        lastMusclesSnapshot: _parseSnapshot(snapshot).item2,
      );
    }

    return _stateFromFetchExercises();
  }

  Future<AddWorkoutState> _stateFromFetchAdditionalExercises() async {
    if (currentState.allExercises.length % 15 != 0) return currentState;

    if (currentState.lastSnapshot != null) {
      final snapshot =
          await ApiClient.getExercisesSnapshotAfter(currentState.lastSnapshot);
      return currentState.copyWith(
        allExercises: currentState.allExercises
          ..addAll(_parseSnapshot(snapshot).item1),
        lastSnapshot: _parseSnapshot(snapshot).item2,
      );
    } else if (currentState.lastCategorySnapshot != null) {
      final snapshot = await ApiClient.getExercisesWithCategoryAfterSnapshot(
        currentState.filterCategory,
        currentState.lastCategorySnapshot,
      );
      return currentState.copyWith(
        allExercises: currentState.allExercises
          ..addAll(_parseSnapshot(snapshot).item1),
        lastCategorySnapshot: _parseSnapshot(snapshot).item2,
      );
    } else if (currentState.lastMusclesSnapshot != null) {
      final snapshot = await ApiClient.getExercisesWithMusclesAfterSnapshot(
        currentState.filterMuscles,
        currentState.lastMusclesSnapshot,
      );
      return currentState.copyWith(
        allExercises: currentState.allExercises
          ..addAll(_parseSnapshot(snapshot).item1),
        lastMusclesSnapshot: _parseSnapshot(snapshot).item2,
      );
    }

    return currentState;
  }

  Tuple2<List<Exercise>, DocumentSnapshot> _parseSnapshot(
      QuerySnapshot snapshot) {
    final exercises =
        snapshot.documents.map((d) => Parser.parseExercise(d)).toList();

    final lastSnapshot =
        (snapshot.documents != null && snapshot.documents.length > 0)
            ? snapshot.documents.last
            : null;

    return Tuple2(exercises, lastSnapshot);
  }
}
