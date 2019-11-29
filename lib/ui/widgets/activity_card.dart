import 'package:flutter/material.dart';
import 'package:reactive/model/model.dart';
import 'package:reactive/ui/widgets/target_widget.dart';
import 'package:reactive/ui/widgets/themes.dart';
import 'package:reactive/ui/widgets/widget.dart';

enum ExerciseCardType {
  library,
  workout,
  activityManager,
}

class ExerciseCard extends StatelessWidget {
  final Exercise exercise;
  final Function onTap;
  final Function onAddTap;
  final Function onRemoveTap;
  final ExerciseCardType type;

  ExerciseCard(
      {this.exercise, this.type, this.onTap, this.onAddTap, this.onRemoveTap});

  factory ExerciseCard.library(
      {final Exercise exercise, final Function onAddTap}) {
    return ExerciseCard(
      exercise: exercise,
      onAddTap: onAddTap,
      type: ExerciseCardType.library,
    );
  }

  factory ExerciseCard.workout(
      {final Exercise exercise, final Function onRemoveTap}) {
    return ExerciseCard(
      exercise: exercise,
      onRemoveTap: onRemoveTap,
      type: ExerciseCardType.workout,
    );
  }

  factory ExerciseCard.activityManager(
      {final Exercise exercise, final Function onTap}) {
    return ExerciseCard(
      exercise: exercise,
      onTap: onTap,
      type: ExerciseCardType.activityManager,
    );
  }

  @override
  Widget build(BuildContext context) {
    Widget content;
    switch (type) {
      case ExerciseCardType.library:
        content = _libraryActivity();
        break;
      case ExerciseCardType.workout:
        content = _workoutActivity();
        break;
      case ExerciseCardType.activityManager:
        content = _activityManagerActivity();
        break;
    }

    return Container(
      height: 64.0,
      child: InkWell(
        onTap: onTap,
        child: Column(
          children: <Widget>[
            Expanded(child: content),
            Separator(),
          ],
        ),
      ),
    );
  }

  Widget _libraryActivity() {
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceAround,
      children: <Widget>[
        Expanded(child: _body()),
        Padding(
          padding: const EdgeInsets.symmetric(horizontal: 16.0),
          child: IconButton(icon: Icon(Icons.add), onPressed: onAddTap),
        ),
      ],
    );
  }

  Widget _workoutActivity() {
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceAround,
      children: <Widget>[
        Padding(
          padding: const EdgeInsets.symmetric(horizontal: 16.0),
          child: IconButton(icon: Icon(Icons.remove), onPressed: onRemoveTap),
        ),
        Expanded(child: _body()),
      ],
    );
  }

  Widget _activityManagerActivity() {
    return InkWell(
      onTap: onTap,
      child: _body(),
    );
  }

  Widget _body() {
    return Container(
      child: Row(
        mainAxisAlignment: MainAxisAlignment.start,
        children: <Widget>[
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 8.0),
            child: Icon(Icons.fitness_center),
          ),
          Expanded(
            child: Column(
              mainAxisAlignment: MainAxisAlignment.spaceAround,
              crossAxisAlignment: CrossAxisAlignment.stretch,
              children: <Widget>[
                Text(exercise.name, style: Style.bodyBlack()),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
