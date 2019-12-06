import 'package:flutter/material.dart';
import 'package:flutter_staggered_grid_view/flutter_staggered_grid_view.dart';
import 'package:reactive/model/model.dart';
import 'package:reactive/model/muscle.dart';
import 'package:reactive/supproting/constsants.dart';
import 'package:reactive/supproting/utils.dart';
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
        content = _libraryExercise();
        break;
      case ExerciseCardType.workout:
        content = _workoutExercise();
        break;
      case ExerciseCardType.activityManager:
        content = _activityManagerActivity();
        break;
    }

    return InkWell(
      onTap: onTap,
      child: Column(
        children: <Widget>[
          Padding(
            padding: const EdgeInsets.only(left: 16.0),
            child: content,
          ),
          Separator(),
        ],
      ),
    );
  }

  Widget _libraryExercise() {
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceAround,
      children: <Widget>[
        Expanded(child: _body()),
        Padding(
          padding: const EdgeInsets.symmetric(horizontal: 16.0),
          child: IconButton(icon: Image.asset(Assets.add), onPressed: onAddTap),
        ),
      ],
    );
  }

  Widget _workoutExercise() {
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceAround,
      children: <Widget>[
        IconButton(icon: Image.asset(Assets.minus), onPressed: onRemoveTap),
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
        children: <Widget>[
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 8.0),
            child: Image.asset(
              Utils.getAssetFromMuscles(exercise.muscles),
              height: 50,
              width: 36,
              fit: BoxFit.fill,
            ),
          ),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: <Widget>[
                Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: <Widget>[
                    Text(exercise.name, style: Style.titleBlack()),
                    _muscleCells(exercise.muscles),
                  ],
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }

  Widget _muscleCells(List<Muscle> muscles) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: muscles.map((m) {
        return Column(
          children: <Widget>[
            _muscleCell(m),
            SizedBox(height: 4),
          ],
        );
      }).toList(),
    );
  }

  Widget _muscleCell(Muscle muscle) {
    return Container(
      decoration: BoxDecoration(
        shape: BoxShape.rectangle,
        border: Border.all(
          color: Constants.separatorColor,
          width: 1,
        ),
      ),
      child: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 6, vertical: 2),
        child: Text(
          muscle.name,
          style: Style.subTitle(),
        ),
      ),
    );
  }
}
