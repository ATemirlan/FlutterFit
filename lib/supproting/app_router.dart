import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:reactive/model/model.dart';
import 'package:reactive/ui/training_sessions_page.dart';
import 'package:reactive/ui/main_container.dart';
import 'package:reactive/ui/exercise_component.dart';
import 'package:reactive/blocs/bloc.dart';

class AppRoutes {
  static const homePage = '/homePage';
  static const trainingSessionPage = '/trainingSessionPage';
}

class AppRouter {
  static toTrainingSessionsPage(BuildContext context) {
    Navigator.push(
      context,
      CupertinoPageRoute(builder: (context) => TrainingSessionsPage()),
    );
  }

  static toAddExercisePage(BuildContext context, TrainingSessionBloc bloc, Exercise exercise) {
    Navigator.push(
      context,
      CupertinoPageRoute(builder: (context) => ExerciseComponent(bloc, exercise)),
    );
  }
}
