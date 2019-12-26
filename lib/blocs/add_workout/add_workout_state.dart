import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:reactive/model/category.dart';
import 'package:reactive/model/exercise.dart';
import 'package:reactive/model/model.dart';
import 'package:reactive/model/muscle.dart';

class AddWorkoutState {
  final Workout workout;
  final List<Exercise> allExercises;

  final DocumentSnapshot lastSnapshot;
  final DocumentSnapshot lastCategorySnapshot;
  final DocumentSnapshot lastMusclesSnapshot;

  final Category filterCategory;
  final List<Muscle> filterMuscles;

  AddWorkoutState({
    this.allExercises,
    this.workout,
    this.filterCategory,
    this.filterMuscles,
    this.lastSnapshot,
    this.lastCategorySnapshot,
    this.lastMusclesSnapshot,
  });

  factory AddWorkoutState.initial() {
    return AddWorkoutState(
      workout: Workout.initial(),
      allExercises: [],
    );
  }

  AddWorkoutState copyWith({
    List<Exercise> allExercises,
    Workout workout,
    Category filterCategory,
    List<Muscle> filterMuscles,
    DocumentSnapshot lastSnapshot,
    DocumentSnapshot lastCategorySnapshot,
    DocumentSnapshot lastMusclesSnapshot,
  }) {
    return AddWorkoutState(
      allExercises: allExercises ?? this.allExercises,
      workout: workout ?? this.workout,
      filterCategory: filterCategory ?? this.filterCategory,
      filterMuscles: filterMuscles ?? this.filterMuscles,
      lastSnapshot: lastSnapshot,
      lastCategorySnapshot: lastCategorySnapshot,
      lastMusclesSnapshot: lastMusclesSnapshot,
    );
  }
}
