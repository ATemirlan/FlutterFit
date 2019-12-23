import 'dart:async';
import 'package:bloc/bloc.dart';
import 'package:reactive/api_client/api_client.dart';
import 'package:reactive/blocs/bloc.dart';
import 'package:reactive/model/category.dart';
import 'package:reactive/model/muscle.dart';

class FilterBloc extends Bloc<FilterEvent, FilterState> {
  fetchCategories() => dispatch(FetchCategories());
  fetchMuscles() => dispatch(FetchMuscles());
  selectCategory(Category category) => dispatch(SelectCategory(category));
  selectMuscle(Muscle muscle) => dispatch(SelectMuscle(muscle));

  @override
  FilterState get initialState => FilterState.initial();

  @override
  Stream<FilterState> mapEventToState(
    FilterEvent event,
  ) async* {
    if (event is FetchCategories) {
      final categories = await _fetchCategories();
      yield currentState.copyWith(categories: categories);
    } else if (event is FetchMuscles) {
      final muscles = await _fetchMuscles();
      yield currentState.copyWith(muscles: muscles);
    } else if (event is SelectCategory) {
      if (currentState.selectedCategory == event.category)
        yield currentState.copyWith(selectedCategory: null);
      else
        yield currentState.copyWith(selectedCategory: event.category);
    } else if (event is SelectMuscle) {
      List<Muscle> selectedMuscles = currentState.selectedMuscles;

      if (selectedMuscles.contains(event.muscle))
        selectedMuscles.remove(event.muscle);
      else
        selectedMuscles.add(event.muscle);

      yield currentState.copyWith(selectedMuscles: selectedMuscles);
    }
  }

  Future<List<Category>> _fetchCategories() async {
    final categories = await ApiClient.getCategories();
    return categories;
  }

  Future<List<Muscle>> _fetchMuscles() async {
    final muscles = await ApiClient.getMuscles();
    return muscles;
  }
}
