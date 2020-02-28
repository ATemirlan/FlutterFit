import 'dart:async';

import 'package:bloc/bloc.dart';
import 'package:equatable/equatable.dart';
import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:reactive/core/model/model.dart';
import 'package:reactive/core/services/api_client.dart';

part 'lib_exercise_state.dart';
part 'lib_exercise_event.dart';

class LibExercisesBloc extends Bloc<LibExerciseEvent, LibExerciseState> {
  fetchExercises({Category category, List<Muscle> muscles}) =>
      add(FetchExercises(category: category, muscles: muscles));
  fetchNextExercises({Category category, List<Muscle> muscles}) =>
      add(FetchNextExercises(category: category, muscles: muscles));
  updateFilter({Category category, List<Muscle> muscles}) =>
      add(UpdateFilter(category, muscles));

  final ApiClient _apiClient;

  LibExercisesBloc({ApiClient apiClient}) : _apiClient = apiClient ?? ApiClient();

  @override
  LibExerciseState get initialState => InitialAddWorkoutState();

  @override
  Stream<LibExerciseState> mapEventToState(
    LibExerciseEvent event,
  ) async* {
    if (event is FetchExercises) {
      yield* mapFetchExercisesToState(
        category: event.category,
        muscles: event.muscles,
      );
    } else if (event is FetchNextExercises) {
      yield* mapFetchNextExercisesToState(
        category: event.category,
        muscles: event.muscles,
      );
    }
  }

  Stream<LibExerciseState> mapFetchExercisesToState({
    Category category,
    List<Muscle> muscles,
  }) async* {
    final fetchedSnapshots = await _fetchDocumentSnapshotsWithFilter(
      category: category,
      muscles: muscles,
    );

    final exercises =
        fetchedSnapshots.map((doc) => Exercise.fromJSON(doc.data)).toList();

    yield ExercisesFetched(
      exercises: exercises,
      lastSnapshot: fetchedSnapshots.last,
    );
  }

  Stream<LibExerciseState> mapFetchNextExercisesToState({
    Category category,
    List<Muscle> muscles,
  }) async* {
    if (state is ExercisesFetched) {
      final fetchedSnapshots = await _fetchNextDocumentSnapshotsWithFilter(
        category: category,
        muscles: muscles,
        lastSnapshot: (state as ExercisesFetched).lastSnapshot,
      );

      if (fetchedSnapshots.length == 0) return;

      final fetchedExercises =
          fetchedSnapshots.map((doc) => Exercise.fromJSON(doc.data)).toList();

      yield ExercisesFetched(
        exercises: List.from((state as ExercisesFetched).exercises)
          ..addAll(fetchedExercises),
        lastSnapshot: fetchedSnapshots.last,
      );
    }
  }

  Future<List<DocumentSnapshot>> _fetchDocumentSnapshotsWithFilter({
    Category category,
    List<Muscle> muscles,
  }) async {
    List<DocumentSnapshot> fetchedSnapshots = [];

    if (category != null) {
      fetchedSnapshots =
          await _apiClient.getExercisesWithCategory(category: category);
    } else if (muscles != null && muscles.length > 0) {
      fetchedSnapshots =
          await _apiClient.getExercisesWithMuscles(muscles: muscles);
    } else {
      fetchedSnapshots = await _apiClient.getExercises();
    }

    return fetchedSnapshots;
  }

  Future<List<DocumentSnapshot>> _fetchNextDocumentSnapshotsWithFilter({
    Category category,
    List<Muscle> muscles,
    DocumentSnapshot lastSnapshot,
  }) async {
    List<DocumentSnapshot> fetchedSnapshots = [];

    if (category != null) {
      fetchedSnapshots = await _apiClient.getNextExercisesWithCategory(
        lastSnapshot: lastSnapshot,
        category: category,
      );
    } else if (muscles != null && muscles.length > 0) {
      fetchedSnapshots = await _apiClient.getNextExercisesWithMuscles(
        lastSnapshot: lastSnapshot,
        muscles: muscles,
      );
    } else {
      fetchedSnapshots = await _apiClient.getNextExercises(
        lastSnapshot: lastSnapshot,
      );
    }

    return fetchedSnapshots;
  }
}
