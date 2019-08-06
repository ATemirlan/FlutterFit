import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:reactive/model/model.dart';
import 'package:reactive/supproting/fade_page_route.dart';
import 'package:reactive/ui/trainingSesssions/training_sessions_page.dart';
import 'package:reactive/ui/trainingSesssions/add_training_session_page.dart';
import 'package:reactive/ui/trainingSesssions/exercise_page.dart';
import 'package:reactive/ui/home/start_workout_page.dart';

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

  static toStartWorkoutPage(BuildContext context, TrainingTemplate workout) {
    Navigator.of(context)
        .push(FadePageRoute(widget: StartWorkoutPage(workout)));
  }

  static toAddTrainingSessionPage({BuildContext context, TrainingTemplate training, Function(TrainingTemplate training) onSaved}) {
    if (training != null) {
      List<Activity> newActivities = [];
      training.activities.forEach((activity) => newActivities.add(activity));

      final newTraining = TrainingTemplate(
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
      {BuildContext context, Activity exercise, Function onSave}) {
    if (exercise != null) {
      List<ExerciseSet> newSets = [];
      exercise.sets.forEach((s) => newSets.add(ExerciseSet(
        id: s.id,
        reps: s.reps,
        weight: s.weight,
      )));

      List<Target> newTargets = [];
      exercise.targets.forEach((t) => newTargets.add(t));

      final newExercise = Activity(
        id: exercise.id,
        type: 'Exercise',
        title: exercise.title,
        position: exercise.position,
        sets: newSets,
        targets: newTargets,
      );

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
