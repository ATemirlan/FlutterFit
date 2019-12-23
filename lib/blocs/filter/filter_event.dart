import 'package:meta/meta.dart';
import 'package:reactive/model/category.dart';
import 'package:reactive/model/muscle.dart';

@immutable
abstract class FilterEvent {}

class FetchCategories implements FilterEvent {}

class FetchMuscles implements FilterEvent {}

class SelectCategory implements FilterEvent {
  final Category category;
  SelectCategory(this.category);
}

class SelectMuscle implements FilterEvent {
  final Muscle muscle;
  SelectMuscle(this.muscle);
}