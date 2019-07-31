import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:reactive/model/model.dart';
import 'package:reactive/ui/trainingSesssions/training_sessions_page.dart';
import 'package:reactive/ui/trainingSesssions/add_training_session_page.dart';
import 'package:reactive/ui/trainingSesssions/exercise_page.dart';

class AppRoutes {
  static const homePage = '/homePage';
  static const trainingSessionPage = '/trainingSessionPage';
  static const addExercisePage = '/addExercisePage';
}

class AppRouter {
  static toTrainingSessionsPage(BuildContext context) {
    Navigator.push(
      context,
      CupertinoPageRoute(builder: (context) => TrainingSessionsPage()),
    );
  }

  static toAddTrainingSessionPage({BuildContext context, Training training, Function(Training training) onSaved}) {
    if (training != null) {
      List<Activity> newActivities = [];
      training.activities.forEach((activity) => newActivities.add(activity));

      final newTraining = Training(
        id: training.id,
        title: training.title,
        activities: newActivities,
      );

      Navigator.push(
        context,
        CupertinoPageRoute(builder: (context) => AddTrainingSessionPage(newTraining, onSaved)),
      );
    } else {
      Navigator.push(
        context,
        CupertinoPageRoute(
            builder: (context) => AddTrainingSessionPage(null, onSaved)),
      );
    }
  }

  static toAddExercisePage(
      {BuildContext context, Exercise exercise, Function onSave}) {
    if (exercise != null) {
      List<RepsSet> newSets = [];
      exercise.sets.forEach((s) => newSets.add(RepsSet(
        id: (s as RepsSet).id,
        reps: (s as RepsSet).reps,
        weight: (s as RepsSet).weight,
      )));

      List<ExerciseTarget> newTargets = [];
      exercise.targets.forEach((t) => newTargets.add(t));

      final newExercise = Exercise(
        id: exercise.id,
        title: exercise.title,
        position: exercise.position,
        sets: newSets,
        targets: newTargets,
      );

      print(newSets);

      Navigator.push(
        context,
        CupertinoPageRoute(
            builder: (context) => ExercisePage(newExercise, onSave)),
      );
    } else {
      Navigator.push(
        context,
        CupertinoPageRoute(
            builder: (context) => ExercisePage(null, onSave)),
      );
    }
  }

}
