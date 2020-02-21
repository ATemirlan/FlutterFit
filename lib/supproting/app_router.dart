import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:reactive/model/category.dart';
import 'package:reactive/model/model.dart';
import 'package:reactive/model/muscle.dart';
import 'package:reactive/ui/pages/add_workout_page.dart';
import 'package:reactive/ui/pages/exercise_page.dart';
import 'package:reactive/ui/pages/filter_page.dart';

class AppRoutes {
  static const homePage = '/homePage';
  static const trainingSessionPage = '/trainingSessionPage';
  static const addExercisePage = '/addExercisePage';
}

class AppRouter {
  static toStartWorkoutPage(BuildContext context, Workout workout) {
    //  Navigator.of(context)
    //      .push(FadePageRoute(widget: WorkoutPage(workout)));
  }

  static toWorkoutPage({
    BuildContext context,
    Workout training,
    Function(Workout training) onSaved,
  }) {
    if (training != null) {
      List<Exercise> newActivities = [];
      training.activities.forEach((activity) => newActivities.add(activity));

      final newTraining = Workout(
        id: training.id,
        title: training.title,
        activities: newActivities,
      );

      Navigator.push(
        context,
        CupertinoPageRoute(
          fullscreenDialog: true,
          builder: (context) => AddWorkoutPage(newTraining, onSaved),
        ),
      );
    } else {
      Navigator.push(
        context,
        CupertinoPageRoute(
          fullscreenDialog: true,
          builder: (context) => AddWorkoutPage(null, onSaved),
        ),
      );
    }
  }

  static toFilterPage({
    BuildContext context,
    Function(Category category, List<Muscle> muscles) onComplete,
  }) {
    Navigator.of(context, rootNavigator: true).push(
      CupertinoPageRoute(
        fullscreenDialog: true,
        builder: (context) => FilterPage((c, m) => onComplete(c, m)),
      ),
    );
  }

  static toExercisePage({
    BuildContext context,
    Exercise exercise,
    Function onTap,
  }) {
    Navigator.push(
      context,
      CupertinoPageRoute(
        builder: (context) => ExercisePage(exercise, onTap),
      ),
    );
  }
}
