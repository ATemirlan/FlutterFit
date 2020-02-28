import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:reactive/scenes/add_workout/ui/add_workout_page.dart';
import 'package:reactive/core/model/model.dart';
import 'package:reactive/scenes/exercise_details/ui/exercise_page.dart';
import 'package:reactive/scenes/filter/ui/filter_page.dart';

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
          // builder: (context) => BlocProvider(
          //   child: AddWorkoutPage(null, onSaved),
          //   create: (context) => AddWorkoutBloc()..fetchExercises(),
          // ),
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
        maintainState: true,
        builder: (context) {
          return FilterPage((c, m) => onComplete(c, m));
          // return BlocProvider(
          //   create: (context) => FilterBloc(apiClient: ApiClient())
          //     ..fetchMuscles()
          //     ..fetchCategories(),
          //   child: FilterPage((c, m) => onComplete(c, m)),
          // );
        },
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
