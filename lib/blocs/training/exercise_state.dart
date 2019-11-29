import 'package:reactive/model/model.dart';
import 'package:reactive/supproting/utils.dart';

class ExerciseState {
  final Exercise activity;
  final bool isNewExercise;
  final bool setAdded;

  final double lastWeight;
  final int lastReps;

  ExerciseState(
      {this.activity, this.isNewExercise, this.setAdded, this.lastReps, this.lastWeight});

  factory ExerciseState.initial() {
    return ExerciseState(
      activity: Exercise(
//        id: null,
//        title: null,
//        type: Utils.enumToString(ActivityType.Exercise.toString()),
//        sets: [ExerciseSet.initial(10, 10.0)],
//        targets: [],
//        duration: 0.0,
      ),
      isNewExercise: false,
      lastReps: 10,
      lastWeight: 10.0,
      setAdded: false,
    );
  }

  ExerciseState copyWith({
    Exercise activity,
    bool isNewExercise,
    double lastWeight,
    int typeIndex,
    int lastReps,
    bool setAdded,
  }) {
    return ExerciseState(
      activity: activity ?? this.activity,
      isNewExercise: isNewExercise ?? this.isNewExercise,
      lastWeight: lastWeight ?? this.lastWeight,
      lastReps: lastReps ?? this.lastReps,
      setAdded: setAdded ?? false,
    );
  }
}
