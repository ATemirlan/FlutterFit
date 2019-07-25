import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:reactive/model/model.dart';
import 'package:reactive/ui/trainingSesssions/training_sessions_page.dart';
import 'package:reactive/ui/trainingSesssions/add_training_session_page.dart';
import 'package:reactive/ui/trainingSesssions/exercise_page.dart';
import 'package:reactive/blocs/bloc.dart';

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

  static toAddTrainingSessionPage({BuildContext context, Function(BuildContext context, Training training) onSaved}) {
    Navigator.push(
      context,
      CupertinoPageRoute(builder: (context) => AddTrainingSessionPage(onSaved)),
    );
  }

  static toAddExercisePage(
      {BuildContext context, Exercise exercise, Function onSave}) {
    Navigator.push(
      context,
      CupertinoPageRoute(
          builder: (context) => ExercisePage(exercise, onSave)),
    );
  }
}
