import 'package:reactive/model/category.dart';
import 'package:reactive/model/muscle.dart';

abstract class FilterState {}

class InitialFilterState extends FilterState {}

class FilterCategoriesFetchedState extends FilterState {
  final List<Category> categories;
  FilterCategoriesFetchedState(this.categories);
}

class FilterMusclesFetchedState extends FilterState {
  final List<Muscle> muscles;
  FilterMusclesFetchedState(this.muscles);
}

class FilterMuscleSelectedState extends FilterState {
  final List<Muscle> selectedMuscles;
  FilterMuscleSelectedState(this.selectedMuscles);
}

class FilterCategorySelectedState extends FilterState {
  final Category category;
  FilterCategorySelectedState(this.category);
}
