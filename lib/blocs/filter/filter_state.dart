import 'package:reactive/model/category.dart';
import 'package:reactive/model/muscle.dart';

class FilterState {
  final List<Muscle> muscles;
  final List<Category> categories;

  final List<Muscle> selectedMuscles;
  final Category selectedCategory;

  FilterState({
    this.muscles,
    this.categories,
    this.selectedMuscles,
    this.selectedCategory,
  });

  factory FilterState.initial() {
    return FilterState(
      muscles: [],
      categories: [],
      selectedMuscles: [],
      selectedCategory: null,
    );
  }

  FilterState copyWith({
    List<Category> categories,
    List<Muscle> muscles,
    Category selectedCategory,
    List<Muscle> selectedMuscles,
  }) {
    return FilterState(
      categories: categories ?? this.categories,
      muscles: muscles ?? this.muscles,
      selectedCategory: selectedCategory,
      selectedMuscles: selectedMuscles ?? [],
    );
  }
}
