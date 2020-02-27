import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:equatable/equatable.dart';
import 'package:reactive/core/model/model.dart';

abstract class AddWorkoutState extends Equatable {
  @override
  List<Object> get props => [];
}

class InitialAddWorkoutState extends AddWorkoutState {}

class ExercisesFetched extends AddWorkoutState {
  final List<Exercise> exercises;
  final DocumentSnapshot lastSnapshot;

  ExercisesFetched({
    this.exercises,
    this.lastSnapshot,
  });

  @override
  List<Object> get props => [exercises];
}

class SelectedExercisesUpdated extends AddWorkoutState {
  final List<Exercise> selectedExercises;

  SelectedExercisesUpdated(this.selectedExercises);

  @override
  List<Object> get props => [selectedExercises];
}

