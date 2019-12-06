import 'package:meta/meta.dart';
import 'package:reactive/model/category.dart';
import 'package:reactive/model/muscle.dart';

class FilterState {
  final List<Muscle> muscles;
  final List<Category> categories;

  FilterState({this.muscles, this.categories});

  factory FilterState.initial() {
    return FilterState(
      muscles: [],
      categories: [],
    );
  }

  FilterState copyWith({
    List<Category> categories,
    List<Muscle> muscles,
  }) {
    return FilterState(
      categories: categories ?? this.categories,
      muscles: muscles ?? this.muscles,
    );
  }
}
