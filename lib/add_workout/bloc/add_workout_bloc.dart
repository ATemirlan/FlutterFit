import 'dart:async';
import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:reactive/core/model/model.dart';
import 'package:reactive/core/services/api_client.dart';
import 'add_workout_barrel.dart';

class AddWorkoutBloc extends Bloc<AddWorkoutEvent, AddWorkoutState> {
  fetchExercises({Category category, List<Muscle> muscles}) =>
      add(FetchExercises(category: category, muscles: muscles));
  fetchNextExercises({Category category, List<Muscle> muscles}) =>
      add(FetchNextExercises(category: category, muscles: muscles));
  addExercise(Exercise exercise) => add(AddExercise(exercise));
  removeExercise(Exercise exercise) => add(RemoveExercise(exercise));
  updateFilter({Category category, List<Muscle> muscles}) =>
      add(UpdateFilter(category, muscles));

  final ApiClient _apiClient;

  AddWorkoutBloc({ApiClient apiClient}) : _apiClient = apiClient ?? ApiClient();

  @override
  AddWorkoutState get initialState => InitialAddWorkoutState();

  @override
  Stream<AddWorkoutState> mapEventToState(
    AddWorkoutEvent event,
  ) async* {
    print(event);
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
    } else if (event is AddExercise) {
      yield* stateFromAddExercise(event.exercise);
    } else if (event is RemoveExercise) {
      yield* stateFromRemoveExercise(event.exercise);
    }
  }

  Stream<AddWorkoutState> mapFetchExercisesToState({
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

  Stream<AddWorkoutState> mapFetchNextExercisesToState({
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

  Stream<ExercisesFetched> stateFromAddExercise(Exercise exercise) async* {
    if (state is ExercisesFetched) {
      // List<Exercise> selectedExercises =
      //     List.from((state as ExercisesFetched).selectedExercises);

      // yield ExercisesFetched(
      //   exercises: currentState.exercises,
      //   selectedExercises: selectedExercises..add(exercise),
      //   lastSnapshot: currentState.lastSnapshot,
      // );
    }
  }

  Stream<ExercisesFetched> stateFromRemoveExercise(Exercise exercise) async* {
    // final currentState = state;

    // if (currentState is ExercisesFetched) {
    //   List<Exercise> selectedExercises =
    //       List.from(currentState.selectedExercises);

    //   yield ExercisesFetched(
    //     exercises: currentState.exercises,
    //     selectedExercises: selectedExercises..remove(exercise),
    //     lastSnapshot: currentState.lastSnapshot,
    //   );
    // }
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
