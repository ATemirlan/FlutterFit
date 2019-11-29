import 'dart:async';
import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:reactive/blocs/bloc.dart';
import 'package:reactive/model/category.dart';
import 'package:reactive/model/exercise.dart';
import 'package:reactive/model/model.dart';
import 'package:reactive/model/muscle.dart';

class AddWorkoutBloc extends Bloc<AddWorkoutEvent, AddWorkoutState> {
  @override
  AddWorkoutState get initialState => AddWorkoutState.initial();

  @override
  Stream<AddWorkoutState> mapEventToState(
    AddWorkoutEvent event,
  ) async* {
    if (event is FetchActivities) {
      final docs =
          await Firestore.instance.collection('exercises').getDocuments();

      final exercises = docs.documents.map((document) {
        final musclesJson = document.data['muscles'] as List;
        final muscles = musclesJson
            .map((m) => Muscle(name: m['name'], pk: m['pk']))
            .toList();

        return Exercise(
          pk: document.data['pk'],
          name: document.data['name'],
          description: document.data['description'],
//          category: Category.fromCategoryJSON(document.data['category']),
          muscles: muscles,
        );
      }).toList();

      print('should yield');
      print(exercises.length);
      yield currentState.copyWith(allExercises: exercises);
    } else if (event is InitAddWorkoutEvent) {
      yield currentState.copyWith(workout: event.workout);
    } else if (event is AddActivity) {
      final workout = currentState.workout;
      workout.activities.add(event.activity);
      yield currentState.copyWith(workout: workout);
    } else if (event is RemoveActivity) {
      final workout = currentState.workout;
      workout.activities.remove(event.activity);
      yield currentState.copyWith(workout: workout);
    } else if (event is ReplaceActivity) {
      Workout workout = currentState.workout;

      int index = 0;

      for (final w in workout.activities) {
//        if (w.id == event.activity.id) {
//          final i = workout.activities.indexOf(w);
//          index = i;
//          workout.activities.remove(w);
//          workout.activities.insert(index, event.activity);
//        }
      }

      yield currentState.copyWith(workout: workout);
    } else if (event is WorkoutTitleChanged) {
      Workout workout = currentState.workout;
      yield currentState.copyWith(
          workout: workout.copyWith(title: event.title));
    }
  }
}
