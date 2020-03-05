part of 'lib_exercise_bloc.dart';

abstract class LibExerciseState extends Equatable {
  @override
  List<Object> get props => [];
}

class InitialAddWorkoutState extends LibExerciseState {}

class ExercisesFetched extends LibExerciseState {
  final List<Exercise> exercises;
  final DocumentSnapshot lastSnapshot;

  ExercisesFetched({
    this.exercises,
    this.lastSnapshot,
  });

  @override
  List<Object> get props => [exercises];
}
