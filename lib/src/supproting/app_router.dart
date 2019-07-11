import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:reactive/src/ui/training_sessions_page.dart';
import 'package:reactive/src/ui/main_container.dart';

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
}
