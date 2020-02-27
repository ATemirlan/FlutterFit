import 'package:equatable/equatable.dart';
import 'package:meta/meta.dart';
import 'package:reactive/core/model/model.dart';

@immutable
abstract class FilterEvent extends Equatable {
  @override
  List<Object> get props => [];
}

class FetchCategories extends FilterEvent {}

class FetchMuscles extends FilterEvent {}

class SelectCategory extends FilterEvent {
  final Category category;
  SelectCategory(this.category);

  @override
  List<Object> get props => [category];
}

class SelectMuscle extends FilterEvent {
  final Muscle muscle;
  SelectMuscle(this.muscle);

  @override
  List<Object> get props => [muscle];
}
