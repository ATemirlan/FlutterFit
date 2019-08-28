import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:reactive/model/model.dart';
import 'package:reactive/supproting/fade_page_route.dart';
import 'package:reactive/ui/trainingSesssions/activities_manager.dart';
import 'package:reactive/ui/trainingSesssions/add_workout_page.dart';
import 'package:reactive/ui/trainingSesssions/exercise_page.dart';
import 'package:reactive/ui/home/start_workout_page.dart';

class AppRoutes {
  static const homePage = '/homePage';
  static const trainingSessionPage = '/trainingSessionPage';
  static const addExercisePage = '/addExercisePage';
}

class AppRouter {
  static toStartWorkoutPage(BuildContext context, Workout workout) {
    Navigator.of(context)
        .push(FadePageRoute(widget: WorkoutPage(workout)));
  }

  static toWorkoutPage(
      {BuildContext context,
      Workout training,
      Function(Workout training) onSaved}) {
    if (training != null) {
      List<Activity> newActivities = [];
      training.activities.forEach((activity) => newActivities.add(activity));

      final newTraining = Workout(
        id: training.id,
        title: training.title,
        activities: newActivities,
      );

      Navigator.push(
        context,
        CupertinoPageRoute(
            builder: (context) => AddWorkoutPage(newTraining, onSaved)),
      );
    } else {
      Navigator.push(
        context,
        CupertinoPageRoute(builder: (context) => AddWorkoutPage(null, onSaved)),
      );
    }
  }

  static toActivitiesManagerPage(BuildContext context) {
    Navigator.push(
      context,
      CupertinoPageRoute(builder: (context) => ActivitiesManager()),
    );
  }

  static toAddExercisePage(
      {BuildContext context, Activity exercise, Function onSave}) {
    if (exercise != null) {
      final newExercise = Activity(
        id: exercise.id,
        type: exercise.type,
        title: exercise.title,
      );

      Navigator.push(
        context,
        CupertinoPageRoute(
            builder: (context) => ExercisePage(newExercise, onSave)),
      );
    } else {
      Navigator.push(
        context,
        CupertinoPageRoute(builder: (context) => ExercisePage(null, onSave)),
      );
    }
  }
}
