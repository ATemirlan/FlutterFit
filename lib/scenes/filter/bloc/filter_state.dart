import 'package:equatable/equatable.dart';
import 'package:flutter/material.dart';
import 'package:reactive/core/model/model.dart';

@immutable
abstract class FilterState extends Equatable {
  FilterState();

  @override
  List<Object> get props => [];
}

class FilterInitialState extends FilterState {}

class CategoriesFetched extends FilterState {
  final List<Category> categories;
  CategoriesFetched(this.categories);

  @override
  List<Object> get props => [categories];
}

class MusclesFetched extends FilterState {
  final List<Muscle> muscles;
  MusclesFetched(this.muscles);

  @override
  List<Object> get props => [muscles];
}

class FilterChanged extends FilterState {
  final List<Muscle> muscles;
  final Category category;

  FilterChanged({this.category, this.muscles});

  @override
  List<Object> get props => [muscles, category];
}
