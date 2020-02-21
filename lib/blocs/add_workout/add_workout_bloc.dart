import 'dart:async';
import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:reactive/api_client/api_client.dart';
import 'package:reactive/blocs/bloc.dart';
import 'package:reactive/model/category.dart';
import 'package:reactive/model/model.dart';
import 'package:reactive/model/muscle.dart';

class AddWorkoutBloc extends Bloc<AddWorkoutEvent, AddWorkoutState> {
  fetchExercises() => add(FetchExercises());
  fetchNextExercises() => add(FetchNextExercises());
  addExercise(Exercise exercise) => add(AddExercise(exercise));
  removeExercise(Exercise exercise) => add(RemoveExercise(exercise));
  applyFilter({
    Category category,
    List<Muscle> muscles,
  }) =>
      add(ApplyFilter(category, muscles));

  final _apiClient = ApiClient();

  List<DocumentSnapshot> _fetchedSnapshots = [];
  List<Exercise> _selectedExercises = [];

  Category category;
  List<Muscle> muscles = [];

  @override
  AddWorkoutState get initialState => InitialAddWorkoutState();

  @override
  Stream<AddWorkoutState> mapEventToState(
    AddWorkoutEvent event,
  ) async* {
    print(event);
    if (event is FetchExercises) {
      yield await mapFetchExercisesToState();
    } else if (event is FetchNextExercises) {
      yield await mapFetchNextExercisesToState();
    } else if (event is ApplyFilter) {
      _applyFilter(category: event.category, muscles: event.muscles);
    } else if (event is AddExercise) {
      yield stateFromAddExercise(event.exercise);
    } else if (event is RemoveExercise) {
      yield stateFromRemoveExercise(event.exercise);
    }
  }

  Future<AddWorkoutState> mapFetchExercisesToState() async {
    if (category != null) {
      return await stateFromFetchExercisesWithCategory();
    } else if (muscles.length > 0) {
      return await stateFromFetchExercisesWithMuscles();
    } else {
      return await stateFromFetchExercises();
    }
  }

  Future<AddWorkoutState> mapFetchNextExercisesToState() async {
    if (category != null) {
      return await sateFromFetchNextExercisesWithCategory();
    } else if (muscles.length > 0) {
      return await sateFromFetchNextExercisesWithMuscles();
    } else {
      return await sateFromFetchNextExercises();
    }
  }

  Future<FetchedExercisesState> stateFromFetchExercises() async {
    final documentSnapshots = await _apiClient.getInitialExercises();
    _fetchedSnapshots.addAll(documentSnapshots);

    final exercises =
        documentSnapshots.map((doc) => Exercise.fromJSON(doc.data)).toList();
    return FetchedExercisesState(exercises);
  }

  Future<FetchedExercisesState> stateFromFetchExercisesWithCategory() async {
    final documentSnapshots =
        await _apiClient.getInitialExercisesWithCategory(category: category);
    _fetchedSnapshots.addAll(documentSnapshots);

    final exercises =
        documentSnapshots.map((doc) => Exercise.fromJSON(doc.data)).toList();
    return FetchedExercisesState(exercises);
  }

  Future<FetchedExercisesState> stateFromFetchExercisesWithMuscles() async {
    final documentSnapshots =
        await _apiClient.getInitialExercisesWithMuscles(muscles: muscles);
    _fetchedSnapshots.addAll(documentSnapshots);

    final exercises =
        documentSnapshots.map((doc) => Exercise.fromJSON(doc.data)).toList();
    return FetchedExercisesState(exercises);
  }

  Future<FetchedExercisesState> sateFromFetchNextExercises() async {
    final documentSnapshots =
        await _apiClient.getNextExercises(lastSnapshot: _fetchedSnapshots.last);
    _fetchedSnapshots.addAll(documentSnapshots);
    final exercises =
        _fetchedSnapshots.map((doc) => Exercise.fromJSON(doc.data)).toList();

    return FetchedExercisesState(exercises);
  }

  Future<FetchedExercisesState> sateFromFetchNextExercisesWithCategory() async {
    final documentSnapshots = await _apiClient.getNextExercisesWithCategory(
      category: category,
      lastSnapshot: _fetchedSnapshots.last,
    );
    _fetchedSnapshots.addAll(documentSnapshots);
    final exercises =
        _fetchedSnapshots.map((doc) => Exercise.fromJSON(doc.data)).toList();

    return FetchedExercisesState(exercises);
  }

  Future<FetchedExercisesState> sateFromFetchNextExercisesWithMuscles() async {
    final documentSnapshots = await _apiClient.getNextExercisesWithMuscles(
      muscles: muscles,
      lastSnapshot: _fetchedSnapshots.last,
    );
    _fetchedSnapshots.addAll(documentSnapshots);

    final exercises =
        _fetchedSnapshots.map((doc) => Exercise.fromJSON(doc.data)).toList();
    return FetchedExercisesState(exercises);
  }

  _applyFilter({
    Category category,
    List<Muscle> muscles,
  }) async {
    this.category = category;
    this.muscles = muscles;
    _fetchedSnapshots = [];
    fetchExercises();
  }

  SelectedExercisesChangedState stateFromAddExercise(Exercise exercise) {
    _selectedExercises.add(exercise);
    return SelectedExercisesChangedState(_selectedExercises);
  }

  SelectedExercisesChangedState stateFromRemoveExercise(Exercise exercise) {
    _selectedExercises.remove(exercise);
    return SelectedExercisesChangedState(_selectedExercises);
  }
}
