import 'dart:async';
import 'package:bloc/bloc.dart';
import 'package:reactive/api_client/api_client.dart';
import 'package:reactive/blocs/bloc.dart';
import 'package:reactive/model/category.dart';
import 'package:reactive/model/muscle.dart';

class FilterBloc extends Bloc<FilterEvent, FilterState> {
  fetchCategories() => add(FetchCategories());
  fetchMuscles() => add(FetchMuscles());
  selectCategory(Category category) => add(SelectCategory(category));
  selectMuscle(Muscle muscle) => add(SelectMuscle(muscle));

  final apiClient;
  List<Muscle> selectedMuscles;
  Category selectedCategory;

  FilterBloc({
    List<Muscle> selectedMuscles,
    this.selectedCategory,
    ApiClient apiClient,
  })  : this.apiClient = apiClient ?? ApiClient(),
        this.selectedMuscles = selectedMuscles ?? [];

  @override
  FilterState get initialState => InitialFilterState();

  @override
  Stream<FilterState> mapEventToState(
    FilterEvent event,
  ) async* {
    if (event is FetchCategories) {
      yield await stateFromFetchCategories();
    } else if (event is FetchMuscles) {
      yield await stateFromFetchMuscles();
    } else if (event is SelectCategory) {
      yield stateFromCategorySelected(event.category);
    } else if (event is SelectMuscle) {
      yield stateFromMuscleSelected(event.muscle);
    }
  }

  Future<FilterCategoriesFetchedState> stateFromFetchCategories() async {
    final categories = await apiClient.getCategories();
    return FilterCategoriesFetchedState(categories);
  }

  Future<FilterMusclesFetchedState> stateFromFetchMuscles() async {
    final muscles = await apiClient.getMuscles();
    return FilterMusclesFetchedState(muscles);
  }

  FilterMuscleSelectedState stateFromMuscleSelected(Muscle muscle) {
    updateMuscles(muscle);
    return FilterMuscleSelectedState(selectedMuscles);
  }

  FilterCategorySelectedState stateFromCategorySelected(Category category) {
    updateCategory(category);
    return FilterCategorySelectedState(category);
  }

  updateMuscles(Muscle muscle) {
    selectedCategory = null;

    if (selectedMuscles.contains(muscle)) {
      selectedMuscles.remove(muscle);
    } else {
      selectedMuscles.add(muscle);
    }
  }

  updateCategory(Category category) {
    selectedCategory = category;
    selectedMuscles = [];
  }
}
