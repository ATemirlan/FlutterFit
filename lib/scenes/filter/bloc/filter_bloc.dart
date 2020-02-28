import 'dart:async';
import 'package:bloc/bloc.dart';
import 'package:reactive/core/model/model.dart';
import 'package:reactive/core/services/api_client.dart';
import 'package:reactive/scenes/filter/bloc/filter_barrel.dart';

class FilterBloc extends Bloc<FilterEvent, FilterState> {
  fetchCategories() => add(FetchCategories());
  fetchMuscles() => add(FetchMuscles());
  selectCategory(Category category) => add(SelectCategory(category));
  selectMuscle(Muscle muscle) => add(SelectMuscle(muscle));

  final ApiClient apiClient;
  FilterBloc({ApiClient apiClient}) : this.apiClient = apiClient ?? ApiClient();

  @override
  FilterState get initialState => FilterInitialState();

  @override
  Stream<FilterState> mapEventToState(
    FilterEvent event,
  ) async* {
    if (event is FetchCategories) {
      yield* _stateFromFetchCategories();
    } else if (event is FetchMuscles) {
      yield* _stateFromFetchMuscles();
    } else if (event is SelectCategory) {
      yield* _stateFromCategorySelected(event.category);
    } else if (event is SelectMuscle) {
      yield* _stateFromMuscleSelected(event.muscle);
    }
  }

  Stream<CategoriesFetched> _stateFromFetchCategories() async* {
    final categories = await apiClient.getCategories();
    yield CategoriesFetched(categories);
  }

  Stream<MusclesFetched> _stateFromFetchMuscles() async* {
    final muscles = await apiClient.getMuscles();
    yield MusclesFetched(muscles);
  }

  Stream<FilterChanged> _stateFromMuscleSelected(Muscle muscle) async* {
    final currentState = state;
    if (currentState is FilterChanged) {
      final List<Muscle> currentMuscles = List.from(currentState.muscles);
      final modifiedMuscles = _getModifiedMuscles(currentMuscles, muscle);
      yield FilterChanged(muscles: modifiedMuscles);
    } else {
      yield FilterChanged(muscles: [muscle]);
    }
  }

  Stream<FilterChanged> _stateFromCategorySelected(Category category) async* {
    yield FilterChanged(muscles: [], category: category);
  }

  List<Muscle> _getModifiedMuscles(List<Muscle> muscles, Muscle muscle) {
    if (muscles.contains(muscle)) {
      muscles.remove(muscle);
    } else {
      muscles.add(muscle);
    }
    return muscles;
  }
}
