import 'package:flutter/material.dart';
import 'package:equatable/equatable.dart';
import 'package:reactive/core/model/model.dart';

@immutable
abstract class AddWorkoutEvent extends Equatable {
  @override
  List<Object> get props => [];
}

class FetchExercises extends AddWorkoutEvent {
  final Category category;
  final List<Muscle> muscles;

  FetchExercises({this.category, this.muscles});

  @override
  List<Object> get props => [category, muscles];
}

class FetchNextExercises extends AddWorkoutEvent {
  final Category category;
  final List<Muscle> muscles;

  FetchNextExercises({this.category, this.muscles});

  @override
  List<Object> get props => [category, muscles];
}

class UpdateFilter extends AddWorkoutEvent {
  final Category category;
  final List<Muscle> muscles;

  UpdateFilter(this.category, this.muscles);

  @override
  List<Object> get props => [category, muscles];
}

class AddExercise extends AddWorkoutEvent {
  final Exercise exercise;

  AddExercise(this.exercise);

  @override
  List<Object> get props => [exercise];
}

class RemoveExercise extends AddWorkoutEvent {
  final Exercise exercise;

  RemoveExercise(this.exercise);

  @override
  List<Object> get props => [exercise];
}
