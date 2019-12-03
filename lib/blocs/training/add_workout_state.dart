import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:reactive/model/exercise.dart';
import 'package:reactive/model/model.dart';

class AddWorkoutState {
  final Workout workout;
  final List<Exercise> allExercises;
  final DocumentSnapshot lastSnapshot;

  AddWorkoutState({
    this.allExercises,
    this.workout,
    this.lastSnapshot,
  });

  factory AddWorkoutState.initial() {
    return AddWorkoutState(
      workout: Workout.initial(),
      allExercises: [],
      lastSnapshot: null,
    );
  }

  AddWorkoutState copyWith({
    List<Exercise> allExercises,
    Workout workout,
    DocumentSnapshot lastSnapshot,
  }) {
    return AddWorkoutState(
      allExercises: allExercises ?? this.allExercises,
      workout: workout ?? this.workout,
      lastSnapshot: lastSnapshot ?? this.lastSnapshot,
    );
  }
}
